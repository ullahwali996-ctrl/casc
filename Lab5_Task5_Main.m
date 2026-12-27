clc; clear; close all;
nx = -2:2;
x = nx.^2;
nh = -1:3;
h = 1./(nh+2);

y = myconv(x,nx,h,nh);
disp('Convolution result:');
disp(y);
% Expected: [4 3 1.833333 1.583333 5.55 2.533333 1.583333 1.2 0.8]
