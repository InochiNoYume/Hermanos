# Lista de instalación de plugins — SURVIVAL D

Servidor objetivo: **Purpur 1.21.4 + Java 21**. Descarga únicamente versiones cuya ficha indique compatibilidad exacta con Minecraft 1.21.4 y plataforma Bukkit/Paper/Purpur. No instalar un JAR solo porque sea la versión más reciente.

## Plugins seleccionados

| Orden | Plugin | Fuente oficial |
|---:|---|---|
| 1 | LuckPerms | https://luckperms.net/download |
| 2 | Vault | https://www.spigotmc.org/resources/vault.34315/ |
| 3 | EssentialsX Core | https://essentialsx.net/downloads.html |
| 4 | CoreProtect | https://modrinth.com/plugin/coreprotect |
| 5 | AuraSkills | https://modrinth.com/plugin/auraskills |
| 6 | GraveVault | https://modrinth.com/project/gravevault |
| 7 | GSit | https://www.spigotmc.org/resources/gsit-modern-sit-seat-and-chair-lay-and-crawl-plugin-1-13-1-20-2.62325/ |
| 8 | OnePlayerSleep | https://github.com/lunoxd/OnePlayerSleep |
| 9 | SkinsRestorer | https://skinsrestorer.net/download |

## Notas importantes

- **EssentialsX:** instalar el módulo Core. Chat y Spawn son módulos separados y no se deben añadir salvo que realmente se necesiten.
- **Vault:** mantener una sola implementación de Vault. Es un puente para integraciones; no crea una economía por sí mismo.
- **GraveVault:** la ficha declara Minecraft 1.21–1.21.8 y acceso de propietario con bypass para OP. No asignar OP a ninguna cuenta de jugador.
- **AuraSkills:** el archivo `config.yml` ya selecciona español (`default_language: es`). El plugin debe generar y reconocer el archivo de mensajes español.
- **SkinsRestorer:** el locale de jugadores se configuró como español.
- **spark:** comprobar primero si `/spark` está disponible en Purpur; no instalar un duplicado.
- **bStats:** no descargar como plugin independiente si ya viene integrado en los JAR instalados.

## Fuera de la lista

No instalar Chunky, GriefPrevention ni peyaAuth. No añadir plugins nuevos sin actualizar primero este inventario.

## Después de instalar

1. Reiniciar el servidor; no usar `/reload`.
2. Revisar consola y confirmar que cada plugin se habilitó.
3. Ejecutar `/plugins` y contrastar la lista con el inventario.
4. Aplicar LuckPerms desde `permissions/SETUP.md`.
5. Probar cada función antes de crear el mundo definitivo.
6. Dejar Dungeons and Taverns para el último paso, según `datapacks/DUNGEONS-AND-TAVERNS.md`.

No subir JAR, bases de datos, mundos ni datos de jugadores a GitHub.
