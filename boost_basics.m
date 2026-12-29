clear; clc; close all

% Solar panel ki assumed values
Voc = 22;       % Maximum open-circuit voltage
Isc = 6;        % Short-circuit current
R = 20;         % Load resistance
D = 0.5;        % Boost converter duty cycle

% Panel ki voltage-current-power values
V = 0:0.1:Voc;
I = Isc*(1-(V/Voc).^12);
P = V.*I;

% Panel ki maximum available power
[Pmax, index] = max(P);
Vmp = V(index);

% Ideal boost converter ka output voltage
Vout = Vmp/(1-D);

fprintf('Maximum panel power = %.2f W\n', Pmax)
fprintf('Voltage at maximum power = %.2f V\n', Vmp)
fprintf('Ideal boost output voltage = %.2f V\n', Vout)