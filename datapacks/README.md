# Datapacks

Los datapacks se instalan en la carpeta `datapacks` del mundo del servidor, no en la carpeta `plugins`.

## Datapack previsto

- **Dungeons and Taverns v4.6.3**
- Minecraft Java: **1.21.4**
- Tipo: datapack de estructuras.
- Plataforma prevista: Purpur 1.21.4.
- Estado: versión seleccionada; falta instalarla en McServerHost y comprobar que cargue correctamente.

Consulta [Dungeons and Taverns — instalación y compatibilidad](./DUNGEONS-AND-TAVERNS.md).

No se incluye aquí el archivo ZIP/JAR del proyecto: su licencia es All Rights Reserved. Descárgalo desde la página de versión del proyecto y consérvalo en el servidor, respetando su licencia.

## Reglas

- No poner datapacks en `plugins/`.
- No descomprimir el ZIP salvo que las instrucciones del datapack lo indiquen.
- Hacer una copia de seguridad antes de cambiar datapacks de un mundo existente.
- Revisar el resultado con `/datapack list` después de iniciar el servidor.
- Los datapacks de generación de estructuras afectan a chunks nuevos; para SURVIVAL D se instalará antes de crear el mundo definitivo.
