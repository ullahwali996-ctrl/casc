clc; clear; close all;
T0 = 2;
w0 = 2*pi/T0;
t = linspace(0,2,1000);
x = double(t < 1);
Nvalues = [2 5 10 30]; % 5, 11, 21, 61 coefficients

for m = 1:length(Nvalues)
    K = Nvalues(m);
    x_approx = zeros(size(t));
    for k = -K:K
        if k == 0
            ak = 1/2;
        else
            ak = (1-exp(-1i*k*pi))/(1i*2*pi*k);
        end
        x_approx = x_approx + ak*exp(1i*k*w0*t);
    end
    subplot(2,2,m);
    plot(t,x,'k','LineWidth',1.5); hold on;
    plot(t,real(x_approx),'r');
    title(['Total coefficients = ',num2str(2*K+1)]);
    xlabel('Time'); ylabel('Amplitude');
    legend('Original','Approximation'); grid on;
end
