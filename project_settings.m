% settings used by all files

% folders
dataFolder = 'D:\AudioClassification\data\UrbanSound8K';
csvFile = 'D:\AudioClassification\data\UrbanSound8K\UrbanSound8K.csv';
resultsFolder = 'D:\AudioClassification\results';

if ~exist(resultsFolder, 'dir')
    mkdir(resultsFolder);
end

% audio
fs = 16000;
clipSeconds = 4;
N = fs * clipSeconds;

% classes
% 1 = speech, 2 = music, 3 = noise
classNames = {'speech', 'music', 'noise'};