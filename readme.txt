coffeetime — tienda online de café y accesorios

Base existente que vas a descartar y recrear: exportá primero una copia y luego importá db/recrear_dbventas_coffeetime.sql desde phpMyAdmin. Ese archivo ELIMINA dbventas y la crea de nuevo con el esquema completo, incluido `marca`, y datos de ejemplo ficticios.

Instalación nueva: crear una base vacía llamada dbventas e importar db/dbventas.sql.
No uses db/actualizar_coffeetime.sql si a tu base le falta la tabla `marca`.
Para una base existente con `marca`, ejecutá db/actualizar_coffeetime.sql para actualizar las categorías, marcas y productos de ejemplo. Los datos de tueste, origen y preparación del café se cargan en la descripción del artículo.
La conexión acepta DB_HOST, DB_NAME, DB_USERNAME y DB_PASSWORD como variables de entorno.

Acceso inicial: admin / admin. Usuarios de demostración activos: camila, tomas, valentina, bruno y sofia; contraseña para todos: cafe123. Cambiá las claves antes de usar fuera de pruebas.
Los datos personales y de contacto del catálogo son ficticios y usan dominios .test.

Las imágenes iniciales de los 10 productos son ilustraciones SVG creadas para esta demo y están en files/articulos. El panel acepta fotografías JPG, PNG o WebP para reemplazarlas. Las marcas del catálogo son marcas de ejemplo; verificá modelos y precios antes de venderlos.

