# Configuración inicial de LuckPerms

Esta guía prepara los rangos básicos de SURVIVAL D. Ejecuta los comandos desde la consola de McServerHost, no desde el chat de un jugador.

## 1. Crear el grupo administrativo

El grupo `default` ya existe en LuckPerms. Crea `admin` y haz que herede de `default`:

```text
lp creategroup admin
lp group admin parent add default
lp group admin permission set luckperms.* true
lp group admin permission set essentials.* true
lp group admin permission set coreprotect.* true
lp group admin permission set auraskills.command.* true
```

Los permisos amplios de administración solo se asignan al grupo `admin`, que se reservará para la cuenta del propietario. No los asignes a `default`.

## 2. Permisos de jugadores normales

Concede al grupo `default` solo los comandos de calidad de vida previstos:

```text
lp group default permission set essentials.home true
lp group default permission set essentials.sethome true
lp group default permission set essentials.delhome true
lp group default permission set essentials.tpa true
lp group default permission set essentials.tpaccept true
lp group default permission set essentials.tpdeny true
lp group default permission set essentials.msg true
lp group default permission set essentials.reply true
lp group default permission set essentials.rules true
lp group default permission set essentials.motd true
lp group default permission set essentials.list true
lp group default permission set essentials.help true
```

No se concede `essentials.sethome.multiple`: cada jugador empieza con el límite básico de hogares definido por EssentialsX. AuraSkills y SkinsRestorer ya tienen sus permisos de jugador gestionados por sus valores predeterminados de configuración.

## 3. Asignar al propietario

Sustituye `NOMBRE_DEL_PROPIETARIO` por el nombre exacto de la cuenta oficial autenticada:

```text
lp user NOMBRE_DEL_PROPIETARIO parent set admin
```

No ejecutes `op` para ninguna cuenta. GraveVault permite a operadores saltarse la protección de tumbas; por eso todas las cuentas de jugadores deben permanecer sin OP. La administración se hará mediante LuckPerms y la consola del hosting.

## 4. Verificación

Con el servidor encendido:

- Comprueba `lp listgroups`.
- Comprueba `lp user NOMBRE_DEL_PROPIETARIO info`.
- Comprueba que los demás jugadores permanezcan en `default`.
- Verifica que ningún jugador tenga estado OP.
- Entra con una cuenta normal y prueba únicamente los comandos autorizados.
- Comprueba que el propietario pueda ejecutar las funciones de administración permitidas por LuckPerms sin recibir OP.

Si una versión concreta de un plugin cambia un nodo de permiso, confirma el nodo en la documentación de esa versión antes de añadirlo. No uses comodines generales para `default`.

La base de datos de LuckPerms se genera en el servidor y no debe subirse al repositorio.
