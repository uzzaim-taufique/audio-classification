function [f, mag] = spectrum_db(x, fs)
% spectrum in dB

N = length(x);
X = abs(fft(x .* hann(N)));
X = X(1:N/2+1);
f = (0:N/2) * fs / N;
mag = 20 * log10(X + 1e-12);
end