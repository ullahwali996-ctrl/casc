clc; clear; close all;
k = -40:40;
ak = zeros(size(k));

for m = 1:length(k)
    if k(m) == 0
        ak(m) = 1/2;
    else
        ak(m) = (1-exp(-1i*k(m)*pi))/(1i*2*pi*k(m));
    end
end

subplot(2,2,1);
stem(k,abs(ak),'filled'); grid on;
title('Magnitude spectrum: -40 to 40');

subplot(2,2,2);
stem(k,angle(ak),'filled'); grid on;
title('Phase spectrum: -40 to 40');

subplot(2,2,3);
stem(k,abs(ak),'filled'); xlim([-5 5]); grid on;
title('Magnitude spectrum: -5 to 5');

subplot(2,2,4);
stem(k,angle(ak),'filled'); xlim([-5 5]); grid on;
title('Phase spectrum: -5 to 5');
xlabel('Harmonic index k');
