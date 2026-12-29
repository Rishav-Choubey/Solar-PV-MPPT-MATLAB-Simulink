clear; clc; close all

V = 0:0.1:22;
G = [1000 800 600 400];  % sunlight in W/m^2

figure
hold on

for k = 1:length(G)
    I = 6*(G(k)/1000).*(1-(V/22).^12);
    P = V.*I;
    plot(V, P, 'LineWidth', 2)
end

grid on
xlabel('Solar panel voltage (V)')
ylabel('Power (W)')
title('Solar power at different sunlight levels')
legend('1000 W/m^2', '800 W/m^2', '600 W/m^2', '400 W/m^2')