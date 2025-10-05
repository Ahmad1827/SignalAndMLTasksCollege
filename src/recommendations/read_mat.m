function mat = read_mat(path)
  %citest folosind csvread
  mat = csvread(path, 1, 1);
end