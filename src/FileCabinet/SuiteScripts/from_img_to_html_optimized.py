import argparse
import os
import pytesseract
from PIL import Image

def extract_text_to_html(image_path, output_path):
    try:
        with Image.open(image_path) as image:
            # Utilizza pytesseract per estrarre il testo dalla immagine
            print("hai caricato l'immagine")
            print("hai iniziato a estrarre il testo")
            
            extracted_text = pytesseract.image_to_string(image, lang='ita')
            print("hai estratto il testo")
        html_template = f"""<!DOCTYPE html>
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
                            """
        print(f"hai creato il template html:\n {html_template}")
        output_dir = os.path.dirname(output_path)
        print(f"la path di output:{output_path}")
        print(f"hai creato la cartella di output: {output_dir}")
        os.makedirs(output_dir, exist_ok=True)
        print("hai verificato che esiste")
        with open(output_path, 'w', encoding='utf-8') as html_file:
            html_file.write(html_template)
            print("hai scritto il file html")
        print(f"HTML file created: {output_path}")

    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Extract text from an image and create an HTML file.")
    parser.add_argument("image_path", help="Path to the input image file")
    print("hai aggiunto il primo parametro")
    parser.add_argument("-o", "--output", default="output.html", help="Path to the output HTML file (default: output.html)")
    print("hai aggiunto il secondo parametro")
    args = parser.parse_args()
    print("hai caricato i due parametri")

    extract_text_to_html(args.image_path, args.output)
