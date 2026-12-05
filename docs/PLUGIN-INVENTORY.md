# Inventario de plugins — SURVIVAL D

Estado comprobado en la rama `main`. La presencia de una carpeta de configuración no demuestra que el JAR esté instalado ni que el plugin haya arrancado correctamente.

## Configuraciones presentes

| Plugin | Carpeta de configuración | Estado |
|---|---|---|
| EssentialsX | `plugins/Essentials/` | Configuración presente |
| LuckPerms | `plugins/LuckPerms/` | Configuración presente |
| CoreProtect | `plugins/CoreProtect/` | Configuración presente |
| AuraSkills | `plugins/AuraSkills/` | Configuración presente |
| GraveVault | `plugins/GraveVault/` | Configuración presente; falta validar que las tumbas sean privadas por dueño |
| GSit | `plugins/GSit/` | Configuración presente |
| OnePlayerSleep | `plugins/OnePlayerSleep/` | Configuración presente |
| SkinsRestorer | `plugins/SkinsRestorer/` | Configuración presente |
| Vault | `plugins/Vault/` | Configuración presente |

## Pendientes de instalación/verificación

- **GriefPrevention:** no aparece una configuración real en el repositorio; la carpeta vacía/documentación no significa que esté instalado. Se necesita para protección de terrenos.
- **Chunky:** no aparece instalado. Es una herramienta opcional para pregenerar una zona del mundo; no es necesario para que el mundo sea ilimitado.
- **Purpur 1.21.4 + Java 21:** confirmar en la consola del hosting que ambas versiones están activas.
- **Dungeons and Taverns 4.6.3:** datapack previsto; todavía no hay archivos del datapack en este repositorio.

## Fuera de la configuración activa

`peyajAuth` no forma parte de la configuración recomendada. SURVIVAL D debe utilizar la autenticación oficial de Minecraft (`online-mode=true`). No se deben usar plugins o ajustes para sustituir ni eludir la autenticación de cuentas.

## Pruebas antes de abrir el servidor

1. Confirmar que cada plugin sea compatible con Minecraft 1.21.4 y la versión de Java.
2. Revisar la consola después del primer arranque.
3. Probar la protección de terrenos con dos cuentas autorizadas.
4. Probar que una tumba solo pueda abrirla su propietario.
5. Comprobar que AuraSkills guarde y recupere la progresión.
6. Revisar TPS/MSPT y uso de memoria con tres jugadores.
