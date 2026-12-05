# Configuración inicial de LuckPerms

Esta guía prepara los rangos básicos para SURVIVAL D. Ejecuta los comandos desde la consola de McServerHost, no desde el chat de un jugador.

## 1. Crear el grupo administrativo

El grupo `default` ya es el grupo base de LuckPerms. Crea `admin` y haz que herede de `default`:

```text
lp creategroup admin
lp group admin parent add default
```

## 2. Asignar al propietario

Sustituye `NOMBRE_DEL_PROPIETARIO` por el nombre exacto de la cuenta autenticada del propietario:

```text
lp user NOMBRE_DEL_PROPIETARIO parent set admin
op NOMBRE_DEL_PROPIETARIO
```

El comando `op` debe ejecutarse solo para la cuenta del propietario y desde la consola. No concedas OP a los demás jugadores.

## 3. Jugadores normales

Los demás jugadores deben permanecer en `default`. No hace falta asignarles el grupo manualmente si no se ha cambiado el grupo predeterminado.

## 4. Verificación

Con el servidor encendido:

- Comprueba `lp listgroups`.
- Comprueba `lp user NOMBRE_DEL_PROPIETARIO info`.
- Entra con una cuenta normal y verifica que no pueda usar comandos administrativos.
- Comprueba que el propietario sí pueda administrar el servidor.
- Si un plugin necesita permisos específicos, identifica sus nodos con su documentación oficial o con `lp verbose` durante una prueba controlada.

No añadas nodos inventados ni uses comodines para todos los jugadores. La base de datos de LuckPerms se genera en el servidor y no debe subirse al repositorio.
