function similarity = cosine_similarity(A, B)
  numarator = 0;
  % calculam  folosind formula din cerinta
  nA = 0;
  nB = 0;
  n = length(A)
  for i = 1:n
      numarator = numarator + A(i) * B(i);
      nA = nA + A(i)*A(i);
      nB = nB + B(i)*B(i);
  end
  nA = sqrt(nA);
  nB = sqrt(nB);
  similarity = numarator / (nA * nB);
end