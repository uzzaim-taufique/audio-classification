function f0 = pitch_acf(frame, fs)
% pitch of one frame, 0 if no pitch

frame = frame - mean(frame);
total = sum(frame .^ 2);

bestMatch = 0;
bestLag = 0;

% try every slide from 40 to 267 samples (400 Hz to 60 Hz)
for lag = 40:267
    match = sum(frame(1:end-lag) .* frame(1+lag:end)) / total;

    if match > bestMatch
        bestMatch = match;
        bestLag = lag;
    end
end

% only accept a strong match
if bestMatch > 0.3
    f0 = fs / bestLag;
else
    f0 = 0;
end
end