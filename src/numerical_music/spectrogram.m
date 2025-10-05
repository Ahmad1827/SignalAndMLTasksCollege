function [S f t] = spectrogram(signal, fs, window_size)
    %sizeul semnalului
    n = length(signal);
    % nr_of_windows e practic nr total / sizeul unui window
    nw = floor(n / window_size);
    S = zeros(window_size, nw);

    for i = 1:nw
        win = zeros(window_size, 1);
        % start_idx este de unde trb sa incep in signal si ma duc cate 
        % un window size (practic merg 1---windowsize, windowsize+1---- 2*windowsize ...)
        start_idx = (i - 1) * window_size + 1;
        for k = 1:window_size
            win(k) = signal(start_idx + k - 1);
        end
        %aplic hanning pe windowul meu  curent
        hwin = hanning(window_size);
        wl = length(win);
        hwin = hwin(1:wl);
        wnd = zeros(wl, 1);
        for k = 1:wl
            wnd(k) = win(k) * hwin(k);
        end
        % transformata fourier a windowului meu
        sp = fft(wnd, 2 * window_size);
        %scot partea conjugata
        hs = zeros(window_size, 1);
        for k = 1:window_size
            hs(k) = sp(k);
        end
        sp = hs;
        %introduc rezultatul final pe coloana i din signal
        S(:, i) = abs(sp);
    end

    fv = zeros(window_size, 1);
    for i = 1:window_size
        % k * fs / N unde k = (i-1) pt ca k merge de la 0 la windowsize-1 si N = 2*windowsize
        % pt ca e transf fourier este simetrica
        fv(i) = (i - 1) * fs / (2 * window_size);
    end
    f = fv;

    tv = zeros(nw, 1);
    for j = 1:nw
        % time between each window / fs  din cerinta
        tv(j) = (j - 1) * window_size / fs;
    end
    t = tv;
end
