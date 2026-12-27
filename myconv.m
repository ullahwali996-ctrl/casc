function y = myconv(x,nx,h,nh)
% MYCONV Convolve two sequences and plot both inputs and output.
% Inputs: x, nx (index range of x), h, nh (index range of h).
% Output: y = conv(x,h).

y = conv(x,h);
ny = (nx(1)+nh(1)):(nx(end)+nh(end));

subplot(3,1,1);
stem(nx,x,'filled'); grid on; title('Input x[n]');

subplot(3,1,2);
stem(nh,h,'filled'); grid on; title('Impulse response h[n]');

subplot(3,1,3);
stem(ny,y,'filled'); grid on; title('Convolution y[n]');
xlabel('n');
end
