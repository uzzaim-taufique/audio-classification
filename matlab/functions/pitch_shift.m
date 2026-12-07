function y = pitch_shift(x, semitones)
% shift pitch by playing the sound faster or slower

ratio = 2 ^ (semitones / 12);

% read the samples with bigger or smaller steps
positions = 1 : ratio : length(x);
y = interp1(x, positions)';

% keep the same length as before
N = length(x);
if length(y) > N
    y = y(1:N);
else
    y = [y; zeros(N - length(y), 1)];
end
end