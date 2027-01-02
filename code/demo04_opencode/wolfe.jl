# Recherche linéaire de Wolfe, reprise telle quelle de demo04_linesearch.ipynb
# g(s, x) écrit le gradient de f en x dans le vecteur s ; dfx est le gradient en x.
using LinearAlgebra

# Wolfe line search
function WolfeStep(f::Function, g::Function, dfx::Vector, x::Vector, d::Vector; 
                   αmax::Float64 = 1.0, 
                   c1::Float64 = 1e-4,
                   c2::Float64 = 0.9,
                   maxiter::Int = 100)
    slope = dot(dfx, d)
    if slope >= 0
        error("d is not a descent direction (∇f·d = $slope ≥ 0)")
    end
    
    fx = f(x)
    α = αmax
    
    for i in 1:maxiter
        x_new = x + α * d
        fx_new = f(x_new)
        
        # Check Armijo condition
        if fx_new > fx + c1 * α * slope
            α *= 0.5
            continue
        end
        
        # Check Wolfe curvature condition
        dfx_new = zeros(length(x))
        g(dfx_new, x_new)
        slope_new = dot(dfx_new, d)
        
        if slope_new < c2 * slope
            # Curvature condition violated, try larger step
            α = min(1.5 * α, αmax)
            continue
        end
        
        # Both conditions satisfied
        return α
    end
    
    @warn "Wolfe line search did not converge within $maxiter iterations"
    return α
end
