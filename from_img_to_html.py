import pytesseract
from PIL import Image

# Carica l'immagine
image_path = 'C:\NETSUITE\M3G_NETSUITE_PROJECTS\DOCUMENTI\Documenti_Clienti\C&S\img_template_inventory_transfer.png'
image = Image.open(image_path)

# Estrai il testo dall'immagine
extracted_text = pytesseract.image_to_string(image, lang='ita')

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
        {extracted_text}
    </div>
</body>
</html>
'''

# Scrivi il codice HTML su un file
with open('documento.html', 'w') as html_file:
    html_file.write(html_template)
