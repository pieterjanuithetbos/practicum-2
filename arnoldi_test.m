function [e, Q, H] = arnoldi_test(A, it)
m = size(A, 1);
b = randn(m, 1);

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