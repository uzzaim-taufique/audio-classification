% settings used by all files

% folders
projectFolder = 'D:\AudioClassification';
dataFolder = fullfile(projectFolder, 'data', 'UrbanSound8K');
csvFile = fullfile(dataFolder, 'UrbanSound8K.csv');
libriFolder = fullfile(projectFolder, 'data', 'LibriSpeech', 'dev-clean');
resultsFolder = fullfile(projectFolder, 'results');
listFile = fullfile(projectFolder, 'file_list.mat');

addpath(fullfile(projectFolder, 'matlab', 'functions'));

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

% frames
frameLen = 512;
hop = 256;
% mfcc
numBands = 26;
numMfcc = 13;