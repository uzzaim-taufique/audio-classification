function coeffs = mfcc_features(frames, fs, numBands, numMfcc)
% mfcc of each frame, one column per frame

frameLen = size(frames, 1);
numFrames = size(frames, 2);

% band edges, evenly spaced in mel
highMel = 2595 * log10(1 + (fs/2) / 700);
melEdges = linspace(0, highMel, numBands + 1);
hzEdges = 700 * (10 .^ (melEdges / 2595) - 1);
binEdges = floor(hzEdges * frameLen / fs) + 1;

coeffs = zeros(numMfcc, numFrames);

for k = 1:numFrames
    % power spectrum
    f = frames(:, k) .* hamming(frameLen);
    spec = abs(fft(f)) .^ 2;
    spec = spec(1:frameLen/2 + 1);

    % energy in each mel band
    bandEnergy = zeros(numBands, 1);
    for b = 1:numBands
        bandEnergy(b) = sum(spec(binEdges(b):binEdges(b+1)));
    end

    % log, then dct
    c = dct(log(bandEnergy + 1e-10));
    coeffs(:, k) = c(1:numMfcc);
end
end