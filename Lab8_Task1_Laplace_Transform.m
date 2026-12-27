clc; clear; close all;
% Requires Symbolic Math Toolbox.
syms t s
f = -1.25 + 3.5*t*exp(-2*t) + 1.25*exp(-2*t);
F = laplace(f,t,s);
disp('Laplace transform:'); pretty(F);
f_check = ilaplace(F,s,t);
disp('Inverse Laplace transform:'); pretty(f_check);
disp('Verification (should be zero):'); pretty(simplify(f_check-f));
