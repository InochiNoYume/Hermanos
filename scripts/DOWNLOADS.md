# Descargas verificadas

En Linux/macOS con `curl`, `jq` y `sha512sum`:

```bash
bash scripts/download-core.sh
```

Descarga en `build/server/`:
- Purpur 1.21.4 build 2416.
- EssentialsX 2.21.0.
- LuckPerms Bukkit 5.5.71.
- CoreProtect CE 23.0.
- AuraSkills 2.2.8.
- Dungeons and Taverns 4.6.3.

Los plugins y el datapack se resuelven mediante identificadores de versión concretos de Modrinth; el script comprueba el SHA-512 publicado para cada archivo cuando está disponible. No se suben binarios al repositorio.

**GraveVault está excluido deliberadamente** hasta validar el JAR concreto y comprobar con dos cuentas que nadie salvo el dueño pueda recuperar la tumba. El proyecto declara licencia ARR, por lo que tampoco se redistribuye.

Este proceso prepara los archivos, pero no ejecuta el servidor ni prueba plugins. Para eso se necesita arrancarlo en el entorno de Embotic y revisar los registros.
