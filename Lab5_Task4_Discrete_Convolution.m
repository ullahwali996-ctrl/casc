clc; clear; close all;
nh = -4:5;       % -5 < n <= 5
h = nh;
nx = 0:4;
x = ones(size(nx));

y = conv(x,h);
ny = (nx(1)+nh(1)):(nx(end)+nh(end));

subplot(3,1,1); stem(nh,h,'filled'); grid on; title('h[n]');
subplot(3,1,2); stem(nx,x,'filled'); grid on; title('x[n]');
subplot(3,1,3); stem(ny,y,'filled'); grid on; title('y[n]');
xlabel('n');
disp('Output samples:'); disp(y);
