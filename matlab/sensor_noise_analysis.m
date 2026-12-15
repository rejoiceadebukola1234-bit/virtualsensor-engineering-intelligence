
% VIRTUAL SENSOR
% SENSOR NOISE ANALYSIS MODULE

clc;
clear;
close all;

fprintf('VIRTUAL SENSOR NOISE ANALYSIS\n');

% Import sensor dataset
[file, path] = uigetfile('*.csv', ...
    'Select Sensor CSV Data');

if isequal(file, 0)
    disp('No file selected.');
    return;
end

data = readtable(fullfile(path, file));

% Extract temperature readings
temperature = data.temperature;

% Calculate moving average
windowSize = min(5, length(temperature));

smoothedTemperature = movmean(temperature, windowSize);

% Estimate fluctuations around moving average
noise = temperature - smoothedTemperature;

% Calculate statistics
averageNoise = mean(noise);
noiseRMS = sqrt(mean(noise.^2));

fprintf('\nNOISE ANALYSIS RESULTS\n');

fprintf('Average fluctuation: %.4f C\n', averageNoise);
fprintf('RMS fluctuation: %.4f C\n', noiseRMS);

% Visualize original and smoothed readings
figure;

plot(temperature, 'b', 'LineWidth', 1.5);
hold on;

plot(smoothedTemperature, 'r', 'LineWidth', 2);

title('Sensor Noise Analysis');
xlabel('Sample Number');
ylabel('Temperature (C)');

legend('Original Readings', 'Smoothed Readings');
grid on;

% Plot estimated fluctuations
figure;

plot(noise, 'LineWidth', 1.5);

title('Temperature Signal Fluctuations');
xlabel('Sample Number');
ylabel('Fluctuation (C)');

grid on;

fprintf('\nNoise analysis completed.\n');
