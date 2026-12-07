% test pitch detection on tones with known pitch

clear; clc; close all;
project_settings

t = (0:frameLen-1)' / fs;

% tones with known pitch
for p = [100 150 220 300]
    x = sin(2*pi*p*t) + 0.5*sin(2*pi*2*p*t);
    f0 = pitch_acf(x, fs);
    disp(['true ' num2str(p) ' Hz, detected ' num2str(f0) ' Hz'])
end

% noise has no pitch
x = randn(frameLen, 1);
f0 = pitch_acf(x, fs);
disp(['noise: detected ' num2str(f0) ' Hz'])

% match at every slide, for a 220 Hz tone
x = sin(2*pi*220*t) + 0.5*sin(2*pi*440*t);
match = zeros(267, 1);
for lag = 1:267
    match(lag) = sum(x(1:end-lag) .* x(1+lag:end)) / sum(x .^ 2);
end

figure;
plot(match);
title('Autocorrelation of a 220 Hz tone');
xlabel('Slide (samples)'); ylabel('Match'); grid on;
saveas(gcf, fullfile(resultsFolder, 'pitch_acf.png'));