# Tabella sostituzione
COLORS = {
    b"0000": (255, 255, 255),
    b"0001": (251, 251, 251),
    b"0010": (247, 247, 247),
    b"0011": (243, 243, 243),
    b"0100": (239, 239, 239),
    b"0101": (235, 235, 235),
    b"0110": (231, 231, 231),
    b"0111": (227, 227, 227),
    b"1000": (223, 223, 223),
    b"1001": (219, 219, 219),
    b"1010": (215, 215, 215),
    b"1011": (211, 211, 211),
    b"1100": (207, 207, 207),
    b"1101": (203, 203, 203),
    b"1110": (199, 199, 199),
    b"1111": (195, 195, 195),
}


# Nibble -> Colori
def b2c(bits):
    return COLORS[bits]


# Colore -> Nibble
def c2b(rgb):
    return {value: key for key, value in COLORS.items()}[rgb]


# ARGB (.ass) -> RGB
def ass_to_rgb(color):
    color = color.replace("&H", "").replace("&h", "").strip()

    color = color[-8:].zfill(8)

    alpha, blue, green, red = (color[0:2], color[2:4], color[4:6], color[6:8])

    return tuple(int(x, 16) for x in (red, green, blue))
