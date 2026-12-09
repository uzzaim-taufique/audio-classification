# network trained on clean data vs network trained on clean + noisy data

import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
from sklearn.preprocessing import StandardScaler
from sklearn.neural_network import MLPClassifier


def balanced(true, pred):
    accs = []
    for c in [1, 2, 3]:
        accs.append(np.mean(pred[true == c] == c) * 100)
    return np.mean(accs)


# clean features
data = pd.read_csv("../features.csv", header=None).values
X = data[:, 0:35]
y = data[:, 35].astype(int)
fold = data[:, 36].astype(int)
aug = data[:, 37].astype(int)
train = fold != 10
clean_test = (fold == 10) & (aug == 0)

# noisy copies of the training clips
noisy = pd.read_csv("../noisy_train_features.csv", header=None).values
X_noisy = noisy[:, 0:35]
y_noisy = noisy[:, 35].astype(int)

# noisy test clips (fold 10)
test = pd.read_csv("../noise_features.csv", header=None).values
X_test = test[:, 0:35]
y_test = test[:, 35].astype(int)
m_test = test[:, 36]
snr_test = test[:, 37]

snr_list = [20, 10, 0]


def test_net(net, scaler, title):
    pred = net.predict(scaler.transform(X[clean_test]))
    print(title)
    print("  clean:", round(balanced(y[clean_test], pred), 1), "%")
    average = []
    for snr in snr_list:
        scores = []
        for m in [0, 0.5, 1, 2]:
            rows = (m_test == m) & (snr_test == snr)
            pred = net.predict(scaler.transform(X_test[rows]))
            scores.append(balanced(y_test[rows], pred))
        print("  " + str(snr) + " dB (AWGN, m=0.5, Rayleigh, m=2):", [round(s, 1) for s in scores])
        average.append(np.mean(scores))
    return average


# before: trained on clean clips only
scaler1 = StandardScaler()
net1 = MLPClassifier(hidden_layer_sizes=(64, 32), max_iter=1000, random_state=0)
net1.fit(scaler1.fit_transform(X[train]), y[train])
before = test_net(net1, scaler1, "Before (clean training)")

# after: trained on clean + noisy clips
X_both = np.vstack([X[train], X_noisy])
y_both = np.concatenate([y[train], y_noisy])
scaler2 = StandardScaler()
net2 = MLPClassifier(hidden_layer_sizes=(64, 32), max_iter=1000, random_state=0)
net2.fit(scaler2.fit_transform(X_both), y_both)
after = test_net(net2, scaler2, "After (clean + noisy training)")

plt.plot(snr_list, before, "-o", label="before: trained on clean")
plt.plot(snr_list, after, "-o", label="after: trained on clean + noisy")
plt.xlabel("SNR (dB)")
plt.ylabel("Balanced accuracy (%), average of 4 channels")
plt.title("Effect of training with noisy clips")
plt.legend()
plt.grid(True)
plt.savefig("../results/noise_fix.png")
plt.show()