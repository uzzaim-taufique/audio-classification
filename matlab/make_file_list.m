% make a list of all clips with labels and folds

clear; clc;
project_settings

filePaths = {};
labels = [];
folds = [];

% music and noise from UrbanSound8K
T = readtable(csvFile, 'VariableNamingRule', 'preserve');

for i = 1:height(T)
    classID = T.classID(i);

    % skip children playing
    if classID == 2
        continue
    end

    fileName = T.slice_file_name{i};
    foldNum = T.fold(i);

    filePaths{end+1, 1} = fullfile(dataFolder, ['fold' num2str(foldNum)], fileName);
    folds(end+1, 1) = foldNum;

    % 9 = music, rest = noise
    if classID == 9
        labels(end+1, 1) = 2;
    else
        labels(end+1, 1) = 3;
    end
end

% speech from LibriSpeech, 25 files per speaker
speakers = dir(libriFolder);
speakers = speakers(~ismember({speakers.name}, {'.', '..'}));

for k = 1:length(speakers)
    files = dir(fullfile(libriFolder, speakers(k).name, '**', '*.flac'));
    numFiles = min(25, length(files));

    % each speaker in one fold
    foldNum = mod(k - 1, 10) + 1;

    for j = 1:numFiles
        filePaths{end+1, 1} = fullfile(files(j).folder, files(j).name);
        labels(end+1, 1) = 1;
        folds(end+1, 1) = foldNum;
    end
end

disp(['Total clips: ' num2str(length(labels))])

% check files exist
missing = 0;
for i = 1:length(filePaths)
    if ~exist(filePaths{i}, 'file')
        missing = missing + 1;
    end
end
disp(['Missing files: ' num2str(missing)])

% clips per class
for c = 1:3
    disp([classNames{c} ': ' num2str(sum(labels == c))])
end

% example clip of each class for plots
exampleRows = [find(labels == 1, 1), ...
               find(contains(filePaths, '101848-9-0-0.wav')), ...
               find(contains(filePaths, '100852-0-0-0.wav'))];

save(listFile, 'filePaths', 'labels', 'folds', 'exampleRows');
disp('Saved file_list.mat')