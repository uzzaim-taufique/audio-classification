# Audio Classification: Speech, Music and Noise

Signals and Systems Lab semester project, NUST College of E&ME (Fall 2026).

Classifies 4-second audio clips into speech, music or noise using
signal processing features and a neural network.
Signal processing in MATLAB, neural network in Python.

## Setup
1. Download UrbanSound8K: https://www.kaggle.com/datasets/chrisfilo/urbansound8k
2. Extract it so the folds and CSV are in `data/UrbanSound8K/`
3. Change the folder paths at the top of `project_settings.m`
4. In MATLAB run `make_file_list`

## Files
| File | What it does |
|---|---|
| `project_settings.m` | folders, sample rate, clip length, class names |
| `load_clip.m` | loads a clip as mono, 16 kHz, 4 s |
| `make_file_list.m` | reads the CSV, makes the list of clips and labels |
| `spectrum_db.m` | spectrum of a signal in dB |
| `plot_examples.m` | one clip of each class in time and frequency |
| `filter_design.m` | high pass, low pass, band pass filters and their responses |
| `preprocess_clip.m` | cleans and normalises a clip |
| `apply_filters.m` | filters applied to real clips, filter vs filtfilt |

## Progress
- [x] Loading and understanding the data
- [x] Digital filters
- [ ] Time-domain features
- [ ] MFCC
- [ ] Pitch detection
- [ ] Data augmentation
- [ ] Feature dataset
- [ ] Neural network (Python)
- [ ] Noise robustness (AWGN, Rayleigh, Nakagami-m)
- [ ] Demo and report