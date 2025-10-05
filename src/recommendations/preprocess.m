function reduced_mat = preprocess(mat, min_reviews)
    [n, m] = size(mat);
    valid_rows = false(n, 1);
    reduced_mat = [];
    cnt = 1;
    for i = 1:n
        count = 0;
        for j = 1:m
            if mat(i, j) > 0 || mat(i, j) < 0
                count = count + 1;
            end
        end
        if count >= min_reviews
            for j2=1:m
                reduced_mat(cnt,j2) = mat(i, j2); 
            end
            cnt = cnt + 1;
        end
    end

end
