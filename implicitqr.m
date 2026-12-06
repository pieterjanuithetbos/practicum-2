function c = implicitqr(A)
    n = length(A);
    c = zeros(n, 1); % prealloceer een kolom
    l = 1;
    if n == 1
        % eigenwaarde is enige matrixelement
        c = A(1, 1);
        return
    end
    if isequal(size(A), [2, 2])
        % karakteristieke veelterm
        c = roots(charpoly(A));
        return
    end
    H = hess(A);
    if length(A) >= 3
        while true
            % construeer x
            rho = H(end,end);
            x_bar = [H(1, 1) - rho; 
                 H(2, 1)];
            x_bar = x_bar / norm(x_bar);
    
            % construeer Q'
            e_1 = [1; 0];
            sg = sign(x_bar(1));
            if sg == 0 % als a = 0, is sign(a) = 0
                sg = 1; 
            end
            v = x_bar + sg * e_1;
            F = eye(l+1) - 2* (v*v') / (v'*v);
            Q1 = [F                       , zeros( l + 1, n - (l+1) );
                 zeros( n - (l+1), l + 1 ), eye(n - (l + 1))];
            H = Q1' * H * Q1;
    
            % terugbrengen in Hessenbergvorm
            for d = 3:n 
                % pas Q' toe langs links
                r_prev = H(d-1, d-2);
                r_curr = H(d, d-2);
                normalisatie_factor = sqrt(r_prev^2 + r_curr^2);
                co = r_prev / normalisatie_factor; 
                s = r_curr / normalisatie_factor;
                H(d-1, d-2) = normalisatie_factor;
                H(d, d-2) = 0;
                for k=d-1:n
                    % update overige matrixelementen voor Q' langs links
                    transf = [co', s'; -s, co];
                    H([d-1, d], k) = transf*H([d-1, d], k);
                end
                for m = min(d+1, n):-1:1
                    % update voor Q langs rechts
                    transf = [co', s'; -s, co];
                    H(m, [d-1, d]) = H(m, [d-1, d])*transf';
                end  
            end
               % update voor Q langs rechts

            % test of we kunnen afsplitsen
            if (min(abs(diag(H, -1))) < 1e-12)
                [~, index] =  min(abs(diag(H, -1)));
                c(1:index) = implicitqr(H(1:index, 1:index));
                c(index+1:n) = implicitqr(H(index+1:n, index+1:n));
                break;
            end
        end
    end
end
