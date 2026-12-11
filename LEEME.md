# Página de aportaciones · Dos ramas, un mismo árbol

Qué hace: cualquier familiar abre el enlace (por el QR del libro), marca de quién habla, escribe un texto y/o adjunta fotos, PDF o Word. Llega a una carpeta privada. Tú lo lees en `admin.html`.

GitHub solo sirve la página. Para guardar lo que envíen hace falta un servicio de datos: he usado Supabase, que tiene plan gratuito. Los límites del plan gratuito y su política de pausa hay que comprobarlos en su web antes de publicar el QR.

## Puesta en marcha (30-40 minutos, sin programar)

1. **Supabase.** Crea una cuenta en supabase.com y un proyecto nuevo (región Europa).
2. **Reglas.** Menú *SQL Editor* → pega todo `supabase_setup.sql` → *Run*. Crea la tabla, la carpeta privada de archivos (límite 10 MB) y las reglas: todos pueden enviar, solo tú puedes leer.
3. **Tu usuario.** Menú *Authentication → Users → Add user*: tu correo y una contraseña. Es el que usarás en `admin.html`.
4. **Claves.** *Project Settings → API*: copia *Project URL* y la clave *anon public*. Pégalas en `config.js`. Opcional: pon tu correo en `EMAIL_FALLBACK` para que aparezca el botón «Mejor te lo mando por correo».
5. **GitHub.** Crea un repositorio público (por ejemplo `dos-ramas`), sube todos los archivos de esta carpeta y activa *Settings → Pages → Deploy from a branch → main / root*. La página queda en `https://TU_USUARIO.github.io/dos-ramas/`.
6. **Prueba.** Envía una aportación con una foto desde tu móvil. Entra en `…/admin.html` y comprueba que sale.
7. **QR.** `python3 make_qr.py https://TU_USUARIO.github.io/dos-ramas/` genera `qr.png` y `qr.svg`. Mételo en la última página del libro, con la dirección escrita debajo.

## Mantenimiento

- **Añadir o corregir personas:** edita `people.json` (nombre y una línea de detalle). Sale solo en la lista.
- **Leer lo recibido:** `admin.html` (correo y contraseña). Puedes marcar revisadas y descargar una tabla CSV. También lo ves en Supabase → *Table Editor* y *Storage*.
- **Spam:** hay un campo trampa y un límite de tamaño y tipo de archivo. Si llegara basura, se borra desde Supabase.

## Privacidad

- La lista pública de personas llega hasta los cuatro primos; no hay nombres de la generación siguiente.
- Los envíos no son públicos. La clave *anon* de `config.js` es pública por diseño: solo permite insertar.
- Aviso en la página: los datos de personas vivas, con su permiso.

## Alternativas si no quieres Supabase

Formspree o Web3Forms (formulario por correo; los archivos adjuntos suelen ser de pago) o un Google Form (obliga a los familiares a entrar con cuenta de Google). GitHub Issues solo admite texto y exige cuenta de GitHub.
