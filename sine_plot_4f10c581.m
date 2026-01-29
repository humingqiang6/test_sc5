clear; clc; % Generate and plot a sine wave
t = linspace(0, 2*pi, 1000);
y = sin(t);
plot(t, y);
xlabel('Time');
ylabel('Amplitude');
title('Sine Wave');
grid on;
