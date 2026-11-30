function y = preprocess_clip(x, fs)
% clean and normalise a clip

x = x - mean(x);

% high pass
[b, a] = butter(4, 100 / (fs/2), 'high');
y = filtfilt(b, a, x);

% low pass
[b, a] = butter(4, 7000 / (fs/2), 'low');
y = filtfilt(b, a, y);

% normalise
peak = max(abs(y));
if peak > 0
    y = y / peak;
end
end