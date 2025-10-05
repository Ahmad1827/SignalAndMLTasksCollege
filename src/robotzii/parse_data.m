function [x, y] = parse_data(filename)
    % deschidem fisierul
    f = fopen(filename, 'r');
    %citim n ul si vectorii coloana
    n = fscanf(f, '%d', 1);
    x = zeros(n+1, 1);
    for i = 1:n+1
        x(i) = fscanf(f, '%f', 1);
    end
    y = zeros(n+1, 1);
    for i = 1:n+1
        y(i) = fscanf(f, '%f', 1);
    end
    fclose(f);
end
