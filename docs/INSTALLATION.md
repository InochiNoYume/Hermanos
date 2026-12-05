# Instalación y mantenimiento

## Base técnica prevista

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
2. Mantener autenticación oficial y lista blanca. Consultar `docs/SECURITY.md`.
3. Iniciar una vez para generar las configuraciones de la versión instalada.
4. Detener el servidor correctamente y crear una copia de seguridad fuera de GitHub.
5. Instalar los plugins seleccionados desde sus fuentes oficiales y verificar compatibilidad con 1.21.4.
6. Copiar únicamente las configuraciones saneadas de este repositorio.
7. Iniciar y revisar la consola antes de permitir el acceso.

## Pruebas mínimas

- Inicio limpio, sin errores ni plugins deshabilitados.
- Acceso únicamente de cuentas autorizadas en la lista blanca.
- LuckPerms: jugador normal sin comandos administrativos y propietario con permisos administrativos granulares.
- GraveVault: un jugador no puede abrir ni recuperar los objetos de la tumba de otro.
- No asignar OP a cuentas de jugadores: GraveVault contempla una excepción de acceso para operadores. La administración del servidor se hará desde la consola y con permisos específicos verificados.
- AuraSkills: progresión y datos persistentes después de reiniciar.
- OnePlayerSleep: descanso con el grupo.
- CoreProtect: registro de acciones esperado.
- Rendimiento y memoria estables con hasta tres jugadores.

## Orden del cierre

El datapack Dungeons and Taverns 4.6.3 se instalará al final, justo antes de crear el mundo definitivo. No generar el mundo final antes de ese paso, porque sus estructuras aparecen en chunks nuevos.

## Estado

La configuración del repositorio no equivale a un servidor probado. La validación final debe hacerse en McServerHost, revisando consola, permisos y comportamiento real de los plugins.
