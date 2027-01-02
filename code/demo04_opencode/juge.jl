# Le juge : il ne connaît que les définitions du cours, pas le code qu'il évalue.
using LinearAlgebra, Logging, Random

# Le pas α satisfait-il chacune des deux conditions de Wolfe ?
function conditions_wolfe(f, g, x, d, α; c1, c2)
    gx, gα = zero(x), zero(x)
    g(gx, x)
    g(gα, x + α * d)
    pente = dot(gx, d)
    ε = 1e-10 * (1 + abs(f(x)))                 # tolérance d'arrondi
    armijo = f(x + α * d) <= f(x) + c1 * α * pente + ε
    courbure = dot(gα, d) >= c2 * pente - 1e-10 * abs(pente)
    return armijo, courbure
end

# Le gradient fourni est-il le bon ? Comparaison avec des différences centrées.
function gradient_correct(f, g, x; h = 1e-6, tol = 1e-4)
    gx = zero(x)
    g(gx, x)
    approx = [(f(x + h * e) - f(x - h * e)) / 2h for e in eachcol(Matrix(1.0I, length(x), length(x)))]
    return norm(gx - approx) <= tol * (1 + norm(gx))
end

# Essais au hasard : d = -t ∇f(x), avec t entre `tmin` et `tmax`.
function juger(pas, f, g; n = 2, essais = 1000, c1 = 1e-4, c2 = 0.9,
               tmin = 1.0, tmax = 1.0, graine = 2027)
    rng = MersenneTwister(graine)
    bilan = Dict("réussi" => 0, "Armijo violée" => 0, "courbure violée" => 0, "erreur" => 0)
    exemple = nothing
    for _ in 1:essais
        x = 4 * rand(rng, n) .- 2
        dfx = zeros(n)
        g(dfx, x)
        d = -exp(log(tmin) + rand(rng) * (log(tmax) - log(tmin))) * dfx
        verdict, α = "réussi", NaN
        try
            α = with_logger(() -> pas(f, g, dfx, x, d; c1 = c1, c2 = c2), NullLogger())
            armijo, courbure = conditions_wolfe(f, g, x, d, α; c1 = c1, c2 = c2)
            verdict = !armijo ? "Armijo violée" : !courbure ? "courbure violée" : "réussi"
        catch e
            e isa InterruptException && rethrow()
            verdict = "erreur"
        end
        bilan[verdict] += 1
        if verdict != "réussi" && exemple === nothing
            exemple = (x = x, d = d, α = α, verdict = verdict)
        end
    end
    return bilan, exemple
end
