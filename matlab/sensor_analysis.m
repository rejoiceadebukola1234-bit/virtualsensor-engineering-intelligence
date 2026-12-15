
% VIRTUAL SENSOR
% MATLAB Engineering Analysis Engine

clc;
clear;
close all;

fprintf('====================================\n');
fprintf(' VIRTUAL SENSOR ANALYSIS ENGINE\n');
fprintf('====================================\n');

% Select exported CSV file
[file, path] = uigetfile('*.csv', ...
    'Select Virtual Sensor Data');

if isequal(file, 0)
    disp('No CSV file selected.');
    return;
end

% Import data
data = readtable(fullfile(path, file));

% Extract sensor measurements
temperature = data.temperature;
pressure = data.pressure;
motion = data.motion;
humidity = data.humidity;
voltage = data.voltage;
vibration = data.vibration;

% Temperature analysis
fprintf('\nTEMPERATURE ANALYSIS\n');
fprintf('Average: %.2f C\n', mean(temperature));
fprintf('Maximum: %.2f C\n', max(temperature));
fprintf('Minimum: %.2f C\n', min(temperature));
fprintf('Standard deviation: %.2f\n', std(temperature));

% Pressure analysis
fprintf('\nPRESSURE ANALYSIS\n');
fprintf('Average: %.2f kPa\n', mean(pressure));

% Humidity analysis
fprintf('\nHUMIDITY ANALYSIS\n');
fprintf('Average: %.2f %%\n', mean(humidity));

% Voltage analysis
fprintf('\nVOLTAGE ANALYSIS\n');
fprintf('Average: %.2f V\n', mean(voltage));

% Motion analysis
fprintf('\nMOTION ANALYSIS\n');
fprintf('Average: %.2f\n', mean(motion));

% Vibration analysis
fprintf('\nVIBRATION ANALYSIS\n');
fprintf('Average: %.2f\n', mean(vibration));

% Generate engineering graphs
figure('Name', 'Virtual Sensor Analysis');

subplot(3,2,1);
plot(temperature, 'LineWidth', 1.5);
title('Temperature');
ylabel('Degrees C');
grid on;

subplot(3,2,2);
plot(pressure, 'LineWidth', 1.5);
title('Pressure');
ylabel('kPa');
grid on;

subplot(3,2,3);
plot(humidity, 'LineWidth', 1.5);
title('Humidity');
ylabel('Percentage');
grid on;

subplot(3,2,4);
plot(voltage, 'LineWidth', 1.5);
title('Voltage');
ylabel('Volts');
grid on;

subplot(3,2,5);
plot(motion, 'LineWidth', 1.5);
title('Motion');
grid on;

subplot(3,2,6);
plot(vibration, 'LineWidth', 1.5);
title('Vibration');
grid on;

sgtitle('VIRTUAL SENSOR ENGINEERING REPORT');

fprintf('\nAnalysis completed successfully!\n');
fprintf('Total samples: %d\n', height(data));
