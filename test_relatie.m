clear; clc;
rng(1);                                   % enkel hier, nooit in een functie
m = 30; kmax = 30; N = 100;

%% Test 1: Arnoldi-relatie
maxfout = 0;
for t = 1:N
    A = randn(m);
    for k = 1:kmax
        [~, Q, H] = arnoldi_test(A, k);
        fout = norm(A*Q(:,1:k) - Q*H, 'fro') / norm(A, 'fro');
        maxfout = max(maxfout, fout);
    end
end
fprintf('Test 1: maximale relatieve fout Arnoldi-relatie: %.2e\n', maxfout);

%% Test 2: orthonormaliteit
orthon = zeros(N, kmax);
for t = 1:N
    A = randn(m);
    [~, Q, ~] = arnoldi_test(A, kmax);
    for k = 1:kmax
        Qk = Q(:,1:k);
        orthon(t,k) = norm(Qk'*Qk - eye(k), 2);
    end
end
fprintf('Test 2: max ||Q_k^*Q_k - I||_2 voor k = 1, 10, 20, %d: %.1e, %.1e, %.1e, %.1e\n', ...
        kmax, max(orthon(:,1)), max(orthon(:,10)), max(orthon(:,20)), max(orthon(:,kmax)));

figure;
semilogy(1:kmax, max(orthon,[],1), 'o-', 1:kmax, mean(orthon,1), 'x-');
legend('maximum over de matrices', 'gemiddelde');
xlabel('k'); ylabel('||Q_k^* Q_k - I||_2'); grid on;

%% Test 3: Ritz-waarden voor k = m versus eig(A)
maxfout = 0;
for t = 1:N
    A  = randn(m);
    e  = arnoldi(A, m);
    ex = eig(A);
    for j = 1:m
        maxfout = max(maxfout, min(abs(ex(j) - e)) / abs(ex(j)));
    end
end
fprintf('Test 3: maximale relatieve fout Ritz-waarden vs eig(A): %.2e\n', maxfout);

%% Test 4: relatieve fout op de eigenwaarden 1, 15 en 30 voor A = diag(1,...,30)
m4    = 30;
kmax4 = 30;
A     = diag(1:m4);

% Eén run: de Ritz-waarden voor elke k zijn de eigenwaarden van H(1:k,1:k)
[~, Q, H] = arnoldi_test(A, kmax4);

lam = [30 1 15];                          % grootste, kleinste en middelste eigenwaarde
fout = zeros(3, kmax4);                   % relatieve fout per eigenwaarde
orth = zeros(1, kmax4);
for k = 1:kmax4
    e = eig(H(1:k,1:k));
    for i = 1:3
        fout(i,k) = min(abs(e - lam(i))) / abs(lam(i));   % relatieve fout
    end

    Qk = Q(:,1:k);                        % enkel de eerste k kolommen (Q_k)
    orth(k) = norm(Qk'*Qk - eye(k), 2);   % verlies aan orthogonaliteit
end

% Figuur 1: relatieve fout op de Ritz-waarden
figure;
semilogy(1:kmax4, fout(1,:), 'o-', 1:kmax4, fout(2,:), 'x-', 1:kmax4, fout(3,:), 's-', ...
         'LineWidth', 1.5, 'MarkerSize', 8);
grid on;
ax = gca; ax.FontSize = 16;
xlabel('k', 'FontSize', 18);
ylabel('relatieve fout Ritz-waarde', 'FontSize', 18);
legend('grootste eigenwaarde (30)', 'kleinste eigenwaarde (1)', ...
       'middelste eigenwaarde (15)', 'FontSize', 12, 'Location', 'southwest');

% Figuur 2: verlies aan orthogonaliteit
figure;
semilogy(1:kmax4, orth, 'o-', 'LineWidth', 1.5, 'MarkerSize', 8);
grid on;
ax = gca; ax.FontSize = 16;
xlabel('k', 'FontSize', 18);
ylabel('$\|Q_k^*Q_k - I\|_2$', 'Interpreter', 'latex', 'FontSize', 18);