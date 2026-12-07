function f = clip_features(x, fs)
% 35 numbers that describe one clip

% time features
frames = frame_signal(x, 512, 256);
[zcr, rmsVal, energy] = time_features(frames);
quiet = sum(rmsVal < 0.5 * mean(rmsVal)) / length(rmsVal);

% energy in speech band
[b, a] = butter(4, [300 3400] / (fs/2), 'bandpass');
xBand = filtfilt(b, a, x);
if sum(x .^ 2) > 0
    band = sum(xBand .^ 2) / sum(x .^ 2);
else
    band = 0;
end

% mfcc
coeffs = mfcc_features(frames, fs, 26, 13);
mfccMean = mean(coeffs, 2)';
mfccStd = std(coeffs, 0, 2)';

% pitch
pframes = frame_signal(x, 1024, 256);
numP = size(pframes, 2);
pitch = zeros(1, numP);
for k = 1:numP
    % skip very quiet pieces
    if sqrt(mean(pframes(:, k) .^ 2)) > 0.01
        pitch(k) = pitch_acf(pframes(:, k), fs);
    end
end

voiced = pitch(pitch > 0);
voicedRatio = length(voiced) / numP;
if length(voiced) > 1
    pitchMean = mean(voiced);
    pitchStd = std(voiced);
else
    pitchMean = 0;
    pitchStd = 0;
end

f = [mean(zcr) std(zcr) mean(rmsVal) std(rmsVal) quiet band mfccMean mfccStd voicedRatio pitchMean pitchStd];
end