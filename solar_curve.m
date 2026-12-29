V = 0:0.1:22;
I = 6*(1-(V/22).^12);
P = V.*I;

plot(V,P)
grid on
xlabel('Solar panel voltage (V)')
ylabel('Power (W)')
title('Solar panel power versus voltage')
[Pmax, index] = max(P);
Vmp = V(index);
Imp = I(index);
fprintf('Maximum power = %.2f W at %.2f V and %.2f A\n', Pmax, Vmp, Imp);
hold on
plot(Vmp, Pmax, 'ro', 'MarkerFaceColor', 'r')