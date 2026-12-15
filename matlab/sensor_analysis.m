
% VIRTUAL SENSOR
% Engineering Sensor Data Analysis
% MATLAB Module 1

clc;
clear;
close all;

fprintf('VIRTUAL SENSOR ENGINEERING ANALYSIS\n');

% Import simulated sensor data
[file, path] = uigetfile('*.csv', ...
    'Select Virtual Sensor CSV Data');

if isequal(file, 0)
    disp('No file selected.');
    return;
end

data = readtable(fullfile(path, file));

% Extract sensor measurements
temperature = data.temperature;
pressure = data.pressure;
motion = data.motion;
humidity = data.humidity;
voltage = data.voltage;
vibration = data.vibration;

% Temperature statistics
averageTemp = mean(temperature);
maximumTemp = max(temperature);
minimumTemp = min(temperature);
stdTemp = std(temperature);

fprintf('\nTEMPERATURE ANALYSIS\n');

fprintf('Average: %.2f C\n', averageTemp);
fprintf('Maximum: %.2f C\n', maximumTemp);
fprintf('Minimum: %.2f C\n', minimumTemp);
fprintf('Standard Deviation: %.2f C\n', stdTemp);

% Pressure analysis
fprintf('\nPRESSURE ANALYSIS\n');
fprintf('Average Pressure: %.2f kPa\n', mean(pressure));

% Voltage analysis
fprintf('\nVOLTAGE ANALYSIS\n');
fprintf('Average Voltage: %.2f V\n', mean(voltage));

% Sensor visualization
figure;

subplot(3,2,1);
plot(temperature, 'LineWidth', 1.5);
title('Temperature');
xlabel('Sample');
ylabel('Temperature (C)');
grid on;

subplot(3,2,2);
plot(pressure, 'LineWidth', 1.5);
title('Pressure');
xlabel('Sample');
ylabel('Pressure (kPa)');
grid on;

subplot(3,2,3);
plot(motion, 'LineWidth', 1.5);
title('Motion');
xlabel('Sample');
ylabel('Acceleration (m/s^2)');
grid on;

subplot(3,2,4);
plot(humidity, 'LineWidth', 1.5);
title('Humidity');
xlabel('Sample');
ylabel('Humidity (%)');
grid on;

subplot(3,2,5);
plot(voltage, 'LineWidth', 1.5);
title('Voltage');
xlabel('Sample');
ylabel('Voltage (V)');
grid on;

subplot(3,2,6);
plot(vibration, 'LineWidth', 1.5);
title('Vibration');
xlabel('Sample');
ylabel('Vibration (mm/s)');
grid on;

sgtitle('VIRTUAL SENSOR ENGINEERING ANALYSIS');

fprintf('\nAnalysis completed successfully.\n');
