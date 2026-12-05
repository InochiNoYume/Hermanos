# Inventario de plugins — SURVIVAL D

Estado del repositorio `main`. Una carpeta de configuración no demuestra que el JAR esté instalado ni que el plugin haya arrancado correctamente.

## Configuraciones presentes

| Plugin | Carpeta de configuración | Estado |
|---|---|---|
| EssentialsX | `plugins/Essentials/` | Configuración presente |
| LuckPerms | `plugins/LuckPerms/` | Configuración presente |
| CoreProtect | `plugins/CoreProtect/` | Configuración presente |
| AuraSkills | `plugins/AuraSkills/` | Configuración presente |
| GraveVault | `plugins/GraveVault/` | Configuración presente; falta prueba en el servidor |
| GSit | `plugins/GSit/` | Configuración presente |
| OnePlayerSleep | `plugins/OnePlayerSleep/` | Configuración presente |
| SkinsRestorer | `plugins/SkinsRestorer/` | Configuración presente |
| Vault | `plugins/Vault/` | Configuración presente |

## Decisiones: fuera del proyecto

- **Chunky:** descartado. No se instalará.
- **GriefPrevention:** descartado. No se instalará; el diseño actual no incluye protección de terrenos mediante este plugin.
- **pey(a)Auth / peyaAuth:** fuera de la configuración recomendada. El servidor conservará la autenticación oficial de Minecraft.

## Pendientes reales

- Confirmar en McServerHost que Purpur 1.21.4 y Java 21 están activos.
- Instalar los JAR de los plugins seleccionados y comprobar que todos arrancan sin errores.
- Terminar y probar la configuración de LuckPerms.
- Probar GraveVault con dos cuentas normales y confirmar que un jugador no pueda abrir la tumba de otro. No asignar OP a ninguna cuenta: GraveVault tiene una excepción de acceso para operadores.
- Revisar la traducción española de AuraSkills y el idioma disponible de GraveVault.
- Revisar persistencia de datos, rendimiento y copias de seguridad.
- **Dungeons and Taverns 4.6.3:** reservado para el final, antes de crear el mundo definitivo. No instalar todavía.

## Pruebas antes de abrir el servidor

1. Inicio limpio, sin errores ni plugins deshabilitados.
2. Lista blanca y autenticación oficial activas.
3. Jugador normal sin permisos administrativos.
4. Ninguna cuenta de jugador con OP, para mantener la regla estricta de tumbas privadas.
5. AuraSkills conserva la progresión después de reiniciar.
6. OnePlayerSleep funciona con el grupo.
7. CoreProtect registra las acciones esperadas.
8. Rendimiento y memoria estables con hasta tres jugadores.

> Este inventario describe el estado del repositorio. La instalación y las pruebas reales deben confirmarse en McServerHost.
