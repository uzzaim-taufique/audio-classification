function f0 = pitch_cepstrum(frame, fs)
% pitch of one frame using the cepstrum, 0 if no pitch

frame = frame .* hamming(length(frame));
spec = log(abs(fft(frame)) + 1e-10);
ceps = real(ifft(spec));

bestValue = 0;
bestLag = 0;

for lag = 40:267
    if ceps(lag + 1) > bestValue
        bestValue = ceps(lag + 1);
        bestLag = lag;
    end
end

if bestValue > 0.08
    f0 = fs / bestLag;
else
    f0 = 0;
end
end