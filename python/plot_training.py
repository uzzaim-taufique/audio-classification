# show how the network learns, epoch by epoch

import pandas as pd
import matplotlib.pyplot as plt
from sklearn.preprocessing import StandardScaler
from sklearn.neural_network import MLPClassifier

data = pd.read_csv("../features.csv", header=None).values
X = data[:, 0:35]
y = data[:, 35].astype(int)
fold = data[:, 36].astype(int)

# train on folds 1 to 9
train = fold != 10
scaler = StandardScaler()
X_train = scaler.fit_transform(X[train])

net = MLPClassifier(hidden_layer_sizes=(64, 32), batch_size=200, max_iter=1000, random_state=0)
net.fit(X_train, y[train])

print("epochs used:", net.n_iter_)
print("batches per epoch:", len(X_train) // 200 + 1)

plt.plot(net.loss_curve_)
plt.xlabel("Epoch")
plt.ylabel("Error (loss)")
plt.title("Neural network training")
plt.grid(True)
plt.savefig("../results/training_curve.png")
plt.show()