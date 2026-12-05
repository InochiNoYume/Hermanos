# Validación final en McServerHost — SURVIVAL D

Esta lista se completa en el panel y consola del servidor. El repositorio no puede verificar el estado del hosting por sí solo.

## A. Base del servidor

- [ ] Seleccionar Purpur 1.21.4.
- [ ] Seleccionar Java 21.
- [ ] Confirmar 3 GB de memoria asignada.
- [ ] Revisar `server.properties`: survival, dificultad hard, PvP desactivado, máximo 3 jugadores, view-distance 6 y simulation-distance 4.
- [ ] Confirmar `online-mode=true`, `white-list=true` y `enforce-whitelist=true`.
- [ ] Crear una copia de seguridad antes de continuar.

## B. Plugins

- [ ] Instalar únicamente los plugins de `docs/PLUGIN-INSTALLATION.md`.
- [ ] Instalar versiones que declaren compatibilidad con Minecraft 1.21.4 y Purpur/Paper/Bukkit.
- [ ] Arrancar el servidor y revisar la consola.
- [ ] Confirmar que LuckPerms, Vault, EssentialsX, CoreProtect, AuraSkills, GraveVault, GSit, OnePlayerSleep y SkinsRestorer estén habilitados.
- [ ] Comprobar si `/spark` ya está disponible antes de instalar spark por separado.
- [ ] Si un plugin falla, detener el servidor y resolver el error antes de continuar.

## C. Lista blanca y permisos

Desde la consola:

```text
whitelist on
whitelist add NOMBRE_CUENTA_1
whitelist add NOMBRE_CUENTA_2
whitelist add NOMBRE_CUENTA_3
```

Añadir solo las cuentas oficiales autorizadas. No subir la lista blanca a GitHub.

Después, aplicar los comandos de `permissions/SETUP.md`. Sustituir el marcador del propietario por su nombre exacto. No ejecutar `op` para ninguna cuenta.

## D. Pruebas de juego

- [ ] Entrar con el propietario y con una cuenta normal.
- [ ] Verificar que la cuenta normal puede usar los comandos de calidad de vida permitidos.
- [ ] Verificar que la cuenta normal no puede ejecutar comandos administrativos.
- [ ] Confirmar que el propietario administra mediante LuckPerms sin OP.
- [ ] Con dos cuentas normales, provocar una muerte de prueba y comprobar que solo el dueño puede abrir su tumba.
- [ ] Verificar que GraveVault elimina la tumba al cumplirse el tiempo configurado (30 minutos).
- [ ] Probar AuraSkills: ganar experiencia, subir un nivel, salir y volver a entrar; confirmar que el progreso persiste.
- [ ] Probar GSit y sus mensajes en español.
- [ ] Probar OnePlayerSleep con al menos dos jugadores conectados.
- [ ] Probar SkinsRestorer con una cuenta autenticada.
- [ ] Probar CoreProtect: registrar una acción de prueba y comprobar que aparece en la consulta.
- [ ] Reiniciar y confirmar que los datos persisten.

## E. Rendimiento y respaldo

- [ ] Probar con hasta tres jugadores conectados.
- [ ] Revisar TPS/MSPT, memoria y consola durante exploración y combate normal.
- [ ] Usar `/spark` si está disponible para obtener un perfil cuando haya lag.
- [ ] Crear un respaldo completo y comprobar que el hosting permite restaurarlo.

## F. Mundo definitivo y datapack

No crear todavía el mundo definitivo. Cuando las secciones A–E estén aprobadas:

1. Detener el servidor.
2. Instalar Dungeons and Taverns 4.6.3 siguiendo `datapacks/DUNGEONS-AND-TAVERNS.md`.
3. Iniciar y verificar que el datapack aparezca cargado.
4. Crear el mundo definitivo desde cero.
5. Explorar chunks nuevos y comprobar que se generen las estructuras.
6. Crear un respaldo inicial del mundo nuevo.

## Criterio de cierre

SURVIVAL D se considera listo solo cuando todas las casillas A–E estén aprobadas, no haya errores de arranque y el acceso privado esté probado. El datapack y el mundo definitivo son el último paso deliberado.
