%Matrix: 1'en onder de hoofddiagonaal en een 1 rechtsboven
m    = 1000;
kmax = 100;
A    = sparse([2:m, 1], [1:m-1, m], 1, m, m);

%Eigenwaarden van A
ex = eig(full(A));

%Geval 1: b = e_1
e1 = zeros(m, 1); e1(1) = 1;
ritz_e1 = opg4arnoldi(A, kmax, e1); %Identiek aan arnoldi, maar met een parameter waarbij je een startvector kan meegeven
fprintf('b = e_1: grootste modulus van de Ritz-waarden bij k = %d: %.2e\n', ...
        kmax, max(abs(ritz_e1)));

%Geval 2: willekeurige b
rng(1);                                    % enkel hier, nooit in een functie
brand = randn(m, 1);
ks = [20 50 100];
ritz_rand = cell(numel(ks), 1);
for p = 1:numel(ks)
    ritz_rand{p} = opg4arnoldi(A, ks(p), brand);
end

%Figuur 1: b = e_1
figure; hold on;
plot(real(ex), imag(ex), 'r.', 'MarkerSize', 6);
plot(real(ritz_e1), imag(ritz_e1), 'bx', 'MarkerSize', 10, 'LineWidth', 1.5);
axis equal; grid on;
ax = gca; ax.FontSize = 14;
xlabel('Re', 'FontSize', 16); ylabel('Im', 'FontSize', 16);
legend('eigenwaarden van A', 'Ritz-waarden', 'FontSize', 14);
title(sprintf('b = e_1, k = %d', kmax));

%Figuur 2: willekeurige b voor verschillende k
figure;
for p = 1:numel(ks)
    subplot(1, numel(ks), p); hold on;
    plot(real(ex), imag(ex), 'r.', 'MarkerSize', 4);
    plot(real(ritz_rand{p}), imag(ritz_rand{p}), 'bx', 'MarkerSize', 8, 'LineWidth', 1.2);
    axis equal; grid on;
    xlabel('Re'); ylabel('Im');
    title(sprintf('willekeurige b, k = %d', ks(p)));
end