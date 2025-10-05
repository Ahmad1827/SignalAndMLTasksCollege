function y_interp = P_vandermonde(coef, x_interp)
    n = length(coef) - 1;
    y_interp = zeros(length(x_interp), 1);
    for i = 1:length(x_interp)
        val = 0;
        for j = 0:n
            pow = 1;
            for p = 1:j
                pow = pow * x_interp(i);
            end
            val = val + coef(j+1) * pow;
        end
        y_interp(i) = val;
    end
end
