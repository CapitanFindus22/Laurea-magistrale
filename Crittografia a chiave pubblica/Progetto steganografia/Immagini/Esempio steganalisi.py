import matplotlib.pyplot as plt
import numpy as np
from pathlib import Path
import cv2
import sys

# Percorso dei file
base_path = Path(__file__).resolve().parent
input_path = base_path / "b.bmp"

# Apri immagine
img = cv2.imread(str(input_path), cv2.IMREAD_COLOR)

# Controllo lettura immagine
if img is None:
    print(f"Errore lettura: {input_path}")
    sys.exit(1)

# Matrice di co-occorrenza Blu
M_B = np.zeros((256, 256), dtype=np.int64)

blue = img[:, :, 0]

# Pixel adiacenti orizzontalmente
first = blue[:, :-1].ravel()
second = blue[:, 1:].ravel()

np.add.at(M_B, (first, second), 1)

fig, ax = plt.subplots(figsize=(10, 8))

im = ax.imshow(np.log1p(M_B), cmap="hot", interpolation="nearest", aspect="auto")

ax.set_title("Matrice di co-occorrenza (Blu)")

fig.colorbar(im, ax=ax, label="Log frequenza")

fig.tight_layout()
plt.show()
