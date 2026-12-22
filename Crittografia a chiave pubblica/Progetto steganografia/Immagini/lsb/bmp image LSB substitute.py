from pathlib import Path
import cv2
import sys
import os
import random

# Modifica LSB del canale blu allineandolo al bit del messaggio da nascondere

"""
    Esempio:

        'C' = 67:
            0 1 0 0 0 0 1 1

        Valore dei pixel blu prima della modifica:
            0 1 2 3 4 5 6 7

        Valore dei pixel blu dopo la modifica:
            0 1 2 2 4 4 7 7

"""

# Percorso dei file
base_path = Path(__file__).resolve().parent
input_path = base_path / "in.bmp"
output_path = base_path / "out.bmp"

# Apri immagine
img = cv2.imread(str(input_path), cv2.IMREAD_COLOR)

# Controllo lettura immagine
if img is None:
    print(f"Errore lettura: {input_path}")
    sys.exit(1)

# Dimensioni immagine
W = img.shape[1]
H = img.shape[0]

# Messaggio da input
# msg = input("Messaggio: ") + "\0"

# Messaggio da file
""" with open("in.txt", "rb") as file:
    msg = file.read() + b"\0" """

# Messaggio totalmente casuale
msg = os.urandom(W * H // 30) + b"\0"

# Messaggio fatto di numeri casuali
""" msg = (
    "".join(str(random.randint(0, 9)) for _ in range(W * H // 12)).encode("utf-8")
    + b"\0"
) """

# Controllo spazio sufficiente
if len(msg) * 8 > W * H:
    print("Messaggio troppo lungo per l'immagine")
    sys.exit(1)

i, j = 0, 0

# Per ogni carattere del messaggio
for d in msg:

    # Valore ASCII
    # d = ord(c)

    # Per ogni bit del carattere
    for k in range(8):

        # Allinea valore (blu) pixel con valore bit se necessario
        if ((img[i, j, 0] % 2) == 0) and (d & (1 << (7 - k))):
            img[i, j, 0] += 1

        elif ((img[i, j, 0] % 2) == 1) and not (d & (1 << (7 - k))):
            img[i, j, 0] -= 1

        j += 1

        if j == W:
            j = 0
            i += 1

# Salva immagine modificata
cv2.imwrite(str(output_path), img)
