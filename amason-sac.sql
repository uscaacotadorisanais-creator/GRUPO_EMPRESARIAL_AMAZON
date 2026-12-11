-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 11-11-2026 a las 15:01:42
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
-- Base de datos: `amason-sac`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asignaciones_herramientas`
--

CREATE TABLE `asignaciones_herramientas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `herramienta_id` bigint(20) UNSIGNED NOT NULL,
  `tecnico_id` bigint(20) UNSIGNED NOT NULL,
  `orden_trabajo_id` bigint(20) UNSIGNED DEFAULT NULL,
  `asignado_por` bigint(20) UNSIGNED NOT NULL,
  `fecha_asignacion` datetime NOT NULL,
  `condicion_entrega` varchar(255) DEFAULT NULL,
  `fecha_devolucion` datetime DEFAULT NULL,
  `recibido_por` bigint(20) UNSIGNED DEFAULT NULL,
  `condicion_devolucion` varchar(255) DEFAULT NULL,
  `estado` varchar(30) NOT NULL DEFAULT 'prestada',
  `observaciones` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('amason-sac-cache-spatie.permission.cache', 'a:3:{s:5:\"alias\";a:4:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"r\";s:5:\"roles\";}s:11:\"permissions\";a:47:{i:0;a:4:{s:1:\"a\";i:1;s:1:\"b\";s:9:\"panel.ver\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:5:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:5;}}i:1;a:4:{s:1:\"a\";i:2;s:1:\"b\";s:12:\"usuarios.ver\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:2;a:4:{s:1:\"a\";i:3;s:1:\"b\";s:14:\"usuarios.crear\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:3;a:4:{s:1:\"a\";i:4;s:1:\"b\";s:15:\"usuarios.editar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:4;a:4:{s:1:\"a\";i:5;s:1:\"b\";s:17:\"usuarios.eliminar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:5;a:4:{s:1:\"a\";i:6;s:1:\"b\";s:9:\"roles.ver\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:6;a:4:{s:1:\"a\";i:7;s:1:\"b\";s:12:\"roles.editar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:7;a:4:{s:1:\"a\";i:8;s:1:\"b\";s:12:\"clientes.ver\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:8;a:4:{s:1:\"a\";i:9;s:1:\"b\";s:14:\"clientes.crear\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:9;a:4:{s:1:\"a\";i:10;s:1:\"b\";s:15:\"clientes.editar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:10;a:4:{s:1:\"a\";i:11;s:1:\"b\";s:17:\"clientes.eliminar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:11;a:4:{s:1:\"a\";i:12;s:1:\"b\";s:13:\"vehiculos.ver\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:12;a:4:{s:1:\"a\";i:13;s:1:\"b\";s:15:\"vehiculos.crear\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:13;a:4:{s:1:\"a\";i:14;s:1:\"b\";s:16:\"vehiculos.editar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:14;a:4:{s:1:\"a\";i:15;s:1:\"b\";s:18:\"vehiculos.eliminar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:15;a:4:{s:1:\"a\";i:16;s:1:\"b\";s:19:\"vehiculos.historial\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:16;a:4:{s:1:\"a\";i:17;s:1:\"b\";s:15:\"proveedores.ver\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:17;a:4:{s:1:\"a\";i:18;s:1:\"b\";s:17:\"proveedores.crear\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:18;a:4:{s:1:\"a\";i:19;s:1:\"b\";s:18:\"proveedores.editar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:19;a:4:{s:1:\"a\";i:20;s:1:\"b\";s:20:\"proveedores.eliminar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:20;a:4:{s:1:\"a\";i:21;s:1:\"b\";s:12:\"tecnicos.ver\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:21;a:4:{s:1:\"a\";i:22;s:1:\"b\";s:14:\"tecnicos.crear\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:22;a:4:{s:1:\"a\";i:23;s:1:\"b\";s:15:\"tecnicos.editar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:23;a:4:{s:1:\"a\";i:24;s:1:\"b\";s:17:\"tecnicos.eliminar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:24;a:4:{s:1:\"a\";i:25;s:1:\"b\";s:13:\"servicios.ver\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:25;a:4:{s:1:\"a\";i:26;s:1:\"b\";s:15:\"servicios.crear\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:26;a:4:{s:1:\"a\";i:27;s:1:\"b\";s:16:\"servicios.editar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:27;a:4:{s:1:\"a\";i:28;s:1:\"b\";s:18:\"servicios.eliminar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:28;a:4:{s:1:\"a\";i:29;s:1:\"b\";s:19:\"ordenes_trabajo.ver\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:5;}}i:29;a:4:{s:1:\"a\";i:30;s:1:\"b\";s:21:\"ordenes_trabajo.crear\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:30;a:4:{s:1:\"a\";i:31;s:1:\"b\";s:22:\"ordenes_trabajo.editar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:31;a:4:{s:1:\"a\";i:32;s:1:\"b\";s:24:\"ordenes_trabajo.eliminar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:32;a:4:{s:1:\"a\";i:33;s:1:\"b\";s:32:\"ordenes_trabajo.asignar_tecnicos\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:33;a:4:{s:1:\"a\";i:34;s:1:\"b\";s:37:\"ordenes_trabajo.registrar_actividades\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:3;}}i:34;a:4:{s:1:\"a\";i:35;s:1:\"b\";s:16:\"herramientas.ver\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:35;a:4:{s:1:\"a\";i:36;s:1:\"b\";s:18:\"herramientas.crear\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:36;a:4:{s:1:\"a\";i:37;s:1:\"b\";s:19:\"herramientas.editar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:37;a:4:{s:1:\"a\";i:38;s:1:\"b\";s:21:\"herramientas.eliminar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:38;a:4:{s:1:\"a\";i:39;s:1:\"b\";s:20:\"herramientas.asignar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:39;a:4:{s:1:\"a\";i:40;s:1:\"b\";s:13:\"repuestos.ver\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;}}i:40;a:4:{s:1:\"a\";i:41;s:1:\"b\";s:15:\"repuestos.crear\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:41;a:4:{s:1:\"a\";i:42;s:1:\"b\";s:16:\"repuestos.editar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:42;a:4:{s:1:\"a\";i:43;s:1:\"b\";s:18:\"repuestos.eliminar\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:1:{i:0;i:1;}}i:43;a:4:{s:1:\"a\";i:44;s:1:\"b\";s:16:\"inventario.mover\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:4;}}i:44;a:4:{s:1:\"a\";i:45;s:1:\"b\";s:16:\"comprobantes.ver\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:5;}}i:45;a:4:{s:1:\"a\";i:46;s:1:\"b\";s:18:\"comprobantes.crear\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:2:{i:0;i:1;i:1;i:5;}}i:46;a:4:{s:1:\"a\";i:47;s:1:\"b\";s:12:\"reportes.ver\";s:1:\"c\";s:3:\"web\";s:1:\"r\";a:3:{i:0;i:1;i:1;i:4;i:2;i:5;}}}s:5:\"roles\";a:5:{i:0;a:3:{s:1:\"a\";i:1;s:1:\"b\";s:13:\"Administrador\";s:1:\"c\";s:3:\"web\";}i:1;a:3:{s:1:\"a\";i:2;s:1:\"b\";s:13:\"Recepcionista\";s:1:\"c\";s:3:\"web\";}i:2;a:3:{s:1:\"a\";i:3;s:1:\"b\";s:7:\"Tecnico\";s:1:\"c\";s:3:\"web\";}i:3;a:3:{s:1:\"a\";i:4;s:1:\"b\";s:10:\"Almacenero\";s:1:\"c\";s:3:\"web\";}i:4;a:3:{s:1:\"a\";i:5;s:1:\"b\";s:11:\"Facturacion\";s:1:\"c\";s:3:\"web\";}}}', 1794491806);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tipo_documento` varchar(10) NOT NULL DEFAULT 'DNI',
  `numero_documento` varchar(20) NOT NULL,
  `nombre` varchar(180) NOT NULL,
  `nombre_comercial` varchar(180) DEFAULT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `correo` varchar(120) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `observaciones` text DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id`, `tipo_documento`, `numero_documento`, `nombre`, `nombre_comercial`, `telefono`, `correo`, `direccion`, `observaciones`, `activo`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'DNI', '77322290', 'franklin gustavo', 'GGGGGGGGGGGG', '901153248', 'franklin@gmail.com', 'avn calloña sin numero', NULL, 1, '2026-11-11 03:52:52', '2026-11-11 03:53:33', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `herramientas`
--

CREATE TABLE `herramientas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `codigo` varchar(30) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `marca` varchar(80) DEFAULT NULL,
  `numero_serie` varchar(80) DEFAULT NULL,
  `categoria` varchar(80) DEFAULT NULL,
  `ubicacion` varchar(100) DEFAULT NULL,
  `estado` varchar(30) NOT NULL DEFAULT 'disponible',
  `observaciones` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_crear_tablas_usuarios', 1),
(2, '0001_01_01_000001_crear_tablas_cache', 1),
(3, '0001_01_01_000002_crear_tablas_colas', 1),
(4, '2026_11_10_000001_crear_tablas_catalogos_maestros', 1),
(5, '2026_11_10_000002_crear_tablas_herramientas_y_repuestos', 1),
(6, '2026_11_10_000003_crear_tablas_ordenes_trabajo', 1),
(7, '2026_11_10_000004_crear_tablas_operaciones_taller', 1),
(8, '2026_11_10_000005_crear_tablas_permisos', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `modelo_tiene_permisos`
--

CREATE TABLE `modelo_tiene_permisos` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `modelo_tiene_roles`
--

CREATE TABLE `modelo_tiene_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `modelo_tiene_roles`
--

INSERT INTO `modelo_tiene_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\Usuario', 1),
(1, 'App\\Models\\Usuario', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `movimientos_inventario`
--

CREATE TABLE `movimientos_inventario` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `repuesto_id` bigint(20) UNSIGNED NOT NULL,
  `tipo` varchar(20) NOT NULL,
  `motivo` varchar(50) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `costo_unitario` decimal(10,2) NOT NULL DEFAULT 0.00,
  `stock_anterior` int(11) NOT NULL,
  `stock_posterior` int(11) NOT NULL,
  `proveedor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `orden_trabajo_id` bigint(20) UNSIGNED DEFAULT NULL,
  `documento_referencia` varchar(80) DEFAULT NULL,
  `observaciones` text DEFAULT NULL,
  `usuario_id` bigint(20) UNSIGNED NOT NULL,
  `fecha_movimiento` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ordenes_trabajo`
--

CREATE TABLE `ordenes_trabajo` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `codigo` varchar(30) NOT NULL,
  `cliente_id` bigint(20) UNSIGNED NOT NULL,
  `vehiculo_id` bigint(20) UNSIGNED NOT NULL,
  `creado_por` bigint(20) UNSIGNED NOT NULL,
  `kilometraje_ingreso` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `fecha_ingreso` datetime NOT NULL,
  `fecha_salida_estimada` datetime DEFAULT NULL,
  `fecha_salida_real` datetime DEFAULT NULL,
  `motivo_ingreso` text DEFAULT NULL,
  `diagnostico` text DEFAULT NULL,
  `observaciones` text DEFAULT NULL,
  `estado` varchar(30) NOT NULL DEFAULT 'pendiente',
  `total_servicios` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_repuestos` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_general` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orden_trabajo_actividades`
--

CREATE TABLE `orden_trabajo_actividades` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `orden_trabajo_id` bigint(20) UNSIGNED NOT NULL,
  `tecnico_id` bigint(20) UNSIGNED NOT NULL,
  `orden_trabajo_servicio_id` bigint(20) UNSIGNED DEFAULT NULL,
  `descripcion` text NOT NULL,
  `fecha_inicio` datetime DEFAULT NULL,
  `fecha_fin` datetime DEFAULT NULL,
  `horas_trabajadas` decimal(5,2) DEFAULT NULL,
  `observaciones` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orden_trabajo_repuestos`
--

CREATE TABLE `orden_trabajo_repuestos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `orden_trabajo_id` bigint(20) UNSIGNED NOT NULL,
  `repuesto_id` bigint(20) UNSIGNED NOT NULL,
  `cantidad` int(10) UNSIGNED NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL DEFAULT 0.00,
  `subtotal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orden_trabajo_servicios`
--

CREATE TABLE `orden_trabajo_servicios` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `orden_trabajo_id` bigint(20) UNSIGNED NOT NULL,
  `servicio_id` bigint(20) UNSIGNED NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `cantidad` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `precio_unitario` decimal(10,2) NOT NULL DEFAULT 0.00,
  `subtotal` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orden_trabajo_tecnicos`
--

CREATE TABLE `orden_trabajo_tecnicos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `orden_trabajo_id` bigint(20) UNSIGNED NOT NULL,
  `tecnico_id` bigint(20) UNSIGNED NOT NULL,
  `rol_en_orden` varchar(60) DEFAULT NULL,
  `fecha_asignacion` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `permisos`
--

CREATE TABLE `permisos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `permisos`
--

INSERT INTO `permisos` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'panel.ver', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(2, 'usuarios.ver', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(3, 'usuarios.crear', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(4, 'usuarios.editar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(5, 'usuarios.eliminar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(6, 'roles.ver', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(7, 'roles.editar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(8, 'clientes.ver', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(9, 'clientes.crear', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(10, 'clientes.editar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(11, 'clientes.eliminar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(12, 'vehiculos.ver', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(13, 'vehiculos.crear', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(14, 'vehiculos.editar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(15, 'vehiculos.eliminar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(16, 'vehiculos.historial', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(17, 'proveedores.ver', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(18, 'proveedores.crear', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(19, 'proveedores.editar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(20, 'proveedores.eliminar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(21, 'tecnicos.ver', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(22, 'tecnicos.crear', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(23, 'tecnicos.editar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(24, 'tecnicos.eliminar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(25, 'servicios.ver', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(26, 'servicios.crear', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(27, 'servicios.editar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(28, 'servicios.eliminar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(29, 'ordenes_trabajo.ver', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(30, 'ordenes_trabajo.crear', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(31, 'ordenes_trabajo.editar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(32, 'ordenes_trabajo.eliminar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(33, 'ordenes_trabajo.asignar_tecnicos', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(34, 'ordenes_trabajo.registrar_actividades', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(35, 'herramientas.ver', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(36, 'herramientas.crear', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(37, 'herramientas.editar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(38, 'herramientas.eliminar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(39, 'herramientas.asignar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(40, 'repuestos.ver', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(41, 'repuestos.crear', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(42, 'repuestos.editar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(43, 'repuestos.eliminar', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(44, 'inventario.mover', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(45, 'comprobantes.ver', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(46, 'comprobantes.crear', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(47, 'reportes.ver', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedores`
--

CREATE TABLE `proveedores` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ruc` varchar(11) NOT NULL,
  `razon_social` varchar(180) NOT NULL,
  `nombre_contacto` varchar(120) DEFAULT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `correo` varchar(120) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `repuestos`
--

CREATE TABLE `repuestos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sku` varchar(40) NOT NULL,
  `nombre` varchar(180) NOT NULL,
  `marca` varchar(80) DEFAULT NULL,
  `categoria` varchar(80) DEFAULT NULL,
  `vehiculos_compatibles` varchar(255) DEFAULT NULL,
  `unidad` varchar(20) NOT NULL DEFAULT 'UND',
  `ubicacion` varchar(80) DEFAULT NULL,
  `precio_costo` decimal(10,2) NOT NULL DEFAULT 0.00,
  `precio_venta` decimal(10,2) NOT NULL DEFAULT 0.00,
  `stock_actual` int(11) NOT NULL DEFAULT 0,
  `stock_minimo` int(11) NOT NULL DEFAULT 0,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Administrador', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(2, 'Recepcionista', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(3, 'Tecnico', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(4, 'Almacenero', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57'),
(5, 'Facturacion', 'web', '2026-11-11 03:42:57', '2026-11-11 03:42:57');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol_tiene_permisos`
--

CREATE TABLE `rol_tiene_permisos` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `rol_tiene_permisos`
--

INSERT INTO `rol_tiene_permisos` (`permission_id`, `role_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(8, 2),
(8, 5),
(9, 1),
(9, 2),
(9, 5),
(10, 1),
(10, 2),
(10, 5),
(11, 1),
(12, 1),
(12, 2),
(12, 3),
(13, 1),
(13, 2),
(14, 1),
(14, 2),
(15, 1),
(16, 1),
(16, 2),
(16, 3),
(17, 1),
(17, 4),
(18, 1),
(18, 4),
(19, 1),
(19, 4),
(20, 1),
(21, 1),
(21, 2),
(22, 1),
(23, 1),
(24, 1),
(25, 1),
(25, 2),
(26, 1),
(27, 1),
(28, 1),
(29, 1),
(29, 2),
(29, 3),
(29, 5),
(30, 1),
(30, 2),
(31, 1),
(31, 2),
(32, 1),
(33, 1),
(33, 2),
(34, 1),
(34, 3),
(35, 1),
(35, 3),
(35, 4),
(36, 1),
(36, 4),
(37, 1),
(37, 4),
(38, 1),
(39, 1),
(39, 4),
(40, 1),
(40, 2),
(40, 3),
(40, 4),
(41, 1),
(41, 4),
(42, 1),
(42, 4),
(43, 1),
(44, 1),
(44, 4),
(45, 1),
(45, 5),
(46, 1),
(46, 5),
(47, 1),
(47, 4),
(47, 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicios`
--

CREATE TABLE `servicios` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `codigo` varchar(30) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `categoria` varchar(30) NOT NULL DEFAULT 'preventivo',
  `precio_base` decimal(10,2) NOT NULL DEFAULT 0.00,
  `minutos_estimados` int(10) UNSIGNED NOT NULL DEFAULT 60,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `servicios`
--

INSERT INTO `servicios` (`id`, `codigo`, `nombre`, `descripcion`, `categoria`, `precio_base`, `minutos_estimados`, `activo`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'SERV 001', 'Cargador Carga Rápida  25W', NULL, 'preventivo', 3000.00, 60, 1, '2026-11-11 04:23:33', '2026-11-11 04:23:33', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('liTlrSYBELSS1nr3I5A86Ae3ma3IyXfdz0M8RQed', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoibnJJVUVxUlhWVEU3ME5JRlVqc2k3ZklEc2F2TlBaTWxPMGszWDhqZCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wcm92ZWVkb3JlcyI7czo1OiJyb3V0ZSI7czoxNzoicHJvdmVlZG9yZXMuaW5kZXgiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO3M6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjY0OiIzOWE4ODY5MDgwYzc4OGY4YzVkOWM2YmQzY2YxOWQ5ZTM3MDc1MWZmMWVmZDU1MzY1ZjJmODc3YTZmZDAzNDFmIjt9', 1794371037),
('UJ8fKTr0XJh6LwTBUxZQHovjBylPCAxQ0rA32Lj4', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiVWowYml3SmhkSVVYZ2l3VlNUQlBCMEFxSUlIaEFxWWFrUno3UWU5NyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wYW5lbCI7czo1OiJyb3V0ZSI7czo1OiJwYW5lbCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjI7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjQ6IjNkMDFkYTIyZmZiMjM5NjA0MTNlN2FhOTFiNTA4YWQyNDY5NWUzNDIzZmUxZmNlMTE3NTc2NTFmYzY2MDVmMzciO30=', 1794405412);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tecnicos`
--

CREATE TABLE `tecnicos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `usuario_id` bigint(20) UNSIGNED DEFAULT NULL,
  `dni` varchar(15) NOT NULL,
  `nombre_completo` varchar(150) NOT NULL,
  `especialidad` varchar(100) DEFAULT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `correo` varchar(120) DEFAULT NULL,
  `fecha_ingreso` date DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tokens_restablecimiento_contrasena`
--

CREATE TABLE `tokens_restablecimiento_contrasena` (
  `correo` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `correo` varchar(255) NOT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `correo_verificado_en` timestamp NULL DEFAULT NULL,
  `contrasena` varchar(255) NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `token_recuerdo` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `correo`, `telefono`, `correo_verificado_en`, `contrasena`, `activo`, `token_recuerdo`, `created_at`, `updated_at`) VALUES
(1, 'Administrador AMASON', 'admin@amasonsac.com', '999000000', NULL, '$2y$12$kpMW/b7l6cao1BZEMPWUmuY0kR7/RBBKPhRaAvJ8rgfbv/Sqnsp2y', 1, NULL, '2026-11-11 03:42:58', '2026-11-11 03:42:58'),
(2, 'Administrador AMASON', 'admin@gmail.com', '999000000', NULL, '$2y$12$kKFadPj8/xrk9LyD/O5BTOW2XfimlurGQ.hurtEgwaVObQVtGhvBm', 1, NULL, '2026-11-11 13:54:49', '2026-11-11 13:54:49');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vehiculos`
--

CREATE TABLE `vehiculos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cliente_id` bigint(20) UNSIGNED NOT NULL,
  `placa` varchar(20) NOT NULL,
  `marca` varchar(80) NOT NULL,
  `modelo` varchar(80) NOT NULL,
  `anio` smallint(5) UNSIGNED DEFAULT NULL,
  `vin` varchar(50) DEFAULT NULL,
  `numero_motor` varchar(60) DEFAULT NULL,
  `color` varchar(40) DEFAULT NULL,
  `tipo_combustible` varchar(30) DEFAULT NULL,
  `kilometraje_actual` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `observaciones` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `asignaciones_herramientas`
--
ALTER TABLE `asignaciones_herramientas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `asignaciones_herramientas_tecnico_id_foreign` (`tecnico_id`),
  ADD KEY `asignaciones_herramientas_orden_trabajo_id_foreign` (`orden_trabajo_id`),
  ADD KEY `asignaciones_herramientas_asignado_por_foreign` (`asignado_por`),
  ADD KEY `asignaciones_herramientas_recibido_por_foreign` (`recibido_por`),
  ADD KEY `asignaciones_herramientas_herramienta_id_estado_index` (`herramienta_id`,`estado`);

--
-- Indices de la tabla `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indices de la tabla `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `clientes_numero_documento_unique` (`numero_documento`);

--
-- Indices de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indices de la tabla `herramientas`
--
ALTER TABLE `herramientas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `herramientas_codigo_unique` (`codigo`);

--
-- Indices de la tabla `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indices de la tabla `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `modelo_tiene_permisos`
--
ALTER TABLE `modelo_tiene_permisos`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `modelo_tiene_permisos_modelo_idx` (`model_id`,`model_type`);

--
-- Indices de la tabla `modelo_tiene_roles`
--
ALTER TABLE `modelo_tiene_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `modelo_tiene_roles_modelo_idx` (`model_id`,`model_type`);

--
-- Indices de la tabla `movimientos_inventario`
--
ALTER TABLE `movimientos_inventario`
  ADD PRIMARY KEY (`id`),
  ADD KEY `movimientos_inventario_proveedor_id_foreign` (`proveedor_id`),
  ADD KEY `movimientos_inventario_orden_trabajo_id_foreign` (`orden_trabajo_id`),
  ADD KEY `movimientos_inventario_usuario_id_foreign` (`usuario_id`),
  ADD KEY `movimientos_inventario_repuesto_id_fecha_movimiento_index` (`repuesto_id`,`fecha_movimiento`);

--
-- Indices de la tabla `ordenes_trabajo`
--
ALTER TABLE `ordenes_trabajo`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ordenes_trabajo_codigo_unique` (`codigo`),
  ADD KEY `ordenes_trabajo_cliente_id_foreign` (`cliente_id`),
  ADD KEY `ordenes_trabajo_creado_por_foreign` (`creado_por`),
  ADD KEY `ordenes_trabajo_vehiculo_id_fecha_ingreso_index` (`vehiculo_id`,`fecha_ingreso`),
  ADD KEY `ordenes_trabajo_estado_index` (`estado`);

--
-- Indices de la tabla `orden_trabajo_actividades`
--
ALTER TABLE `orden_trabajo_actividades`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orden_trabajo_actividades_orden_trabajo_id_foreign` (`orden_trabajo_id`),
  ADD KEY `orden_trabajo_actividades_tecnico_id_foreign` (`tecnico_id`),
  ADD KEY `orden_trabajo_actividades_orden_trabajo_servicio_id_foreign` (`orden_trabajo_servicio_id`);

--
-- Indices de la tabla `orden_trabajo_repuestos`
--
ALTER TABLE `orden_trabajo_repuestos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orden_trabajo_repuestos_orden_trabajo_id_foreign` (`orden_trabajo_id`),
  ADD KEY `orden_trabajo_repuestos_repuesto_id_foreign` (`repuesto_id`);

--
-- Indices de la tabla `orden_trabajo_servicios`
--
ALTER TABLE `orden_trabajo_servicios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orden_trabajo_servicios_orden_trabajo_id_foreign` (`orden_trabajo_id`),
  ADD KEY `orden_trabajo_servicios_servicio_id_foreign` (`servicio_id`);

--
-- Indices de la tabla `orden_trabajo_tecnicos`
--
ALTER TABLE `orden_trabajo_tecnicos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orden_trabajo_tecnicos_orden_trabajo_id_tecnico_id_unique` (`orden_trabajo_id`,`tecnico_id`),
  ADD KEY `orden_trabajo_tecnicos_tecnico_id_foreign` (`tecnico_id`);

--
-- Indices de la tabla `permisos`
--
ALTER TABLE `permisos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permisos_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indices de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `proveedores_ruc_unique` (`ruc`);

--
-- Indices de la tabla `repuestos`
--
ALTER TABLE `repuestos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `repuestos_sku_unique` (`sku`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indices de la tabla `rol_tiene_permisos`
--
ALTER TABLE `rol_tiene_permisos`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `rol_tiene_permisos_role_id_foreign` (`role_id`);

--
-- Indices de la tabla `servicios`
--
ALTER TABLE `servicios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `servicios_codigo_unique` (`codigo`);

--
-- Indices de la tabla `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indices de la tabla `tecnicos`
--
ALTER TABLE `tecnicos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tecnicos_dni_unique` (`dni`),
  ADD UNIQUE KEY `tecnicos_usuario_id_unique` (`usuario_id`);

--
-- Indices de la tabla `tokens_restablecimiento_contrasena`
--
ALTER TABLE `tokens_restablecimiento_contrasena`
  ADD PRIMARY KEY (`correo`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `usuarios_correo_unique` (`correo`);

--
-- Indices de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `vehiculos_placa_unique` (`placa`),
  ADD UNIQUE KEY `vehiculos_vin_unique` (`vin`),
  ADD KEY `vehiculos_cliente_id_foreign` (`cliente_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `asignaciones_herramientas`
--
ALTER TABLE `asignaciones_herramientas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `herramientas`
--
ALTER TABLE `herramientas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `movimientos_inventario`
--
ALTER TABLE `movimientos_inventario`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `ordenes_trabajo`
--
ALTER TABLE `ordenes_trabajo`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `orden_trabajo_actividades`
--
ALTER TABLE `orden_trabajo_actividades`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `orden_trabajo_repuestos`
--
ALTER TABLE `orden_trabajo_repuestos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `orden_trabajo_servicios`
--
ALTER TABLE `orden_trabajo_servicios`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `orden_trabajo_tecnicos`
--
ALTER TABLE `orden_trabajo_tecnicos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `permisos`
--
ALTER TABLE `permisos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `repuestos`
--
ALTER TABLE `repuestos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `servicios`
--
ALTER TABLE `servicios`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `tecnicos`
--
ALTER TABLE `tecnicos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `asignaciones_herramientas`
--
ALTER TABLE `asignaciones_herramientas`
  ADD CONSTRAINT `asignaciones_herramientas_asignado_por_foreign` FOREIGN KEY (`asignado_por`) REFERENCES `usuarios` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `asignaciones_herramientas_herramienta_id_foreign` FOREIGN KEY (`herramienta_id`) REFERENCES `herramientas` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `asignaciones_herramientas_orden_trabajo_id_foreign` FOREIGN KEY (`orden_trabajo_id`) REFERENCES `ordenes_trabajo` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `asignaciones_herramientas_recibido_por_foreign` FOREIGN KEY (`recibido_por`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `asignaciones_herramientas_tecnico_id_foreign` FOREIGN KEY (`tecnico_id`) REFERENCES `tecnicos` (`id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `modelo_tiene_permisos`
--
ALTER TABLE `modelo_tiene_permisos`
  ADD CONSTRAINT `modelo_tiene_permisos_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permisos` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `modelo_tiene_roles`
--
ALTER TABLE `modelo_tiene_roles`
  ADD CONSTRAINT `modelo_tiene_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `movimientos_inventario`
--
ALTER TABLE `movimientos_inventario`
  ADD CONSTRAINT `movimientos_inventario_orden_trabajo_id_foreign` FOREIGN KEY (`orden_trabajo_id`) REFERENCES `ordenes_trabajo` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `movimientos_inventario_proveedor_id_foreign` FOREIGN KEY (`proveedor_id`) REFERENCES `proveedores` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `movimientos_inventario_repuesto_id_foreign` FOREIGN KEY (`repuesto_id`) REFERENCES `repuestos` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `movimientos_inventario_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `ordenes_trabajo`
--
ALTER TABLE `ordenes_trabajo`
  ADD CONSTRAINT `ordenes_trabajo_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `ordenes_trabajo_creado_por_foreign` FOREIGN KEY (`creado_por`) REFERENCES `usuarios` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `ordenes_trabajo_vehiculo_id_foreign` FOREIGN KEY (`vehiculo_id`) REFERENCES `vehiculos` (`id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `orden_trabajo_actividades`
--
ALTER TABLE `orden_trabajo_actividades`
  ADD CONSTRAINT `orden_trabajo_actividades_orden_trabajo_id_foreign` FOREIGN KEY (`orden_trabajo_id`) REFERENCES `ordenes_trabajo` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orden_trabajo_actividades_orden_trabajo_servicio_id_foreign` FOREIGN KEY (`orden_trabajo_servicio_id`) REFERENCES `orden_trabajo_servicios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `orden_trabajo_actividades_tecnico_id_foreign` FOREIGN KEY (`tecnico_id`) REFERENCES `tecnicos` (`id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `orden_trabajo_repuestos`
--
ALTER TABLE `orden_trabajo_repuestos`
  ADD CONSTRAINT `orden_trabajo_repuestos_orden_trabajo_id_foreign` FOREIGN KEY (`orden_trabajo_id`) REFERENCES `ordenes_trabajo` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orden_trabajo_repuestos_repuesto_id_foreign` FOREIGN KEY (`repuesto_id`) REFERENCES `repuestos` (`id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `orden_trabajo_servicios`
--
ALTER TABLE `orden_trabajo_servicios`
  ADD CONSTRAINT `orden_trabajo_servicios_orden_trabajo_id_foreign` FOREIGN KEY (`orden_trabajo_id`) REFERENCES `ordenes_trabajo` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orden_trabajo_servicios_servicio_id_foreign` FOREIGN KEY (`servicio_id`) REFERENCES `servicios` (`id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `orden_trabajo_tecnicos`
--
ALTER TABLE `orden_trabajo_tecnicos`
  ADD CONSTRAINT `orden_trabajo_tecnicos_orden_trabajo_id_foreign` FOREIGN KEY (`orden_trabajo_id`) REFERENCES `ordenes_trabajo` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orden_trabajo_tecnicos_tecnico_id_foreign` FOREIGN KEY (`tecnico_id`) REFERENCES `tecnicos` (`id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `rol_tiene_permisos`
--
ALTER TABLE `rol_tiene_permisos`
  ADD CONSTRAINT `rol_tiene_permisos_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permisos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `rol_tiene_permisos_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `tecnicos`
--
ALTER TABLE `tecnicos`
  ADD CONSTRAINT `tecnicos_usuario_id_foreign` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  ADD CONSTRAINT `vehiculos_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
