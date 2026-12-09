function y = channel_noise(x, snr, m)
% fading (m = 0 means no fading), then white noise at the given snr

y = x;

% fading: a new random gain every 20 ms
if m > 0
    block = 320;
    for start = 1:block:length(x)
        stop = min(start + block - 1, length(x));
        h = sqrt(sum(randn(2*m, 1) .^ 2) / (2*m));
        y(start:stop) = h * x(start:stop);
    end
end

% white noise
noisePower = mean(x .^ 2) / 10^(snr / 10);
y = y + sqrt(noisePower) * randn(length(x), 1);
end