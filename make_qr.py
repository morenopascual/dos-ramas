# Uso: python3 make_qr.py https://TU_USUARIO.github.io/dos-ramas/
# Genera qr.png (para el libro) y qr.svg. Necesita: pip install qrcode[pil]
import sys, qrcode, qrcode.image.svg
url = sys.argv[1] if len(sys.argv) > 1 else input('Dirección de la página: ').strip()
q = qrcode.QRCode(error_correction=qrcode.constants.ERROR_CORRECT_Q, box_size=20, border=4)
q.add_data(url); q.make(fit=True)
q.make_image(fill_color='black', back_color='white').save('qr.png')
qrcode.make(url, image_factory=qrcode.image.svg.SvgPathImage, error_correction=qrcode.constants.ERROR_CORRECT_Q).save('qr.svg')
print('Hecho: qr.png y qr.svg para', url)
