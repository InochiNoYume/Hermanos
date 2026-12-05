# Configuración inicial de LuckPerms

Esta guía prepara los rangos básicos para SURVIVAL D. Ejecuta los comandos desde la consola de McServerHost, no desde el chat de un jugador.

## 1. Crear el grupo administrativo

El grupo `default` ya es el grupo base de LuckPerms. Crea `admin` y haz que herede de `default`:

```text
lp creategroup admin
lp group admin parent add default
lp group admin permission set luckperms.* true
```

El comodín anterior solo concede administración de LuckPerms al grupo `admin`; no concede permisos de todos los plugins.

## 2. Asignar al propietario

Sustituye `NOMBRE_DEL_PROPIETARIO` por el nombre exacto de la cuenta autenticada:

```text
lp user NOMBRE_DEL_PROPIETARIO parent set admin
```

No ejecutes `op` para ninguna cuenta. GraveVault permite a operadores saltarse la protección de tumbas; mantener a todas las cuentas sin OP evita esa excepción.

## 3. Jugadores normales

Los demás jugadores deben permanecer en `default`. No hace falta asignarles el grupo manualmente si no se ha cambiado el grupo predeterminado.

## 4. Permisos administrativos restantes

Los permisos de EssentialsX y de los demás plugins se añadirán uno por uno cuando sus nodos estén verificados en la documentación de la versión instalada o mediante una prueba controlada con `lp verbose`. No se inventarán nodos ni se concederán comodines generales.

## 5. Verificación

Con el servidor encendido:

- Comprueba `lp listgroups`.
- Comprueba `lp user NOMBRE_DEL_PROPIETARIO info`.
- Comprueba que los jugadores normales permanezcan en `default`.
- Verifica que ninguna cuenta aparezca como operador.
- Prueba que el propietario pueda administrar LuckPerms y que no tenga acceso de operador a tumbas ajenas.

La base de datos de LuckPerms se genera en el servidor y no debe subirse al repositorio.
