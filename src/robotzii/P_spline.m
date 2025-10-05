function y_interp = P_spline(coef, x, x_interp)
    n = length(x) - 1;
    m = length(x_interp);
    y_interp = zeros(m, 1);
    for k = 1:m
        xx = x_interp(k);
        i = 1;
        for j = 1:n+1
            if xx >= x(j)
                i = j;
            end
        end
        if i > n
            i = n;
        end
        dx = xx - x(i);
        a = coef(4*(i-1) + 1);
        b = coef(4*(i-1) + 2);
        c = coef(4*(i-1) + 3);
        d = coef(4*(i-1) + 4);
        y_interp(k) = a + b*dx + c*dx^2 + d*dx^3;
    end
end
