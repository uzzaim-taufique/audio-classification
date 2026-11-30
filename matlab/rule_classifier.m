% simple rule based classifier using time features

clear; clc; close all;
project_settings
load(listFile);

% test on all clips
testRows = (1:length(labels))';
numTest = length(testRows);
actual = labels(testRows);
predicted = zeros(numTest, 1);

for i = 1:numTest
    x = load_clip(filePaths{testRows(i)}, fs, N);
    x = preprocess_clip(x, fs);
    frames = frame_signal(x, frameLen, hop);
    [zcr, rmsVal, energy] = time_features(frames);

    quiet = sum(rmsVal < 0.5 * mean(rmsVal)) / length(rmsVal);
    meanZcr = mean(zcr);

    % rules
    if quiet > 0.15
        predicted(i) = 1;
    elseif meanZcr < 0.15
        predicted(i) = 2;
    else
        predicted(i) = 3;
    end

    % progress
    if mod(i, 500) == 0
        disp(['done ' num2str(i) ' of ' num2str(numTest)])
    end
end

% overall accuracy
correct = sum(predicted == actual);
disp(['Accuracy: ' num2str(correct / numTest * 100) ' %'])

% accuracy per class
for c = 1:3
    isClass = actual == c;
    acc = sum(predicted(isClass) == c) / sum(isClass);
    disp([classNames{c} ': ' num2str(acc * 100) ' % correct'])
end

% confusion matrix
C = zeros(3, 3);
for i = 1:numTest
    C(actual(i), predicted(i)) = C(actual(i), predicted(i)) + 1;
end
disp('rows = actual, columns = predicted')
disp(C)

figure;
h = heatmap(classNames, classNames, C);
h.XLabel = 'Predicted';
h.YLabel = 'Actual';
h.Title = 'Rule based classifier (all clips)';

saveas(gcf, fullfile(resultsFolder, 'rule_classifier.png'));