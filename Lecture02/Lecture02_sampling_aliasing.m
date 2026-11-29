clc;
clear;
close all;

% Task 1: Create Original Signal

t = 0:0.001:1;

A = 1;
f = 10;

x = A * sin(2*pi*f*t);

figure;

plot(t,x);

title('Original 10 Hz Sine Wave');
xlabel('Time (seconds)');
ylabel('Amplitude');

grid on;

legend('10 Hz Signal');

% Task 2: Investigate Different Sampling Frequencies

% Sampling frequencies
sampling_frequencies = [15 20 25 50 100];

for i = 1:length(sampling_frequencies)

    fs = sampling_frequencies(i);

    Ts = 1/fs;

    % Generate sampled time vector
    t_sampled = 0:Ts:1;

    % Calculate sampled signal
    x_sampled = A * sin(2*pi*f*t_sampled);

    % Plot original and sampled signals
    figure;

    plot(t,x,'b-');
    hold on;

    stem(t_sampled,x_sampled,'r');

    title(['Sampling Frequency = ', num2str(fs), ' Hz']);
    xlabel('Time (seconds)');
    ylabel('Amplitude');

    legend('Original Signal','Sampled Points');
    grid on;

end