import piexif

image_path = "a.jpg"
output_path = "b.jpg"

# Caricamento metadati
exif_dict = piexif.load(image_path)

# Coordinate
latitude = 41.9028
longitude = 12.4964


# Converti in formato dms
def to_dms(value):
    value = abs(value)
    degrees = int(value)
    minutes_float = (value - degrees) * 60
    minutes = int(minutes_float)
    seconds = (minutes_float - minutes) * 60

    return ((degrees, 1), (minutes, 1), (int(seconds * 10000), 10000))


# Inserisci coord.
exif_dict["GPS"][piexif.GPSIFD.GPSLatitude] = to_dms(latitude)
exif_dict["GPS"][piexif.GPSIFD.GPSLatitudeRef] = "N"

exif_dict["GPS"][piexif.GPSIFD.GPSLongitude] = to_dms(longitude)
exif_dict["GPS"][piexif.GPSIFD.GPSLongitudeRef] = "E"

# Salva e inserisci metadati
exif_bytes = piexif.dump(exif_dict)
piexif.insert(exif_bytes, image_path, output_path)

print("Coordinate GPS inserite!")
