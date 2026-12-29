# Glosas

Sistema desarrollado con Docker Compose para levantar automáticamente:

- Backend
- Frontend
- Base de datos PostgreSQL

---

# Requisitos

Antes de iniciar el proyecto debes tener instalado:

- Docker Desktop
- Git

---

# Verificar instalaciones

```bash
docker --version
docker compose version
git --version
```

---

# Clonar el repositorio

```bash
git clone https://github.com/brian-2006/Glosas.git
```

Entrar a la carpeta del proyecto:

```bash
cd Glosas
```

---

# Configurar variables de entorno

El proyecto utiliza un archivo `.env` para manejar las variables de entorno.

Por seguridad, el `.env` real no se incluye en el repositorio.

Debes crear uno a partir del archivo `.env.example`.

---

## Linux / Mac / Git Bash

```bash
cp .env.example .env
```

---

## Windows CMD

```cmd
copy .env.example .env
```

---

# Configurar `.env`

Abrir el archivo `.env` y configurar las variables necesarias.

Ejemplo:

```env
DB_USER=postgres
DB_PASSWORD=postgres
DB_NAME=glosas_db
DB_PORT=5432
DB_HOST=db

SECRET_KEY=tu_secret_key

VITE_API_URL=http://localhost:8000
```

---

# Iniciar Docker

Asegurarse de que Docker Desktop esté ejecutándose.

Verificar:

```bash
docker ps
```

---

# Levantar el proyecto

Construir y ejecutar todos los contenedores:

```bash
docker compose up --build
```

---

# Ejecutar en segundo plano

```bash
docker compose up -d --build --wait
```

---

# Acceder al proyecto

Compose espera a PostgreSQL antes de iniciar FastAPI. El frontend arranca cuando la API responde. Desde el equipo anfitrión, PostgreSQL usa el puerto 5433. Dentro de Docker, FastAPI se conecta a db:5432.

## Frontend

```txt
http://localhost:5173
```

---

## Backend

```txt
http://localhost:8000
```

---

# Ver logs

```bash
docker compose logs
```

Logs en tiempo real:

```bash
docker compose logs -f
```

---

# Ver contenedores activos

```bash
docker ps
```

---

# Detener contenedores

```bash
docker compose down
```

---

# Eliminar contenedores y volúmenes

```bash
docker compose down -v
```

---

# Reconstruir contenedores

Si se modifican:

- Dockerfiles
- dependencias
- variables
- configuración

Ejecutar nuevamente:

```bash
docker compose up --build
```

---

# Tecnologías utilizadas

- Docker
- Docker Compose
- FastAPI
- PostgreSQL
- React

---

# Autor

Desarrollado por Brian.

## Datos de ejemplo

El archivo `datos-ejemplo.sql` contiene aseguradoras, pacientes y casos ficticios, catálogo, cuentas, procedimientos y glosas de prueba. Los valores y códigos no son oficiales.

En una instalación nueva, inicia el sistema y espera a que el backend cree las tablas. Desde la raíz del repositorio carga el archivo una sola vez, únicamente en una base de prueba vacía:

```bash
docker compose exec -T db sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB" -v ON_ERROR_STOP=1 --single-transaction' < datos-ejemplo.sql
```

El archivo no incluye usuarios ni contraseñas. Para entrar, crea credenciales propias en `http://localhost:8000/docs` mediante `POST /auth/create-user`: usa el rol `admin` para el administrador y `aseguradora` para cada aseguradora. Los IDs de aseguradora de estos datos son 1 (Mapfre), 2 (Seguros Bolívar), 3 (Seguros Colpatria) y 4 (Sura). Asigna el ID correspondiente a cada usuario de aseguradora y conserva sus credenciales localmente.
