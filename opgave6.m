rng(50);
n = 50;
S = diag(n:-1:1);
X = randn(n);
A = X*S/X;

implicitqr(A)
