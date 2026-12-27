clc; clear; close all;
% Requires Symbolic Math Toolbox.
syms s t
H = 1/(s+1);
X = (s+1)/((s+1)^2+(2*pi)^2);
Y = H*X;
y = ilaplace(Y,s,t);
disp('Convolution result:'); pretty(y);
fplot(y,[0 10]);
title('Convolution output');
xlabel('Time t'); ylabel('y(t)'); grid on;
