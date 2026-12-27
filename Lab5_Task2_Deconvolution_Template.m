clc; clear; close all;
% Enter the sampled input x and output y from the figure in your manual.
% Replace the example vectors below with the actual samples.
dt = 0.01;
x = [1 1 1 1 1];          % EXAMPLE ONLY
y = [0.1 0.2 0.3 0.4 0.5 0.4 0.3 0.2 0.1]; % EXAMPLE ONLY

% For sampled continuous-time convolution y = conv(x,h)*dt:
h = deconv(y, x*dt);

disp('Estimated impulse response samples:');
disp(h);
th = (0:length(h)-1)*dt;
stem(th,h,'filled'); grid on;
title('Estimated impulse response h(t)');
xlabel('Time'); ylabel('Amplitude');
