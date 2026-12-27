clc; clear; close all;
% Requires Symbolic Math Toolbox.
syms s t
B = [1 5 4];
A = [1 0 0 0 1];

[R,P,K] = residue(B,A);
disp('Residues:'); disp(R);
disp('Poles:'); disp(P);
disp('Direct term K:'); disp(K);

X = (s^2+5*s+4)/(s^4+1);
x_rational = ilaplace(X,s,t);

X_partial = sym(0);
for m = 1:length(R)
    X_partial = X_partial + R(m)/(s-P(m));
end
if ~isempty(K)
    X_partial = X_partial + polyval(K,s);
end
x_partial = ilaplace(X_partial,s,t);

disp('Inverse transform from rational form:'); pretty(x_rational);
disp('Inverse transform from partial fractions:'); pretty(x_partial);
disp('Difference (should be zero):'); pretty(simplify(x_rational-x_partial));
