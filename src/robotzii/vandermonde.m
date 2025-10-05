function coef = vandermonde(x, y)
    n = length(x);
    V = zeros(n, n);
    % Calculez matricea si  vectorii coloana si rezolv sistemul folosin \ din matlab
    for i = 1:n
        for j = 1:n
            pow = j - 1;
            val = 1;
            for p = 1:pow
                val = val * x(i);
            end
            V(i, j) = val;
        end
    end
    coef = V \ y;
end
