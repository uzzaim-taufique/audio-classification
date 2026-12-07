% pitch over time for one clip of each class

clear; clc; close all;
project_settings
load(listFile);

figure;
for c = 1:3
    x = load_clip(filePaths{exampleRows(c)}, fs, N);
    x = preprocess_clip(x, fs);
    frames = frame_signal(x, 1024, 256);

    % pitch of every frame
    numFrames = size(frames, 2);
    pitch = zeros(1, numFrames);
    for k = 1:numFrames
        pitch(k) = pitch_acf(frames(:, k), fs);
    end

    % plot only frames that have a pitch
    t = (0:numFrames-1) * 256 / fs;
    subplot(3, 1, c);
    plot(t(pitch > 0), pitch(pitch > 0), '.');
    title([classNames{c} ' - pitch']);
    xlabel('Time (s)'); ylabel('Pitch (Hz)');
    xlim([0 4]); ylim([0 450]); grid on;

    % the 3 pitch numbers
    voiced = pitch(pitch > 0);
    disp(classNames{c})
    disp(['  frames with pitch: ' num2str(length(voiced) / numFrames * 100) ' %'])
    if length(voiced) > 0
        disp(['  mean pitch: ' num2str(mean(voiced)) ' Hz'])
        disp(['  pitch variation: ' num2str(std(voiced)) ' Hz'])
    end
end

saveas(gcf, fullfile(resultsFolder, 'pitch_clips.png'));