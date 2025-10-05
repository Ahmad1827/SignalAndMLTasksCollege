function recoms = recommendations(path, liked_theme, num_recoms, min_reviews, num_features)
    %am loadat matricea folosind functia pe care am fcto
    mat = read_mat(path);
    % am preprocesato --||--
    reduced_mat = preprocess(mat, min_reviews);
    % am computat U, S si V din matricea redusa
    [U, S, V] = svds(reduced_mat, num_features);
    %Sortez dupa similaritatec cu liked  theme
    V2 = V';
    num_themes = size(V2, 2);
    like = V2(:, liked_theme);
    sims = zeros(num_themes, 1);
    for i = 1:num_themes
        sims(i) = cosine_similarity(like, V2(:, i));
    end
    sims(liked_theme) = -Inf;
    sorted = zeros(num_recoms, 1);
    tmp_sims = sims;
    for k = 1:num_recoms
        max_val = -Inf;
        max_idx = -1;

        for i = 1:num_themes
            if tmp_sims(i) > max_val
                max_val = tmp_sims(i);
                max_idx = i;
            end
        end

        sorted(k) = max_idx;
        tmp_sims(max_idx) = -Inf;
    end

    recoms = sorted';
end
