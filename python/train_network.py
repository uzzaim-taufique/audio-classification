# train a decision tree and a neural network on the matlab features

import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
from sklearn.preprocessing import StandardScaler
from sklearn.tree import DecisionTreeClassifier, export_text
from sklearn.neural_network import MLPClassifier
from sklearn.metrics import confusion_matrix, ConfusionMatrixDisplay

class_names = ["speech", "music", "noise"]

# feature names, in the same order as matlab
feature_names = ["zcr_mean", "zcr_std", "rms_mean", "rms_std", "quiet", "speech_band"]
for i in range(1, 14):
    feature_names.append("mfcc" + str(i) + "_mean")
for i in range(1, 14):
    feature_names.append("mfcc" + str(i) + "_std")
feature_names += ["voiced", "pitch_mean", "pitch_std"]

# read the table: 35 features, then label, fold, augmented
data = pd.read_csv("../features.csv", header=None).values
X = data[:, 0:35]
y = data[:, 35].astype(int)
fold = data[:, 36].astype(int)
aug = data[:, 37].astype(int)

all_true = []
tree_pred = []
net_pred = []

# 10 fold cross validation
for f in range(1, 11):
    train = fold != f
    test = (fold == f) & (aug == 0)

    # decision tree
    tree = DecisionTreeClassifier(max_depth=6, random_state=0)
    tree.fit(X[train], y[train])

    # neural network, needs scaled features
    scaler = StandardScaler()
    X_train = scaler.fit_transform(X[train])
    X_test = scaler.transform(X[test])

    net = MLPClassifier(hidden_layer_sizes=(64, 32), max_iter=1000, random_state=0)
    net.fit(X_train, y[train])

    all_true.extend(y[test])
    tree_pred.extend(tree.predict(X[test]))
    net_pred.extend(net.predict(X_test))
    print("fold", f, "done")


def show_results(name, true, pred):
    true = np.array(true)
    pred = np.array(pred)
    print()
    print(name)
    print("  accuracy:", round(np.mean(true == pred) * 100, 1), "%")
    per_class = []
    for c in [1, 2, 3]:
        acc = np.mean(pred[true == c] == c) * 100
        per_class.append(acc)
        print("  " + class_names[c - 1] + ":", round(acc, 1), "%")
    print("  balanced accuracy:", round(np.mean(per_class), 1), "%")
    print("  confusion matrix (rows = actual, columns = predicted):")
    print(confusion_matrix(true, pred))


show_results("Decision tree", all_true, tree_pred)
show_results("Neural network", all_true, net_pred)

# confusion matrix pictures
ConfusionMatrixDisplay.from_predictions(all_true, tree_pred, display_labels=class_names, cmap="Blues")
plt.title("Decision tree (10 fold)")
plt.savefig("../results/tree_confusion.png")

ConfusionMatrixDisplay.from_predictions(all_true, net_pred, display_labels=class_names, cmap="Blues")
plt.title("Neural network (10 fold)")
plt.savefig("../results/network_confusion.png")

# rules learned by a small tree, for the report
small_tree = DecisionTreeClassifier(max_depth=3, random_state=0)
small_tree.fit(X[aug == 0], y[aug == 0])
print()
print("Rules learned by a small decision tree:")
print(export_text(small_tree, feature_names=feature_names))

plt.show()