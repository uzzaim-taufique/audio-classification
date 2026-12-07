% compute the features of every clip and save them for python

clear; clc;
project_settings
load(listFile);

X = [];
info = [];
tic

for i = 1:length(labels)
    x = load_clip(filePaths{i}, fs, N);
    x = preprocess_clip(x, fs);

    % original clip
    X(end+1, :) = clip_features(x, fs);
    info(end+1, :) = [labels(i) folds(i) 0];

    % speech and music get two pitch shifted copies
    if labels(i) == 1 || labels(i) == 2
        for s = [-2 2]
            y = pitch_shift(x, s);
            X(end+1, :) = clip_features(y, fs);
            info(end+1, :) = [labels(i) folds(i) 1];
        end
    end

    if mod(i, 200) == 0
        disp(['done ' num2str(i) ' of ' num2str(length(labels))])
    end
end

toc

% save: 35 features, then label, fold, augmented
data = [X info];
writematrix(data, fullfile(projectFolder, 'features.csv'));
save(fullfile(projectFolder, 'features.mat'), 'X', 'info');
disp(['Saved ' num2str(size(data, 1)) ' rows'])