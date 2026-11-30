% zcr and rms over time for one clip of each class

clear; clc; close all;
project_settings
load('file_list.mat');

rows = [2 95 23];
t = (0:N-1) / fs;

figure;
for c = 1:3
    x = load_clip(filePaths{rows(c)}, fs, N);
    x = preprocess_clip(x, fs);

    frames = frame_signal(x, frameLen, hop);
    [zcr, rmsVal, energy] = time_features(frames);

    % time of each frame centre
    numFrames = length(zcr);
    tf = ((0:numFrames-1) * hop + frameLen/2) / fs;

    subplot(3, 3, c);
    plot(t, x);
    title([classNames{c} ' - signal']); xlabel('Time (s)');

    subplot(3, 3, c + 3);
    plot(tf, rmsVal);
    title('RMS'); xlabel('Time (s)'); ylim([0 0.5]);

    subplot(3, 3, c + 6);
    plot(tf, zcr);
    title('ZCR'); xlabel('Time (s)'); ylim([0 1]);

    % summary numbers
    lowEnergy = sum(rmsVal < 0.5 * mean(rmsVal)) / numFrames;
    disp(classNames{c})
    disp(['  mean ZCR: ' num2str(mean(zcr))])
    disp(['  mean RMS: ' num2str(mean(rmsVal))])
    disp(['  RMS variation (std): ' num2str(std(rmsVal))])
    disp(['  low energy frames: ' num2str(lowEnergy * 100) ' %'])
end

saveas(gcf, fullfile(resultsFolder, 'time_features.png'));
load(listFile);