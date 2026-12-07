% test pitch shifting

clear; clc; close all;
project_settings

% 220 Hz tone, 4 seconds
t = (0:N-1)' / fs;
x = sin(2*pi*220*t) + sin(2*pi*440*t)/2 + sin(2*pi*660*t)/3;

% shift up and down, then measure the pitch
up = pitch_shift(x, 5);
down = pitch_shift(x, -5);

disp(['original: ' num2str(pitch_acf(x(1:1024), fs)) ' Hz'])
disp(['up 5:     ' num2str(pitch_acf(up(1:1024), fs)) ' Hz   (expected 294)'])
disp(['down 5:   ' num2str(pitch_acf(down(1:1024), fs)) ' Hz   (expected 165)'])

% listen to a real speech clip
load(listFile);
s = load_clip(filePaths{exampleRows(1)}, fs, N);
s = preprocess_clip(s, fs);

sound(s, fs); pause(4.5);
sound(pitch_shift(s, 4), fs); pause(4.5);
sound(pitch_shift(s, -4), fs);