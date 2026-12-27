clc; clear; close all;
% Requires Symbolic Math Toolbox.
syms t w
X = 1/(1+1i*w);
x = ifourier(X,w,t);
disp('Inverse Fourier transform:'); pretty(x);
fplot(real(x),[-5 5]);
title('Inverse Fourier transform');
xlabel('Time t'); ylabel('x(t)'); grid on;
