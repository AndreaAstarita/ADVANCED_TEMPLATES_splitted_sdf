from PIL import Image, ImageDraw

# Carica l'immagine
image_path = 'percorso_dell_immagine.png'
image = Image.open(image_path)

# Estrai il testo dall'immagine (puoi utilizzare pytesseract o altri strumenti OCR)
# Ad esempio:
# extracted_text = pytesseract.image_to_string(image, lang='ita')

# Crea il modello HTML base
html_template = f'''
<!DOCTYPE html>
<html>
<head>
    <title>Documento Estratto</title>
    <link rel="stylesheet" type="text/css" href="styles.css">
</head>
<body>
    <div class="content">
        <!-- Inserisci qui il testo estratto dall'immagine -->
        <!-- {extracted_text} -->
    </div>
    <img src="{image_path}" alt="Immagine del documento">
</body>
</html>
'''

# Scrivi il codice HTML su un file
with open('documento.html', 'w') as html_file:
    html_file.write(html_template)
