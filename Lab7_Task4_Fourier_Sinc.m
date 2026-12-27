clc; clear; close all;
% Requires Symbolic Math Toolbox.
syms t w
x = sin(pi*t)/(pi*t);
X = fourier(x,t,w);
disp('Fourier transform:'); pretty(X);
fplot(X,[-10 10]);
title('Fourier transform of sinc(t)');
xlabel('Angular frequency w'); ylabel('X(w)'); grid on;
