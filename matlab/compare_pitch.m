% compare two pitch methods with noise

clear; clc; close all;
project_settings

t = (0:1023)' / fs;

% 220 Hz tone with harmonics
x = sin(2*pi*220*t) + sin(2*pi*440*t)/2 + sin(2*pi*660*t)/3 + sin(2*pi*880*t)/4 + sin(2*pi*1100*t)/5;

% without noise
disp(['acf: ' num2str(pitch_acf(x, fs)) ' Hz'])
disp(['cepstrum: ' num2str(pitch_cepstrum(x, fs)) ' Hz'])

% with noise, 100 tries at each level
noiseLevels = [0.1 0.3 0.5 1 2];
correctAcf = [0 0 0 0 0];
correctCeps = [0 0 0 0 0];

for n = 1:5
    for trial = 1:100
        y = x + noiseLevels(n) * randn(1024, 1);

        if abs(pitch_acf(y, fs) - 220) < 11
            correctAcf(n) = correctAcf(n) + 1;
        end
        if abs(pitch_cepstrum(y, fs) - 220) < 11
            correctCeps(n) = correctCeps(n) + 1;
        end
    end
end

disp('correct out of 100:')
disp(['acf:      ' num2str(correctAcf)])
disp(['cepstrum: ' num2str(correctCeps)])

figure;
plot(noiseLevels, correctAcf, '-o'); hold on;
plot(noiseLevels, correctCeps, '-o');
legend('autocorrelation', 'cepstrum');
title('Pitch detection with noise');
xlabel('Noise level'); ylabel('Correct out of 100'); grid on;
saveas(gcf, fullfile(resultsFolder, 'pitch_compare.png'));