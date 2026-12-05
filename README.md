# SURVIVAL D — Configuración del servidor

Repositorio de respaldo para la configuración de SURVIVAL D (Minecraft Java, Purpur 1.21.4).

## Objetivo
Mantener configuraciones documentadas, en español cuando el plugin lo permita, revisadas y compatibles entre sí.

## Estructura
- `server/`: ajustes generales de Purpur/Paper y `server.properties`.
- `plugins/`: configuraciones de los plugins.
- `permissions/`: diseño de grupos y permisos (sin bases de datos).
- `datapacks/`: documentación de datapacks instalados.
- `docs/`: instalación, cambios y comprobaciones.

## Reglas de seguridad
**No subir** archivos JAR, mundos, datos de jugadores, bases de datos, logs privados, contraseñas, tokens, claves, IP privada ni archivos de whitelist/operadores.

Antes de subir `server.properties` o cualquier configuración, revisa y elimina secretos y datos privados. Mantener la autenticación configurada según el método legítimo del servidor y no publicar credenciales.

## Flujo de trabajo
1. Iniciar el servidor para que genere sus configuraciones.
2. Detenerlo correctamente.
3. Copiar únicamente los archivos de configuración pertinentes a estas carpetas.
4. Revisar los cambios y probarlos en el servidor antes de considerarlos definitivos.

No se deben inventar archivos de configuración: conserva los nombres y rutas que genere la versión instalada de cada plugin.
