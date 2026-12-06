m    = 1000;
dens = 0.01;
kmax = 100;

rng(1053102);
A = sprand(m, m, dens);

%Ritz-waarden per iteratiestap met je functie arnoldi(A, it)
ritz = cell(kmax, 1);
for k = 1:kmax
    rng(1);
    ritz{k} = arnoldi(A, k);
end

% Echte eigenwaarden gesorteerd op afnemende modulus
ex = eig(full(A));
[~, idx] = sort(abs(ex), 'descend');
ex = ex(idx);

% Te vergelijken eigenwaarden: grootste, 2de grootste en kleinste (op modulus)
doel  = [ex(1), ex(2), ex(end)];
namen = {'grootste', '2de grootste', 'kleinste'};

% Figuur 1: convergentie van die drie eigenwaarden
fout = zeros(3, kmax);
for k = 1:kmax
    for i = 1:3
        fout(i,k) = min(abs(ritz{k} - doel(i)));
    end
end

figure;
semilogy(1:kmax, fout', 'LineWidth', 1.5);
grid on;
ax = gca; ax.FontSize = 16;
xlabel('k', 'FontSize', 18);
ylabel('afstand tot dichtstbijzijnde Ritz-waarde', 'FontSize', 18);
legend(arrayfun(@(i) sprintf('%s (|\\lambda| = %.2f)', namen{i}, abs(doel(i))), 1:3, ...
       'UniformOutput', false), 'FontSize', 16, 'Location', 'southwest');

%Figuur 2: Ritz-waarden en eigenwaarden in complex vlak
ks = [10 20 50 100];
figure;
for p = 1:numel(ks)
    subplot(2,2,p); hold on;
    plot(real(ex), imag(ex), 'ro', 'MarkerSize', 3);
    plot(real(ritz{ks(p)}), imag(ritz{ks(p)}), 'bx', 'MarkerSize', 8, 'LineWidth', 1.2);
    axis equal; grid on;
    xlabel('Re'); ylabel('Im');
    title(sprintf('k = %d', ks(p)));
    if p == 1, legend('eig(A)', 'Ritz-waarden'); end
end