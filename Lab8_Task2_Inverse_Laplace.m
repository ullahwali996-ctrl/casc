clc; clear; close all;
% Requires Symbolic Math Toolbox.
syms s t
Y = 1/s + 2/(s+4) + 1/(s+5);
y = ilaplace(Y,s,t);
disp('Inverse Laplace transform:'); pretty(y);
fplot(y,[0 10]);
title('Inverse Laplace transform');
xlabel('Time t'); ylabel('y(t)'); grid on;
