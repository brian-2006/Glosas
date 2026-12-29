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

Usa los correos de la tabla de demostración. Los identificadores, las fechas y los contadores de las capturas pueden variar según los registros de tu instalación.

### 1. Iniciar sesión como clínica

Abre el [inicio de sesión](http://localhost:5173/login) e ingresa con `admin@example.test`. El rol de administración representa a la clínica en este recorrido.

![Formulario de inicio de sesión para el personal de la clínica](docs/imagenes/01-inicio-clinica.webp)

### 2. Crear usuarios, aseguradoras y pacientes

El panel muestra los totales de cuentas, sus estados y las aseguradoras registradas. Desde allí puedes crear usuarios, aseguradoras y pacientes. Para crear un usuario de aseguradora, selecciona el rol correspondiente y asígnale una aseguradora.

![Panel de administración con los formularios de usuarios, aseguradoras y pacientes](docs/imagenes/02-panel-administracion.webp)

### 3. Abrir el menú de navegación

El botón de menú da acceso a **Dashboard**, **Crear Cuenta Médica**, **Cuentas Médicas** y **Glosas**.

![Menú lateral de la clínica con sus cuatro secciones](docs/imagenes/03-navegacion-clinica.webp)

### 4. Registrar una cuenta médica para la aseguradora

En **Crear Cuenta Médica**, selecciona **Paciente de prueba 1** y **Seguros Colpatria**. Escribe una historia clínica ficticia y agrega cada procedimiento con su valor. Al pulsar **Crear Cuenta Medica**, el sistema registra la cuenta y su glosa, que queda pendiente de revisión.

| Código | Procedimiento | Valor (COP) |
| --- | --- | ---: |
| DEMO-002 | Tomografía computarizada | 5.000 |
| DEMO-007 | Valoración inicial en urgencias | 4.000 |
| DEMO-010 | Reducción de fractura | 6.000 |
| DEMO-009 | Inmovilización de extremidad | 60.000 |

![Formulario de creación de cuenta médica para Seguros Colpatria](docs/imagenes/04-crear-cuenta-medica.webp)

### 5. Consultar el historial de cuentas y glosas

En **Cuentas Médicas**, ubica la cuenta y pulsa **Ver Glosa**. También puedes abrir **Glosas** desde el menú. La captura muestra ese listado, con el estado, el valor aprobado y el botón **Detalle** de cada registro.

![Historial de glosas asociadas a las cuentas médicas](docs/imagenes/05-historial-glosas.webp)

### 6. Ver una glosa pendiente

Antes de que la aseguradora revise los procedimientos, todos figuran como **pendiente** y el valor aprobado es **$0**.

![Detalle de una glosa pendiente con cuatro procedimientos por revisar](docs/imagenes/06-glosa-pendiente.webp)

### 7. Ver una glosa objetada

Cuando la aseguradora termina la revisión y rechaza al menos un procedimiento, la glosa queda **objetada**. El detalle muestra qué procedimientos se aprobaron y cuáles se rechazaron.

![Detalle de una glosa objetada con procedimientos aprobados y rechazados](docs/imagenes/07-glosa-objetada.webp)

### 8. Ver una glosa aceptada

Si todos los procedimientos quedan **aprobados**, el estado de la glosa es **aceptado**. La captura muestra un ejemplo con una sutura aprobada.

![Detalle de una glosa aceptada con una sutura aprobada](docs/imagenes/08-glosa-aceptada.webp)

### 9. Iniciar sesión como aseguradora

Cierra la sesión de administración e ingresa con `colpatria@example.test` para revisar la cuenta de Seguros Colpatria que creaste.

![Formulario de inicio de sesión para el usuario de la aseguradora](docs/imagenes/09-inicio-aseguradora.webp)

### 10. Abrir el panel de la aseguradora

El menú de este rol ofrece **Mi Panel** y **Mis Cuentas**. Selecciona **Mis Cuentas** para revisar las cuentas asignadas a la aseguradora.

![Menú lateral del panel de aseguradora con Mi Panel y Mis Cuentas](docs/imagenes/10-panel-aseguradora.webp)

### 11. Encontrar una cuenta pendiente

En **Mis Cuentas**, localiza la cuenta pendiente que registraste en el paso 4 y pulsa **Ver Procedimientos**. La tarjeta de cada cuenta indica si está pendiente o revisada.

![Listado de cuentas de Colpatria con una cuenta revisada y otra pendiente](docs/imagenes/11-mis-cuentas.webp)

### 12. Aprobar o rechazar procedimientos

Cambia el estado de cada procedimiento con el selector y pulsa **Guardar** en su fila. Para repetir la captura, aprueba la tomografía, la valoración y la inmovilización, y rechaza la reducción de fractura. Luego vuelve a **Glosas** como administrador. La cuenta debe figurar como **revisada** y la glosa como **objetada**, con **$69.000** de valor aprobado. El estado **en_proceso** corresponde a una glosa cuya revisión ya empezó y todavía tiene procedimientos pendientes.

![Detalle de revisión con selector de estado y botón Guardar por procedimiento](docs/imagenes/12-revision-procedimientos.webp)

## Diagnóstico y cierre

Si el login muestra `ERR_CONNECTION_REFUSED`, comprueba que [Swagger](http://localhost:8000/docs) abra y revisa el estado de los servicios.

```bash
docker compose ps
docker compose logs --tail=80 db backend
```

Para detener el entorno y conservar los datos, ejecuta `docker compose down`. Para volver a iniciarlo, ejecuta `docker compose up -d --wait`.

**Tecnologías** · React, Vite, Material UI, FastAPI, SQLModel, PostgreSQL y Docker Compose.
