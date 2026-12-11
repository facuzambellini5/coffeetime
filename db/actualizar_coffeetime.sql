-- Actualiza el catálogo de demostración de coffeetime a una tienda multimarca.
-- Requiere el esquema completo: tabla `marca` y columna `articulo.idmarca`.
-- Si falta `marca`, esta actualización no sirve: importá db/recrear_dbventas_coffeetime.sql
-- (borra dbventas) o agregá la estructura de marca primero.
ALTER TABLE `usuario` MODIFY `clave` varchar(255) NOT NULL;
START TRANSACTION;

UPDATE `categoria` SET
  `nombre` = CASE `idcategoria`
    WHEN 1 THEN 'Café en grano' WHEN 2 THEN 'Café molido' WHEN 3 THEN 'Cápsulas'
    WHEN 4 THEN 'Café de especialidad' WHEN 5 THEN 'Accesorios'
    WHEN 8 THEN 'Métodos de preparación' WHEN 9 THEN 'Tazas y termos'
    WHEN 10 THEN 'Kits y regalos' WHEN 11 THEN 'Café saborizado'
    WHEN 12 THEN 'Café de filtro' WHEN 13 THEN 'Filtros y repuestos'
    WHEN 14 THEN 'Ofertas' ELSE `nombre` END
WHERE `idcategoria` IN (1,2,3,4,5,8,9,10,11,12,13,14);

INSERT INTO `marca` (`idmarca`,`nombre`,`descripcion`,`condicion`) VALUES
(1,'Cabrales','Café argentino de distintos orígenes y moliendas.',1),
(2,'Lavazza','Cafés italianos en grano y molidos.',1),
(3,'Nespresso','Cápsulas y máquinas para café espresso.',1),
(4,'Puerto Blest','Café de especialidad tostado en Argentina.',1),
(5,'Café Martínez','Café y formatos prácticos para preparar.',1),
(6,'Bodum','Prensas y utensilios para preparar café.',1),
(7,'Timemore','Molinillos y accesorios para café de filtro.',1),
(8,'Hario','Métodos y filtros para café de goteo.',1),
(9,'Bialetti','Cafeteras moka y accesorios italianos.',1),
(10,'Contigo','Vasos térmicos y recipientes para llevar.',1)
ON DUPLICATE KEY UPDATE `nombre`=VALUES(`nombre`),`descripcion`=VALUES(`descripcion`),`condicion`=1;

UPDATE `articulo` SET
  `idcategoria` = CASE `idarticulo` WHEN 1 THEN 1 WHEN 2 THEN 2 WHEN 3 THEN 3 WHEN 4 THEN 4 WHEN 5 THEN 12 WHEN 6 THEN 8 WHEN 7 THEN 5 WHEN 8 THEN 9 WHEN 9 THEN 13 WHEN 10 THEN 8 ELSE `idcategoria` END,
  `idmarca` = CASE `idarticulo` WHEN 1 THEN 1 WHEN 2 THEN 2 WHEN 3 THEN 3 WHEN 4 THEN 4 WHEN 5 THEN 5 WHEN 6 THEN 6 WHEN 7 THEN 7 WHEN 8 THEN 10 WHEN 9 THEN 8 WHEN 10 THEN 9 ELSE `idmarca` END,
  `codigo` = CASE `idarticulo` WHEN 1 THEN 'CT-CAF-250-01' WHEN 2 THEN 'CT-CAF-250-02' WHEN 3 THEN 'CT-CAP-10-03' WHEN 4 THEN 'CT-CAF-500-04' WHEN 5 THEN 'CT-DRP-05' WHEN 6 THEN 'CT-PRE-350-06' WHEN 7 THEN 'CT-MOL-07' WHEN 8 THEN 'CT-TAZ-08' WHEN 9 THEN 'CT-FIL-09' WHEN 10 THEN 'CT-MOK-10' ELSE `codigo` END,
  `nombre` = CASE `idarticulo` WHEN 1 THEN 'Café en grano Colombia 250 g' WHEN 2 THEN 'Lavazza Qualità Rossa molido 250 g' WHEN 3 THEN 'Nespresso Original cápsulas x 10' WHEN 4 THEN 'Puerto Blest Perú Cajamarca 500 g' WHEN 5 THEN 'Café Martínez Drip Bags x 5' WHEN 6 THEN 'Bodum French Press 350 ml' WHEN 7 THEN 'Timemore C2 molinillo manual' WHEN 8 THEN 'Contigo vaso térmico 350 ml' WHEN 9 THEN 'Hario V60 filtros tamaño 02 x 40' WHEN 10 THEN 'Bialetti Moka Express 3 tazas' ELSE `nombre` END,
  `descripcion` = CASE `idarticulo` WHEN 1 THEN 'Tueste medio, notas a caramelo y cítricos.' WHEN 2 THEN 'Mezcla italiana de sabor intenso y equilibrado.' WHEN 3 THEN 'Cápsulas de espresso para sistema Original.' WHEN 4 THEN 'Café de origen, tueste medio y perfil dulce.' WHEN 5 THEN 'Porciones individuales para preparar café de filtro.' WHEN 6 THEN 'Prensa francesa compacta para preparar dos tazas.' WHEN 7 THEN 'Molinillo manual compacto con ajuste de molienda.' WHEN 8 THEN 'Vaso reutilizable con tapa para llevar.' WHEN 9 THEN 'Filtros de papel para métodos de goteo.' WHEN 10 THEN 'Cafetera moka clásica para preparar en la cocina.' ELSE `descripcion` END,
  `imagen` = CASE `idarticulo` WHEN 1 THEN 'cabrales-colombia-250.svg' WHEN 2 THEN 'lavazza-rossa-molido.svg' WHEN 3 THEN 'nespresso-capsulas.svg' WHEN 4 THEN 'puerto-blest-peru.svg' WHEN 5 THEN 'martinez-drip-bags.svg' WHEN 6 THEN 'bodum-prensa.svg' WHEN 7 THEN 'timemore-molinillo.svg' WHEN 8 THEN 'contigo-termo.svg' WHEN 9 THEN 'hario-filtros.svg' WHEN 10 THEN 'bialetti-moka.svg' ELSE `imagen` END,
  `condicion` = 1
WHERE `idarticulo` BETWEEN 1 AND 10;

COMMIT;
