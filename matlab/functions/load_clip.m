function x = load_clip(filePath, fs, N)
% load a clip as mono, fs Hz, N samples

[x, fsOriginal] = audioread(filePath);

% stereo to mono
if size(x, 2) == 2
    mono = zeros(length(x), 1);
    for n = 1:length(x)
        left = x(n, 1);
        right = x(n, 2);
        mono(n) = (left + right) / 2;
    end
    x = mono;
end

% resample
if fsOriginal ~= fs
    x = resample(x, fs, fsOriginal);
end

% pad or trim
if length(x) > N
    x = x(1:N);
else
    x = [x; zeros(N - length(x), 1)];
end
end