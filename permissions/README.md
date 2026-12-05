# Permisos — SURVIVAL D

El servidor será privado y pequeño. La estructura inicial será intencionalmente sencilla:

| Grupo | Uso | Acceso |
|---|---|---|
| `default` | Familiares/invitados autorizados | Juego normal; sin administración |
| `admin` | Propietario del servidor | Administración mediante permisos específicos y consola |

No crear un grupo de moderación por ahora: con un máximo previsto de tres jugadores no es necesario.

## Reglas

- No asignar OP a ninguna cuenta de jugador. GraveVault tiene una excepción que permite a operadores acceder a tumbas ajenas, por lo que mantener a todos sin OP es necesario para la regla estricta de tumbas privadas.
- Asignar el grupo `admin` únicamente a la cuenta del propietario.
- No otorgar comodines generales a grupos compartidos.
- Conceder permisos de administración de plugins de forma granular, después de verificar los nodos correspondientes.
- No subir bases de datos de LuckPerms, UUID ni datos personales a GitHub.

Consulta `permissions/SETUP.md` para el procedimiento de configuración desde la consola.
