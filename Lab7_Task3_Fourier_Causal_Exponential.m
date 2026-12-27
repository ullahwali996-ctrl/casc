clc; clear; close all;
% Requires Symbolic Math Toolbox.
syms t w
x = exp(-t)*heaviside(t);
X = fourier(x,t,w);
disp('Fourier transform:'); pretty(X);
fplot(abs(X),[-20 20]);
title('Magnitude spectrum of exp(-t)u(t)');
xlabel('Angular frequency w'); ylabel('|X(w)|'); grid on;
