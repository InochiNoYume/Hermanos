# SURVIVAL D

Proyecto de servidor privado Minecraft Java para tres jugadores, alojado en Embotic.

## Especificación aprobada

- Minecraft Java: **1.21.4**
- Software: **Purpur 1.21.4**
- Java: **21**
- Recursos del hosting: **3 GB RAM**, **100 % CPU**
- Jugadores: **3**
- Modalidad: Survival privado con autenticación oficial
- Mundo: nuevo, generación ilimitada (sin world border artificial)
- Estilo: vanilla mejorado + exploración + RPG de progresión profunda
- Tumbas: protegidas; solo el propietario puede recuperar sus objetos

## Objetivo de rendimiento

Mantener el servidor ligero y estable. El límite de memoria Java se ajustará después de conocer la memoria que Embotic reserva al sistema y al proceso; no se asumirá que los 3 GB completos están disponibles para el heap. Valores iniciales: `view-distance=6`, `simulation-distance=4`, máximo 3 jugadores.

## Contenido planeado

- Purpur 1.21.4.
- EssentialsX: comandos y hogares.
- LuckPerms: permisos.
- CoreProtect: auditoría de bloques.
- AuraSkills: progresión RPG.
- Plugin de tumbas con protección real por propietario: pendiente de validar versión y comportamiento en 1.21.4.
- Datapack Dungeons and Taverns compatible con Minecraft 1.21.4, previa validación del paquete exacto.

## Seguridad

El servidor mantendrá la autenticación oficial activada (`online-mode=true`) y whitelist. No se configurará un modo que omita la verificación de identidad. No publicar contraseñas, tokens, IP privada ni archivos `ops.json`, `whitelist.json`, `usercache.json` o bases de datos en GitHub.

## Preparar descargas

Con `curl`, `jq` y `sha512sum` instalados, ejecuta `bash scripts/download-core.sh`. Descarga Purpur 1.21.4 build 2416 y Dungeons and Taverns 4.6.3 en `build/server/`; el datapack se verifica con el SHA-512 publicado por Modrinth. Consulta `scripts/DOWNLOADS.md`.

El script `scripts/download-core.sh` descarga el servidor, los cuatro plugins fijados y el datapack en `build/server/`, verificando hashes SHA-512 cuando el proveedor los publica. GraveVault sigue bloqueado hasta comprobar el JAR exacto y probar el acceso exclusivo del propietario con dos cuentas.

## Repositorio y ZIP

Este repositorio contiene documentación, configuraciones plantilla y scripts. No se subirán mundos, datos privados ni binarios de plugins cuya redistribución no esté autorizada. `bash scripts/package.sh` genera un ZIP de configuración/documentación, no un servidor completo.

## Estado

Estructura y especificación creadas. El script de descargas base quedó preparado y su sintaxis Bash fue comprobada. Aún faltan los JAR de plugins, las pruebas reales de arranque y permisos, el ajuste final de memoria para Embotic y la validación del ZIP en el panel.
