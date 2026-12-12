import piexif


# dms -> coord.
def dms_to_decimal(dms, ref):
    degrees = dms[0][0] / dms[0][1]
    minutes = dms[1][0] / dms[1][1]
    seconds = dms[2][0] / dms[2][1]

    decimal = degrees + minutes / 60 + seconds / 3600

    if ref in [b"S", b"W"]:
        decimal = -decimal

    return decimal


# Estrai metadati
exif_dict = piexif.load("b.jpg")
gps = exif_dict["GPS"]

# Calcola valori
latitude = dms_to_decimal(
    gps[piexif.GPSIFD.GPSLatitude], gps[piexif.GPSIFD.GPSLatitudeRef]
)

longitude = dms_to_decimal(
    gps[piexif.GPSIFD.GPSLongitude], gps[piexif.GPSIFD.GPSLongitudeRef]
)

print("Latitudine:", latitude)
print("Longitudine:", longitude)

print(f"Google Maps: https://www.google.com/maps?q={latitude},{longitude}")
