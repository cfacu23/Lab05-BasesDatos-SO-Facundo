# Laboratorio 5 - Sistemas Operativos y Bases de Datos

**Materia:** Sistemas Operativos  
**Alumno:** Facundo Rodríguez  
**Laboratorio:** Laboratorio 5 - Instalación y gestión de bases de datos en Ubuntu 24.04  
**Entorno:** Azure VM + Ubuntu Server 24.04 LTS + Docker  
**Repositorio:** https://github.com/cfacu23/Lab05-BasesDatos-SO-Facundo.git  

---

## 1. Descripción general

Este laboratorio tiene como objetivo instalar, configurar y administrar distintos motores de bases de datos sobre un entorno Linux. Para realizarlo se utilizó una máquina virtual Ubuntu Server 24.04 LTS en Microsoft Azure y se desplegaron los servicios mediante Docker y Docker Compose.

La práctica integra bases de datos relacionales y no relacionales, administración de servicios, networking, seguridad básica, usuarios, permisos, backups, restauración de datos y automatización mediante scripts Bash.

---

## 2. Tecnologías utilizadas

- Ubuntu Server 24.04 LTS
- Microsoft Azure
- SSH
- Docker
- Docker Compose
- MySQL 8
- PostgreSQL 16
- MongoDB 7
- Redis 7
- Adminer
- Bash
- Cron
- Git y GitHub

---

## 3. Modalidad de trabajo

Se utilizó una modalidad híbrida:

- La infraestructura principal se ejecutó en una máquina virtual de Azure.
- El sistema operativo utilizado fue Ubuntu Server 24.04 LTS.
- Los motores de bases de datos se ejecutaron en contenedores Docker.
- Docker Compose permitió levantar y administrar varios servicios desde un único archivo de configuración.

Esta modalidad permite trabajar de forma ordenada, reproducible y cercana a un entorno real de administración de sistemas.

---

## 4. Servicios desplegados

| Servicio | Imagen Docker | Contenedor | Puerto local |
|---|---|---|---|
| MySQL | mysql:8 | mysql-lab | 127.0.0.1:3306 |
| PostgreSQL | postgres:16 | postgres-lab | 127.0.0.1:5432 |
| MongoDB | mongo:7 | mongodb-lab | 127.0.0.1:27017 |
| Redis | redis:7 | redis-lab | 127.0.0.1:6379 |
| Adminer | adminer:latest | adminer-lab | 127.0.0.1:8080 |

Los puertos de bases de datos se configuraron en localhost para evitar exponerlos directamente a internet.

---

## 5. Estructura del proyecto

```text
Lab05-BasesDatos-SO-Facundo/
├── README.md
├── .gitignore
├── docker/
│   ├── docker-compose.yml
│   └── .env.example
├── sql/
│   ├── mysql_crud.sql
│   └── postgresql_crud.sql
├── nosql/
│   └── mongodb_crud.js
├── scripts/
│   ├── backup_general.sh
│   ├── cron_lab05.txt
│   └── redis_demo.redis
├── backups/
│   └── .gitkeep
├── evidencias/
│   └── capturas/
└── informe/
```

---

## 6. Configuración de Docker Compose

El archivo principal de despliegue se encuentra en:

```bash
docker/docker-compose.yml
```

Para levantar los servicios:

```bash
docker compose -f docker/docker-compose.yml --env-file docker/.env up -d
```

Para verificar los contenedores:

```bash
docker ps
docker compose -f docker/docker-compose.yml --env-file docker/.env ps
```

Para detener los servicios:

```bash
docker compose -f docker/docker-compose.yml --env-file docker/.env down
```

---

## 7. Bases de datos relacionales

### MySQL

En MySQL se realizaron operaciones CRUD sobre una tabla de estudiantes:

- Creación de base de datos.
- Creación de tabla.
- Inserción de registros.
- Consulta de datos.
- Actualización de registros.
- Eliminación de registros.
- Creación de usuario con permisos limitados.
- Backup con mysqldump.
- Restauración del backup en una nueva base.

Archivo utilizado:

```bash
sql/mysql_crud.sql
```

### PostgreSQL

En PostgreSQL se realizaron operaciones CRUD sobre una tabla de materias:

- Creación de tabla.
- Inserción de registros.
- Consulta de datos.
- Actualización de registros.
- Eliminación de registros.
- Creación de usuario con permisos limitados.
- Backup con pg_dump.
- Restauración del backup en una nueva base.

Archivo utilizado:

```bash
sql/postgresql_crud.sql
```

---

## 8. Base de datos NoSQL: MongoDB

En MongoDB se trabajó con documentos dentro de la base `laboratorio_nosql`.

Se realizaron las siguientes operaciones:

- Inserción de documentos.
- Consulta de documentos.
- Búsqueda filtrada.
- Actualización de documentos.
- Eliminación de documentos.
- Creación de usuario con rol readWrite.
- Backup con mongodump.
- Restauración con mongorestore.

Archivo utilizado:

```bash
nosql/mongodb_crud.js
```

---

## 9. Redis

Redis se utilizó como base clave-valor para simular casos de uso comunes:

- Cache temporal con expiración.
- Contador de visitas.
- Sesión de usuario con TTL.
- Lista de tareas.
- Hash de usuario.
- Persistencia mediante archivo dump.rdb.

Archivo utilizado:

```bash
scripts/redis_demo.redis
```

---

## 10. Backups y automatización

Se creó un script Bash para realizar un backup general de los servicios principales.

Archivo:

```bash
scripts/backup_general.sh
```

El script realiza:

- Backup de MySQL.
- Backup de PostgreSQL.
- Backup de MongoDB.
- Backup de Redis.
- Registro del estado de Docker Compose.
- Registro del consumo de recursos de contenedores.
- Compresión final en formato .tar.gz.

También se configuró una tarea cron para ejecutar el backup automáticamente todos los días a las 02:00.

Archivo de documentación:

```bash
scripts/cron_lab05.txt
```

---

## 11. Seguridad aplicada

Durante el laboratorio se aplicaron varias medidas básicas de seguridad:

- Acceso remoto mediante SSH.
- Uso de clave privada para conexión.
- Apertura inicial únicamente del puerto 22 en Azure.
- Configuración de UFW en Ubuntu.
- Puertos de bases de datos limitados a localhost.
- Uso de archivo .env para credenciales locales.
- Exclusión de credenciales y backups mediante .gitignore.
- Usuario limitado en MySQL.
- Usuario limitado en PostgreSQL.
- Usuario readWrite en MongoDB.

---

## 12. Administración del sistema

Se realizaron verificaciones de administración Linux:

- Estado del servicio Docker con systemctl.
- Uso de memoria RAM.
- Uso de disco.
- Cantidad de CPUs.
- Procesos activos.
- Consumo de contenedores con docker stats.
- Puertos activos con ss.
- IP privada de la VM.
- IP pública desde Azure.
- Reglas de seguridad de red en Azure.

---

## 13. Evidencias

Las evidencias principales se documentan en el informe final mediante capturas numeradas.

Entre las evidencias se incluyen:

- Creación de la máquina virtual en Azure.
- Conexión SSH.
- Instalación y verificación de Docker.
- Docker Compose funcionando.
- Contenedores activos y saludables.
- CRUD en MySQL.
- CRUD en PostgreSQL.
- CRUD en MongoDB.
- Pruebas de Redis.
- Backups y restauraciones.
- Firewall y reglas de red.
- Automatización con cron.
- Publicación en GitHub.

---

## 14. Conclusión

Este laboratorio permitió integrar conceptos de sistemas operativos, administración Linux, bases de datos, contenedores, seguridad y automatización. A diferencia de una instalación simple, se trabajó con varios servicios ejecutándose en paralelo dentro de una VM en la nube, utilizando Docker Compose para organizar el entorno.

La práctica permitió comprender mejor cómo se relacionan los motores de bases de datos con el sistema operativo, cómo se administran servicios, cómo se protegen credenciales y cómo se automatizan tareas importantes como los backups.
