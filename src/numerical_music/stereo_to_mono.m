function mono = stereo_to_mono(stereo)
  [m, n] = size(stereo);
  mono = zeros(m, 1);
  % calculez suma  din cerinta
  for i = 1:m
    for j = 1:n
      mono(i) = mono(i) + stereo(i, j);
    end
    % impart tot cu n
    mono(i) = mono(i) * (1/n);
  end

  % Normalize
  mono = mono / max(abs(mono));
end
