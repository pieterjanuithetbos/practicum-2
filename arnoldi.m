function e = arnoldi(A, it, b)
    % A: vierkante matrix in R^{m x m}, it: aantal iteraties
    % Deze functie verwacht een matrix met enkelvoudige eigenwaarden
    % Geen rekening gehouden met premature afbraak, gewoon algoritme 6 H9
    % geimplementeerd
    m = size(A, 1);
    if nargin < 3 || isempty(b)
        b = randn(m, 1);
    end
    
    Q = zeros(m, it+1);
    H = zeros(it+1, it);
    Q(:,1) = b / norm(b);
    
    for j = 1:it
        v = A * Q(:,j);
        for i = 1:j
            H(i,j) = Q(:,i)' * v;
            v = v - H(i,j) * Q(:,i);
        end
        H(j+1,j) = norm(v);
        Q(:,j+1) = v / H(j+1,j);
    end
    
    e = eig(H(1:it, 1:it));
end