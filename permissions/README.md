# Permisos — SURVIVAL D

El servidor será privado y pequeño. La estructura inicial será intencionalmente sencilla:

| Grupo | Uso | Acceso |
|---|---|---|
| `default` | Familiares/invitados autorizados | Juego normal y comandos de calidad de vida |
| `admin` | Solo el propietario | Administración de EssentialsX, CoreProtect, AuraSkills y LuckPerms, sin OP |

No crear un grupo de moderación por ahora: con un máximo previsto de tres jugadores no es necesario.

## Reglas

- No asignar OP a ninguna cuenta de jugador. GraveVault permite a operadores acceder a tumbas ajenas; mantener a todos sin OP es necesario para la regla estricta de tumbas privadas.
- Asignar el grupo `admin` únicamente a la cuenta del propietario.
- Los comodines administrativos solo se permiten en `admin`, nunca en `default`.
- Los jugadores normales reciben únicamente los comandos de hogares, teletransporte entre jugadores y comunicación definidos en `permissions/SETUP.md`.
- No subir bases de datos de LuckPerms, UUID ni datos personales a GitHub.

Consulta `permissions/SETUP.md` para aplicar los grupos desde la consola.
