function x = my_gmres(A, b, it)
    n = length(A);
    H = zeros(it+1, it);
    Q = zeros(n, it+1);

    Q(:,1) = b / norm(b);
    for j=1:it
        % extend Krylov space
        v = A*Q(:,j);
        for i=1:j
            q_i = Q(:, i);
            h_ij = q_i'*v;
            v = v - h_ij * q_i; 
            H(i, j) = h_ij;
        end
        h_next = norm(v);
        Q(:, j+1) = v/h_next;
        H(j+1, j) = h_next;
        if h_next < eps % breek de iteratie af
            H = H(1:j+1, 1:j);
            Q = Q(:,1:j+1);
            break
        end
    end    
    % solve the system
    e1 = zeros(size(H,1), 1);
    e1(1) = 1;
    b_bar = norm(b) * e1;
    x = H\b_bar;
    x = Q(:, 1:end-1)*x;
end