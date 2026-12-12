import color_conversion as c

with open("subs_extracted.ass",'r') as s:

    styles = {}
    values = []

    for l in s.readlines():

        if l.startswith("Style:"):

            parts = l[len("Style:"):].strip().split(",")

            name = parts[0]
            color = parts[3]

            styles[name] = color

        elif l.startswith("Dialogue:"):

            parts = l[len("Dialogue:"):].strip().split(",")

            color = styles.get(parts[3], "&H00FFFFFF")
            values.append(color)

msg = []

for v in values:

    msg.append(c.c2b(c.ass_to_rgb(v)))

data = b''.join(msg)

result = bytes(
    int(data[i:i+8], 2)
    for i in range(0, len(data), 8)
).decode("ascii")

print(result)