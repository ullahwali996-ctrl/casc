clc; clear; close all;
nx = -2:2;
x = nx.^2;
nh = -1:3;
h = 1./(nh+2);

y = conv(x,h);
h_recovered = deconv(y,x);

disp('Original h[n]:'); disp(h);
disp('Recovered h[n]:'); disp(h_recovered);

stem(nh,h_recovered,'filled');
title('Recovered impulse response');
xlabel('n'); ylabel('h[n]'); grid on;
