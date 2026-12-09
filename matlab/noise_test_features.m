% features of fold 10 clips under different noise conditions

clear; clc;
project_settings
load(listFile);

testRows = find(folds == 10);
mList = [0 0.5 1 2];
snrList = [20 10 0];
outFile = fullfile(projectFolder, 'noise_features.csv');

% continue from where a previous run stopped
if exist(outFile, 'file')
    results = readmatrix(outFile);
    startClip = size(results, 1) / 12 + 1;
else
    results = [];
    startClip = 1;
end
disp(['starting at clip ' num2str(startClip) ' of ' num2str(length(testRows))])

for i = startClip:length(testRows)
    x = load_clip(filePaths{testRows(i)}, fs, N);
    x = preprocess_clip(x, fs);

    for m = mList
        for snr = snrList
            y = channel_noise(x, snr, m);
            y = preprocess_clip(y, fs);
            results(end+1, :) = [clip_features(y, fs) labels(testRows(i)) m snr];
        end
    end

    % save every 25 clips
    if mod(i, 25) == 0
        writematrix(results, outFile);
        disp(['saved up to clip ' num2str(i) ' of ' num2str(length(testRows))])
    end
end

writematrix(results, outFile);
disp(['Finished: ' num2str(size(results, 1)) ' rows'])