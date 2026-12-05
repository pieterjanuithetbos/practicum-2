function c = implicitqr(A)
    n = length(A);
    l = 1;
    if isequal(n, 1)
        % eigenwaarde is enige matrixelement
        c = A(1, 1);
        return
    end
    if isequal(size(A), [2, 2])
        % karakteristieke veelterm
        c = roots(charpoly(A));
        return
    end
    if length(A) > 3
        
    end
    
    while true
        H = hess(A);
        % construeer x
        rho = H(end:end);
        x_bar = [A(1, 1) - rho; 
             A(2, 1)];
        x_bar = x_bar / norm(x);

        % construeer Q'
        e_1(1) = [1, 0];
        v = x_bar + sign(x_bar(1)) * e_1;
        F = eye(l+1) - 2* (v*v') / norm(v);
        Q1 = [F                       , zeros( l + 1, n - (l+1) );
             zeros( n - (l+1), l + 1 ), eye(n - (l + 1))];
        H = Q1' * H * Q1;
    
        % terugbrengen in Hessenbergvorm
        for i=2:m
            for j = i-1:m % buit bestaande bijna-Hessenbergstructuur uit
                r_prev = H(i, j);
                r_curr = H(i+j, j);
                normalisatie_factor = sqrt(r_prev^2 + r_curr^2);
                c = r_prev / normalisatie_factor; 
                s = r_curr / normalisatie_factor;
                H(i, j) = normalisatie_factor;
                H(i+1, j) = 0;
                for k=j+1:n
                    % update overige matrixelementen
                    H([i, i+1], k) = [c', s'; -s, c]*H([i, i+1], k);
                end
            end
        end
        % test of we kunnen afsplitsen
        if (min( diag(H, -1)) < - 1e-12)
            [~, index] =  min( diag(H, -1));
            c(1:index) = implicitqr(H(1:i, 1:index));
            c(index:end) = implicitqr(H(i+1:end, i+1:end));
            break;
        end
        % splits af 
    end

end
