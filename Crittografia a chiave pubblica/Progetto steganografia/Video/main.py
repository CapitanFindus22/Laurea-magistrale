import conversion as c
import sub_gen

msg = "CIAO"

t = []

for ch in msg:

    byte = ord(ch)

    # 4 bit meno significativi
    low = byte & 0x0F

    # 4 bit più significativi
    high = (byte & 0xF0) >> 4

    t.append(c.b2c(format(high, '04b').encode('ascii')))
    t.append(c.b2c(format(low, '04b').encode('ascii')))

texts = [
    "Ciao!",
    "Come stai?",
    "Oggi è una bella giornata.",
    "Ci vediamo presto!",
    "Arrivederci!",
    "A domani!",
    "Buona giornata!",
    "Ciao di nuovo!"
]

sub_gen.generate_subtitles(texts, t, "output.ass")
