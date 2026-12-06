N = 50;
A = hilb(N);
it = 25;
x_exact = ones(N, 1);        % gekozen exacte oplossing
b = A * x_exact;


residu = zeros(it, 1);
fout = zeros(it, 1);
for k = 1:it
    x = my_gmres(A, b, k);
    residu(k) = norm(b - A*x) / norm(b); 
    % fout(k) = norm(x - x_exact) / norm(x_exact);
end

% referentie: resvec bevat de residunorm na 0, 1, ... iteraties
[~, flag, ~, ~, resvec] = gmres(A, b, [], eps, it);
residu_matlab = resvec(2:end) / norm(b);
disp(flag)

figure;
semilogy(1:it, residu, 'o-', ...
         1:numel(residu_matlab), residu_matlab, 'x--');
xlabel('aantal iteraties $k$', 'FontSize',16, 'Interpreter','latex');
ylabel('relatief residu', 'FontSize', 16);
legend('relatief residu $||b - Ax_{k}|| / ||b||$ (my_gmres)', ...
       'relatief residu $||b - Ax_{k}|| / ||b||$ (Matlab gmres)', ...
       'Location', 'northeast', 'Interpreter','latex', 'FontSize', 16);
grid on;
exportgraphics(gcf, 'opgave8.png', 'Resolution', 200);


