% filter design and frequency responses

clear; clc; close all;
project_settings

% design filters
[bHP, aHP] = butter(4, 100 / (fs/2), 'high');
[bLP, aLP] = butter(4, 7000 / (fs/2), 'low');
[bBP, aBP] = butter(4, [300 3400] / (fs/2), 'bandpass');

% frequency responses
[H1, f] = freqz(bHP, aHP, 4096, fs);
[H2, f] = freqz(bLP, aLP, 4096, fs);
[H3, f] = freqz(bBP, aBP, 4096, fs);

figure;
subplot(3,1,1);
plot(f, 20*log10(abs(H1)));
title('High pass 100 Hz'); xlim([0 1000]); ylim([-80 5]); grid on;

subplot(3,1,2);
plot(f, 20*log10(abs(H2)));
title('Low pass 7000 Hz'); ylim([-80 5]); grid on;

subplot(3,1,3);
plot(f, 20*log10(abs(H3)));
title('Band pass 300-3400 Hz'); ylim([-80 5]); grid on;
xlabel('Frequency (Hz)');

saveas(gcf, fullfile(resultsFolder, 'filter_responses.png'));

% compare orders
figure;
hold on;
for n = [2 4 8]
    [b, a] = butter(n, 2000 / (fs/2), 'low');
    [H, f] = freqz(b, a, 4096, fs);
    plot(f, 20*log10(abs(H)));
end
legend('order 2', 'order 4', 'order 8');
title('Low pass 2000 Hz, different orders');
xlabel('Frequency (Hz)'); ylabel('dB'); ylim([-100 5]); grid on;

saveas(gcf, fullfile(resultsFolder, 'filter_orders.png'));