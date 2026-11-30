# Audio Classification: Speech, Music and Noise

Signals and Systems Lab semester project, NUST College of E&ME (Fall 2026).

Classifies 4-second audio clips into speech, music or noise using
signal processing features and a neural network.
Signal processing in MATLAB, neural network in Python.

## Setup
1. Download UrbanSound8K: https://www.kaggle.com/datasets/chrisfilo/urbansound8k
2. Extract it so the folds and CSV are in `data/UrbanSound8K/`
3. Change `projectFolder` at the top of `matlab/project_settings.m`
4. In MATLAB, go to the `matlab` folder and run `make_file_list`

## Folders
| Folder | Contents |
|---|---|
| `matlab/` | scripts to run, and `project_settings.m` |
| `matlab/functions/` | helper functions used by the scripts |
| `python/` | neural network (coming later) |
| `results/` | plots |

## MATLAB scripts
| File | What it does |
|---|---|
| `make_file_list.m` | reads the CSV, makes the list of clips and labels |
| `plot_examples.m` | one clip of each class in time and frequency |
| `filter_design.m` | high pass, low pass, band pass filters and their responses |
| `apply_filters.m` | filters applied to real clips, filter vs filtfilt |
| `plot_time_features.m` | ZCR and RMS over time for each class |

## MATLAB functions
| File | What it does |
|---|---|
| `load_clip.m` | loads a clip as mono, 16 kHz, 4 s |
| `spectrum_db.m` | spectrum of a signal in dB |
| `preprocess_clip.m` | cleans and normalises a clip |
| `frame_signal.m` | cuts a signal into overlapping frames |
| `time_features.m` | ZCR, RMS and energy of each frame |

## Progress
- [x] Loading and understanding the data
- [x] Digital filters
- [x] Time-domain features
- [ ] MFCC
- [ ] Pitch detection
- [ ] Data augmentation
- [ ] Feature dataset
- [ ] Neural network (Python)
- [ ] Noise robustness (AWGN, Rayleigh, Nakagami-m)
- [ ] Demo and report