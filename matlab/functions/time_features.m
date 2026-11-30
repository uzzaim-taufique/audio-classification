function [zcr, rmsVal, energy] = time_features(frames)
% zero crossing rate, rms and energy of each frame

numFrames = size(frames, 2);
zcr = zeros(1, numFrames);
rmsVal = zeros(1, numFrames);
energy = zeros(1, numFrames);

for k = 1:numFrames
    f = frames(:, k);

    % zero crossing rate
    positive = f >= 0;
    changes = positive(2:end) ~= positive(1:end-1);
    zcr(k) = sum(changes) / (length(f) - 1);

    % energy and rms
    energy(k) = sum(f .^ 2);
    rmsVal(k) = sqrt(mean(f .^ 2));
end
end