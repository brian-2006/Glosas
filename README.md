# Glosas

Demo de gestión de cuentas médicas y glosas. Administración registra cuentas con sus procedimientos. Cada aseguradora revisa las cuentas que le corresponden y el sistema actualiza la glosa según esa revisión.

## Levantar en local

Necesitas Git y Docker Desktop abierto, o Docker Engine con el complemento Docker Compose.

```bash
git clone https://github.com/brian-2006/Glosas.git
cd Glosas
cp .env.example .env
```

En PowerShell, usa `Copy-Item .env.example .env` para el último paso. Abre `.env` y configura `DB_USER`, `DB_PASSWORD` y `SECRET_KEY` con valores locales. Puedes usar `glosas` como usuario de PostgreSQL. Conserva `DB_NAME=glosas_db`, `DB_HOST=db`, `DB_PORT=5432` y `VITE_API_URL=http://localhost:8000`.

```bash
docker compose up -d --build --wait
```

Compose espera a que PostgreSQL acepte conexiones antes de iniciar FastAPI y a que la API responda antes de iniciar el frontend.

| Servicio | Dirección |
| --- | --- |
| Inicio de sesión | [localhost:5173/login](http://localhost:5173/login) |
| Documentación de la API | [localhost:8000/docs](http://localhost:8000/docs) |
| PostgreSQL desde DBeaver u otro cliente | `localhost:5433` |

## Cargar los datos de prueba

Ejecuta la importación **una sola vez, en una base nueva y vacía**, después de que termine el arranque. El SQL incluye cuatro aseguradoras, cuatro pacientes ficticios, trece entradas del catálogo, cuatro cuentas revisadas, seis procedimientos, cuatro glosas aceptadas y cinco usuarios de demostración.

**macOS, Linux o Git Bash**

```bash
docker compose exec -T db sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB" -v ON_ERROR_STOP=1 --single-transaction' < datos-ejemplo.sql
```

**PowerShell**

```powershell
docker compose cp datos-ejemplo.sql db:/tmp/glosas-demo.sql
docker compose exec -T db sh -c 'psql -U $POSTGRES_USER -d $POSTGRES_DB -v ON_ERROR_STOP=1 --single-transaction -f /tmp/glosas-demo.sql'
```

### Credenciales de demostración

Todas las cuentas de prueba usan la contraseña **`GlosasDemo-2026!`**. Úsalas únicamente en una instalación local de demostración.

| Correo | Rol | Aseguradora |
| --- | --- | --- |
| `admin@example.test` | Administración | — |
| `mapfre@example.test` | Aseguradora | Mapfre, ID 1 |
| `bolivar@example.test` | Aseguradora | Seguros Bolívar, ID 2 |
| `colpatria@example.test` | Aseguradora | Seguros Colpatria, ID 3 |
| `sura@example.test` | Aseguradora | Sura, ID 4 |

## Recorrido paso a paso

Las ilustraciones muestran los controles y los valores del ejemplo.

### 1. Entra como administrador

Abre el [inicio de sesión](http://localhost:5173/login) e ingresa con `admin@example.test`. En el panel puedes consultar las cuentas cargadas y registrar una nueva.

![Inicio de sesión con el correo de administración de prueba](docs/imagenes/01-inicio.svg)

### 2. Registra una cuenta médica

En [Crear cuenta](http://localhost:5173/admin/crear-cuenta), selecciona **Paciente de prueba 1** y **Mapfre**. En **Historia Clinica**, escribe `Caso ficticio para probar la revisión de glosas.`

Agrega **DEMO-007 — Valoración inicial en urgencias**, por **100000**, y **DEMO-003 — Radiografía**, por **150000**. Pulsa **Agregar procedimiento** después de ingresar cada valor y luego **Crear Cuenta Medica**. En el listado, identifica la cuenta nueva por el texto de la historia clínica.

![Formulario de ejemplo con el paciente, la aseguradora y los dos procedimientos](docs/imagenes/02-crear-cuenta.svg)

### 3. Revisa los procedimientos como Mapfre

Cierra la sesión e ingresa con `mapfre@example.test`. En [Cuentas médicas](http://localhost:5173/aseguradora/cuentas), abre **Ver Procedimientos** en la cuenta nueva. Selecciona **aprobado** para la valoración y **rechazado** para la radiografía. Pulsa **Guardar** en cada fila.

![Revisión de la cuenta de Mapfre con un procedimiento aprobado y otro rechazado](docs/imagenes/03-revisar.svg)

### 4. Consulta el resultado como administrador

Vuelve a entrar como `admin@example.test`. En [Cuentas médicas](http://localhost:5173/admin/cuentas), ubica la cuenta que creaste y selecciona **Ver Glosa**. Abre **Detalle** si aparece la tarjeta de la glosa. El resultado esperado para este caso es **objetado**, con **100000** de valor aprobado.

![Detalle de la glosa objetada con el valor del procedimiento aprobado](docs/imagenes/04-glosa.svg)

## Diagnóstico y cierre

Si el login muestra `ERR_CONNECTION_REFUSED`, comprueba que [Swagger](http://localhost:8000/docs) abra y revisa el estado de los servicios.

```bash
docker compose ps
docker compose logs --tail=80 db backend
```

Para detener el entorno y conservar los datos, ejecuta `docker compose down`. Para volver a iniciarlo, ejecuta `docker compose up -d --wait`.

**Tecnologías** · React, Vite, Material UI, FastAPI, SQLModel, PostgreSQL y Docker Compose.
