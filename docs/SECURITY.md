# Seguridad y privacidad del repositorio

Este repositorio debe contener únicamente configuraciones de ejemplo o archivos de configuración saneados.

## Autenticación y acceso

- Mantener `online-mode=true` para validar las cuentas con los servicios oficiales de Minecraft.
- Mantener `white-list=true` y `enforce-whitelist=true` para limitar el acceso a las personas autorizadas.
- No usar autenticación offline ni plugins destinados a reemplazar la verificación oficial.
- No publicar listas de jugadores, UUID, credenciales ni datos de acceso.

## Nunca subir

- Archivos JAR, ejecutables o instaladores.
- Mundos, regiones, respaldos o datos de jugadores.
- Bases de datos (`*.db`, `*.sqlite*`, `*.mv.db`) ni archivos de datos de autenticación.
- Claves privadas (`*.pem`, `*.key`), tokens, contraseñas o secretos.
- Archivos de consola/logs que puedan contener IP, UUID, nombres o información privada.
- Archivos de whitelist, operadores, usuarios cacheados o listas de acceso.

## Si se publicó un secreto

Borrarlo del último commit no lo elimina del historial. Revoca o rota el secreto afectado, restringe el repositorio y limpia el historial con una herramienta Git adecuada. No compartas el secreto en un issue o mensaje.

## Aplicación de cambios

Detén el servidor antes de editar configuraciones. Conserva una copia de seguridad fuera de GitHub y valida los cambios en un entorno privado antes de invitar a los jugadores.
