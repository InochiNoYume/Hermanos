# SURVIVAL D

Proyecto de servidor privado Minecraft Java para tres jugadores, alojado en Embotic.

## Especificación aprobada

- Minecraft Java: **1.21.4**
- Software: **Purpur 1.21.4**
- Java: **21**
- Recursos del hosting: **3 GB RAM**, **100 % CPU**
- Jugadores: **3**
- Modalidad: Survival privado, sin autenticación premium
- Mundo: nuevo, generación ilimitada (sin world border artificial)
- Estilo: vanilla mejorado + exploración + RPG de progresión profunda
- Tumbas: protegidas; solo el propietario puede recuperar sus objetos

## Objetivo de rendimiento

Mantener el servidor ligero y estable. El límite de memoria Java se ajustará después de conocer la memoria que Embotic reserva al sistema y al proceso; no se asumirá que los 3 GB completos están disponibles para el heap. Valores iniciales de configuración: `view-distance=6`, `simulation-distance=4`, máximo 3 jugadores.

## Contenido planeado

- Purpur 1.21.4.
- EssentialsX: comandos y hogares.
- LuckPerms: permisos.
- CoreProtect: auditoría de bloques.
- AuraSkills: progresión RPG.
- Plugin de tumbas con protección real por propietario: pendiente de validar versión y comportamiento en 1.21.4.
- AuthMe Reloaded: autenticación para modo offline, pendiente de validar versión y configurar junto con whitelist.
- Datapack Dungeons and Taverns compatible con Minecraft 1.21.4, previa validación del paquete exacto.

## Seguridad importante

El modo offline (`online-mode=false`) permite clientes sin autenticación oficial, pero facilita la suplantación de nombres si no se configura una capa de autenticación. Se usará whitelist y un plugin de autenticación compatible; se probará que los UUID, permisos, tumbas y datos persistentes no puedan confundirse entre jugadores. No publicar contraseñas, tokens, IP privada ni archivos `ops.json`, `whitelist.json`, `usercache.json` o bases de datos en GitHub.

## Estructura del repositorio

Este repositorio contiene documentación, configuraciones plantilla y scripts. No se subirán mundos, datos privados ni binarios de plugins cuya redistribución no esté autorizada. El paquete ZIP final se construirá con dependencias oficiales verificadas y configuraciones listas para completar en Embotic.

## Estado

Fase 1: estructura y especificación del proyecto. Descargas, configuración final y ZIP quedan para las siguientes fases.
