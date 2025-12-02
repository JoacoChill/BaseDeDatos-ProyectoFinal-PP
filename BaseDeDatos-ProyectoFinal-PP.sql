-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         10.4.32-MariaDB - mariadb.org binary distribution
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.13.0.7147
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para proyecto
CREATE DATABASE IF NOT EXISTS `proyecto` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `proyecto`;

-- Volcando estructura para tabla proyecto.carrito
CREATE TABLE IF NOT EXISTS `carrito` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) NOT NULL,
  `estado` enum('abierto','cerrado') DEFAULT 'abierto',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `carrito_usuario` (`id_usuario`),
  CONSTRAINT `carrito_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla proyecto.carrito: ~2 rows (aproximadamente)
INSERT INTO `carrito` (`id`, `id_usuario`, `estado`) VALUES
	(5, 12, 'abierto'),
	(7, 17, 'abierto');

-- Volcando estructura para tabla proyecto.compras
CREATE TABLE IF NOT EXISTS `compras` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  `total` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `compras_usuario` (`id_usuario`),
  CONSTRAINT `compras_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla proyecto.compras: ~5 rows (aproximadamente)
INSERT INTO `compras` (`id`, `id_usuario`, `fecha`, `total`) VALUES
	(14, 12, '2025-11-30 19:31:09', 4940.00),
	(15, 12, '2025-11-30 21:50:47', 4250.00),
	(16, 17, '2025-12-02 17:06:18', 7180.00),
	(17, 17, '2025-12-02 18:19:17', 4200.00),
	(18, 17, '2025-12-02 18:27:37', 4200.00);

-- Volcando estructura para tabla proyecto.detalles_carrito
CREATE TABLE IF NOT EXISTS `detalles_carrito` (
  `id_detalle_carrito` int(11) NOT NULL AUTO_INCREMENT,
  `id_carrito` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_detalle_carrito`) USING BTREE,
  KEY `detallecar_carrito` (`id_carrito`),
  KEY `detallecar_producto` (`id_producto`),
  CONSTRAINT `detallecar_carrito` FOREIGN KEY (`id_carrito`) REFERENCES `carrito` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `detallecar_producto` FOREIGN KEY (`id_producto`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=71 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla proyecto.detalles_carrito: ~3 rows (aproximadamente)
INSERT INTO `detalles_carrito` (`id_detalle_carrito`, `id_carrito`, `id_producto`, `cantidad`, `precio_unitario`) VALUES
	(52, 5, 4, 1, 1780.00),
	(63, 5, 16, 1, 1300.00),
	(64, 5, 15, 1, 2900.00);

-- Volcando estructura para tabla proyecto.detalles_compra
CREATE TABLE IF NOT EXISTS `detalles_compra` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_compra` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `detallecom_compra` (`id_compra`),
  KEY `detallecom_producto` (`id_producto`),
  CONSTRAINT `detallecom_compra` FOREIGN KEY (`id_compra`) REFERENCES `compras` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `detallecom_producto` FOREIGN KEY (`id_producto`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla proyecto.detalles_compra: ~9 rows (aproximadamente)
INSERT INTO `detalles_compra` (`id`, `id_compra`, `id_producto`, `cantidad`, `precio_unitario`, `subtotal`) VALUES
	(30, 14, 3, 2, 2470.00, 4940.00),
	(31, 15, 4, 1, 1780.00, 1780.00),
	(32, 15, 3, 1, 2470.00, 2470.00),
	(33, 16, 4, 1, 1780.00, 1780.00),
	(34, 16, 2, 1, 5400.00, 5400.00),
	(35, 17, 16, 1, 1300.00, 1300.00),
	(36, 17, 15, 1, 2900.00, 2900.00),
	(37, 18, 16, 1, 1300.00, 1300.00),
	(38, 18, 15, 1, 2900.00, 2900.00);

-- Volcando estructura para tabla proyecto.favoritos
CREATE TABLE IF NOT EXISTS `favoritos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `favoritos_producto` (`id_producto`),
  KEY `favoritos_usuario` (`id_usuario`),
  CONSTRAINT `favoritos_producto` FOREIGN KEY (`id_producto`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `favoritos_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla proyecto.favoritos: ~0 rows (aproximadamente)

-- Volcando estructura para tabla proyecto.products
CREATE TABLE IF NOT EXISTS `products` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `imagen` longblob NOT NULL,
  `creado` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `stock` int(11) NOT NULL DEFAULT 0,
  `disponibilidad` tinyint(1) NOT NULL DEFAULT 1,
  `descuento` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla proyecto.products: ~12 rows (aproximadamente)
INSERT INTO `products` (`id`, `nombre`, `descripcion`, `precio`, `imagen`, `creado`, `stock`, `disponibilidad`, `descuento`) VALUES
	(1, 'Surtido Bagley', 'Galletitas Surtido Bagley 400 Gr', 3045.00, _binary 0x363932386563353633636634665f3834363337322d313230302d6175746f2e77656270, '2025-12-02 17:59:26', 10, 1, 15),
	(2, 'Aceite Natura', 'Aceite De Girasol Natura 900 Ml', 5400.00, _binary 0x363932386564333633313531315f3638373639352d313230302d6175746f2e77656270, '2025-11-30 20:22:31', 10, 1, 0),
	(3, 'Mayonesa Natura', 'Aderezo Mayonesa 475 Gr Natura', 2470.00, _binary 0x322e77656270, '2025-12-02 17:58:10', 10, 1, 0),
	(4, 'Traviata', 'Galletitas Traviata X540g', 1780.00, _binary 0x363932376332353664303862635f332e77656270, '2025-12-02 17:57:33', 10, 1, 20),
	(7, 'Playadito', 'Yerba Mate Playadito Suave 1 Kg', 4675.00, _binary 0x363932663232376432383634362e77656270, '2025-12-02 18:01:27', 10, 1, 20),
	(9, 'Cachafaz', 'Galletitas Integral Avena Con Chips De Chocolate 225 Gr Cachafaz', 3800.00, _binary 0x363932663234393631663233312e77656270, '2025-12-02 17:58:28', 10, 1, 15),
	(10, 'Café La Virginia', 'Café Molido La Virginia 500 Gr', 9875.00, _binary 0x363932663235303965386633652e77656270, '2025-12-02 18:00:44', 10, 1, 0),
	(11, 'Sonrisas', '\r\n\r\nGalletitas Frambuesa Sonrisas 324 Gr', 3650.00, _binary 0x363932663235363537633938382e77656270, '2025-12-02 17:58:57', 10, 0, 20),
	(12, 'Taragui', 'Te Sin Filtro Diamantado Taragui 50 Saquitos', 2100.00, _binary 0x363932663235643933636531632e77656270, '2025-12-02 17:54:14', 10, 0, 0),
	(13, 'Harina Pureza', 'Harina Para Pizza Pureza 1 Kg', 2100.00, _binary 0x363932663236313731623130342e77656270, '2025-12-02 17:47:03', 10, 0, 0),
	(15, 'Rex', 'Galletitas Rex 225 Gr', 2900.00, _binary 0x363932663236653832303366322e77656270, '2025-12-02 17:50:32', 10, 1, 0),
	(16, '9 de oroo', 'Bizcochos Agridulces 9 De Oro 200 Gr', 1300.00, _binary 0x363932663238343531623032652e77656270, '2025-12-02 18:54:53', 10, 1, 0);

-- Volcando estructura para tabla proyecto.tickets
CREATE TABLE IF NOT EXISTS `tickets` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_compra` int(11) NOT NULL,
  `numero_ticket` varchar(50) NOT NULL,
  `pdf_path` varchar(50) DEFAULT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `numero_ticket` (`numero_ticket`),
  KEY `tickets_compra` (`id_compra`),
  CONSTRAINT `tickets_compra` FOREIGN KEY (`id_compra`) REFERENCES `compras` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla proyecto.tickets: ~5 rows (aproximadamente)
INSERT INTO `tickets` (`id`, `id_compra`, `numero_ticket`, `pdf_path`, `fecha`) VALUES
	(14, 14, 'TCK-2025-000014', 'C:\\xampp\\htdocs\\api_proyecto\\controllers/../public', '2025-11-30 19:31:09'),
	(15, 15, 'TCK-2025-000015', 'C:\\xampp\\htdocs\\api_proyecto\\controllers/../public', '2025-11-30 21:50:47'),
	(16, 16, 'TCK-2025-000016', 'C:\\xampp\\htdocs\\api_proyecto\\controllers/../public', '2025-12-02 17:06:18'),
	(17, 17, 'TCK-2025-000017', 'C:\\xampp\\htdocs\\api_proyecto\\controllers/../public', '2025-12-02 18:19:17'),
	(18, 18, 'TCK-2025-000018', 'C:\\xampp\\htdocs\\api_proyecto\\controllers/../public', '2025-12-02 18:27:37');

-- Volcando estructura para tabla proyecto.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(250) NOT NULL,
  `rol` enum('user','admin') NOT NULL DEFAULT 'user',
  `token` text DEFAULT NULL,
  `creado` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla proyecto.users: ~2 rows (aproximadamente)
INSERT INTO `users` (`id`, `nombre`, `email`, `password`, `rol`, `token`, `creado`) VALUES
	(12, 'admin', 'admin@gmail.com', '$2y$10$m9Z/lGXFwJTGxMmOIJqzduHRvfZdc/H4.7qjS/OABw8HOi/Z4cn.a', 'admin', '9196763a164b711679b16902051255e8', '2025-11-26 23:10:49'),
	(17, 'Joaquin Uribe  ', 'joaquin@gmail.com', '$2y$10$4NICAMrn1JLR5Bw7XFff4ObANOwmwYg0gSh5l.17V7KnUtPoyS.rW', 'user', '61282483e96000d3f8584f656023a13d', '2025-12-02 14:04:33');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
