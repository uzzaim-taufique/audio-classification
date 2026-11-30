% one clip of each class in time and frequency

clear; clc; close all;
project_settings
load('file_list.mat');

rows = [2 95 23];
t = (0:N-1) / fs;

figure;
for c = 1:3
    x = load_clip(filePaths{rows(c)}, fs, N);
    [f, mag] = spectrum_db(x, fs);

    subplot(3, 2, 2*c - 1);
    plot(t, x);
    title([classNames{c} ' - time']); xlabel('Time (s)'); grid on;

    subplot(3, 2, 2*c);
    plot(f, mag);
    title([classNames{c} ' - frequency']); xlabel('Frequency (Hz)'); ylabel('dB'); grid on;
end

saveas(gcf, fullfile(resultsFolder, 'examples.png'));
load(listFile);