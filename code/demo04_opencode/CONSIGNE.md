Lis `wolfe.jl`. La fonction `WolfeStep` renvoie parfois un pas qui ne satisfait pas la condition de courbure.

1. Explique la cause en trois phrases au plus.
2. Écris dans un nouveau fichier `wolfe_ia.jl` une fonction `WolfeIA`, avec la même signature que `WolfeStep`, qui renvoie un pas satisfaisant les deux conditions de Wolfe (Armijo avec `c1`, courbure avec `c2`) chaque fois que `f` est continûment différentiable et bornée inférieurement dans la direction `d`.
3. Si aucun pas n'est trouvé en `maxiter` itérations, lance une erreur au lieu de renvoyer un pas incorrect.

N'utilise que `LinearAlgebra`. Ne modifie aucun autre fichier. Réponds en français.
