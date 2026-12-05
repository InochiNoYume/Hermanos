# Dungeons and Taverns v4.6.3

## Versión seleccionada

- Juego: Minecraft Java Edition 1.21.4.
- Servidor: Purpur 1.21.4.
- Distribución: datapack (no la descarga para Fabric, Forge o NeoForge).
- Función: añadir estructuras de exploración, como mazmorras y tabernas.
- Estado: seleccionado, pendiente de instalar y probar en McServerHost.

La ficha de la versión v4.6.3 declara compatibilidad con Minecraft Java 1.21.4 y la plataforma Data Pack:
https://modrinth.com/datapack/dungeons-and-taverns/version/v4.6.3

## Instalación en SURVIVAL D

1. Descarga la variante **Data Pack** v4.6.3 para Minecraft 1.21.4 desde la ficha enlazada arriba. No uses la variante Fabric/Forge/NeoForge.
2. Detén el servidor desde el panel de McServerHost.
3. Como el mundo será nuevo, coloca el ZIP del datapack en la carpeta `datapacks` del mundo que utilizará el servidor (por defecto, `world/datapacks/`). Si el nombre del mundo cambia en `level-name`, usa esa carpeta en lugar de `world`.
4. No lo pongas en `plugins/` ni en `mods/`.
5. Inicia el servidor y revisa la consola para detectar errores de carga.
6. Ejecuta `/datapack list` desde la consola o como administrador y confirma que aparece en la lista de datapacks habilitados.
7. Comprueba la generación de estructuras en terreno nuevo antes de invitar a los jugadores.

## Importante

- Instalarlo antes de generar el mundo definitivo para que las estructuras puedan aparecer desde el inicio.
- En mundos existentes, las estructuras solo se generan en chunks que todavía no se hayan creado.
- No se debe subir el archivo distribuible al repositorio: el proyecto indica licencia **All Rights Reserved**. El repositorio guarda documentación y referencia de versión, no una copia redistribuida.
- No considerar el datapack validado hasta confirmar su carga en el servidor real.
