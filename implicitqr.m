function c = implicitqr(A)
    n = length(A);
    l = 1;
    if isequal(n, 1)
        % eigenwaarde is enige matrixelement
        ...
    end
    if isequal(size(A), [2, 2])
        % karakteristieke veelterm
        ...
    end
    if length(A) > 3
        
    end
    
    while true
        H = hess(A);
        % construeer x
        rho = H(end:end);
        x_bar = [A(1, 1) - rho; 
             A(2, 1)];
        x_bar = x / norm(x);

        % construeer Q'
        e_1(1) = [1, 0];
        v = x + sign(x(1)) * e_1;
        F = eye(l+1) - 2* (v*v') / norm(v);
        Q1 = [F                       , zeros( l + 1, n - (l+1) );
             zeros( n - (l+1), l + 1 ), eye(n - (l + 1))];
        H = Q1' * H * Q1;
    
        % terugbrengen in Hessenbergvorm
        for i=2:m
            for j = i-1:m % buit bestaande bijna-Hessenbergstructuur uit
                r_prev = A(i, j);
                r_curr = A(i+j, j);
                normalisatie_factor = sqrt(r_prev^2 + r_curr^2);
                c = r_prev / normalisatie_factor; 
                s = r_curr / normalisatie_factor;
                A(i, j) = normalisatie_factor;
                A(i+1, j) = 0;
                for k=j+1:n
                    % update overige matrixelementen
                    A([i, i+1], k) = [c', s'; -s, c]*A([i, i+1], k);
                end
            end
        end
        % test of we kunnen afsplitsen
        
        % splits af 
    end

end
