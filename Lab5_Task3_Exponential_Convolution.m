clc; clear; close all;
dt = 0.01;
tx = -1:dt:3;
x = zeros(size(tx));
x(tx > -1 & tx < 0.5) = 0.6;
x(tx > 0.5 & tx < 3) = 0.3;

th = 0:dt:6;
h = exp(-th);
y = conv(x,h)*dt;
ty = (tx(1)+th(1)):dt:(tx(end)+th(end));

subplot(3,1,1); plot(tx,x); grid on; title('Input x(t)');
subplot(3,1,2); plot(th,h); grid on; title('Impulse response h(t)');
subplot(3,1,3); plot(ty,y); grid on; title('Output y(t)');
xlabel('Time');
