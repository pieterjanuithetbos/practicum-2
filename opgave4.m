%Matrix: 1'en onder de hoofddiagonaal en een 1 rechtsboven
m    = 1000;
kmax = 100;
A    = sparse([2:m, 1], [1:m-1, m], 1, m, m);

%Eigenwaarden van A
%ex = eig(full(A));
ex = exp(2i*pi*(0:m-1)'/m); %Analytisch berekend

%Geval 1: b = e_1
e1 = zeros(m, 1); e1(1) = 1;
ritz_e1 = opg4arnoldi(A, kmax, e1); %Identiek aan arnoldi, maar met een parameter waarbij je een startvector kan meegeven
fprintf('b = e_1: grootste modulus van de Ritz-waarden bij k = %d: %.2e\n', ...
        kmax, max(abs(ritz_e1)));

%Geval 2: willekeurige b
rng(1);                                    
brand = randn(m, 1);
ks = [20 50 100];
ritz_rand = cell(numel(ks), 1);
for p = 1:numel(ks)
    ritz_rand{p} = opg4arnoldi(A, ks(p), brand);
end

%Fout van de Ritz-waarden voor willekeurige b, vergeleken met de afstand tussen
%twee aaneenliggende eigenwaarden
delta = abs(exp(2i*pi/m) - 1);            % afstand tussen buur-eigenwaarden = 2*sin(pi/m)
fprintf('\nAfstand tussen aaneenliggende eigenwaarden: %.2e\n', delta);
fprintf('%6s | %28s | %28s | %s\n', 'k', 'relatieve fout (min/gem/max)', ...
        'fout/delta (min/gem/max)', '# met fout < delta/2');
for p = 1:numel(ks)
    th  = ritz_rand{p};
    d   = zeros(numel(th), 1);
    rel = zeros(numel(th), 1);
    for i = 1:numel(th)
        [d(i), idx] = min(abs(ex - th(i)));   % afstand tot dichtstbijzijnde eigenwaarde
        rel(i)      = d(i) / abs(ex(idx));    % relatieve fout
    end
    fprintf('%6d | %8.1e %8.1e %8.1e | %8.1e %8.1e %8.1e | %d van %d\n', ks(p), ...
            min(rel), mean(rel), max(rel), ...
            min(d)/delta, mean(d)/delta, max(d)/delta, ...
            sum(d < delta/2), numel(th));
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
fig = figure('Position', [100 100 1500 520]);    % iets groter venster voor de grotere tekst
ax = gobjects(1, numel(ks));
for p = 1:numel(ks)
    ax(p) = subplot(1, numel(ks), p); hold on;
    h1 = plot(real(ex), imag(ex), 'r.', 'MarkerSize', 6);
    h2 = plot(real(ritz_rand{p}), imag(ritz_rand{p}), 'bx', 'MarkerSize', 10, 'LineWidth', 1.5);
    axis equal; grid on;
    xlim([-1.2 1.2]); ylim([-1.2 1.2]);
    ax(p).FontSize = 16;                                   % getallen op de assen
    xlabel('Re', 'FontSize', 18);
    ylabel('Im', 'FontSize', 18);
    title(sprintf('willekeurige b, k = %d', ks(p)), 'FontSize', 18);
end

% Legende boven de figuren, zonder de assen te verschuiven
pos = get(ax, 'Position');
lgd = legend(ax(end), [h1 h2], {'eigenwaarden van A', 'Ritz-waarden'}, ...
             'Orientation', 'horizontal', 'FontSize', 16);
lgd.Units = 'normalized';
lgd.Position(1) = 0.5 - lgd.Position(3)/2;
lgd.Position(2) = 0.90;
for p = 1:numel(ks)
    ax(p).Position = pos{p};
end

exportgraphics(fig, 'Images/opg4fig2.png', 'Resolution', 300);