-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 25-11-2026 a las 23:27:49
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `ticket_system_dar`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `archivoadjunto`
--

CREATE TABLE `archivoadjunto` (
  `Id_archivo` int(11) NOT NULL,
  `Id_ticket` int(11) DEFAULT NULL,
  `Id_minuta` int(11) DEFAULT NULL,
  `Folio` varchar(50) NOT NULL,
  `Nombre_original` varchar(255) NOT NULL,
  `Nombre_guardado` varchar(255) NOT NULL,
  `Ruta` varchar(512) NOT NULL,
  `Tipo` varchar(100) DEFAULT NULL,
  `Tamanio_bytes` int(11) DEFAULT NULL,
  `Fecha_carga` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `archivoadjunto`
--

INSERT INTO `archivoadjunto` (`Id_archivo`, `Id_ticket`, `Id_minuta`, `Folio`, `Nombre_original`, `Nombre_guardado`, `Ruta`, `Tipo`, `Tamanio_bytes`, `Fecha_carga`) VALUES
(1, 2, NULL, 'TKT-2026-34447', 'Interfaces (1).pdf', '6a9b1f585c3f7.pdf', 'uploads/TKT-2026-34447/6a9b1f585c3f7.pdf', 'application/pdf', 3841989, '2026-09-04 13:43:20'),
(2, 3, NULL, 'TKT-2026-51526', 'Interfaces (1).pdf', '6a9b1fb831780.pdf', 'uploads/TKT-2026-51526/6a9b1fb831780.pdf', 'application/pdf', 3841989, '2026-09-04 13:44:56'),
(3, 8, NULL, 'TKT-2026-91756', 'Interfaces (1).pdf', '6a9b205b7656b.pdf', 'uploads/TKT-2026-91756/6a9b205b7656b.pdf', 'application/pdf', 3841989, '2026-09-04 13:47:39'),
(4, 10, NULL, 'TKT-2026-81109', 'Interfaces (1).pdf', '6a9b23c0517c3.pdf', 'uploads/TKT-2026-81109/6a9b23c0517c3.pdf', 'application/pdf', 3841989, '2026-09-04 14:02:08'),
(5, 14, NULL, 'TKT-2026-50981', 'Diseño sin título (1).pdf', '6a9b4889b0a50.pdf', 'uploads/TKT-2026-50981/6a9b4889b0a50.pdf', 'application/pdf', 1480442, '2026-09-04 16:39:05'),
(6, 17, NULL, 'TKT-2026-09-18-4485', 'CONSTANCIA DE NO ADEUDO.pdf', '6aad9f1559f7b.pdf', 'tikets/TKT-2026-09-18-4485/6aad9f1559f7b.pdf', 'application/pdf', 168095, '2026-09-18 14:29:09'),
(7, 17, NULL, 'TKT-2026-09-18-4485', 'RECIBO UAEH (6).pdf', '6aada01b6f210.pdf', 'tikets/TKT-2026-09-18-4485/6aada01b6f210.pdf', 'application/pdf', 64531, '2026-09-18 14:33:31'),
(8, 18, NULL, 'TKT-2026-09-18-3244', 'PHPMailer-7.1.1.zip', '6aadb18439551.zip', 'tikets/TKT-2026-09-18-3244/6aadb18439551.zip', 'application/x-zip-compressed', 155509, '2026-09-18 15:47:48'),
(9, 19, NULL, 'TKT-2026-09-18-8362', 'PHPMailer-7.1.1.zip', '6aadb1c022745.zip', 'tikets/TKT-2026-09-18-8362/6aadb1c022745.zip', 'application/x-zip-compressed', 155509, '2026-09-18 15:48:48'),
(10, 20, NULL, 'TKT-2026-09-18-2915', 'PHPMailer-7.1.1.zip', '6aadb2a16fd84.zip', 'tikets/TKT-2026-09-18-2915/6aadb2a16fd84.zip', 'application/x-zip-compressed', 155509, '2026-09-18 15:52:33'),
(11, 21, NULL, 'TKT-2026-09-19-4836', 'PHPMailer-7.1.1.zip', '6aadb61cbe780.zip', 'tikets/TKT-2026-09-19-4836/6aadb61cbe780.zip', 'application/x-zip-compressed', 155509, '2026-09-18 16:07:24'),
(12, 22, NULL, 'TKT-2026-09-19-6282', 'PHPMailer-7.1.1.zip', '6aadb8b2eb86c.zip', 'tikets/TKT-2026-09-19-6282/6aadb8b2eb86c.zip', 'application/x-zip-compressed', 155509, '2026-09-18 16:18:26'),
(13, 23, NULL, 'TKT-2026-09-19-5589', 'PHPMailer-7.1.1.zip', '6aadb8f0c0823.zip', 'tikets/TKT-2026-09-19-5589/6aadb8f0c0823.zip', 'application/x-zip-compressed', 155509, '2026-09-18 16:19:28'),
(14, 24, NULL, 'TKT-2026-09-19-8229', 'PHPMailer-7.1.1.zip', '6aadb8f5af960.zip', 'tikets/TKT-2026-09-19-8229/6aadb8f5af960.zip', 'application/x-zip-compressed', 155509, '2026-09-18 16:19:33'),
(15, 25, NULL, 'TKT-2026-09-19-2875', 'PHPMailer-7.1.1.zip', '6aadb968d3433.zip', 'tikets/TKT-2026-09-19-2875/6aadb968d3433.zip', 'application/x-zip-compressed', 155509, '2026-09-18 16:21:28'),
(16, 26, NULL, 'TKT-2026-09-19-9165', 'PHPMailer-7.1.1.zip', '6aadb96caee29.zip', 'tikets/TKT-2026-09-19-9165/6aadb96caee29.zip', 'application/x-zip-compressed', 155509, '2026-09-18 16:21:32'),
(17, 26, NULL, 'TKT-2026-09-19-9165', 'RECIBO UAEH (1).pdf', '6aadbe7777dfe.pdf', 'tikets/TKT-2026-09-19-9165/6aadbe7777dfe.pdf', 'application/pdf', 64655, '2026-09-18 16:43:03'),
(18, 26, NULL, 'TKT-2026-09-19-9165', 'RECIBO UAEH (6).pdf', '6aadbf17c0aeb.pdf', 'tikets/TKT-2026-09-19-9165/6aadbf17c0aeb.pdf', 'application/pdf', 64531, '2026-09-18 16:45:43'),
(19, 31, NULL, 'TKT-2026-10-05-5496', 'Captura de pantalla 2026-06-01 164323.png', '6ac41b5b8071d.png', 'tikets/TKT-2026-10-05-5496/6ac41b5b8071d.png', 'image/png', 131416, '2026-10-05 15:49:15'),
(20, NULL, 1, 'MNT-1', 'ACUERDO2.pdf', '6af2469d8d96f_ACUERDO2.pdf', 'MNT/MNT2026-11-09-1/6af2469d8d96f_ACUERDO2.pdf', 'application/pdf', 1411880, '2026-11-09 16:18:05');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `bitacora`
--

CREATE TABLE `bitacora` (
  `Id_bitacora` int(11) NOT NULL,
  `Id_usuario` int(11) DEFAULT NULL,
  `Modulo` varchar(100) DEFAULT NULL,
  `Accion` varchar(100) DEFAULT NULL,
  `Id_ticket` int(11) DEFAULT NULL,
  `Resultado` varchar(20) DEFAULT NULL,
  `Ip` varchar(45) DEFAULT NULL,
  `User_agent` varchar(255) DEFAULT NULL,
  `Detalle_tecnico` text DEFAULT NULL,
  `Timestamp` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `Id_categoria` int(11) NOT NULL,
  `Nombre` varchar(100) NOT NULL,
  `Descripcion` varchar(255) DEFAULT NULL,
  `Atencion_horas` int(11) DEFAULT NULL,
  `Resolucion_horas` int(11) DEFAULT NULL,
  `Activo` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`Id_categoria`, `Nombre`, `Descripcion`, `Atencion_horas`, `Resolucion_horas`, `Activo`) VALUES
(1, 'Software', 'Problemas con aplicaciones y sistemas', 4, 24, 1),
(2, 'Hardware', 'Problemas físicos de equipos', 8, 48, 1),
(3, 'Redes', 'Problemas de conectividad y red', 4, 12, 1),
(4, 'Sistema', 'Problemas del sistema operativo', 6, 24, 1),
(5, 'Base de Datos', 'Problemas con bases de datos', 4, 24, 1),
(6, 'Seguridad', 'Problemas de seguridad y accesos', 4, 24, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `comentario`
--

CREATE TABLE `comentario` (
  `Id_comentario` int(11) NOT NULL,
  `Id_ticket` int(11) NOT NULL,
  `Id_usuario` int(11) NOT NULL,
  `Contenido` text NOT NULL,
  `Es_interno` tinyint(1) DEFAULT 0,
  `Fecha_registro` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `comentario`
--

INSERT INTO `comentario` (`Id_comentario`, `Id_ticket`, `Id_usuario`, `Contenido`, `Es_interno`, `Fecha_registro`) VALUES
(1, 13, 3, 'hOLAAA', 0, '2026-09-04 16:16:21'),
(2, 13, 2, 'Prueba de noti', 0, '2026-09-04 16:17:16'),
(3, 13, 3, 'Prueba 2', 0, '2026-09-04 16:20:01'),
(4, 14, 3, 'Prueba de comentario add', 0, '2026-09-04 16:38:54'),
(5, 14, 2, 'Comentario 1 tec', 0, '2026-09-04 16:44:36'),
(6, 17, 1, 'coment1', 0, '2026-09-18 14:32:17'),
(7, 17, 1, 'coment1', 0, '2026-09-18 14:32:17'),
(8, 26, 1, 'Prueba coment', 0, '2026-09-18 16:44:47'),
(9, 28, 2, 'hilo de prueba', 0, '2026-09-18 21:14:53'),
(10, 29, 1, 'RAFAODJAIO', 0, '2026-09-18 21:33:58'),
(11, 30, 1, 'Coment123', 0, '2026-09-18 21:39:35'),
(12, 30, 1, 'Coment123', 0, '2026-09-18 21:39:40'),
(13, 30, 1, 'Coment123', 0, '2026-09-18 21:39:45'),
(14, 30, 1, 'Prueba de acceso corriente 123', 0, '2026-09-18 21:41:04');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `encuestasatisfaccion`
--

CREATE TABLE `encuestasatisfaccion` (
  `Id_encuesta` int(11) NOT NULL,
  `Id_ticket` int(11) NOT NULL,
  `Calificacion_respeto` int(11) DEFAULT NULL,
  `Calificacion_tiempo` int(11) DEFAULT NULL,
  `Calificacion_conocimiento` int(11) DEFAULT NULL,
  `Informado` tinyint(1) DEFAULT NULL,
  `Calificacion_archivos` int(11) DEFAULT NULL,
  `Calificacion_facilidad` int(11) DEFAULT NULL,
  `Contacto_externo` tinyint(1) DEFAULT NULL,
  `Interacciones` varchar(20) DEFAULT NULL,
  `Comentarios` text DEFAULT NULL,
  `Fecha_envio` datetime DEFAULT current_timestamp(),
  `Fecha_respuesta` datetime DEFAULT NULL,
  `Fecha_cierre` datetime DEFAULT NULL,
  `Respondida` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `encuestasatisfaccion`
--

INSERT INTO `encuestasatisfaccion` (`Id_encuesta`, `Id_ticket`, `Calificacion_respeto`, `Calificacion_tiempo`, `Calificacion_conocimiento`, `Informado`, `Calificacion_archivos`, `Calificacion_facilidad`, `Contacto_externo`, `Interacciones`, `Comentarios`, `Fecha_envio`, `Fecha_respuesta`, `Fecha_cierre`, `Respondida`) VALUES
(1, 3, NULL, NULL, 5, 1, NULL, 5, NULL, 'Una vez', 'prueba encuesta', '2026-09-11 13:21:13', '2026-09-11 14:06:58', '2026-09-26 13:21:13', 1),
(2, 28, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-13 16:03:29', '2026-11-13 16:03:45', '2026-11-28 16:03:29', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estado`
--

CREATE TABLE `estado` (
  `Id_estado` int(11) NOT NULL,
  `Nombre` varchar(50) NOT NULL,
  `Descripcion` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `estado`
--

INSERT INTO `estado` (`Id_estado`, `Nombre`, `Descripcion`) VALUES
(1, 'Abierto', 'Ticket recién creado'),
(2, 'En proceso', 'Ticket en atención'),
(3, 'En espera', 'Esperando información del usuario'),
(4, 'Cerrado', 'Ticket resuelto'),
(5, 'Expirado', 'Ticket vencido');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `evento_calendario`
--

CREATE TABLE `evento_calendario` (
  `Id_evento` int(11) NOT NULL,
  `Titulo` varchar(150) NOT NULL,
  `Descripcion` text DEFAULT NULL,
  `Ubicacion` varchar(255) DEFAULT NULL,
  `Fecha_inicio` datetime NOT NULL,
  `Fecha_fin` datetime DEFAULT NULL,
  `Id_usuario` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `evento_calendario`
--

INSERT INTO `evento_calendario` (`Id_evento`, `Titulo`, `Descripcion`, `Ubicacion`, `Fecha_inicio`, `Fecha_fin`, `Id_usuario`) VALUES
(1, 'Preuba', 'Reunión agendada desde minuta', 'https://meet.google.com/meet/cpo-ypke-wag', '2026-11-17 14:02:00', NULL, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `historialticket`
--

CREATE TABLE `historialticket` (
  `Id_historial` int(11) NOT NULL,
  `Id_ticket` int(11) NOT NULL,
  `Estado_anterior` varchar(50) DEFAULT NULL,
  `Estado_nuevo` varchar(50) DEFAULT NULL,
  `Id_usuario` int(11) DEFAULT NULL,
  `Fecha_cambio` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `historialticket`
--

INSERT INTO `historialticket` (`Id_historial`, `Id_ticket`, `Estado_anterior`, `Estado_nuevo`, `Id_usuario`, `Fecha_cambio`) VALUES
(1, 2, 'Nuevo', 'Abierto', 2, '2026-09-04 13:43:20'),
(2, 3, 'Nuevo', 'Abierto', 2, '2026-09-04 13:44:56'),
(3, 4, 'Nuevo', 'Abierto', 2, '2026-09-04 13:46:00'),
(4, 5, 'Nuevo', 'Abierto', 2, '2026-09-04 13:46:01'),
(5, 6, 'Nuevo', 'Abierto', 2, '2026-09-04 13:46:01'),
(6, 7, 'Nuevo', 'Abierto', 2, '2026-09-04 13:46:01'),
(7, 8, 'Nuevo', 'Abierto', 2, '2026-09-04 13:47:39'),
(8, 9, 'Nuevo', 'Abierto', 2, '2026-09-04 14:00:03'),
(9, 10, 'Nuevo', 'Abierto', 2, '2026-09-04 14:02:08'),
(10, 11, 'Nuevo', 'Abierto', 2, '2026-09-04 14:25:48'),
(11, 12, 'Nuevo', 'Abierto', 2, '2026-09-04 14:26:24'),
(12, 13, 'Nuevo', 'Abierto', 3, '2026-09-04 16:06:14'),
(13, 13, 'Abierto', 'En proceso', 2, '2026-09-04 16:08:20'),
(14, 14, 'Nuevo', 'Abierto', 3, '2026-09-04 16:36:29'),
(15, 14, 'Abierto', 'En proceso', 2, '2026-09-04 16:43:18'),
(16, 14, 'En proceso', 'Extendido +11h', 2, '2026-09-04 16:44:01'),
(17, 2, 'Abierto', 'Prioridad confirmada: Alta', 1, '2026-09-07 14:02:42'),
(18, 8, 'Abierto', 'Prioridad confirmada: Baja', 1, '2026-09-07 14:03:06'),
(19, 3, 'Abierto', 'En proceso', 1, '2026-09-07 14:08:26'),
(20, 3, 'En proceso', 'Prioridad confirmada: Baja', 1, '2026-09-07 14:08:27'),
(21, 3, 'En proceso', 'Cerrado', 1, '2026-09-11 13:21:13'),
(22, 2, 'Abierto', 'En proceso', 1, '2026-09-14 13:18:03'),
(23, 15, 'Nuevo', 'Abierto', 1, '2026-09-18 14:01:31'),
(24, 16, 'Nuevo', 'Abierto', 1, '2026-09-18 14:04:40'),
(25, 17, 'Nuevo', 'Abierto', 1, '2026-09-18 14:29:09'),
(26, 17, 'Abierto', 'En proceso', 2, '2026-09-18 14:33:06'),
(27, 10, 'Abierto', 'En proceso', 2, '2026-09-18 14:43:08'),
(28, 11, 'Abierto', 'En proceso', 2, '2026-09-18 14:45:56'),
(29, 12, 'Abierto', 'En proceso', 2, '2026-09-18 14:47:37'),
(30, 12, 'En proceso', 'Prioridad confirmada: Media', 2, '2026-09-18 14:47:38'),
(31, 18, 'Nuevo', 'Abierto', 2, '2026-09-18 15:47:48'),
(32, 19, 'Nuevo', 'Abierto', 3, '2026-09-18 15:48:48'),
(33, 20, 'Nuevo', 'Abierto', 3, '2026-09-18 15:52:33'),
(34, 20, 'Abierto', 'En proceso', 2, '2026-09-18 15:53:55'),
(35, 20, 'En proceso', 'Prioridad confirmada: Media', 2, '2026-09-18 15:53:55'),
(36, 21, 'Nuevo', 'Abierto', 2, '2026-09-18 16:07:24'),
(37, 22, 'Nuevo', 'Abierto', 1, '2026-09-18 16:18:26'),
(38, 23, 'Nuevo', 'Abierto', 1, '2026-09-18 16:19:28'),
(39, 24, 'Nuevo', 'Abierto', 1, '2026-09-18 16:19:33'),
(40, 25, 'Nuevo', 'Abierto', 1, '2026-09-18 16:21:28'),
(41, 26, 'Nuevo', 'Abierto', 1, '2026-09-18 16:21:32'),
(42, 26, 'Abierto', 'En proceso', 2, '2026-09-18 16:35:34'),
(43, 26, 'En proceso', 'Prioridad confirmada: Baja', 2, '2026-09-18 16:35:39'),
(44, 27, 'Nuevo', 'Abierto', 1, '2026-09-18 21:10:36'),
(45, 27, 'Abierto', 'En proceso', 2, '2026-09-18 21:11:45'),
(46, 27, 'En proceso', 'Prioridad confirmada: Baja', 2, '2026-09-18 21:11:50'),
(47, 28, 'Nuevo', 'Abierto', 1, '2026-09-18 21:13:11'),
(48, 28, 'Abierto', 'En proceso', 2, '2026-09-18 21:14:26'),
(49, 28, 'En proceso', 'Prioridad confirmada: Baja', 2, '2026-09-18 21:14:32'),
(50, 29, 'Nuevo', 'Abierto', 2, '2026-09-18 21:32:25'),
(51, 29, 'Abierto', 'En proceso', 1, '2026-09-18 21:33:21'),
(52, 29, 'En proceso', 'Prioridad confirmada: Baja', 1, '2026-09-18 21:33:28'),
(53, 30, 'Nuevo', 'Abierto', 2, '2026-09-18 21:38:32'),
(54, 30, 'Abierto', 'En proceso', 1, '2026-09-18 21:39:06'),
(55, 30, 'En proceso', 'Prioridad confirmada: Baja', 1, '2026-09-18 21:39:11'),
(56, 31, 'Nuevo', 'Abierto', 2, '2026-10-05 15:49:15'),
(57, 31, 'Abierto', 'En proceso', 1, '2026-10-05 15:51:36'),
(58, 31, 'En proceso', 'Prioridad confirmada: Critica', 1, '2026-10-05 15:51:42'),
(59, 28, 'En proceso', 'Cerrado', 1, '2026-11-13 16:03:29');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `logseguridad`
--

CREATE TABLE `logseguridad` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `ip` varchar(45) NOT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `evento` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `nivel` enum('INFO','WARNING','ERROR','CRITICAL') DEFAULT 'INFO',
  `timestamp` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `logseguridad`
--

INSERT INTO `logseguridad` (`id`, `usuario_id`, `ip`, `user_agent`, `evento`, `descripcion`, `nivel`, `timestamp`) VALUES
(1, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-09-18 12:52:19'),
(2, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_FALLIDO', 'Intento de inicio de sesión fallido para el número de empleado: TEC001', 'WARNING', '2026-09-18 12:52:59'),
(3, 2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Luis Alfredo (TEC001) inició sesión correctamente.', 'INFO', '2026-09-18 12:53:26'),
(4, 2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Luis Alfredo (TEC001) inició sesión correctamente.', 'INFO', '2026-09-18 12:55:15'),
(5, 2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Luis Alfredo (TEC001) inició sesión correctamente.', 'INFO', '2026-09-18 12:59:23'),
(6, 2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Luis Alfredo (TEC001) inició sesión correctamente.', 'INFO', '2026-09-18 12:59:39'),
(7, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-09-18 12:59:51'),
(8, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_FALLIDO', 'Intento fallido #1 para el empleado: ADMIN001. Contraseña incorrecta. Te quedan 4 intentos.', 'WARNING', '2026-09-18 13:10:05'),
(9, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_FALLIDO', 'Intento fallido #2 para el empleado: ADMIN001. Contraseña incorrecta. Te quedan 3 intentos.', 'WARNING', '2026-09-18 13:10:13'),
(10, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_FALLIDO', 'Intento fallido #3 para el empleado: ADMIN001. Contraseña incorrecta. Te quedan 2 intentos.', 'WARNING', '2026-09-18 13:10:14'),
(11, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_FALLIDO', 'Intento fallido #4 para el empleado: ADMIN001. Contraseña incorrecta. Te quedan 1 intentos.', 'WARNING', '2026-09-18 13:10:15'),
(12, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_FALLIDO', 'Intento fallido #5 para el empleado: ADMIN001. Has superado el límite de 5 intentos. La cuenta ha sido bloqueada por 1 minuto.', 'ERROR', '2026-09-18 13:10:16'),
(13, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_FALLIDO', 'Intento fallido #1 para el empleado: ADMIN001. Contraseña incorrecta. Te quedan 4 intentos.', 'WARNING', '2026-09-18 13:10:20'),
(14, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-09-18 13:10:24'),
(15, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_FALLIDO', 'Intento fallido #1 para el empleado: ADMIN001. Contraseña incorrecta. Te quedan 4 intentos.', 'WARNING', '2026-09-18 13:13:17'),
(16, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-09-18 13:13:21'),
(17, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-09-18 13:13:30'),
(18, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_FALLIDO', 'Intento de login con usuario inexistente: asd', 'WARNING', '2026-09-18 13:19:28'),
(19, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_FALLIDO', 'Intento fallido #2 para el empleado: ADMIN001. Contraseña incorrecta. Te quedan 3 intentos.', 'WARNING', '2026-09-18 13:19:34'),
(20, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-09-18 13:19:41'),
(21, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'LOGIN_FALLIDO', 'Intento de login con usuario inexistente: dfsdf', 'WARNING', '2026-09-18 17:06:01'),
(22, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-10-05 15:25:58'),
(23, 2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Luis Alfredo (TEC001) inició sesión correctamente.', 'INFO', '2026-10-05 15:43:47'),
(24, 2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Luis Alfredo (TEC001) inició sesión correctamente.', 'INFO', '2026-10-05 15:50:43'),
(25, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-10-05 15:51:00'),
(26, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-10-05 15:51:07'),
(27, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-10-09 16:37:52'),
(28, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'LOGIN_FALLIDO', 'Intento fallido #1 para el empleado: ADMIN001. Contraseña incorrecta. Te quedan 4 intentos.', 'WARNING', '2026-10-23 13:52:49'),
(29, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'LOGIN_FALLIDO', 'Intento fallido #3 para el empleado: ADMIN001. Contraseña incorrecta. Te quedan 2 intentos.', 'WARNING', '2026-10-23 13:52:51'),
(30, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-10-23 13:53:00'),
(31, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-11-06 14:27:24'),
(32, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-11-09 12:36:23'),
(33, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-11-09 16:41:41'),
(34, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-11-13 12:56:44'),
(35, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-11-13 13:19:11'),
(36, 2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_FALLIDO', 'Intento fallido #1 para el empleado: TEC001. Contraseña incorrecta. Te quedan 4 intentos.', 'WARNING', '2026-11-13 15:03:08'),
(37, 2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Luis Alfredo (TEC001) inició sesión correctamente.', 'INFO', '2026-11-13 15:03:11'),
(38, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-11-13 15:41:35'),
(39, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-11-13 16:52:46'),
(40, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-11-20 11:03:04'),
(41, 3, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_FALLIDO', 'Intento fallido #2 para el empleado: USR001. Contraseña incorrecta. Te quedan 3 intentos.', 'WARNING', '2026-11-20 11:13:51'),
(42, 3, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario José (USR001) inició sesión correctamente.', 'INFO', '2026-11-20 11:14:03'),
(43, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-11-20 12:04:52'),
(44, 2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Luis Alfredo (TEC001) inició sesión correctamente.', 'INFO', '2026-11-20 12:05:58'),
(45, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-11-20 12:34:57'),
(46, 3, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario José (USR001) inició sesión correctamente.', 'INFO', '2026-11-20 12:35:36'),
(47, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-11-20 12:36:39'),
(48, 2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Luis Alfredo (TEC001) inició sesión correctamente.', 'INFO', '2026-11-20 12:48:51'),
(49, 2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Luis Alfredo (TEC001) inició sesión correctamente.', 'INFO', '2026-11-20 12:49:00'),
(50, 2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Luis Alfredo (TEC001) inició sesión correctamente.', 'INFO', '2026-11-20 12:49:08'),
(51, 3, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario José (USR001) inició sesión correctamente.', 'INFO', '2026-11-20 12:49:27'),
(52, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-11-20 13:07:27'),
(53, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-11-20 13:09:18'),
(54, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-11-23 12:15:09'),
(55, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'LOGIN_EXITOSO', 'El usuario Andrea (ADMIN001) inició sesión correctamente.', 'INFO', '2026-11-23 12:15:15');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `minuta`
--

CREATE TABLE `minuta` (
  `Id_minuta` int(11) NOT NULL,
  `Titulo` varchar(150) NOT NULL,
  `Contenido` text DEFAULT NULL,
  `Id_usuario` int(11) NOT NULL,
  `Id_ticket_asociado` int(11) DEFAULT NULL,
  `Fecha_creacion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `minuta`
--

INSERT INTO `minuta` (`Id_minuta`, `Titulo`, `Contenido`, `Id_usuario`, `Id_ticket_asociado`, `Fecha_creacion`) VALUES
(1, 'Preuba Título de la Minuta', '', 1, 23, '2026-11-09 13:49:06'),
(2, 'Preuba', '', 1, 23, '2026-11-13 14:11:38'),
(3, 'Preuba Notificacion', '', 1, NULL, '2026-11-20 12:05:34'),
(4, 'Preuba Notificacion 2', '', 1, NULL, '2026-11-20 12:37:03'),
(5, 'Preuba Notificacion 3', '', 3, NULL, '2026-11-20 12:57:52'),
(6, 'Preuba Notificacion 4', '', 3, NULL, '2026-11-20 13:07:13');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `minuta_acuerdo`
--

CREATE TABLE `minuta_acuerdo` (
  `Id_acuerdo` int(11) NOT NULL,
  `Id_minuta` int(11) NOT NULL,
  `Acuerdo` text NOT NULL,
  `Quien_se_compromete` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `minuta_acuerdo`
--

INSERT INTO `minuta_acuerdo` (`Id_acuerdo`, `Id_minuta`, `Acuerdo`, `Quien_se_compromete`) VALUES
(1, 1, 'Prueba acuerdo', 'Prueba2'),
(2, 2, 'asd', 'asd'),
(3, 3, 'oihoi', 'oijoj'),
(4, 4, 'qwe', 'qwe'),
(5, 5, 'REWREW', 'REWWRW'),
(6, 6, 'wer', 'wer');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `minuta_cambios`
--

CREATE TABLE `minuta_cambios` (
  `Id_cambio` int(11) NOT NULL,
  `Id_minuta` int(11) NOT NULL,
  `Seccion` varchar(50) NOT NULL,
  `Id_elemento` int(11) DEFAULT NULL,
  `Texto_anterior` text DEFAULT NULL,
  `Id_usuario_anterior` int(11) DEFAULT NULL,
  `Texto_nuevo` text DEFAULT NULL,
  `Id_usuario_nuevo` int(11) DEFAULT NULL,
  `Fecha_cambio` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `minuta_cambios`
--

INSERT INTO `minuta_cambios` (`Id_cambio`, `Id_minuta`, `Seccion`, `Id_elemento`, `Texto_anterior`, `Id_usuario_anterior`, `Texto_nuevo`, `Id_usuario_nuevo`, `Fecha_cambio`) VALUES
(1, 1, 'tema', 1, 'Temas Revisados1', 1, 'edit de tema revisado', 1, '2026-11-09 14:53:04'),
(2, 1, 'tema', 1, 'edit de tema revisado', 1, 'edit de tema revisado\nHolaaa\n', 1, '2026-11-09 14:53:23'),
(3, 1, 'tema', 1, 'edit de tema revisado\nHolaaa\n', 1, 'Purueba\n', 1, '2026-11-09 14:54:21'),
(4, 1, 'tema', 1, 'Purueba\n', 1, 'Se debe de verel prueva aneriosr pero se debe de mostrar este mensaje, como un historial ', 1, '2026-11-09 14:55:02');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `minuta_compromiso`
--

CREATE TABLE `minuta_compromiso` (
  `Id_compromiso` int(11) NOT NULL,
  `Id_minuta` int(11) NOT NULL,
  `Compromiso` text NOT NULL,
  `Responsables` varchar(255) NOT NULL,
  `Fecha_compromiso` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `minuta_compromiso`
--

INSERT INTO `minuta_compromiso` (`Id_compromiso`, `Id_minuta`, `Compromiso`, `Responsables`, `Fecha_compromiso`) VALUES
(1, 1, 'Prueba compromiso', 'Jose Gil', '2027-11-11'),
(2, 2, 'asd', 'ads', '2026-11-17'),
(3, 3, 'oijoijio', 'oijoij', '2024-11-29'),
(4, 4, 'qweqwe', 'qwe', '2026-11-30'),
(5, 5, 'REWRWER', 'REWREWRE', '2026-12-29'),
(6, 6, 'wre', 'wer', '2026-12-17');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `minuta_historial`
--

CREATE TABLE `minuta_historial` (
  `Id_historial` int(11) NOT NULL,
  `Id_minuta` int(11) NOT NULL,
  `Id_usuario` int(11) NOT NULL,
  `Accion` varchar(255) NOT NULL,
  `Fecha_cambio` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `minuta_participante`
--

CREATE TABLE `minuta_participante` (
  `Id_participante` int(11) NOT NULL,
  `Id_minuta` int(11) NOT NULL,
  `Nombre` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `minuta_participante`
--

INSERT INTO `minuta_participante` (`Id_participante`, `Id_minuta`, `Nombre`) VALUES
(1, 1, 'Andrea Rios Rojas'),
(2, 1, 'Luis Alfredo Gómez Flores'),
(3, 1, 'Helue'),
(4, 1, 'Lui'),
(5, 2, 'Luis Alfredo Gómez Flores'),
(6, 2, 'José Ramírez Martínez'),
(7, 3, 'Luis Alfredo Gómez Flores'),
(8, 3, 'José Ramírez Martínez'),
(9, 4, 'Luis Alfredo Gómez Flores'),
(10, 4, 'José Ramírez Martínez'),
(11, 5, 'Andrea Rios Rojas'),
(12, 5, 'Luis Alfredo Gómez Flores');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `minuta_pendiente`
--

CREATE TABLE `minuta_pendiente` (
  `Id_pendiente` int(11) NOT NULL,
  `Id_minuta` int(11) NOT NULL,
  `Pendiente` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `minuta_pendiente`
--

INSERT INTO `minuta_pendiente` (`Id_pendiente`, `Id_minuta`, `Pendiente`) VALUES
(1, 1, 'Prueba, pendeinte'),
(2, 2, 'asdasdasd'),
(3, 3, 'huhiuhihhu'),
(4, 4, 'qweqwe'),
(5, 5, 'RTDTRD'),
(6, 6, 'rwerwe');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `minuta_tema`
--

CREATE TABLE `minuta_tema` (
  `Id_tema` int(11) NOT NULL,
  `Id_minuta` int(11) NOT NULL,
  `Titulo` varchar(150) NOT NULL,
  `Contenido` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `minuta_tema`
--

INSERT INTO `minuta_tema` (`Id_tema`, `Id_minuta`, `Titulo`, `Contenido`) VALUES
(1, 1, 'Prueba Temas Revisados', 'Se debe de verel prueva aneriosr pero se debe de mostrar este mensaje, como un historial '),
(2, 2, 'asdsda', 'asdsd'),
(3, 3, 'qweq', 'ewq'),
(4, 4, 'qwe', 'qwe'),
(5, 5, 'QWE', 'WREWR'),
(6, 6, 'we', 'wer');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notificacion`
--

CREATE TABLE `notificacion` (
  `Id_notificacion` int(11) NOT NULL,
  `Id_usuario` int(11) NOT NULL,
  `Id_ticket` int(11) DEFAULT NULL,
  `Tipo` varchar(50) NOT NULL,
  `Mensaje` text NOT NULL,
  `Leida` tinyint(1) DEFAULT 0,
  `Fecha_creacion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `notificacion`
--

INSERT INTO `notificacion` (`Id_notificacion`, `Id_usuario`, `Id_ticket`, `Tipo`, `Mensaje`, `Leida`, `Fecha_creacion`) VALUES
(1, 2, 13, 'comentario', 'Nuevo comentario en el ticket TKT-2026-06180: Prueba 2...', 1, '2026-09-04 16:20:01'),
(2, 1, 14, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-50981 - Prueba 200', 1, '2026-09-04 16:36:29'),
(3, 2, 14, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-50981 - Prueba 200', 1, '2026-09-04 16:36:29'),
(4, 3, 14, 'comentario', 'Nuevo comentario en el ticket TKT-2026-50981: Comentario 1 tec...', 1, '2026-09-04 16:44:36'),
(5, 2, 15, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-67113 - Prueba del tiket fuera del la raiz', 1, '2026-09-18 14:01:31'),
(6, 2, 16, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-52961 - 2da prueba del ticket y folio', 1, '2026-09-18 14:04:40'),
(7, 2, 17, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-09-18-4485 - 3ra prueba del ticket y folio', 1, '2026-09-18 14:29:09'),
(8, 2, 18, 'ticket_nuevo', 'Tu ticket TKT-2026-09-18-3244 - \"Prueba\" ha sido registrado correctamente. Te notificaremos cuando un técnico lo tome.', 1, '2026-09-18 15:47:48'),
(9, 1, 18, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-09-18-3244 - Prueba', 1, '2026-09-18 15:47:48'),
(10, 3, 19, 'ticket_nuevo', 'Tu ticket TKT-2026-09-18-8362 - \"Correo y notificacion\" ha sido registrado correctamente. Te notificaremos cuando un técnico lo tome.', 1, '2026-09-18 15:48:48'),
(11, 1, 19, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-09-18-8362 - Correo y notificacion', 1, '2026-09-18 15:48:48'),
(12, 2, 19, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-09-18-8362 - Correo y notificacion', 1, '2026-09-18 15:48:48'),
(13, 3, 20, 'ticket_nuevo', 'Tu ticket TKT-2026-09-18-2915 - \"3ra prueba gmail\" ha sido registrado correctamente. Te notificaremos cuando un técnico lo tome.', 1, '2026-09-18 15:52:33'),
(14, 1, 20, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-09-18-2915 - 3ra prueba gmail', 1, '2026-09-18 15:52:33'),
(15, 2, 20, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-09-18-2915 - 3ra prueba gmail', 1, '2026-09-18 15:52:33'),
(16, 2, 21, 'ticket_nuevo', 'Tu ticket TKT-2026-09-19-4836 - \"4ta prueba gmail\" ha sido registrado correctamente. Te notificaremos cuando un técnico lo tome.', 1, '2026-09-18 16:07:24'),
(17, 1, 21, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-09-19-4836 - 4ta prueba gmail', 1, '2026-09-18 16:07:24'),
(18, 1, 22, 'ticket_nuevo', 'Tu ticket TKT-2026-09-19-6282 - \"5ta prueba gmail\" ha sido registrado correctamente. Te notificaremos cuando un técnico lo tome.', 1, '2026-09-18 16:18:26'),
(19, 1, 23, 'ticket_nuevo', 'Tu ticket TKT-2026-09-19-5589 - \"5ta prueba gmail\" ha sido registrado correctamente. Te notificaremos cuando un técnico lo tome.', 1, '2026-09-18 16:19:28'),
(20, 2, 23, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-09-19-5589 - 5ta prueba gmail', 1, '2026-09-18 16:19:30'),
(21, 1, 24, 'ticket_nuevo', 'Tu ticket TKT-2026-09-19-8229 - \"5ta prueba gmail\" ha sido registrado correctamente. Te notificaremos cuando un técnico lo tome.', 1, '2026-09-18 16:19:33'),
(22, 2, 24, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-09-19-8229 - 5ta prueba gmail', 1, '2026-09-18 16:19:35'),
(23, 1, 25, 'ticket_nuevo', 'Tu ticket TKT-2026-09-19-2875 - \"6ta prueba mail\" ha sido registrado correctamente. Te notificaremos cuando un técnico lo tome.', 1, '2026-09-18 16:21:28'),
(24, 2, 25, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-09-19-2875 - 6ta prueba mail', 1, '2026-09-18 16:21:30'),
(25, 1, 26, 'ticket_nuevo', 'Tu ticket TKT-2026-09-19-9165 - \"6ta prueba mail\" ha sido registrado correctamente. Te notificaremos cuando un técnico lo tome.', 1, '2026-09-18 16:21:32'),
(26, 2, 26, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-09-19-9165 - 6ta prueba mail', 1, '2026-09-18 16:21:34'),
(27, 1, 26, 'ticket_tomado', 'Tu ticket TKT-2026-09-19-9165 - \"6ta prueba mail\" ha sido tomado por el técnico Luis Alfredo Gómez. Ahora está en proceso.', 1, '2026-09-18 16:35:34'),
(28, 2, 26, 'ticket_tomado', 'Has tomado el ticket TKT-2026-09-19-9165 - \"6ta prueba mail\".', 1, '2026-09-18 16:35:37'),
(29, 1, 26, 'ticket_archivo', 'Luis Alfredo Gómez subió un archivo al ticket TKT-2026-09-19-9165 - \"6ta prueba mail\": RECIBO UAEH (1).pdf', 1, '2026-09-18 16:43:03'),
(30, 2, 26, 'ticket_comentario', 'Andrea Rios comentó en el ticket TKT-2026-09-19-9165 - \"6ta prueba mail\": Prueba coment', 0, '2026-09-18 16:44:47'),
(31, 2, 26, 'ticket_archivo', 'Andrea Rios subió un archivo al ticket TKT-2026-09-19-9165 - \"6ta prueba mail\": RECIBO UAEH (6).pdf', 0, '2026-09-18 16:45:43'),
(32, 1, 27, 'ticket_nuevo', 'Tu ticket TKT-2026-09-19-1284 - \"Pruebad e hilo\" ha sido registrado correctamente. Te notificaremos cuando un técnico lo tome.', 1, '2026-09-18 21:10:36'),
(33, 2, 27, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-09-19-1284 - Pruebad e hilo', 0, '2026-09-18 21:10:38'),
(34, 1, 27, 'ticket_tomado', 'Tu ticket TKT-2026-09-19-1284 - \"Pruebad e hilo\" ha sido tomado por el técnico Luis Alfredo Gómez. Ahora está en proceso.', 1, '2026-09-18 21:11:45'),
(35, 2, 27, 'ticket_tomado', 'Has tomado el ticket TKT-2026-09-19-1284 - \"Pruebad e hilo\".', 0, '2026-09-18 21:11:48'),
(36, 1, 28, 'ticket_nuevo', 'Tu ticket TKT-2026-09-19-3048 - \"1234567890\'\" ha sido registrado correctamente. Te notificaremos cuando un técnico lo tome.', 1, '2026-09-18 21:13:11'),
(37, 2, 28, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-09-19-3048 - 1234567890\'', 0, '2026-09-18 21:13:13'),
(38, 1, 28, 'ticket_tomado', 'Tu ticket TKT-2026-09-19-3048 - \"1234567890\'\" ha sido tomado por el técnico Luis Alfredo Gómez. Ahora está en proceso.', 1, '2026-09-18 21:14:26'),
(39, 2, 28, 'ticket_tomado', 'Has tomado el ticket TKT-2026-09-19-3048 - \"1234567890\'\".', 0, '2026-09-18 21:14:29'),
(40, 1, 28, 'ticket_comentario', 'Luis Alfredo Gómez comentó en el ticket TKT-2026-09-19-3048 - \"1234567890\'\": hilo de prueba', 1, '2026-09-18 21:14:53'),
(41, 2, 29, 'ticket_nuevo', 'Tu ticket TKT-2026-09-19-5628 - \"ytiyt\" ha sido registrado correctamente. Te notificaremos cuando un técnico lo tome.', 0, '2026-09-18 21:32:25'),
(42, 1, 29, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-09-19-5628 - ytiyt', 1, '2026-09-18 21:32:30'),
(43, 2, 29, 'ticket_tomado', 'Tu ticket TKT-2026-09-19-5628 - \"ytiyt\" ha sido tomado por el técnico Andrea Rios. Ahora está en proceso.', 0, '2026-09-18 21:33:21'),
(44, 1, 29, 'ticket_tomado', 'Has tomado el ticket TKT-2026-09-19-5628 - \"ytiyt\".', 1, '2026-09-18 21:33:23'),
(45, 2, 29, 'ticket_comentario', 'Andrea Rios comentó en el ticket TKT-2026-09-19-5628 - \"ytiyt\": RAFAODJAIO', 0, '2026-09-18 21:33:58'),
(46, 2, 30, 'ticket_nuevo', 'Tu ticket TKT-2026-09-19-6399 - \"hilo de correo 10\" ha sido registrado correctamente. Te notificaremos cuando un técnico lo tome.', 0, '2026-09-18 21:38:32'),
(47, 1, 30, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-09-19-6399 - hilo de correo 10', 1, '2026-09-18 21:38:34'),
(48, 2, 30, 'ticket_tomado', 'Tu ticket TKT-2026-09-19-6399 - \"hilo de correo 10\" ha sido tomado por el técnico Andrea Rios. Ahora está en proceso.', 0, '2026-09-18 21:39:06'),
(49, 1, 30, 'ticket_tomado', 'Has tomado el ticket TKT-2026-09-19-6399 - \"hilo de correo 10\".', 1, '2026-09-18 21:39:09'),
(50, 2, 30, 'ticket_comentario', 'Andrea Rios comentó en el ticket TKT-2026-09-19-6399 - \"hilo de correo 10\": Coment123', 0, '2026-09-18 21:39:35'),
(51, 2, 30, 'ticket_comentario', 'Andrea Rios comentó en el ticket TKT-2026-09-19-6399 - \"hilo de correo 10\": Coment123', 0, '2026-09-18 21:39:40'),
(52, 2, 30, 'ticket_comentario', 'Andrea Rios comentó en el ticket TKT-2026-09-19-6399 - \"hilo de correo 10\": Coment123', 0, '2026-09-18 21:39:45'),
(53, 2, 30, 'ticket_comentario', 'Andrea Rios comentó en el ticket TKT-2026-09-19-6399 - \"hilo de correo 10\": Prueba de acceso corriente 123', 0, '2026-09-18 21:41:04'),
(54, 2, 31, 'ticket_nuevo', 'Tu ticket TKT-2026-10-05-5496 - \"Prueba despues de la corrupcion de la base de datos\" ha sido registrado correctamente. Te notificaremos cuando un técnico lo tome.', 0, '2026-10-05 15:49:15'),
(55, 1, 31, 'ticket_nuevo', 'Nuevo ticket: TKT-2026-10-05-5496 - Prueba despues de la corrupcion de la base de datos', 0, '2026-10-05 15:49:18'),
(56, 2, 31, 'ticket_tomado', 'Tu ticket TKT-2026-10-05-5496 - \"Prueba despues de la corrupcion de la base de datos\" ha sido tomado por el técnico Andrea. Ahora está en proceso.', 0, '2026-10-05 15:51:36'),
(57, 1, 31, 'ticket_tomado', 'Has tomado el ticket TKT-2026-10-05-5496 - \"Prueba despues de la corrupcion de la base de datos\".', 1, '2026-10-05 15:51:38');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notificacion_minuta`
--

CREATE TABLE `notificacion_minuta` (
  `Id_notificacion` int(11) NOT NULL,
  `Id_usuario` int(11) NOT NULL,
  `Id_minuta` int(11) NOT NULL,
  `Tipo` varchar(50) NOT NULL,
  `Mensaje` text NOT NULL,
  `Leida` tinyint(1) DEFAULT 0,
  `Fecha_creacion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `prioridad`
--

CREATE TABLE `prioridad` (
  `Id_prioridad` int(11) NOT NULL,
  `Nombre` varchar(50) NOT NULL,
  `Descripcion` varchar(255) DEFAULT NULL,
  `Horas_resolucion` int(11) DEFAULT NULL,
  `Activo` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `prioridad`
--

INSERT INTO `prioridad` (`Id_prioridad`, `Nombre`, `Descripcion`, `Horas_resolucion`, `Activo`) VALUES
(1, 'Baja', 'Problema menor - sin impacto urgente', 48, 1),
(2, 'Media', 'Problema con impacto moderado', 24, 1),
(3, 'Alta', 'Problema urgente - afecta operaciones', 8, 1),
(4, 'Crítica', 'Problema crítico - sistema caído', 2, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol`
--

CREATE TABLE `rol` (
  `Id_rol` int(11) NOT NULL,
  `Nombre_rol` varchar(50) NOT NULL,
  `Descripcion` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `rol`
--

INSERT INTO `rol` (`Id_rol`, `Nombre_rol`, `Descripcion`) VALUES
(1, 'Administrador', 'Acceso total al sistema'),
(2, 'Tecnico', 'Puede gestionar tickets'),
(3, 'Usuario', 'Puede crear y ver sus tickets');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ticket`
--

CREATE TABLE `ticket` (
  `Id_ticket` int(11) NOT NULL,
  `Folio` varchar(50) NOT NULL,
  `Titulo` varchar(150) NOT NULL,
  `Descripcion` text NOT NULL,
  `Id_usuario` int(11) DEFAULT NULL,
  `Id_estado` int(11) DEFAULT 1,
  `Id_prioridad` int(11) DEFAULT NULL,
  `Id_categoria` int(11) DEFAULT NULL,
  `Id_tecnico_asignado` int(11) DEFAULT NULL,
  `Fecha_creacion` datetime DEFAULT current_timestamp(),
  `Fecha_actualizacion` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `Fecha_vencimiento` datetime DEFAULT NULL,
  `Descripcion_solucion` text DEFAULT NULL,
  `Prioridad_confirmada` varchar(50) DEFAULT NULL,
  `Id_encuesta` int(11) DEFAULT NULL,
  `Tiempo_extendido` int(11) DEFAULT NULL,
  `Fecha_extension` datetime DEFAULT NULL,
  `Reabierto` tinyint(1) DEFAULT 0,
  `Fecha_reabierto` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ticket`
--

INSERT INTO `ticket` (`Id_ticket`, `Folio`, `Titulo`, `Descripcion`, `Id_usuario`, `Id_estado`, `Id_prioridad`, `Id_categoria`, `Id_tecnico_asignado`, `Fecha_creacion`, `Fecha_actualizacion`, `Fecha_vencimiento`, `Descripcion_solucion`, `Prioridad_confirmada`, `Id_encuesta`, `Tiempo_extendido`, `Fecha_extension`, `Reabierto`, `Fecha_reabierto`) VALUES
(2, 'TKT-2026-34447', 'Prueba', 'Sistema afectado: plataforma garza\r\n\r\nasd', 2, 2, 4, 5, 1, '2026-09-04 13:43:20', '2026-09-14 13:18:03', '2026-09-06 21:43:20', NULL, 'Alta', NULL, NULL, NULL, 0, NULL),
(3, 'TKT-2026-51526', 'Prueba', 'Sistema afectado: plataforma garza\r\n\r\nasd', 2, 4, 4, 5, 1, '2026-09-04 13:44:56', '2026-09-11 13:21:13', '2026-09-06 21:44:56', 'as', 'Baja', 1, NULL, NULL, 0, NULL),
(4, 'TKT-2026-72832', 'Prueba', 'Descripcdsffdsfión de prueba', 2, 1, 1, 1, NULL, '2026-09-04 13:46:00', '2026-09-04 13:46:00', '2026-09-06 21:46:00', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(5, 'TKT-2026-33250', 'Prueba', 'Descripcdsffdsfión de prueba', 2, 1, 1, 1, NULL, '2026-09-04 13:46:01', '2026-09-04 13:46:01', '2026-09-06 21:46:01', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(6, 'TKT-2026-32019', 'Prueba', 'Descripcdsffdsfión de prueba', 2, 1, 1, 1, NULL, '2026-09-04 13:46:01', '2026-09-04 13:46:01', '2026-09-06 21:46:01', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(7, 'TKT-2026-76658', 'Prueba', 'Descripcdsffdsfión de prueba', 2, 1, 1, 1, NULL, '2026-09-04 13:46:01', '2026-09-04 13:46:01', '2026-09-06 21:46:01', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(8, 'TKT-2026-91756', 'Prueba', 'Sistema afectado: plataforma garza\r\n\r\nqwe', 2, 1, 4, 5, NULL, '2026-09-04 13:47:39', '2026-09-07 14:03:06', '2026-09-06 21:47:39', NULL, 'Baja', NULL, NULL, NULL, 0, NULL),
(9, 'TKT-2026-34536', 'Prueba', 'Descripción de prueba', 2, 1, 1, 1, NULL, '2026-09-04 14:00:03', '2026-09-04 14:00:03', '2026-09-06 22:00:03', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(10, 'TKT-2026-81109', 'Prueba', 'Sistema afectado: plataforma garza\r\n\r\nqwe', 2, 2, 4, 5, 2, '2026-09-04 14:02:08', '2026-09-18 14:43:08', '2026-09-06 22:02:08', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(11, 'TKT-2026-19516', 'Prueba', 'Sistema afectado: plataforma garza\r\n\r\nqwe', 2, 2, 4, 5, 2, '2026-09-04 14:25:48', '2026-09-18 14:45:56', '2026-09-06 22:25:48', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(12, 'TKT-2026-45908', 'Prueba', 'Sistema afectado: qwe\r\n\r\nqwe', 2, 2, 4, 2, 2, '2026-09-04 14:26:24', '2026-09-18 14:47:38', '2026-09-06 22:26:24', NULL, 'Media', NULL, NULL, NULL, 0, NULL),
(13, 'TKT-2026-06180', 'Prueba user', 'Sistema afectado: plataforma garza\r\n\r\nasda', 3, 2, 2, 3, 2, '2026-09-04 16:06:14', '2026-09-04 16:08:20', '2026-09-07 00:06:14', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(14, 'TKT-2026-50981', 'Prueba 200', 'Sistema afectado: Ahorro retiro\r\n\r\nFalla a la hora de capturar', 3, 2, 3, 5, 2, '2026-09-04 16:36:29', '2026-09-04 16:44:01', '2026-09-07 11:36:29', NULL, NULL, NULL, 11, '2026-09-04 16:44:01', 0, NULL),
(15, 'TKT-2026-67113', 'Prueba del tiket fuera del la raiz', 'Sistema afectado: ad\r\n\r\nasdasd', 1, 1, 4, 5, NULL, '2026-09-18 14:01:31', '2026-09-18 14:01:31', '2026-09-20 22:01:31', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(16, 'TKT-2026-52961', '2da prueba del ticket y folio', 'Sistema afectado: sda\r\n\r\ndetalle sdel tiket', 1, 1, 3, 5, NULL, '2026-09-18 14:04:40', '2026-09-18 14:04:40', '2026-09-20 22:04:40', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(17, 'TKT-2026-09-18-4485', '3ra prueba del ticket y folio', 'Sistema afectado: 1234rtyt\r\n\r\n1345tyhgfbvc', 1, 2, 3, 5, 2, '2026-09-18 14:29:09', '2026-09-18 14:33:06', '2026-09-20 22:29:09', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(18, 'TKT-2026-09-18-3244', 'Prueba', 'Sistema afectado: plataforma garza\r\n\r\nPreuba de correo 1', 2, 1, 4, 5, NULL, '2026-09-18 15:47:48', '2026-09-18 15:47:48', '2026-09-20 23:47:48', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(19, 'TKT-2026-09-18-8362', 'Correo y notificacion', 'Sistema afectado: Notificación prueba 2\r\n\r\nNotificación prueba 2Notificación prueba 2', 3, 1, 4, 5, NULL, '2026-09-18 15:48:48', '2026-09-18 15:48:48', '2026-09-20 23:48:48', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(20, 'TKT-2026-09-18-2915', '3ra prueba gmail', 'Sistema afectado: 3ra prueba gmail\r\n\r\n3ra prueba gmail3ra prueba gmail', 3, 2, 4, 5, 2, '2026-09-18 15:52:33', '2026-09-18 15:53:55', '2026-09-20 23:52:33', NULL, 'Media', NULL, NULL, NULL, 0, NULL),
(21, 'TKT-2026-09-19-4836', '4ta prueba gmail', 'Sistema afectado: plataforma garza\r\n\r\ndsdadasasdasd', 2, 1, 3, 6, NULL, '2026-09-18 16:07:24', '2026-09-18 16:07:24', '2026-09-21 00:07:24', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(22, 'TKT-2026-09-19-6282', '5ta prueba gmail', 'Sistema afectado: sadas\r\n\r\nsfsf', 1, 1, 3, 2, NULL, '2026-09-18 16:18:26', '2026-09-18 16:18:26', '2026-09-21 00:18:26', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(23, 'TKT-2026-09-19-5589', '5ta prueba gmail', 'Sistema afectado: sadas\r\n\r\nsfsf', 1, 1, 3, 2, NULL, '2026-09-18 16:19:28', '2026-09-18 16:19:28', '2026-09-21 00:19:28', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(24, 'TKT-2026-09-19-8229', '5ta prueba gmail', 'Sistema afectado: sadas\r\n\r\nsfsf', 1, 1, 3, 2, NULL, '2026-09-18 16:19:33', '2026-09-18 16:19:33', '2026-09-21 00:19:33', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(25, 'TKT-2026-09-19-2875', '6ta prueba mail', 'Sistema afectado: plataforma garza\r\n\r\nPrueba de mail y de archivo', 1, 1, 4, 5, NULL, '2026-09-18 16:21:28', '2026-09-18 16:21:28', '2026-09-21 00:21:28', NULL, NULL, NULL, NULL, NULL, 0, NULL),
(26, 'TKT-2026-09-19-9165', '6ta prueba mail', 'Sistema afectado: plataforma garza\r\n\r\nPrueba de mail y de archivo', 1, 2, 4, 5, 2, '2026-09-18 16:21:32', '2026-09-18 16:35:39', '2026-09-21 00:21:32', NULL, 'Baja', NULL, NULL, NULL, 0, NULL),
(27, 'TKT-2026-09-19-1284', 'Pruebad e hilo', 'Sistema afectado: asdasdasd\r\n\r\nasdasdasd', 1, 2, 3, 5, 2, '2026-09-18 21:10:36', '2026-09-18 21:11:50', '2026-09-21 05:10:36', NULL, 'Baja', NULL, NULL, NULL, 0, NULL),
(28, 'TKT-2026-09-19-3048', '1234567890\'', 'Sistema afectado: Ahorro retiro\r\n\r\nqweqwdasdfwet45y4t3r3', 1, 4, 4, 2, 2, '2026-09-18 21:13:11', '2026-11-13 16:03:29', '2026-09-21 05:13:11', 'sdasd', 'Baja', 2, NULL, NULL, 0, NULL),
(29, 'TKT-2026-09-19-5628', 'ytiyt', 'Sistema afectado: qwe\r\n\r\nqwertyuikjhgt56789', 2, 2, 3, 5, 1, '2026-09-18 21:32:25', '2026-09-18 21:33:28', '2026-09-21 05:32:25', NULL, 'Baja', NULL, NULL, NULL, 0, NULL),
(30, 'TKT-2026-09-19-6399', 'hilo de correo 10', 'Sistema afectado: wertyuio\r\n\r\nwer567890', 2, 2, 4, 5, 1, '2026-09-18 21:38:32', '2026-09-18 21:39:11', '2026-09-21 05:38:32', NULL, 'Baja', NULL, NULL, NULL, 0, NULL),
(31, 'TKT-2026-10-05-5496', 'Prueba despues de la corrupcion de la base de datos', 'Sistema afectado: Prueba 1\r\n\r\nPrueba 1', 2, 2, 3, 5, 1, '2026-10-05 15:49:15', '2026-10-05 15:51:42', '2026-10-07 23:49:15', NULL, 'Critica', NULL, NULL, NULL, 0, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `Id_usuario` int(11) NOT NULL,
  `No_empleado` varchar(50) NOT NULL,
  `Nombre` varchar(100) NOT NULL,
  `Apellido_paterno` varchar(100) NOT NULL,
  `Apellido_materno` varchar(100) DEFAULT NULL,
  `correo` varchar(150) NOT NULL,
  `contraseña` varchar(255) NOT NULL,
  `Puesto` varchar(100) DEFAULT NULL,
  `estado` int(11) DEFAULT 1,
  `Fecha_registro` datetime DEFAULT current_timestamp(),
  `intentos_fallidos` int(11) DEFAULT 0,
  `ultimo_intento` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`Id_usuario`, `No_empleado`, `Nombre`, `Apellido_paterno`, `Apellido_materno`, `correo`, `contraseña`, `Puesto`, `estado`, `Fecha_registro`, `intentos_fallidos`, `ultimo_intento`) VALUES
(1, 'ADMIN001', 'Andrea', 'Rios', 'Rojas', 'Hu471777@uaeh.edu.mx', 'admin123', 'Administrador', 1, '2026-09-04 12:54:48', 0, '2026-11-23 12:15:15'),
(2, 'TEC001', 'Luis Alfredo', 'Gómez', 'Flores', 'ra399194@uaeh.edu.mx', 'tec123', 'Tecnico', 1, '2026-09-04 12:54:48', 0, '2026-11-20 12:49:08'),
(3, 'USR001', 'José', 'Ramírez', 'Martínez', 'ra39914@uaeh.edu.mx', 'user123', 'Analista', 1, '2026-09-04 12:54:48', 0, '2026-11-20 12:49:27');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuariorol`
--

CREATE TABLE `usuariorol` (
  `Id_rol` int(11) NOT NULL,
  `Id_usuario` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuariorol`
--

INSERT INTO `usuariorol` (`Id_rol`, `Id_usuario`) VALUES
(1, 1),
(2, 2),
(3, 3);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `archivoadjunto`
--
ALTER TABLE `archivoadjunto`
  ADD PRIMARY KEY (`Id_archivo`),
  ADD KEY `Id_ticket` (`Id_ticket`),
  ADD KEY `archivoadjunto_ibfk_2` (`Id_minuta`);

--
-- Indices de la tabla `bitacora`
--
ALTER TABLE `bitacora`
  ADD PRIMARY KEY (`Id_bitacora`),
  ADD KEY `Id_usuario` (`Id_usuario`),
  ADD KEY `Id_ticket` (`Id_ticket`);

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`Id_categoria`);

--
-- Indices de la tabla `comentario`
--
ALTER TABLE `comentario`
  ADD PRIMARY KEY (`Id_comentario`),
  ADD KEY `Id_ticket` (`Id_ticket`),
  ADD KEY `Id_usuario` (`Id_usuario`);

--
-- Indices de la tabla `encuestasatisfaccion`
--
ALTER TABLE `encuestasatisfaccion`
  ADD PRIMARY KEY (`Id_encuesta`),
  ADD KEY `Id_ticket` (`Id_ticket`);

--
-- Indices de la tabla `estado`
--
ALTER TABLE `estado`
  ADD PRIMARY KEY (`Id_estado`);

--
-- Indices de la tabla `evento_calendario`
--
ALTER TABLE `evento_calendario`
  ADD PRIMARY KEY (`Id_evento`),
  ADD KEY `Id_usuario` (`Id_usuario`);

--
-- Indices de la tabla `historialticket`
--
ALTER TABLE `historialticket`
  ADD PRIMARY KEY (`Id_historial`),
  ADD KEY `Id_ticket` (`Id_ticket`),
  ADD KEY `Id_usuario` (`Id_usuario`);

--
-- Indices de la tabla `logseguridad`
--
ALTER TABLE `logseguridad`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_evento` (`evento`),
  ADD KEY `idx_usuario` (`usuario_id`),
  ADD KEY `idx_timestamp` (`timestamp`);

--
-- Indices de la tabla `minuta`
--
ALTER TABLE `minuta`
  ADD PRIMARY KEY (`Id_minuta`),
  ADD KEY `Id_usuario` (`Id_usuario`),
  ADD KEY `minuta_ibfk_2` (`Id_ticket_asociado`);

--
-- Indices de la tabla `minuta_acuerdo`
--
ALTER TABLE `minuta_acuerdo`
  ADD PRIMARY KEY (`Id_acuerdo`),
  ADD KEY `Id_minuta` (`Id_minuta`);

--
-- Indices de la tabla `minuta_cambios`
--
ALTER TABLE `minuta_cambios`
  ADD PRIMARY KEY (`Id_cambio`),
  ADD KEY `Id_minuta` (`Id_minuta`);

--
-- Indices de la tabla `minuta_compromiso`
--
ALTER TABLE `minuta_compromiso`
  ADD PRIMARY KEY (`Id_compromiso`),
  ADD KEY `Id_minuta` (`Id_minuta`);

--
-- Indices de la tabla `minuta_historial`
--
ALTER TABLE `minuta_historial`
  ADD PRIMARY KEY (`Id_historial`),
  ADD KEY `Id_minuta` (`Id_minuta`),
  ADD KEY `Id_usuario` (`Id_usuario`);

--
-- Indices de la tabla `minuta_participante`
--
ALTER TABLE `minuta_participante`
  ADD PRIMARY KEY (`Id_participante`),
  ADD KEY `Id_minuta` (`Id_minuta`);

--
-- Indices de la tabla `minuta_pendiente`
--
ALTER TABLE `minuta_pendiente`
  ADD PRIMARY KEY (`Id_pendiente`),
  ADD KEY `Id_minuta` (`Id_minuta`);

--
-- Indices de la tabla `minuta_tema`
--
ALTER TABLE `minuta_tema`
  ADD PRIMARY KEY (`Id_tema`),
  ADD KEY `Id_minuta` (`Id_minuta`);

--
-- Indices de la tabla `notificacion`
--
ALTER TABLE `notificacion`
  ADD PRIMARY KEY (`Id_notificacion`),
  ADD KEY `Id_usuario` (`Id_usuario`),
  ADD KEY `Id_ticket` (`Id_ticket`);

--
-- Indices de la tabla `notificacion_minuta`
--
ALTER TABLE `notificacion_minuta`
  ADD PRIMARY KEY (`Id_notificacion`),
  ADD KEY `Id_usuario` (`Id_usuario`),
  ADD KEY `Id_minuta` (`Id_minuta`);

--
-- Indices de la tabla `prioridad`
--
ALTER TABLE `prioridad`
  ADD PRIMARY KEY (`Id_prioridad`);

--
-- Indices de la tabla `rol`
--
ALTER TABLE `rol`
  ADD PRIMARY KEY (`Id_rol`);

--
-- Indices de la tabla `ticket`
--
ALTER TABLE `ticket`
  ADD PRIMARY KEY (`Id_ticket`),
  ADD UNIQUE KEY `Folio` (`Folio`),
  ADD KEY `Id_usuario` (`Id_usuario`),
  ADD KEY `Id_estado` (`Id_estado`),
  ADD KEY `Id_prioridad` (`Id_prioridad`),
  ADD KEY `Id_categoria` (`Id_categoria`),
  ADD KEY `Id_tecnico_asignado` (`Id_tecnico_asignado`),
  ADD KEY `Id_encuesta` (`Id_encuesta`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`Id_usuario`),
  ADD UNIQUE KEY `No_empleado` (`No_empleado`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- Indices de la tabla `usuariorol`
--
ALTER TABLE `usuariorol`
  ADD PRIMARY KEY (`Id_rol`,`Id_usuario`),
  ADD KEY `Id_usuario` (`Id_usuario`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `archivoadjunto`
--
ALTER TABLE `archivoadjunto`
  MODIFY `Id_archivo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `bitacora`
--
ALTER TABLE `bitacora`
  MODIFY `Id_bitacora` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `Id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `comentario`
--
ALTER TABLE `comentario`
  MODIFY `Id_comentario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `encuestasatisfaccion`
--
ALTER TABLE `encuestasatisfaccion`
  MODIFY `Id_encuesta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `estado`
--
ALTER TABLE `estado`
  MODIFY `Id_estado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `evento_calendario`
--
ALTER TABLE `evento_calendario`
  MODIFY `Id_evento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `historialticket`
--
ALTER TABLE `historialticket`
  MODIFY `Id_historial` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT de la tabla `logseguridad`
--
ALTER TABLE `logseguridad`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT de la tabla `minuta`
--
ALTER TABLE `minuta`
  MODIFY `Id_minuta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `minuta_acuerdo`
--
ALTER TABLE `minuta_acuerdo`
  MODIFY `Id_acuerdo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `minuta_cambios`
--
ALTER TABLE `minuta_cambios`
  MODIFY `Id_cambio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `minuta_compromiso`
--
ALTER TABLE `minuta_compromiso`
  MODIFY `Id_compromiso` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `minuta_historial`
--
ALTER TABLE `minuta_historial`
  MODIFY `Id_historial` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `minuta_participante`
--
ALTER TABLE `minuta_participante`
  MODIFY `Id_participante` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `minuta_pendiente`
--
ALTER TABLE `minuta_pendiente`
  MODIFY `Id_pendiente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `minuta_tema`
--
ALTER TABLE `minuta_tema`
  MODIFY `Id_tema` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `notificacion`
--
ALTER TABLE `notificacion`
  MODIFY `Id_notificacion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT de la tabla `notificacion_minuta`
--
ALTER TABLE `notificacion_minuta`
  MODIFY `Id_notificacion` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `prioridad`
--
ALTER TABLE `prioridad`
  MODIFY `Id_prioridad` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `rol`
--
ALTER TABLE `rol`
  MODIFY `Id_rol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `ticket`
--
ALTER TABLE `ticket`
  MODIFY `Id_ticket` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `Id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `archivoadjunto`
--
ALTER TABLE `archivoadjunto`
  ADD CONSTRAINT `archivoadjunto_ibfk_1` FOREIGN KEY (`Id_ticket`) REFERENCES `ticket` (`Id_ticket`) ON DELETE CASCADE,
  ADD CONSTRAINT `archivoadjunto_ibfk_2` FOREIGN KEY (`Id_minuta`) REFERENCES `minuta` (`Id_minuta`) ON DELETE CASCADE;

--
-- Filtros para la tabla `bitacora`
--
ALTER TABLE `bitacora`
  ADD CONSTRAINT `bitacora_ibfk_1` FOREIGN KEY (`Id_usuario`) REFERENCES `usuario` (`Id_usuario`) ON DELETE SET NULL,
  ADD CONSTRAINT `bitacora_ibfk_2` FOREIGN KEY (`Id_ticket`) REFERENCES `ticket` (`Id_ticket`) ON DELETE SET NULL;

--
-- Filtros para la tabla `comentario`
--
ALTER TABLE `comentario`
  ADD CONSTRAINT `comentario_ibfk_1` FOREIGN KEY (`Id_ticket`) REFERENCES `ticket` (`Id_ticket`) ON DELETE CASCADE,
  ADD CONSTRAINT `comentario_ibfk_2` FOREIGN KEY (`Id_usuario`) REFERENCES `usuario` (`Id_usuario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `encuestasatisfaccion`
--
ALTER TABLE `encuestasatisfaccion`
  ADD CONSTRAINT `encuestasatisfaccion_ibfk_1` FOREIGN KEY (`Id_ticket`) REFERENCES `ticket` (`Id_ticket`) ON DELETE CASCADE;

--
-- Filtros para la tabla `evento_calendario`
--
ALTER TABLE `evento_calendario`
  ADD CONSTRAINT `evento_calendario_ibfk_1` FOREIGN KEY (`Id_usuario`) REFERENCES `usuario` (`Id_usuario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `historialticket`
--
ALTER TABLE `historialticket`
  ADD CONSTRAINT `historialticket_ibfk_1` FOREIGN KEY (`Id_ticket`) REFERENCES `ticket` (`Id_ticket`) ON DELETE CASCADE,
  ADD CONSTRAINT `historialticket_ibfk_2` FOREIGN KEY (`Id_usuario`) REFERENCES `usuario` (`Id_usuario`);

--
-- Filtros para la tabla `minuta`
--
ALTER TABLE `minuta`
  ADD CONSTRAINT `minuta_ibfk_1` FOREIGN KEY (`Id_usuario`) REFERENCES `usuario` (`Id_usuario`) ON DELETE CASCADE,
  ADD CONSTRAINT `minuta_ibfk_2` FOREIGN KEY (`Id_ticket_asociado`) REFERENCES `ticket` (`Id_ticket`) ON DELETE SET NULL;

--
-- Filtros para la tabla `minuta_acuerdo`
--
ALTER TABLE `minuta_acuerdo`
  ADD CONSTRAINT `minuta_acuerdo_ibfk_1` FOREIGN KEY (`Id_minuta`) REFERENCES `minuta` (`Id_minuta`) ON DELETE CASCADE;

--
-- Filtros para la tabla `minuta_cambios`
--
ALTER TABLE `minuta_cambios`
  ADD CONSTRAINT `minuta_cambios_ibfk_1` FOREIGN KEY (`Id_minuta`) REFERENCES `minuta` (`Id_minuta`) ON DELETE CASCADE;

--
-- Filtros para la tabla `minuta_compromiso`
--
ALTER TABLE `minuta_compromiso`
  ADD CONSTRAINT `minuta_compromiso_ibfk_1` FOREIGN KEY (`Id_minuta`) REFERENCES `minuta` (`Id_minuta`) ON DELETE CASCADE;

--
-- Filtros para la tabla `minuta_historial`
--
ALTER TABLE `minuta_historial`
  ADD CONSTRAINT `minuta_historial_ibfk_1` FOREIGN KEY (`Id_minuta`) REFERENCES `minuta` (`Id_minuta`) ON DELETE CASCADE,
  ADD CONSTRAINT `minuta_historial_ibfk_2` FOREIGN KEY (`Id_usuario`) REFERENCES `usuario` (`Id_usuario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `minuta_participante`
--
ALTER TABLE `minuta_participante`
  ADD CONSTRAINT `minuta_participante_ibfk_1` FOREIGN KEY (`Id_minuta`) REFERENCES `minuta` (`Id_minuta`) ON DELETE CASCADE;

--
-- Filtros para la tabla `minuta_pendiente`
--
ALTER TABLE `minuta_pendiente`
  ADD CONSTRAINT `minuta_pendiente_ibfk_1` FOREIGN KEY (`Id_minuta`) REFERENCES `minuta` (`Id_minuta`) ON DELETE CASCADE;

--
-- Filtros para la tabla `minuta_tema`
--
ALTER TABLE `minuta_tema`
  ADD CONSTRAINT `minuta_tema_ibfk_1` FOREIGN KEY (`Id_minuta`) REFERENCES `minuta` (`Id_minuta`) ON DELETE CASCADE;

--
-- Filtros para la tabla `notificacion`
--
ALTER TABLE `notificacion`
  ADD CONSTRAINT `notificacion_ibfk_1` FOREIGN KEY (`Id_usuario`) REFERENCES `usuario` (`Id_usuario`) ON DELETE CASCADE,
  ADD CONSTRAINT `notificacion_ibfk_2` FOREIGN KEY (`Id_ticket`) REFERENCES `ticket` (`Id_ticket`) ON DELETE CASCADE;

--
-- Filtros para la tabla `notificacion_minuta`
--
ALTER TABLE `notificacion_minuta`
  ADD CONSTRAINT `notificacion_minuta_ibfk_1` FOREIGN KEY (`Id_usuario`) REFERENCES `usuario` (`Id_usuario`) ON DELETE CASCADE,
  ADD CONSTRAINT `notificacion_minuta_ibfk_2` FOREIGN KEY (`Id_minuta`) REFERENCES `minuta` (`Id_minuta`) ON DELETE CASCADE;

--
-- Filtros para la tabla `ticket`
--
ALTER TABLE `ticket`
  ADD CONSTRAINT `ticket_ibfk_1` FOREIGN KEY (`Id_usuario`) REFERENCES `usuario` (`Id_usuario`),
  ADD CONSTRAINT `ticket_ibfk_2` FOREIGN KEY (`Id_estado`) REFERENCES `estado` (`Id_estado`),
  ADD CONSTRAINT `ticket_ibfk_3` FOREIGN KEY (`Id_prioridad`) REFERENCES `prioridad` (`Id_prioridad`),
  ADD CONSTRAINT `ticket_ibfk_4` FOREIGN KEY (`Id_categoria`) REFERENCES `categoria` (`Id_categoria`),
  ADD CONSTRAINT `ticket_ibfk_5` FOREIGN KEY (`Id_tecnico_asignado`) REFERENCES `usuario` (`Id_usuario`),
  ADD CONSTRAINT `ticket_ibfk_6` FOREIGN KEY (`Id_encuesta`) REFERENCES `encuestasatisfaccion` (`Id_encuesta`);

--
-- Filtros para la tabla `usuariorol`
--
ALTER TABLE `usuariorol`
  ADD CONSTRAINT `usuariorol_ibfk_1` FOREIGN KEY (`Id_rol`) REFERENCES `rol` (`Id_rol`) ON DELETE CASCADE,
  ADD CONSTRAINT `usuariorol_ibfk_2` FOREIGN KEY (`Id_usuario`) REFERENCES `usuario` (`Id_usuario`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
