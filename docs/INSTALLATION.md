# Instalación y mantenimiento

## Base técnica

- Minecraft Java 1.21.4
- Purpur 1.21.4
- Java 21
- Memoria asignada: 3 GB
- Máximo previsto: 3 jugadores
- Modo: Survival + RPG + exploración
- Dificultad: difícil
- PvP: desactivado
- Distancia de visión: 6 chunks
- Distancia de simulación: 4 chunks

## Preparación

1. Configurar Java 21 y Purpur 1.21.4 en el panel del hosting.
2. Configurar autenticación oficial y lista blanca. Revisa `docs/SECURITY.md`.
3. Iniciar una vez para generar las configuraciones de la versión instalada.
4. Detener el servidor correctamente.
5. Respaldar el servidor fuera de GitHub.
6. Instalar plugins desde sus páginas oficiales y verificar compatibilidad con 1.21.4.
7. Copiar únicamente las configuraciones saneadas desde este repositorio.

## Aplicación de configuraciones

Respetar las rutas y nombres generados por cada plugin. No reemplazar configuraciones completas de otra versión. Iniciar y revisar la consola para detectar errores antes de permitir el acceso.

## Pruebas mínimas

- Inicio limpio sin errores ni plugins deshabilitados.
- Acceso únicamente de cuentas autorizadas en la lista blanca.
- Permisos: jugador normal sin comandos administrativos.
- Protección de terrenos con GriefPrevention.
- Acceso exclusivo del propietario a cada tumba con GraveVault.
- Progresión de AuraSkills y persistencia tras reiniciar.
- Descanso con OnePlayerSleep.
- Exploración y generación de chunks sin caídas de TPS.
- Rendimiento y memoria con hasta tres jugadores.

## Estado

La configuración del repositorio no equivale a un servidor probado. La validación final debe hacerse en McServerHost, revisando consola, permisos y comportamiento real de los plugins.
