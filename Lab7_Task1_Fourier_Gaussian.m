clc; clear; close all;
% Requires Symbolic Math Toolbox.
syms t w
x = exp(-t^2);
X = fourier(x,t,w);
disp('Fourier transform:'); pretty(X);
fplot(X,[-10 10]);
title('Fourier transform of exp(-t^2)');
xlabel('Angular frequency w'); ylabel('X(w)'); grid on;
