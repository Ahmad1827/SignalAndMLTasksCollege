function x = oscillator(freq, fs, dur, A, D, S, R)
    n = round(dur * fs);
    x = zeros(n, 1);
    t = zeros(n, 1);
    % vectorul timp de la 0 la dur cu pas de 1 /fs
    % n = dur * fs pt ca daca vreau de la 0 la duration cu pas de  1/fs
    %atunci trb sa am 1/fs+...+1/fs de duration + 1 ori
    for i = 1:n
        t(i) = (i - 1) / fs;
    end
    % generez sin waveul folosind formula data
    for i = 1:n
        x(i) = sin(2 * pi * freq * t(i));
    end
    % ADRS
    att = floor(A * fs);
    dec = floor(D * fs);
    rel = floor(R * fs);
    % creez sustain samples ca in cerinta
    sus = n - att - dec - rel;

    aenv = zeros(att, 1);
    % val de la 0/att-1 =0 pana la att-1/att-1 cum se cere
    for i = 1:att
        aenv(i) = (i - 1) / (att - 1);
    end

    denv = zeros(dec, 1);
    for i = 1:dec
        % val de la 1 la S si scade liniar de la 1 la S
        denv(i) = 1 - (i - 1) * (1 - S) / (dec - 1);
    end
    % S S S S S S S S  sustain envelope
    senv = S * ones(sus, 1);

    renv = zeros(rel, 1);
    for i = 1:rel
        % scade de la S la 0 liniar
        renv(i) = S * (1 - (i - 1) / (rel - 1));
    end
    % concatenez in ordinea ceruta
    env = zeros(n, 1);
    for i = 1:att
        env(i) = aenv(i);
    end
    for i = 1:dec
        env(att + i) = denv(i);
    end
    for i = 1:sus
        env(att + dec + i) = senv(i);
    end
    for i = 1:rel
        env(att + dec + sus + i) = renv(i);
    end
    % inmultesc sin waveul cu envelopeul final
    for i = 1:n
        x(i) = x(i) * env(i);
    end
end
