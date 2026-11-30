% mfcc of one clip of each class

clear; clc; close all;
project_settings
load(listFile);

meanMfcc = zeros(numMfcc, 3);

figure;
for c = 1:3
    x = load_clip(filePaths{exampleRows(c)}, fs, N);
    x = preprocess_clip(x, fs);
    frames = frame_signal(x, frameLen, hop);
    coeffs = mfcc_features(frames, fs, numBands, numMfcc);

    subplot(3, 1, c);
    imagesc(coeffs);
    axis xy;
    colorbar;
    title([classNames{c} ' - MFCC']);
    xlabel('Frame'); ylabel('Coefficient');

    meanMfcc(:, c) = mean(coeffs, 2);
end
saveas(gcf, fullfile(resultsFolder, 'mfcc.png'));

% average mfcc of each class, skipping the first one
figure;
plot(2:numMfcc, meanMfcc(2:end, :), '-o');
legend(classNames);
title('Average MFCC of each example clip');
xlabel('Coefficient'); ylabel('Value'); grid on;
saveas(gcf, fullfile(resultsFolder, 'mfcc_average.png'));