function coef = spline_c2(x, y)
    n = length(x) - 1;
    N = 4 * n;
    A = zeros(N);
    b = zeros(N, 1);
    r = 1;
    for i = 1:n
        A(r, 4*(i-1)+1) = 1;
        b(r) = y(i);
        r = r + 1;
    end
    i = n;
    dx = x(n+1) - x(i);
    A(r, 4*(i-1)+1) = 1;
    A(r, 4*(i-1)+2) = dx;
    A(r, 4*(i-1)+3) = dx^2;
    A(r, 4*(i-1)+4) = dx^3;
    b(r) = y(n+1);
    r = r + 1;

    for i = 1:n-1
        dx = x(i+1) - x(i);
        A(r, 4*(i-1)+1) = 1;
        A(r, 4*(i-1)+2) = dx;
        A(r, 4*(i-1)+3) = dx^2;
        A(r, 4*(i-1)+4) = dx^3;
        A(r, 4*i+1) = -1;
        b(r) = 0;
        r = r + 1;
    end
    for i = 1:n-1
        dx = x(i+1) - x(i);
        A(r, 4*(i-1)+2) = 1;
        A(r, 4*(i-1)+3) = 2*dx;
        A(r, 4*(i-1)+4) = 3*dx^2;
        A(r, 4*i+2) = -1;
        b(r) = 0;
        r = r + 1;
    end
    for i = 1:n-1
        dx = x(i+1) - x(i);
        A(r, 4*(i-1)+3) = 2;
        A(r, 4*(i-1)+4) = 6*dx;
        A(r, 4*i+3) = -2;
        b(r) = 0;
        r = r + 1;
    end
    A(r, 4*(0)+3) = 2;
    b(r) = 0;
    r = r + 1;
    dx = x(n+1) - x(n);
    A(r, 4*(n-1)+3) = 2;
    A(r, 4*(n-1)+4) = 6*dx;
    b(r) = 0;
    coef = A \ b;
end
