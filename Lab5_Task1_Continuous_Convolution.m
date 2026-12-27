clc; clear; close all;
dt = 0.01;
t = 0:dt:3;

x = double(t >= 0 & t <= 2);
h = zeros(size(t));
idx = (t >= 0 & t <= 1);
h(idx) = 1 - t(idx);

y = conv(x,h)*dt;
ty = (t(1)+t(1)):dt:(t(end)+t(end));

subplot(3,1,1); plot(t,x); grid on; title('Input x(t)');
subplot(3,1,2); plot(t,h); grid on; title('Impulse response h(t)');
subplot(3,1,3); plot(ty,y); grid on; title('Output y(t)');
xlabel('Time');
