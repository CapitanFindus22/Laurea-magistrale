from pysubs2 import SSAFile, SSAEvent, SSAStyle, Color

def generate_subtitles(texts, colors, filename="output.ass"):

    subs = SSAFile()

    if len(texts) != len(colors):
        raise ValueError("Numero di sottotitoli e colori non corrispondente")

    for i, (text, rgb) in enumerate(zip(texts, colors)):

        # Creazione di uno stile personalizzato
        style_name = f"Style{i}"

        subs.styles[style_name] = SSAStyle(
            primarycolor=Color(*rgb)
        )

        # Creazione evento
        event = SSAEvent(
            start=i * 3000,
            end=(i + 1) * 3000,
            text=text,
            style=style_name
        )

        subs.events.append(event)

    subs.save(filename)