% read the csv and make a list of all clips

clear; clc;
project_settings

T = readtable(csvFile, 'VariableNamingRule', 'preserve');
numClips = height(T);
disp(['Clips in CSV: ' num2str(numClips)])

filePaths = cell(numClips, 1);
labels = zeros(numClips, 1);
folds = zeros(numClips, 1);

for i = 1:numClips
    fileName = T.slice_file_name{i};
    foldNum = T.fold(i);
    classID = T.classID(i);

    filePaths{i} = fullfile(dataFolder, ['fold' num2str(foldNum)], fileName);

    % classID 2 = speech, 9 = music, rest = noise
    if classID == 2
        labels(i) = 1;
    elseif classID == 9
        labels(i) = 2;
    else
        labels(i) = 3;
    end

    folds(i) = foldNum;
end

% check files exist
missing = 0;
for i = 1:numClips
    if ~exist(filePaths{i}, 'file')
        missing = missing + 1;
    end
end
disp(['Missing files: ' num2str(missing)])

% clips per class
for c = 1:3
    disp([classNames{c} ': ' num2str(sum(labels == c))])
end

save('file_list.mat', 'filePaths', 'labels', 'folds');
disp('Saved file_list.mat')
save(listFile, 'filePaths', 'labels', 'folds');