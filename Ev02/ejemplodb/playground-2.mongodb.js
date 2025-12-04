// MongoDB Playground
// Use Ctrl+Space inside a snippet or a string literal to trigger completions.

// The current database to use.
use("Evaluacion2");

// Find a document in a collection.
db.getCollection("Base_de_datos").findOne({
    use("Evaluacion2");

    CREATE TABLE REGIONES (
        id_region INT PRIMARY KEY AUTO_INCREMENT,
        nombre_region VARCHAR(100) NOT NULL,
        codigo_region VARCHAR(10),
        capital_regional VARCHAR(100)
    );
    
    CREATE TABLE MUNICIPIOS (
        id_municipio INT PRIMARY KEY AUTO_INCREMENT,
        nombre_municipio VARCHAR(100) NOT NULL,
        codigo_municipio VARCHAR(10),
        id_region INT,
        poblacion INT,
        superficie_km2 DECIMAL(10,2),
        CONSTRAINT FK_REGION FOREIGN KEY (id_region) REFERENCES REGIONES(id_region)
    );
    
    CREATE TABLE EMPRESAS_CONSTRUCTORAS (
        id_empresa INT PRIMARY KEY AUTO_INCREMENT,
        rut_empresa VARCHAR(20) UNIQUE,
        razon_social VARCHAR(200) NOT NULL,
        telefono VARCHAR(20),
        email VARCHAR(100),
        direccion VARCHAR(200),
        certificacion_industrializada BOOLEAN,
        años_experiencia INT,
        capacidad_construccion_anual INT,
        estado_empresa VARCHAR(50),
        fecha_registro DATE
    );
    
    CREATE TABLE TERRENOS (
        id_terreno INT PRIMARY KEY AUTO_INCREMENT,
        direccion VARCHAR(200),
        id_municipio INT,
        superficie_total DECIMAL(10,2),
        coordenadas_gps VARCHAR(50),
        servicios_agua BOOLEAN,
        servicios_electricidad BOOLEAN,
        servicios_alcantarillado BOOLEAN,
        acceso_transporte BOOLEAN,
        factibilidad_construccion BOOLEAN,
        estado_terreno VARCHAR(50),
        precio_m2 DECIMAL(10,2),
        fecha_registro DATE,
        CONSTRAINT FK_MUNICIPIO_TERRENO FOREIGN KEY (id_municipio) REFERENCES MUNICIPIOS(id_municipio)
    );
    
    CREATE TABLE PROYECTOS_HABITACIONALES (
        id_proyecto INT PRIMARY KEY AUTO_INCREMENT,
        nombre_proyecto VARCHAR(200),
        descripcion TEXT,
        id_municipio INT,
        id_empresa_constructora INT,
        id_terreno INT,
        numero_viviendas INT,
        tipo_vivienda VARCHAR(100),
        superficie_vivienda DECIMAL(8,2),
        precio_unitario DECIMAL(12,2),
        fecha_inicio DATE,
        fecha_fin_estimada DATE,
        estado_proyecto VARCHAR(50),
        certificacion_ambiental VARCHAR(50),
        tecnologia_construccion VARCHAR(100),
        CONSTRAINT FK_MUNICIPIO_PROYECTO FOREIGN KEY (id_municipio) REFERENCES MUNICIPIOS(id_municipio),
        CONSTRAINT FK_EMPRESA_PROYECTO FOREIGN KEY (id_empresa_constructora) REFERENCES EMPRESAS_CONSTRUCTORAS(id_empresa),
        CONSTRAINT FK_TERRENO_PROYECTO FOREIGN KEY (id_terreno) REFERENCES TERRENOS(id_terreno)
    );
    
    CREATE TABLE BENEFICIARIOS (
        id_beneficiario INT PRIMARY KEY AUTO_INCREMENT,
        rut VARCHAR(20) UNIQUE,
        nombre VARCHAR(100),
        apellidos VARCHAR(100),
        fecha_nacimiento DATE,
        telefono VARCHAR(20),
        email VARCHAR(100),
        direccion VARCHAR(200),
        id_municipio INT,
        estado_civil VARCHAR(50),
        ingresos_familiares DECIMAL(12,2),
        numero_integrantes INT,
        puntaje_socioeconomico INT,
        estado_beneficiario VARCHAR(50),
        fecha_registro DATE,
        CONSTRAINT FK_MUNICIPIO_BENEFICIARIO FOREIGN KEY (id_municipio) REFERENCES MUNICIPIOS(id_municipio)
    );
    
    CREATE TABLE POSTULACIONES (
        id_postulacion INT PRIMARY KEY AUTO_INCREMENT,
        id_beneficiario INT,
        id_proyecto INT,
        fecha_postulacion DATE,
        estado_postulacion VARCHAR(50),
        puntaje_asignado INT,
        fecha_asignacion DATE,
        observaciones TEXT,
        documentos_adjuntos TEXT,
        CONSTRAINT FK_BENEFICIARIO_POSTULACION FOREIGN KEY (id_beneficiario) REFERENCES BENEFICIARIOS(id_beneficiario),
        CONSTRAINT FK_PROYECTO_POSTULACION FOREIGN KEY (id_proyecto) REFERENCES PROYECTOS_HABITACIONALES(id_proyecto)
    );
    
    CREATE TABLE INSTITUCIONES (
        id_institucion INT PRIMARY KEY AUTO_INCREMENT,
        nombre_institucion VARCHAR(200),
        tipo_institucion VARCHAR(100),
        rut_institucion VARCHAR(20),
        direccion VARCHAR(200),
        telefono VARCHAR(20),
        email_contacto VARCHAR(100)
    );
    
    CREATE TABLE USUARIOS_SISTEMA (
        id_usuario INT PRIMARY KEY AUTO_INCREMENT,
        username VARCHAR(100) UNIQUE,
        password_hash VARCHAR(255),
        email VARCHAR(100),
        nombre VARCHAR(100),
        apellidos VARCHAR(100),
        tipo_usuario VARCHAR(50),
        id_institucion INT,
        estado_usuario VARCHAR(50),
        fecha_ultimo_acceso DATETIME,
        fecha_registro DATE,
        CONSTRAINT FK_INSTITUCION_USUARIO FOREIGN KEY (id_institucion) REFERENCES INSTITUCIONES(id_institucion)
    );
});
