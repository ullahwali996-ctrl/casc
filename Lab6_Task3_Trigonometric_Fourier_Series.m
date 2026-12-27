clc; clear; close all;
t = linspace(0,2,1000);
w0 = pi;
x = double(t < 1);
Nvalues = [2 5 10 30];

for m = 1:length(Nvalues)
    K = Nvalues(m);
    x_approx = 0.5*ones(size(t));
    for k = 1:K
        ak = 0;
        bk = (1-(-1)^k)/(k*pi);
        x_approx = x_approx + ak*cos(k*w0*t) + bk*sin(k*w0*t);
    end
    subplot(2,2,m);
    plot(t,x,'k','LineWidth',1.5); hold on;
    plot(t,x_approx,'r');
    title(['Number of harmonics = ',num2str(K)]);
    xlabel('Time'); ylabel('Amplitude');
    legend('Original','Approximation'); grid on;
end
