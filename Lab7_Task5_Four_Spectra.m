clc; clear; close all;
% x(t) = t*exp(-3t)*u(t)
w = -20:0.1:20;
X = 1./(3+1i*w).^2;

subplot(2,2,1);
plot(w,abs(X)); grid on; title('Magnitude |X(w)|'); xlabel('w');

subplot(2,2,2);
plot(w,angle(X)); grid on; title('Phase of X(w)'); xlabel('w');

subplot(2,2,3);
plot(w,real(X)); grid on; title('Real part of X(w)'); xlabel('w');

subplot(2,2,4);
plot(w,imag(X)); grid on; title('Imaginary part of X(w)'); xlabel('w');
