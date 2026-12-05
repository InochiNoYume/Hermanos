# Inventario de plugins — SURVIVAL D

Estado del repositorio `main`. Una carpeta de configuración no demuestra que el JAR esté instalado ni que el plugin haya arrancado correctamente.

## Plugins seleccionados

| Plugin | Función | Estado en GitHub |
|---|---|---|
| EssentialsX | Comandos, hogares y utilidades | Configuración presente |
| LuckPerms | Grupos y permisos | Configuración presente; falta aplicar los grupos en el servidor |
| CoreProtect | Registro y auditoría de cambios | Configuración presente |
| AuraSkills | Progresión RPG | Configuración presente; idioma español seleccionado |
| GraveVault | Tumbas privadas | Configuración presente; falta prueba de acceso |
| GSit | Sentarse, recostarse y arrastrarse | Configuración y traducción española preparadas |
| OnePlayerSleep | Permitir saltar la noche con un jugador | Configuración y mensajes españoles preparados |
| SkinsRestorer | Gestión de skins | Configuración en español |
| Vault | API puente para integraciones | Configuración presente |
| spark | Diagnóstico de rendimiento | Configuración presente; comprobar si Purpur ya lo incluye |
| bStats | Métricas anónimas de plugins | Configuración presente; no requiere instalarlo por separado si viene integrado |

## Decisiones: fuera del proyecto

- **Chunky:** descartado. No se instalará.
- **GriefPrevention:** descartado. No se instalará; el diseño actual no incluye protección de terrenos mediante este plugin.
- **peyajAuth:** sus configuraciones heredadas fueron retiradas del repositorio. No forma parte de los plugins seleccionados; el servidor usa autenticación oficial.

## Compatibilidad y selección de versiones

- Servidor previsto: Purpur 1.21.4 con Java 21.
- EssentialsX: la configuración presente fue generada para 2.21.0, versión que declara compatibilidad con Minecraft 1.21.4.
- GraveVault: su ficha declara compatibilidad con Minecraft 1.21–1.21.8 y acceso exclusivo del propietario, con excepción para OP.
- Para los demás plugins, descargar solo una versión cuya ficha indique compatibilidad con Minecraft 1.21.4 y Bukkit/Paper/Purpur. No instalar automáticamente la versión más nueva si está destinada a otra versión de Minecraft o Java.

## Pendientes reales en McServerHost

1. Confirmar Purpur 1.21.4 y Java 21.
2. Instalar los JAR elegidos y comprobar que todos cargan sin errores.
3. Aplicar los grupos de LuckPerms usando `permissions/SETUP.md`.
4. Probar GraveVault con dos cuentas normales y verificar que una no pueda abrir la tumba de la otra.
5. Confirmar que ninguna cuenta de jugador tenga OP.
6. Comprobar progresión y guardado de AuraSkills.
7. Probar GSit, OnePlayerSleep, SkinsRestorer y CoreProtect dentro del juego.
8. Confirmar el comando `/spark` antes de instalar un JAR adicional de spark.
9. Revisar copias de seguridad, memoria y rendimiento con hasta tres jugadores.

## Datapack

**Dungeons and Taverns 4.6.3** se mantiene reservado para el final, antes de crear el mundo definitivo. No instalar todavía.

> Este inventario describe archivos del repositorio. No certifica que los JAR estén instalados ni que el servidor haya superado pruebas reales.
