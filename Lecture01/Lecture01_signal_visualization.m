clc;
clear;
close all;

t = 0:0.001:1;

A = 1;
f = 5;

x = A * sin(2*pi*f*t);

plot(t,x);
title('Sine Wave - 5 Hz');
xlabel('Time (seconds)');
ylabel('Amplitude');
grid on;

% Task 2: Compare Different Frequencies

f1 = 2;
f2 = 5;
f3 = 10;

x1 = A * sin(2*pi*f1*t);
x2 = A * sin(2*pi*f2*t);
x3 = A * sin(2*pi*f3*t);

figure;

subplot(3,1,1);
plot(t,x1);
title('2 Hz Sine Wave');
xlabel('Time (seconds)');
ylabel('Amplitude');
grid on;

subplot(3,1,2);
plot(t,x2);
title('5 Hz Sine Wave');
xlabel('Time (seconds)');
ylabel('Amplitude');
grid on;

subplot(3,1,3);
plot(t,x3);
title('10 Hz Sine Wave');
xlabel('Time (seconds)');
ylabel('Amplitude');
grid on;

% Task 3: Compare Different Amplitudes

A1 = 0.5;
A2 = 1;
A3 = 2;

f = 5;

x1 = A1 * sin(2*pi*f*t);
x2 = A2 * sin(2*pi*f*t);
x3 = A3 * sin(2*pi*f*t);

figure;

subplot(3,1,1);
plot(t,x1);
title('Amplitude = 0.5');
xlabel('Time (seconds)');
ylabel('Amplitude');
grid on;

subplot(3,1,2);
plot(t,x2);
title('Amplitude = 1');
xlabel('Time (seconds)');
ylabel('Amplitude');
grid on;

subplot(3,1,3);
plot(t,x3);
title('Amplitude = 2');
xlabel('Time (seconds)');
ylabel('Amplitude');
grid on;

% Task 4: Add Noise

% Generate clean sine wave
A = 1;
f = 5;

clean_signal = A * sin(2*pi*f*t);

% Generate random noise
noise = 0.2 * randn(size(clean_signal));

% Add noise to the clean signal
noisy_signal = clean_signal + noise;

% Plot clean and noisy signals
figure;

subplot(2,1,1);
plot(t,clean_signal);
title('Clean Sine Wave');
xlabel('Time (seconds)');
ylabel('Amplitude');
grid on;

subplot(2,1,2);
plot(t,noisy_signal);
title('Noisy Sine Wave');
xlabel('Time (seconds)');
ylabel('Amplitude');
grid on;

% Save the figure
saveas(gcf,'clean_vs_noisy_signal.png');