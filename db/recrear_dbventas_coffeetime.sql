-- RECREACIÓN DE LA BASE DE DATOS COFFEETIME.
-- DESTRUCTIVO: DROP DATABASE elimina todas las tablas y datos actuales de `dbventas`.
-- Exportá una copia desde phpMyAdmin antes de ejecutar este archivo.
DROP DATABASE IF EXISTS `dbventas`;
CREATE DATABASE `dbventas` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `dbventas`;
-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 04-10-2026 a las 13:28:16
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12
--
-- Catálogo de ejemplo adaptado a coffeetime (café y accesorios).

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `dbventas`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `articulo`
--

CREATE TABLE `articulo` (
  `idarticulo` int(11) NOT NULL,
  `idcategoria` int(11) NOT NULL,
  `idmarca` int(11) DEFAULT NULL,
  `codigo` varchar(50) DEFAULT NULL,
  `nombre` varchar(100) NOT NULL,
  `stock` int(11) NOT NULL,
  `descripcion` varchar(256) DEFAULT NULL,
  `imagen` varchar(50) DEFAULT NULL,
  `condicion` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `articulo`
--

INSERT INTO `articulo` (`idarticulo`, `idcategoria`, `idmarca`, `codigo`, `nombre`, `stock`, `descripcion`, `imagen`, `condicion`) VALUES
(1, 1, 1, 'CT-CAF-250-01', 'Café en grano Colombia 250 g', 39, 'Tueste medio, notas a caramelo y cítricos.', 'cabrales-colombia-250.svg', 1),
(2, 2, 2, 'CT-CAF-250-02', 'Lavazza Qualità Rossa molido 250 g', 18, 'Mezcla italiana de sabor intenso y equilibrado.', 'lavazza-rossa-molido.svg', 1),
(3, 3, 3, 'CT-CAP-10-03', 'Nespresso Original cápsulas x 10', 25, 'Cápsulas de espresso para sistema Original.', 'nespresso-capsulas.svg', 1),
(4, 4, 4, 'CT-CAF-500-04', 'Puerto Blest Perú Cajamarca 500 g', 12, 'Café de origen, tueste medio y perfil dulce.', 'puerto-blest-peru.svg', 1),
(5, 12, 5, 'CT-DRP-05', 'Café Martínez Drip Bags x 5', 9, 'Porciones individuales para preparar café de filtro.', 'martinez-drip-bags.svg', 1),
(6, 8, 6, 'CT-PRE-350-06', 'Bodum French Press 350 ml', 5, 'Prensa francesa compacta para preparar dos tazas.', 'bodum-prensa.svg', 1),
(7, 5, 7, 'CT-MOL-07', 'Timemore C2 molinillo manual', 5, 'Molinillo manual compacto con ajuste de molienda.', 'timemore-molinillo.svg', 1),
(8, 9, 10, 'CT-TAZ-08', 'Contigo vaso térmico 350 ml', 9, 'Vaso reutilizable con tapa para llevar.', 'contigo-termo.svg', 1),
(9, 13, 8, 'CT-FIL-09', 'Hario V60 filtros tamaño 02 x 40', 20, 'Filtros de papel para métodos de goteo.', 'hario-filtros.svg', 1),
(10, 8, 9, 'CT-MOK-10', 'Bialetti Moka Express 3 tazas', 4, 'Cafetera moka clásica para preparar en la cocina.', 'bialetti-moka.svg', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `idcategoria` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(256) DEFAULT NULL,
  `condicion` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`idcategoria`, `nombre`, `descripcion`, `condicion`) VALUES
(1, 'Café en grano', 'Cafés enteros para moler en casa.', 1),
(2, 'Café molido', 'Café listo para preparar.', 1),
(3, 'Cápsulas', 'Cápsulas y porciones individuales.', 1),
(4, 'Café de especialidad', 'Cafés de origen y microlotes.', 1),
(5, 'Accesorios', 'Elementos para preparar y disfrutar café.', 1),
(8, 'Métodos de preparación', 'Prensas, filtros y métodos manuales.', 1),
(9, 'Tazas y termos', 'Tazas, vasos y termos.', 1),
(10, 'Kits y regalos', 'Selecciones para regalar.', 1),
(11, 'Café saborizado', 'Mezclas y cafés con sabores.', 1),
(12, 'Café de filtro', 'Drip bags y filtros individuales.', 1),
(13, 'Filtros y repuestos', 'Repuestos y consumibles.', 1),
(14, 'Ofertas', 'Packs y productos destacados.', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_ingreso`
--

CREATE TABLE `detalle_ingreso` (
  `iddetalle_ingreso` int(11) NOT NULL,
  `idingreso` int(11) NOT NULL,
  `idarticulo` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_compra` decimal(11,2) NOT NULL,
  `precio_venta` decimal(11,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `detalle_ingreso`
--

INSERT INTO `detalle_ingreso` (`iddetalle_ingreso`, `idingreso`, `idarticulo`, `cantidad`, `precio_compra`, `precio_venta`) VALUES
(1, 7, 1, 10, 10.00, 20.00),
(2, 7, 2, 10, 10.00, 20.00),
(3, 8, 1, 10, 200.00, 300.00),
(4, 9, 1, 2, 8500.00, 12900.00),
(5, 10, 8, 10, 12000.00, 24900.00),
(6, 10, 9, 20, 3500.00, 8400.00),
(7, 11, 3, 10, 8500.00, 15900.00),
(8, 11, 5, 10, 5000.00, 9900.00),
(9, 12, 1, 5, 7200.00, 10900.00),
(10, 12, 2, 2, 7900.00, 11900.00),
(11, 13, 4, 12, 9000.00, 13500.00),
(12, 14, 6, 5, 18000.00, 28900.00),
(13, 15, 7, 5, 28000.00, 42900.00),
(14, 16, 10, 4, 23000.00, 35900.00);

-- Disparadores `detalle_ingreso`
--
DELIMITER $$
CREATE TRIGGER `tr_updStockIngreso` AFTER INSERT ON `detalle_ingreso` FOR EACH ROW BEGIN
 UPDATE articulo SET stock = stock + NEW.cantidad 
 WHERE articulo.idarticulo = NEW.idarticulo;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_venta`
--

CREATE TABLE `detalle_venta` (
  `iddetalle_venta` int(11) NOT NULL,
  `idventa` int(11) NOT NULL,
  `idarticulo` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_venta` decimal(11,2) NOT NULL,
  `descuento` decimal(11,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `detalle_venta`
--

INSERT INTO `detalle_venta` (`iddetalle_venta`, `idventa`, `idarticulo`, `cantidad`, `precio_venta`, `descuento`) VALUES
(1, 1, 1, 1, 10900.00, 0.00),
(2, 1, 2, 1, 11900.00, 0.00),
(3, 2, 3, 1, 15900.00, 0.00),
(4, 3, 3, 1, 15900.00, 500.00),
(5, 4, 1, 2, 10900.00, 0.00),
(6, 4, 2, 1, 11900.00, 0.00),
(7, 5, 1, 1, 10900.00, 0.00),
(8, 6, 1, 2, 10900.00, 0.00),
(9, 6, 2, 1, 11900.00, 0.00),
(10, 7, 8, 1, 24900.00, 1000.00),
(11, 8, 2, 1, 11900.00, 0.00),
(12, 9, 5, 1, 9900.00, 500.00),
(13, 9, 3, 1, 15900.00, 0.00),
(14, 10, 1, 1, 10900.00, 0.00),
(15, 11, 1, 1, 10900.00, 0.00),
(16, 12, 3, 2, 15900.00, 0.00);

-- Disparadores `detalle_venta`
--
DELIMITER $$
CREATE TRIGGER `tr_updStockVenta` AFTER INSERT ON `detalle_venta` FOR EACH ROW BEGIN
 UPDATE articulo SET stock = stock - NEW.cantidad 
 WHERE articulo.idarticulo = NEW.idarticulo;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ingreso`
--

CREATE TABLE `ingreso` (
  `idingreso` int(11) NOT NULL,
  `idproveedor` int(11) NOT NULL,
  `idusuario` int(11) NOT NULL,
  `tipo_comprobante` varchar(20) NOT NULL,
  `serie_comprobante` varchar(7) DEFAULT NULL,
  `num_comprobante` varchar(10) NOT NULL,
  `fecha_hora` datetime NOT NULL,
  `impuesto` decimal(4,2) NOT NULL,
  `total_compra` decimal(11,2) NOT NULL,
  `estado` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `ingreso`
--

INSERT INTO `ingreso` (`idingreso`, `idproveedor`, `idusuario`, `tipo_comprobante`, `serie_comprobante`, `num_comprobante`, `fecha_hora`, `impuesto`, `total_compra`, `estado`) VALUES
(1, 1, 3, 'Boleta', '0001', '0000222222', '2019-01-21 00:00:00', 0.00, 500.00, 'Anulado'),
(2, 1, 3, 'Boleta', '33333', '33333', '2019-01-21 00:00:00', 0.00, 144.00, 'Anulado'),
(3, 1, 3, 'Boleta', '0001111', '0000011111', '2019-01-21 00:00:00', 0.00, 100.00, 'Anulado'),
(4, 1, 3, 'Boleta', '2222', '2222', '2019-01-22 00:00:00', 0.00, 100.00, 'Anulado'),
(5, 1, 3, 'Boleta', '44', '444', '2019-01-22 00:00:00', 40.00, 4.00, 'Anulado'),
(6, 1, 3, 'Boleta', '111', '111', '2019-01-22 00:00:00', 0.00, 10.00, 'Anulado'),
(7, 1, 3, 'Boleta', '555', '55555', '2019-01-22 00:00:00', 0.00, 200.00, 'Aceptado'),
(8, 1, 3, 'Boleta', '4444', '44444', '2019-01-26 00:00:00', 0.00, 2000.00, 'Aceptado'),
(9, 6, 3, 'Boleta', '0001', '000021245', '2026-09-02 00:00:00', 21.00, 17000.00, 'Aceptado'),
(10, 8, 1, 'Factura', '0001', '000212332', '2026-09-06 00:00:00', 21.00, 190000.00, 'Aceptado'),
(11, 6, 1, 'Factura', '0001', '00002325', '2026-09-06 00:00:00', 21.00, 135000.00, 'Aceptado'),
(12, 11, 1, 'Factura', '0001', '00001245', '2026-09-07 00:00:00', 21.00, 51800.00, 'Aceptado'),
(13, 6, 1, 'Factura', '0001', 'CT-0013', '2026-10-05 00:00:00', 21.00, 108000.00, 'Aceptado'),
(14, 7, 1, 'Factura', '0001', 'CT-0014', '2026-10-06 00:00:00', 21.00, 90000.00, 'Aceptado'),
(15, 7, 1, 'Factura', '0001', 'CT-0015', '2026-10-07 00:00:00', 21.00, 140000.00, 'Aceptado'),
(16, 7, 1, 'Factura', '0001', 'CT-0016', '2026-10-08 00:00:00', 21.00, 92000.00, 'Aceptado');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `marca`  (NUEVA)
--

CREATE TABLE `marca` (
  `idmarca` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(256) DEFAULT NULL,
  `condicion` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `marca`
--

INSERT INTO `marca` (`idmarca`, `nombre`, `descripcion`, `condicion`) VALUES
(1, 'Cabrales', 'Café argentino de distintos orígenes y moliendas.', 1),
(2, 'Lavazza', 'Cafés italianos en grano y molidos.', 1),
(3, 'Nespresso', 'Cápsulas y máquinas para café espresso.', 1),
(4, 'Puerto Blest', 'Café de especialidad tostado en Argentina.', 1),
(5, 'Café Martínez', 'Café y formatos prácticos para preparar.', 1),
(6, 'Bodum', 'Prensas y utensilios para preparar café.', 1),
(7, 'Timemore', 'Molinillos y accesorios para café de filtro.', 1),
(8, 'Hario', 'Métodos y filtros para café de goteo.', 1),
(9, 'Bialetti', 'Cafeteras moka y accesorios italianos.', 1),
(10, 'Contigo', 'Vasos térmicos y recipientes para llevar.', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `permiso`
--

CREATE TABLE `permiso` (
  `idpermiso` int(11) NOT NULL,
  `nombre` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `permiso`
--

INSERT INTO `permiso` (`idpermiso`, `nombre`) VALUES
(1, 'Escritorio'),
(2, 'Almacen'),
(3, 'Compras'),
(4, 'Ventas'),
(5, 'Acceso'),
(6, 'Consulta Compras'),
(7, 'Consulta Ventas');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `persona`
--

CREATE TABLE `persona` (
  `idpersona` int(11) NOT NULL,
  `tipo_persona` varchar(20) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `tipo_documento` varchar(20) DEFAULT NULL,
  `num_documento` varchar(20) DEFAULT NULL,
  `direccion` varchar(70) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `persona`
--

INSERT INTO `persona` (`idpersona`, `tipo_persona`, `nombre`, `tipo_documento`, `num_documento`, `direccion`, `telefono`, `email`) VALUES
(1, 'Proveedor', 'Comercial de Café Sur SRL', 'CUIT', '30-71000001-2', 'Av. San Martín 1450, Buenos Aires', '011-4100-1001', 'ventas@cafesur.test'),
(2, 'Proveedor', 'Tostadero La Quebrada', 'CUIT', '30-71000002-0', 'Belgrano 820, Salta', '0387-410-1002', 'pedidos@quebrada.test'),
(3, 'Proveedor', 'Distribuidora Aroma SRL', 'CUIT', '30-71000003-9', 'Mitre 355, Córdoba', '0351-410-1003', 'ventas@aroma.test'),
(4, 'Cliente', 'Agustín Torres', 'DNI', '30000004', 'San Juan 450, Rosario', '0341-410-1004', 'agustin.torres@example.test'),
(5, 'Cliente', 'Martina López', 'DNI', '30000005', 'Aráoz 1250, CABA', '011-4100-1005', 'martina.lopez@example.test'),
(6, 'Proveedor', 'Café de Altura Andina SA', 'CUIT', '30-71000006-6', 'Belgrano 920, Mendoza', '0261-410-1006', 'comercial@altura.test'),
(7, 'Proveedor', 'Insumos Barista SRL', 'CUIT', '30-71000007-4', 'Av. Colón 1770, Córdoba', '0351-410-1007', 'pedidos@barista.test'),
(8, 'Proveedor', 'Envases y Filtros SRL', 'CUIT', '30-71000008-2', 'Lima 640, CABA', '011-4100-1008', 'ventas@envases.test'),
(9, 'Cliente', 'Nicolás Pereyra', 'DNI', '30000009', 'Italia 780, La Plata', '0221-410-1009', 'nicolas.pereyra@example.test'),
(10, 'Cliente', 'Julieta Acosta', 'DNI', '30000010', 'Rivadavia 320, Santa Fe', '0342-410-1010', 'julieta.acosta@example.test'),
(11, 'Proveedor', 'Distribuidora Café Norte', 'CUIT', '30-71000011-1', 'San Martín 225, Resistencia', '0362-410-1011', 'ventas@cafenorte.test');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `idusuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `tipo_documento` varchar(20) NOT NULL,
  `num_documento` varchar(20) NOT NULL,
  `direccion` varchar(70) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `cargo` varchar(20) DEFAULT NULL,
  `login` varchar(20) NOT NULL,
  `clave` varchar(255) NOT NULL,
  `imagen` varchar(50) NOT NULL,
  `condicion` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`idusuario`, `nombre`, `tipo_documento`, `num_documento`, `direccion`, `telefono`, `email`, `cargo`, `login`, `clave`, `imagen`, `condicion`) VALUES
(1, 'Administración coffeetime', 'DNI', '30000001', 'Buenos Aires', '', 'admin@coffeetime.test', 'Administrador', 'admin', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', '', 1),
(2, 'Leonardo Sosa', 'DNI', '30000002', '', '', 'leonardo@coffeetime.test', 'Inactivo', 'leonardo', '3102859ebaa2353c02b91c7783b32ef43820318a7d547e049ae2356d2728ab2b', '', 0),
(3, 'Camila Fernández', 'DNI', '30000003', 'Buenos Aires', '011-4100-2003', 'camila@coffeetime.test', 'Encargada', 'camila', '3102859ebaa2353c02b91c7783b32ef43820318a7d547e049ae2356d2728ab2b', '', 1),
(4, 'Mariana Suárez', 'DNI', '30000004', '', '', 'mariana@coffeetime.test', 'Inactivo', 'mariana', '3102859ebaa2353c02b91c7783b32ef43820318a7d547e049ae2356d2728ab2b', '', 0),
(5, 'Nicolás Benítez', 'DNI', '30000005', '', '', 'nicolas@coffeetime.test', 'Inactivo', 'nicolasb', '3102859ebaa2353c02b91c7783b32ef43820318a7d547e049ae2356d2728ab2b', '', 0),
(7, 'Tomás Rivas', 'DNI', '30000007', 'Córdoba', '0351-410-2007', 'tomas@coffeetime.test', 'Compras', 'tomas', '3102859ebaa2353c02b91c7783b32ef43820318a7d547e049ae2356d2728ab2b', '', 1),
(8, 'Florencia Gil', 'DNI', '30000008', '', '', 'florencia@coffeetime.test', 'Inactivo', 'florencia', '3102859ebaa2353c02b91c7783b32ef43820318a7d547e049ae2356d2728ab2b', '', 0),
(9, 'Valentina Cruz', 'DNI', '30000009', 'Rosario', '0341-410-2009', 'valentina@coffeetime.test', 'Encargada', 'valentina', '3102859ebaa2353c02b91c7783b32ef43820318a7d547e049ae2356d2728ab2b', '', 1),
(10, 'Bruno Medina', 'DNI', '30000010', 'La Plata', '0221-410-2010', 'bruno@coffeetime.test', 'Ventas', 'bruno', '3102859ebaa2353c02b91c7783b32ef43820318a7d547e049ae2356d2728ab2b', '', 1),
(11, 'Sofía Morales', 'DNI', '30000011', 'Resistencia', '0362-410-2011', 'sofia@coffeetime.test', 'Ventas', 'sofia', '3102859ebaa2353c02b91c7783b32ef43820318a7d547e049ae2356d2728ab2b', '', 1);-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_permiso`
--

CREATE TABLE `usuario_permiso` (
  `idusuario_permiso` int(11) NOT NULL,
  `idusuario` int(11) NOT NULL,
  `idpermiso` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `usuario_permiso`
--

INSERT INTO `usuario_permiso` (`idusuario_permiso`, `idusuario`, `idpermiso`) VALUES
(12, 7, 1),
(13, 7, 2),
(14, 7, 3),
(24, 3, 1),
(25, 3, 2),
(26, 3, 3),
(27, 3, 4),
(28, 3, 5),
(29, 3, 6),
(30, 3, 7),
(57, 1, 1),
(58, 1, 2),
(59, 1, 3),
(60, 1, 4),
(61, 1, 5),
(62, 1, 6),
(63, 1, 7),
(64, 9, 1),
(65, 9, 2),
(66, 9, 3),
(67, 9, 4),
(68, 9, 5),
(69, 9, 6),
(70, 9, 7),
(71, 10, 1),
(72, 10, 2),
(73, 10, 4),
(74, 10, 7),
(79, 11, 1),
(80, 11, 2),
(81, 11, 4),
(82, 11, 7);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `venta`
--

CREATE TABLE `venta` (
  `idventa` int(11) NOT NULL,
  `idcliente` int(11) NOT NULL,
  `idusuario` int(11) NOT NULL,
  `tipo_comprobante` varchar(20) NOT NULL,
  `serie_comprobante` varchar(7) DEFAULT NULL,
  `num_comprobante` varchar(10) NOT NULL,
  `fecha_hora` datetime NOT NULL,
  `impuesto` decimal(4,2) NOT NULL,
  `total_venta` decimal(11,2) NOT NULL,
  `estado` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `venta`
--

INSERT INTO `venta` (`idventa`, `idcliente`, `idusuario`, `tipo_comprobante`, `serie_comprobante`, `num_comprobante`, `fecha_hora`, `impuesto`, `total_venta`, `estado`) VALUES
(1, 5, 3, 'Boleta', '0001', '00001111|', '2019-01-23 00:00:00', 0.00, 22800.00, 'Aceptado'),
(2, 5, 3, 'Boleta', '555', '5555', '2019-01-26 00:00:00', 0.00, 15900.00, 'Aceptado'),
(3, 5, 3, 'Boleta', '0001', '000022222', '2019-02-08 00:00:00', 0.00, 15400.00, 'Aceptado'),
(4, 5, 3, 'Factura', '0002', '00004444', '2019-02-12 00:00:00', 18.00, 33700.00, 'Aceptado'),
(5, 5, 3, 'Factura', '0008', '000011111', '2019-02-14 00:00:00', 18.00, 10900.00, 'Aceptado'),
(6, 5, 1, 'Boleta', '0001', '00022222', '2019-05-22 00:00:00', 0.00, 33700.00, 'Aceptado'),
(7, 9, 1, 'Factura', '0001', '000021245', '2026-09-06 00:00:00', 21.00, 23900.00, 'Aceptado'),
(8, 9, 10, 'Ticket', '0001', '2225147', '2026-09-06 00:00:00', 21.00, 11900.00, 'Aceptado'),
(9, 9, 10, 'Boleta', '0001', '2215475', '2026-09-06 00:00:00', 21.00, 25300.00, 'Aceptado'),
(10, 5, 10, 'Factura', '0001', '00001245', '2026-09-06 00:00:00', 21.00, 10900.00, 'Aceptado'),
(11, 10, 11, 'Factura', '0001', '00002145', '2026-09-07 00:00:00', 21.00, 10900.00, 'Aceptado'),
(12, 9, 11, 'Ticket', '0004', '000124578', '2026-09-07 00:00:00', 21.00, 31800.00, 'Aceptado');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `articulo`
--
ALTER TABLE `articulo`
  ADD PRIMARY KEY (`idarticulo`),
  ADD UNIQUE KEY `nombre_UNIQUE` (`nombre`),
  ADD KEY `fk_articulo_categoria_idx` (`idcategoria`),
  ADD KEY `fk_articulo_marca_idx` (`idmarca`);

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`idcategoria`),
  ADD UNIQUE KEY `nombre_UNIQUE` (`nombre`);

--
-- Indices de la tabla `detalle_ingreso`
--
ALTER TABLE `detalle_ingreso`
  ADD PRIMARY KEY (`iddetalle_ingreso`),
  ADD KEY `fk_detalle_ingreso_ingreso_idx` (`idingreso`),
  ADD KEY `fk_detalle_ingreso_articulo_idx` (`idarticulo`);

--
-- Indices de la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  ADD PRIMARY KEY (`iddetalle_venta`),
  ADD KEY `fk_detalle_venta_venta_idx` (`idventa`),
  ADD KEY `fk_detalle_venta_articulo_idx` (`idarticulo`);

--
-- Indices de la tabla `ingreso`
--
ALTER TABLE `ingreso`
  ADD PRIMARY KEY (`idingreso`),
  ADD KEY `fk_ingreso_persona_idx` (`idproveedor`),
  ADD KEY `fk_ingreso_usuario_idx` (`idusuario`);

--
-- Indices de la tabla `marca`
--
ALTER TABLE `marca`
  ADD PRIMARY KEY (`idmarca`),
  ADD UNIQUE KEY `nombre_UNIQUE` (`nombre`);

--
-- Indices de la tabla `permiso`
--
ALTER TABLE `permiso`
  ADD PRIMARY KEY (`idpermiso`);

--
-- Indices de la tabla `persona`
--
ALTER TABLE `persona`
  ADD PRIMARY KEY (`idpersona`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`idusuario`),
  ADD UNIQUE KEY `login_UNIQUE` (`login`);

--
-- Indices de la tabla `usuario_permiso`
--
ALTER TABLE `usuario_permiso`
  ADD PRIMARY KEY (`idusuario_permiso`),
  ADD KEY `fk_usuario_permiso_permiso_idx` (`idpermiso`),
  ADD KEY `fk_usuario_permiso_usuario_idx` (`idusuario`);

--
-- Indices de la tabla `venta`
--
ALTER TABLE `venta`
  ADD PRIMARY KEY (`idventa`),
  ADD KEY `fk_venta_persona_idx` (`idcliente`),
  ADD KEY `fk_venta_usuario_idx` (`idusuario`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `articulo`
--
ALTER TABLE `articulo`
  MODIFY `idarticulo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `idcategoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `detalle_ingreso`
--
ALTER TABLE `detalle_ingreso`
  MODIFY `iddetalle_ingreso` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  MODIFY `iddetalle_venta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `ingreso`
--
ALTER TABLE `ingreso`
  MODIFY `idingreso` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `marca`
--
ALTER TABLE `marca`
  MODIFY `idmarca` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `permiso`
--
ALTER TABLE `permiso`
  MODIFY `idpermiso` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `persona`
--
ALTER TABLE `persona`
  MODIFY `idpersona` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `idusuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `usuario_permiso`
--
ALTER TABLE `usuario_permiso`
  MODIFY `idusuario_permiso` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- AUTO_INCREMENT de la tabla `venta`
--
ALTER TABLE `venta`
  MODIFY `idventa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `articulo`
--
ALTER TABLE `articulo`
  ADD CONSTRAINT `fk_articulo_categoria` FOREIGN KEY (`idcategoria`) REFERENCES `categoria` (`idcategoria`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_articulo_marca` FOREIGN KEY (`idmarca`) REFERENCES `marca` (`idmarca`) ON DELETE NO ACTION ON UPDATE NO ACTION;


--
-- Filtros para la tabla `detalle_ingreso`
--
ALTER TABLE `detalle_ingreso`
  ADD CONSTRAINT `fk_detalle_ingreso_articulo` FOREIGN KEY (`idarticulo`) REFERENCES `articulo` (`idarticulo`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_detalle_ingreso_ingreso` FOREIGN KEY (`idingreso`) REFERENCES `ingreso` (`idingreso`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  ADD CONSTRAINT `fk_detalle_venta_articulo` FOREIGN KEY (`idarticulo`) REFERENCES `articulo` (`idarticulo`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_detalle_venta_venta` FOREIGN KEY (`idventa`) REFERENCES `venta` (`idventa`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `ingreso`
--
ALTER TABLE `ingreso`
  ADD CONSTRAINT `fk_ingreso_persona` FOREIGN KEY (`idproveedor`) REFERENCES `persona` (`idpersona`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_ingreso_usuario` FOREIGN KEY (`idusuario`) REFERENCES `usuario` (`idusuario`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `usuario_permiso`
--
ALTER TABLE `usuario_permiso`
  ADD CONSTRAINT `fk_usuario_permiso_permiso` FOREIGN KEY (`idpermiso`) REFERENCES `permiso` (`idpermiso`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_usuario_permiso_usuario` FOREIGN KEY (`idusuario`) REFERENCES `usuario` (`idusuario`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `venta`
--
ALTER TABLE `venta`
  ADD CONSTRAINT `fk_venta_persona` FOREIGN KEY (`idcliente`) REFERENCES `persona` (`idpersona`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_venta_usuario` FOREIGN KEY (`idusuario`) REFERENCES `usuario` (`idusuario`) ON DELETE NO ACTION ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;



