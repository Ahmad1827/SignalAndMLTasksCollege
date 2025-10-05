function signal = apply_reverb(signal, impulse_response)
    %aplicam functia stereo_to_mono facuta de mn pe impulse_response
    ir = stereo_to_mono(impulse_response);
    % folosim functia data pt convolutia ditnre semnal si ir
    c = fftconv(signal, ir);
    %gasim maximul si normalizam
    m = 0;
    for i = 1:length(c)
        val = abs(c(i));
        if val > m
            m = val;
        end
    end
    signal = c / m;
end
