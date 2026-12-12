from pathlib import Path
import cv2
import sys

# Estrae il messaggio nascosto utilizzando il metodo LSB

# Percorso dei file
base_path = Path(__file__).resolve().parent
input_path = base_path / "out.bmp"

# Apri immagine
img = cv2.imread(str(input_path), cv2.IMREAD_COLOR)

# Controllo lettura immagine
if img is None:
    print(f"Errore lettura: {input_path}")
    sys.exit(1)

# Dimensioni immagine
W = img.shape[1]
H = img.shape[0]

# Indici
i, j = 0, 0

msg = bytearray()

# Finché non finisce immagine
while i < H:

    d = 0

    # Estrai 8 bit e ricostruisci un carattere
    for k in range(8):

        d |= (img[i, j, 0] & 1) << (7 - k)

        j += 1

        if j == W:
            j = 0
            i += 1

        # Controllo fine immagine
        if i >= H and k < 7:
            print("Messaggio incompleto\n")
            print(msg)
            sys.exit(1)

    # Conversione ASCII
    msg.append(d)

    if d == 0:
        break

try:
    testo = msg.decode("utf-8")
except UnicodeDecodeError:
    print("Errore: sequenza UTF-8 non valida")
    sys.exit(1)

print(msg)

# Metriche
m = len(msg) * 8
n = W * H
alpha = m / n

print("Caratteri:", len(msg))
print(f"Dimensioni: {len(msg)/1024} kB\n")
print("Bit inseriti:", m)
print("Pixel disponibili:", n)
print("Alpha effettiva:", alpha)
