DROP DATABASE IF EXISTS campeonato;
CREATE DATABASE campeonato;
USE campeonato;

-- Creación de la tabla equipo
CREATE TABLE equipo (
cod_equipo CHAR(3) PRIMARY KEY,
nombre VARCHAR(30) NOT NULL
) ENGINE=InnoDB;

-- Creación de la tabla concursante
CREATE TABLE concursante (
cod_concur CHAR(3) PRIMARY KEY,
nombre VARCHAR(30) NOT NULL,
cuota DECIMAL(10, 2),
sexo ENUM('H', 'M', 'N/A') NOT NULL,
cod_equipo CHAR(3),
cod_idolo CHAR(3),
email VARCHAR(50) UNIQUE NOT NULL,

```
CONSTRAINT FK_Concursante_Equipo FOREIGN KEY (cod_equipo)
    REFERENCES equipo(cod_equipo)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,

CONSTRAINT FK_Concursante_Idolo FOREIGN KEY (cod_idolo)
    REFERENCES concursante(cod_concur)
    ON DELETE SET NULL
    ON UPDATE CASCADE
```

) ENGINE=InnoDB;

-- Creación de la tabla juego
CREATE TABLE juego (
cod_juego CHAR(3) PRIMARY KEY,
nombre VARCHAR(30) NOT NULL UNIQUE,
dificultad ENUM('ALTA', 'MEDIA', 'BAJA') NOT NULL,
me_gusta INT UNSIGNED,
cod_equipo CHAR(3),

```
CONSTRAINT FK_Juego_Equipo FOREIGN KEY (cod_equipo)
    REFERENCES equipo(cod_equipo)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
```

) ENGINE=InnoDB;

-- Creación de la tabla participa
CREATE TABLE participa (
cod_concur CHAR(3),
cod_juego CHAR(3),
puntos INT UNSIGNED NOT NULL DEFAULT 0,

```
PRIMARY KEY (cod_concur, cod_juego),

CONSTRAINT FK_Participa_Concursante FOREIGN KEY (cod_concur)
    REFERENCES concursante(cod_concur)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

CONSTRAINT FK_Participa_Juego FOREIGN KEY (cod_juego)
    REFERENCES juego(cod_juego)
    ON DELETE CASCADE
    ON UPDATE CASCADE
```

) ENGINE=InnoDB;
