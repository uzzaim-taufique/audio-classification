function frames = frame_signal(x, frameLen, hop)
% cut a signal into overlapping frames, one frame per column

numFrames = floor((length(x) - frameLen) / hop) + 1;
frames = zeros(frameLen, numFrames);

for k = 1:numFrames
    startIdx = (k - 1) * hop + 1;
    endIdx = startIdx + frameLen - 1;
    frames(:, k) = x(startIdx:endIdx);
end
end