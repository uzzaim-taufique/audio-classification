% apply the filters to real clips

clear; clc; close all;
project_settings
load('file_list.mat');

% speech clip before and after cleaning
x = load_clip(filePaths{2}, fs, N);
y = preprocess_clip(x, fs);
t = (0:N-1) / fs;

figure;
subplot(3,1,1);
plot(t, x);
title('Original'); xlabel('Time (s)');

subplot(3,1,2);
plot(t, y);
title('Cleaned'); xlabel('Time (s)');

[f, X] = spectrum_db(x, fs);
[f, Y] = spectrum_db(y, fs);
subplot(3,1,3);
plot(f, X); hold on;
plot(f, Y);
legend('original', 'cleaned');
xlabel('Frequency (Hz)'); ylabel('dB'); grid on;

saveas(gcf, fullfile(resultsFolder, 'before_after.png'));

% filter vs filtfilt on music clip
x = load_clip(filePaths{95}, fs, N);
[b, a] = butter(4, 1000 / (fs/2), 'low');
y1 = filter(b, a, x);
y2 = filtfilt(b, a, x);

n = 8001:8400;
figure;
plot(t(n), x(n)); hold on;
plot(t(n), y1(n));
plot(t(n), y2(n));
legend('original', 'filter', 'filtfilt');
xlabel('Time (s)'); grid on;

saveas(gcf, fullfile(resultsFolder, 'filter_vs_filtfilt.png'));

% energy in speech band
[b, a] = butter(4, [300 3400] / (fs/2), 'bandpass');
rows = [2 95 23];

for c = 1:3
    x = load_clip(filePaths{rows(c)}, fs, N);
    y = preprocess_clip(x, fs);
    yBand = filtfilt(b, a, y);
    ratio = sum(yBand.^2) / sum(y.^2);
    disp([classNames{c} ': ' num2str(ratio * 100) ' %'])
end
load(listFile);