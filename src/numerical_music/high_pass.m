function signal = high_pass(signal, fs, fc)
    n = length(signal);
    %Transformata fourier a lui x
    X = fft(signal);
    fq = zeros(n,1);
    for i = 1:n
        fq(i) = (i - 1) * fs / n;
    end
    mask = zeros(n, 1);
    k = round(fc * n / fs);
    for i = 1:n
        if i > k && i <= n - k
            mask(i) = 1;
        end
    end
    % adaugam  masca in vector (hadamard product)
    for i = 1:n
        X(i) = X(i) * mask(i);
    end
    % transf fourier inversa
    signal = ifft(X);
    % calculam val maxima si  normalizam semnalul filtrat
    max_val = 0;
    for i = 1:n
        abs_val = abs(signal(i));
        if abs_val > max_val
            max_val = abs_val;
        end
    end

    if max_val > 0
        for i = 1:n
            signal(i) = signal(i) / max_val;
        end
    end
end
