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

## Antes de instalar

1. En McServerHost, seleccionar Purpur 1.21.4 y Java 21.
2. Mantener `online-mode=true`, `white-list=true` y `enforce-whitelist=true`.
3. Iniciar una vez para generar los archivos de la versión exacta.
4. Detener el servidor correctamente y crear una copia de seguridad fuera de GitHub.
5. Revisar `docs/PLUGIN-INSTALLATION.md` y descargar cada plugin desde la página oficial indicada.
6. Instalar solo archivos que declaren compatibilidad con Minecraft 1.21.4 y la plataforma Bukkit/Paper/Purpur.
7. Copiar las configuraciones saneadas de este repositorio, sin reemplazar archivos completos de otra versión.

## Orden de instalación

1. LuckPerms.
2. Vault.
3. EssentialsX Core.
4. CoreProtect.
5. AuraSkills.
6. GraveVault.
7. GSit.
8. OnePlayerSleep.
9. SkinsRestorer.
10. spark solo si `/spark` no está disponible en la instalación de Purpur.

No instalar peyaAuth ni otros plugins de autenticación. No instalar Chunky ni GriefPrevention. bStats puede venir integrado con otros plugins y no debe instalarse duplicado.

## Acceso privado

Desde la consola del servidor, agregar únicamente las cuentas autorizadas a la lista blanca:

```text
whitelist on
whitelist add NOMBRE_DE_CUENTA
```

Usar los nombres exactos de las cuentas oficiales. No compartir públicamente la lista blanca ni subirla al repositorio.

## Aplicación de permisos

Seguir `permissions/SETUP.md`. Mantener todas las cuentas de jugador sin OP, porque GraveVault contempla un bypass para operadores. La administración del servidor se realizará desde la consola y con permisos específicos de LuckPerms.

## Pruebas mínimas

- Inicio limpio, sin errores ni plugins deshabilitados.
- Acceso únicamente de cuentas autorizadas.
- Jugadores normales limitados a los comandos de calidad de vida definidos.
- Propietario con permisos administrativos de LuckPerms, EssentialsX, CoreProtect y AuraSkills, sin OP.
- GraveVault: un jugador no puede abrir ni recuperar los objetos de la tumba de otro.
- AuraSkills: progresión y datos persistentes después de reiniciar.
- OnePlayerSleep: la noche se omite cuando corresponde.
- GSit y SkinsRestorer funcionan en el cliente.
- CoreProtect registra las acciones esperadas.
- Rendimiento y memoria estables con hasta tres jugadores.
- Copia de seguridad creada y restaurable.

## Orden del cierre

El datapack Dungeons and Taverns 4.6.3 se instalará al final, justo antes de crear el mundo definitivo. No generar el mundo final antes de ese paso, porque sus estructuras aparecen en chunks nuevos.

## Estado

La configuración del repositorio no equivale a un servidor probado. La validación final debe hacerse en McServerHost, revisando consola, permisos y comportamiento real de los plugins.
