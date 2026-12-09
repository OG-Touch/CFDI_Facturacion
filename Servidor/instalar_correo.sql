-- Tablas de Correo Oregano en la base del hosting (la de oregano_privado/config.php).
-- Ejecutar una vez en phpMyAdmin. Se puede repetir sin error.

-- RFC que han enviado. Se registran solos en su primer envio.
-- Administracion: bloqueado=1 (con motivo) suspende el RFC; limite_diario cambia
-- su limite (NULL = el general de config_correo.php).
CREATE TABLE IF NOT EXISTS correo_rfc (
    rfc            VARCHAR(13)  NOT NULL,
    id_empresa     VARCHAR(5)   NULL,
    nombre         VARCHAR(120) NULL,
    primer_envio   DATETIME     NOT NULL,
    ultimo_envio   DATETIME     NULL,
    bloqueado      TINYINT(1)   NOT NULL DEFAULT 0,
    motivo         VARCHAR(250) NULL,
    limite_diario  INT          NULL,
    PRIMARY KEY (rfc)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bitacora de envios y rechazos (sin contenido ni destinatarios).
CREATE TABLE IF NOT EXISTS correo_envios_srv (
    id             BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    fecha          DATETIME     NOT NULL,
    rfc            VARCHAR(13)  NOT NULL DEFAULT '',
    id_empresa     VARCHAR(5)   NOT NULL DEFAULT '',
    ip             VARCHAR(45)  NOT NULL DEFAULT '',
    destinatarios  SMALLINT     NOT NULL DEFAULT 0,
    bytes          INT UNSIGNED NOT NULL DEFAULT 0,
    resultado      VARCHAR(10)  NOT NULL,          -- OK, ERROR, RECHAZO
    codigo         VARCHAR(20)  NOT NULL DEFAULT '', -- FIRMA, BLOQUEADO, LIMITE_DIARIO, MTA
    version        VARCHAR(20)  NOT NULL DEFAULT '',
    PRIMARY KEY (id),
    INDEX idx_rfc_fecha (rfc, fecha),
    INDEX idx_ip_fecha (ip, fecha),
    INDEX idx_fecha (fecha)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Nonces usados (evita reenviar una peticion capturada). Se limpian solos.
CREATE TABLE IF NOT EXISTS correo_nonces (
    nonce   CHAR(32) NOT NULL,
    creado  DATETIME NOT NULL,
    PRIMARY KEY (nonce),
    INDEX idx_creado (creado)
) ENGINE=InnoDB DEFAULT CHARSET=ascii;

-- Ejemplos de administracion:
--   UPDATE correo_rfc SET bloqueado=1, motivo='Spam reportado' WHERE rfc='XAXX010101000';
--   UPDATE correo_rfc SET limite_diario=300 WHERE rfc='MOEL950228RS9';
--   SELECT rfc, COUNT(*) FROM correo_envios_srv WHERE resultado='OK' AND fecha>=CURDATE() GROUP BY rfc;
