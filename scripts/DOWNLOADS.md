# Preparar descargas base

En un equipo Linux/macOS con `curl`, `jq` y `sha512sum` disponibles:

```bash
bash scripts/download-core.sh
```

El script descarga:
- Purpur 1.21.4, build 2416, desde la API oficial de Purpur.
- Dungeons and Taverns 4.6.3 desde Modrinth y valida el SHA-512 publicado por Modrinth.

Por defecto deja los archivos en `build/server/`, fuera del contenido versionado. El JAR del servidor queda en la raíz de ese directorio y el datapack en `world/datapacks/`.

**Importante:** esta preparación no equivale a una instalación completa. Los plugins se deben descargar de sus páginas oficiales según las versiones fijadas en `manifest.yml`, y después probar en Purpur 1.21.4. GraveVault no se debe instalar hasta verificar su archivo exacto y probar con dos jugadores que solo el dueño pueda recuperar su tumba. Tampoco se ha probado el arranque en Embotic.
