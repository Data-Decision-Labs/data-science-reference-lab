"""Small plotting helpers used by reference notebooks."""
import matplotlib.pyplot as plt


def label_bars(ax, fmt="{:.0f}"):
    for container in ax.containers:
        ax.bar_label(container, fmt=fmt)
    return ax


def finish_chart(ax, title, xlabel=None, ylabel=None):
    ax.set_title(title)
    if xlabel is not None:
        ax.set_xlabel(xlabel)
    if ylabel is not None:
        ax.set_ylabel(ylabel)
    plt.tight_layout()
    return ax
