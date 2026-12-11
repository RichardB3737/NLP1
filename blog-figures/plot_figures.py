"""Generate the three NLP1 blog figures from local data and saved results."""

import argparse
import ast
import json
from pathlib import Path
import re
import sys

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.ticker import PercentFormatter, StrMethodFormatter
import numpy as np
import pyarrow as pa
from tokenizers import Tokenizer

OUTPUT = Path(__file__).resolve().parent
REPO = OUTPUT.parent
sys.path.insert(0, str(REPO))
from Project1 import experiment, loglin

TOPICS = {
    "stance_abortion": "Legalising abortion",
    "stance_atheism": "Atheism",
    "stance_climate": "Climate change",
    "stance_feminist": "Feminist movement",
    "stance_hillary": "Hillary Clinton",
}
MODELS = {"logistic": "Logistic Regression", "mlp": "Single Hidden Layer MLP",
          "mlp2": "Double Hidden Layer MLP"}
REPRESENTATIONS = {"indicator": "Token indicators", "bow": "Bag-of-words", "tfidf": "TF-IDF"}
TWEET = (
    "If we touch #Antarctica for one more #reason other than to #research the #impact of us "
    "we would be #insane! #Democracy #Goal?"
)
FAVOR, AGAINST, NONE, PURPLE = "#327C72", "#A34E39", "#D7DDE2", "#66598E"
DARK, GRID = "#26333D", "#E4E8EB"
CELL_LOG = re.compile(r"Epoch (\d+) .*?val loss: ([\d.]+) \| val acc: ([\d.]+)")
LIME_ROW = re.compile(
    r"--- (.*?) ---\nPrediction: (.*?)\nProbabilities: (.*?)\nExplanation: (\[.*\])"
)

plt.rcParams.update({
    "font.family": "DejaVu Sans",
    "font.size": 10,
    "text.color": DARK,
    "axes.labelcolor": DARK,
    "axes.edgecolor": "#A8B1B8",
    "axes.spines.top": False,
    "axes.spines.right": False,
    "xtick.color": DARK,
    "ytick.color": DARK,
    "figure.facecolor": "white",
    "savefig.facecolor": "white",
    "figure.constrained_layout.w_pad": 0.085,
    "svg.fonttype": "none",
})


def save(fig, name):
    fig.savefig(OUTPUT / f"{name}.png", dpi=300)
    fig.savefig(OUTPUT / f"{name}.svg")
    plt.close(fig)


def load_pool(cache):
    """Read the exact local TweetEval Arrow revision, without fetching or writing cache files."""
    data = {}
    for topic in TOPICS:
        for split in ("train", "validation"):
            path = cache / topic / "0.0.0" / "b3a375baf0f409c77e6bc7aa35102b7b3534f8be"
            with pa.memory_map(str(path / f"tweet_eval-{split}.arrow"), "r") as source:
                batch = pa.ipc.open_stream(source).read_all()
                data[topic, split] = list(zip(batch["text"].to_pylist(), batch["label"].to_pylist()))
    return data


def plot_distribution(data):
    counts = np.asarray([
        np.bincount([label for split in ("train", "validation")
                     for _, label in data[topic, split]], minlength=3)
        for topic in TOPICS
    ])
    totals = counts.sum(axis=1)
    shares = 100 * counts / totals[:, None]
    fig, ax = plt.subplots(figsize=(7.1, 3.35), layout="constrained")
    y = np.arange(len(TOPICS))
    left = np.zeros(len(y))
    for label, name, color in [(2, "FAVOR", FAVOR), (1, "AGAINST", AGAINST), (0, "NONE", NONE)]:
        widths = shares[:, label]
        ax.barh(y, widths, left=left, height=0.61, color=color, label=name)
        for row, (start, width) in enumerate(zip(left, widths)):
            if width >= 8:
                ax.text(start + width / 2, row, f"{width:.1f}%", ha="center",
                        va="center", color=DARK if label == 0 else "white", fontsize=9)
        left += widths
    for row, total in enumerate(totals):
        ax.text(102, row, f"n = {total}", va="center", fontsize=9)
    ax.set(yticks=y, yticklabels=TOPICS.values(), xlim=(0, 115), xlabel="Share of tweets")
    ax.invert_yaxis()
    ax.set_xticks(np.arange(0, 101, 20))
    ax.xaxis.set_major_formatter(PercentFormatter(100, decimals=0))
    ax.spines["left"].set_visible(False)
    ax.spines["bottom"].set_bounds(0, 100)
    ax.tick_params(axis="y", length=0, pad=8)
    ax.legend(loc="lower center", bbox_to_anchor=(0.45, 1.01), ncol=3, frameon=False)
    save(fig, "stance_distribution")
    for topic, count, share, total in zip(TOPICS, counts[:, ::-1], shares[:, ::-1], totals):
        print(topic, total, count.tolist(), [round(float(value), 4) for value in share])


def cell_output(cells, cell_number):
    return "".join("".join(output.get("text", []))
                   for output in cells[cell_number - 1].get("outputs", []))


def mlp_fold_accuracies(logs, fold_sizes):
    epochs = CELL_LOG.findall(logs)
    if [int(epoch) for epoch, _, _ in epochs] != list(range(1, 101)) * len(fold_sizes):
        raise ValueError("Expected 100 logged epochs for each of five folds")
    scores = []
    for fold, size in enumerate(fold_sizes):
        log = epochs[fold * 100:(fold + 1) * 100]
        lowest = min(float(loss) for _, loss, _ in log)
        best = [acc for _, loss, acc in log if float(loss) == lowest]
        if len(set(best)) != 1:
            raise ValueError("Rounded validation losses leave checkpoint accuracy ambiguous")
        matches = [correct for correct in range(size + 1) if f"{correct / size:.4f}" == best[0]]
        if len(matches) != 1:
            raise ValueError("Rounded validation accuracy leaves the correct count ambiguous")
        scores.append(matches[0] / size)
    return scores


def depth_scores(data, cells):
    # Recreate the validation fold sizes used in the original runs.
    pairs = [(text.replace(" #SemST", ""), label) for split in ("train", "validation")
             for topic in TOPICS for text, label in data[topic, split]]
    corpus = [text for text, _ in pairs]
    tokenizer = experiment.train_tokenizer(corpus, vocab_size=1000, min_frequency=2)
    definitions = {"np": np, "Tokenizer": Tokenizer}
    exec("".join(cells[2]["source"]), definitions)
    encoders = {
        "indicator": definitions["TokenIndicator"](tokenizer),
        "bow": definitions["BagOfWords"](tokenizer),
        "tfidf": definitions["tfidf"](tokenizer, corpus),
    }
    folds = experiment.cross_validation_split(pairs, k=5, seed=0)
    validation = [fold["validation"] for fold in folds.values()]
    sizes = [len(fold) for fold in validation]
    scores = {}
    for index, (representation, encoder) in enumerate(encoders.items()):
        logistic = []
        for fold, pairs in enumerate(validation):
            path = REPO / f"Project1/results/logistic_{representation}-enc/seed-0/fold-{fold}/model"
            texts, labels = zip(*pairs)
            predictions = loglin.predict(texts, loglin.load(path), encoder)
            logistic.append(np.mean(predictions == np.asarray(labels)))
        scores[representation] = [
            logistic,
            mlp_fold_accuracies(cell_output(cells, 12 + index * 3), sizes),
            mlp_fold_accuracies(cell_output(cells, 13 + index * 3), sizes),
        ]
    for representation, variants in scores.items():
        for model, folds in zip(MODELS, variants):
            print(representation, model, [round(float(v), 8) for v in folds],
                  f"{np.mean(folds) * 100:.2f} ± {np.std(folds, ddof=1) * 100:.2f}")
    # Cross-check the computed statistics against the values quoted in the blog.
    for values, expected in zip(scores["indicator"], [(56.97, 1.36), (59.75, 2.06), (59.06, 3.04)]):
        observed = (round(np.mean(values) * 100, 2), round(np.std(values, ddof=1) * 100, 2))
        if observed != expected:
            raise ValueError(f"TokenIndicator cross-check differs: {observed} vs. {expected}")
    return scores


def plot_depth(scores):
    fig, ax = plt.subplots(figsize=(7.1, 3.55), layout="constrained")
    for (name, variants), color, marker, offset in zip(
        scores.items(), [FAVOR, AGAINST, PURPLE], ["o", "s", "^"], [-0.045, 0, 0.045]
    ):
        means = np.mean(variants, axis=1) * 100
        deviations = np.std(variants, axis=1, ddof=1) * 100
        ax.errorbar(np.arange(3) + offset, means, yerr=deviations, color=color, marker=marker,
                    linewidth=1.6, markersize=6, capsize=4, elinewidth=1.1,
                    label=REPRESENTATIONS[name])
    ax.set(xticks=range(3), xticklabels=["Logistic Regression",
                                         "MLP\n1 hidden layer", "MLP\n2 hidden layers"],
           ylabel="Mean cross-validation accuracy (%)", xlim=(-0.22, 2.22),
           ylim=(52, 64), yticks=np.arange(52, 65, 2))
    ax.grid(axis="y", color=GRID, linewidth=0.7)
    ax.set_axisbelow(True)
    ax.legend(loc="lower center", bbox_to_anchor=(0.5, 1.015), ncol=3, frameon=False)
    save(fig, "model_depth_comparison")


def plot_lime(cells):
    original = cell_output(cells, 27)
    marker = f"Topic: climate\nTrue stance: favor\nTweet: {TWEET}\n"
    if original.count(marker) != 1:
        raise ValueError("Exact climate tweet and FAVOR label missing from the saved LIME output")
    matches = LIME_ROW.findall(original.split(marker, 1)[1])
    if [row[0] for row in matches] != ["Log-linear", "Original MLP", "Modified MLP"]:
        raise ValueError("Expected the three original LIME model outputs")
    fig, axes = plt.subplots(1, 3, figsize=(7.45, 3.58), layout="constrained", sharex=True)
    titles = ["Logistic\nRegression", "Single Hidden\nLayer MLP", "Double Hidden\nLayer MLP"]
    for ax, title, (_, prediction, probabilities, weights) in zip(axes, titles, matches):
        # Strip only NumPy's representation wrappers from the saved notebook output.
        items = ast.literal_eval(re.sub(r"np\.str_\(('.*?')\)", r"\1", weights))
        ordered = sorted(items, key=lambda item: abs(item[1]), reverse=True)
        visible = ordered[:7]
        democracy = next((item for item in ordered if item[0] == "Democracy"), None)
        if democracy is not None and democracy not in visible:
            visible = visible[:6] + [democracy]
        features, values = zip(*visible)
        y = np.arange(len(visible))
        ax.barh(y, values, height=0.64, color=[FAVOR if v > 0 else AGAINST for v in values])
        ax.set(yticks=y, yticklabels=features, xlim=(-0.31, 0.31), xticks=[-0.3, 0, 0.3])
        ax.xaxis.set_major_formatter(StrMethodFormatter("{x:g}"))
        ax.invert_yaxis()
        ax.axvline(0, color=DARK, linewidth=0.8, zorder=0)
        ax.spines["left"].set_visible(False)
        ax.tick_params(axis="y", length=0, pad=3, labelsize=8.5)
        ax.set_title(f"{title}\nPredicted: {prediction.upper()}", fontsize=9.5, pad=10)
        print(title.replace("\n", " "), prediction, probabilities, visible)
    fig.suptitle("True stance: FAVOR", fontsize=11, fontweight="bold")
    fig.supxlabel("LIME weight for FAVOR", fontsize=10)
    save(fig, "lime_comparison")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dataset-cache", type=Path, default=(
        Path.home() / ".cache/huggingface/datasets/cardiffnlp___tweet_eval"
    ), help="Directory holding the local TweetEval stance Arrow files")
    args = parser.parse_args()
    cells = json.loads((REPO / "Project1/Implementation.ipynb").read_text())["cells"]
    data = load_pool(args.dataset_cache)
    plot_distribution(data)
    plot_depth(depth_scores(data, cells))
    plot_lime(cells)


if __name__ == "__main__":
    main()
