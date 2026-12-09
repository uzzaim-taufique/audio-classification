# test the neural network on noisy clips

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


# train on folds 1 to 9
data = pd.read_csv("../features.csv", header=None).values
X = data[:, 0:35]
y = data[:, 35].astype(int)
fold = data[:, 36].astype(int)
aug = data[:, 37].astype(int)

train = fold != 10
clean_test = (fold == 10) & (aug == 0)

scaler = StandardScaler()
net = MLPClassifier(hidden_layer_sizes=(64, 32), max_iter=1000, random_state=0)
net.fit(scaler.fit_transform(X[train]), y[train])

# clean fold 10
pred = net.predict(scaler.transform(X[clean_test]))
clean_score = balanced(y[clean_test], pred)
print("clean:", round(clean_score, 1), "%")

# noisy fold 10
noise = pd.read_csv("../noise_features.csv", header=None).values
Xn = noise[:, 0:35]
yn = noise[:, 35].astype(int)
mn = noise[:, 36]
sn = noise[:, 37]

names = {0: "AWGN only", 0.5: "Nakagami m=0.5", 1: "Rayleigh (m=1)", 2: "Nakagami m=2"}
snr_list = [20, 10, 0]

for m in [0, 0.5, 1, 2]:
    scores = []
    for snr in snr_list:
        rows = (mn == m) & (sn == snr)
        pred = net.predict(scaler.transform(Xn[rows]))
        scores.append(balanced(yn[rows], pred))
    print(names[m], "at 20, 10, 0 dB:", [round(s, 1) for s in scores])
    plt.plot(snr_list, scores, "-o", label=names[m])

plt.axhline(clean_score, color="gray", linestyle="--", label="clean")
plt.xlabel("SNR (dB)")
plt.ylabel("Balanced accuracy (%)")
plt.title("Neural network under noise and fading")
plt.legend()
plt.grid(True)
plt.savefig("../results/noise_test.png")
plt.show()