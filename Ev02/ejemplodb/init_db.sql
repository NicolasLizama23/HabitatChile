-- Creación de tablas para el sistema de gestión habitacional

-- Tabla REGIONES
CREATE TABLE REGIONES (
    id_region INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre_region VARCHAR(100) NOT NULL,
    codigo_region VARCHAR(10) NOT NULL UNIQUE
);

-- Tabla MUNICIPIOS
CREATE TABLE MUNICIPIOS (
    id_municipio INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre_municipio VARCHAR(100) NOT NULL,
    codigo_municipio VARCHAR(10) NOT NULL UNIQUE,
    id_region INTEGER NOT NULL,
    FOREIGN KEY (id_region) REFERENCES REGIONES(id_region)
);

-- Tabla EMPRESAS_CONSTRUCTORAS
CREATE TABLE EMPRESAS_CONSTRUCTORAS (
    id_empresa_constructora INTEGER PRIMARY KEY AUTOINCREMENT,
    razon_social VARCHAR(200) NOT NULL,
    rut_empresa VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(100),
    telefono VARCHAR(20),
    direccion TEXT,
    fecha_registro DATE DEFAULT CURRENT_DATE
);

-- Tabla TERRENOS
CREATE TABLE TERRENOS (
    id_terreno INTEGER PRIMARY KEY AUTOINCREMENT,
    direccion TEXT NOT NULL,
    superficie DECIMAL(10,2) NOT NULL,
    id_municipio INTEGER NOT NULL,
    estado_terreno VARCHAR(50) DEFAULT 'Disponible',
    fecha_registro DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (id_municipio) REFERENCES MUNICIPIOS(id_municipio)
);

-- Tabla PROYECTOS_HABITACIONALES
CREATE TABLE PROYECTOS_HABITACIONALES (
    id_proyecto INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre_proyecto VARCHAR(200) NOT NULL,
    descripcion TEXT,
    id_municipio INTEGER NOT NULL,
    id_empresa_constructora INTEGER NOT NULL,
    id_terreno INTEGER NOT NULL,
    tipo_vivienda VARCHAR(50) NOT NULL,
    numero_viviendas INTEGER NOT NULL,
    superficie_vivienda DECIMAL(8,2) NOT NULL,
    precio_vivienda DECIMAL(12,2) NOT NULL,
    fecha_inicio DATE,
    fecha_fin_estimada DATE,
    plazo_construccion INTEGER,
    estado_proyecto VARCHAR(50) DEFAULT 'En Planificación',
    porcentaje_avance DECIMAL(5,2) DEFAULT 0,
    fecha_registro DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (id_municipio) REFERENCES MUNICIPIOS(id_municipio),
    FOREIGN KEY (id_empresa_constructora) REFERENCES EMPRESAS_CONSTRUCTORAS(id_empresa_constructora),
    FOREIGN KEY (id_terreno) REFERENCES TERRENOS(id_terreno)
);

-- Tabla BENEFICIARIOS
CREATE TABLE BENEFICIARIOS (
    id_beneficiario INTEGER PRIMARY KEY AUTOINCREMENT,
    rut VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    estado_civil VARCHAR(20),
    email VARCHAR(100),
    telefono VARCHAR(20),
    direccion TEXT,
    id_municipio INTEGER,
    ingresos_familiares DECIMAL(12,2),
    numero_integrantes INTEGER,
    puntaje_socioeconomico INTEGER,
    estado_beneficiario VARCHAR(50) DEFAULT 'Pendiente',
    fecha_registro DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (id_municipio) REFERENCES MUNICIPIOS(id_municipio)
);

-- Tabla POSTULACIONES
CREATE TABLE POSTULACIONES (
    id_postulacion INTEGER PRIMARY KEY AUTOINCREMENT,
    id_beneficiario INTEGER NOT NULL,
    id_proyecto INTEGER NOT NULL,
    fecha_postulacion DATE DEFAULT CURRENT_DATE,
    estado_postulacion VARCHAR(50) DEFAULT 'Pendiente',
    puntaje_asignado INTEGER,
    fecha_asignacion DATE,
    observaciones TEXT,
    documentos_adjuntos TEXT,
    FOREIGN KEY (id_beneficiario) REFERENCES BENEFICIARIOS(id_beneficiario),
    FOREIGN KEY (id_proyecto) REFERENCES PROYECTOS_HABITACIONALES(id_proyecto)
);

-- Tabla INSTITUCIONES (para futuras expansiones)
CREATE TABLE INSTITUCIONES (
    id_institucion INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre_institucion VARCHAR(200) NOT NULL,
    tipo_institucion VARCHAR(50),
    rut_institucion VARCHAR(20) UNIQUE,
    email VARCHAR(100),
    telefono VARCHAR(20),
    direccion TEXT,
    fecha_registro DATE DEFAULT CURRENT_DATE
);

-- Tabla USUARIOS_SISTEMA (para gestión de accesos)
CREATE TABLE USUARIOS_SISTEMA (
    id_usuario INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre_usuario VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    nombre_completo VARCHAR(200),
    rol VARCHAR(50) DEFAULT 'usuario',
    activo BOOLEAN DEFAULT 1,
    fecha_registro DATE DEFAULT CURRENT_DATE,
    ultimo_acceso DATETIME
);

-- Índices para mejorar el rendimiento
CREATE INDEX idx_municipios_region ON MUNICIPIOS(id_region);
CREATE INDEX idx_proyectos_municipio ON PROYECTOS_HABITACIONALES(id_municipio);
CREATE INDEX idx_proyectos_constructora ON PROYECTOS_HABITACIONALES(id_empresa_constructora);
CREATE INDEX idx_beneficiarios_municipio ON BENEFICIARIOS(id_municipio);
CREATE INDEX idx_postulaciones_beneficiario ON POSTULACIONES(id_beneficiario);
CREATE INDEX idx_postulaciones_proyecto ON POSTULACIONES(id_proyecto);
CREATE INDEX idx_beneficiarios_rut ON BENEFICIARIOS(rut);
CREATE INDEX idx_empresas_rut ON EMPRESAS_CONSTRUCTORAS(rut_empresa);