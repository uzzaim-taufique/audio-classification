% one noisy copy of every training clip (folds 1 to 9)

clear; clc;
project_settings
load(listFile);

trainRows = find(folds ~= 10);
mList = [0 0.5 1 2];
snrList = [0 5 10 15 20];
outFile = fullfile(projectFolder, 'noisy_train_features.csv');

% continue from where a previous run stopped
if exist(outFile, 'file')
    results = readmatrix(outFile);
    startClip = size(results, 1) + 1;
else
    results = [];
    startClip = 1;
end
disp(['starting at clip ' num2str(startClip) ' of ' num2str(length(trainRows))])

for i = startClip:length(trainRows)
    x = load_clip(filePaths{trainRows(i)}, fs, N);
    x = preprocess_clip(x, fs);

    % random fading type and noise level
    m = mList(randi(4));
    snr = snrList(randi(5));
    y = channel_noise(x, snr, m);
    y = preprocess_clip(y, fs);

    results(end+1, :) = [clip_features(y, fs) labels(trainRows(i)) folds(trainRows(i))];

    % save every 100 clips
    if mod(i, 100) == 0
        writematrix(results, outFile);
        disp(['saved up to clip ' num2str(i) ' of ' num2str(length(trainRows))])
    end
end

writematrix(results, outFile);
disp(['Finished: ' num2str(size(results, 1)) ' rows'])