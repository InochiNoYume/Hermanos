# Matriz de compatibilidad de plugins

Objetivo de compatibilidad: Purpur 1.21.4 (servidor derivado de Paper). No fijar un JAR solo porque su versión sea la más reciente: comprobar explícitamente el soporte de 1.21.4, Java 21, dependencias y licencia.

| Plugin | Uso | Estado para 1.21.4 |
|---|---|---|
| EssentialsX | Comandos y hogares | 2.21.0 declara soporte para 1.21.4; usar esa línea compatible, no asumir que 2.22.x funciona en 1.21.4. |
| LuckPerms | Permisos | Pendiente de fijar build compatible y verificar dependencias. |
| CoreProtect | Registro de bloques | Pendiente de fijar build compatible y verificar dependencias. |
| AuraSkills | RPG profundo | Pendiente de fijar build compatible, dependencias y coste real. |
| Plugin de tumbas | Tumba con acceso solo del propietario | Pendiente: probar recuperación por dueño, expiración, persistencia tras reinicio y compatibilidad 1.21.4. |

No se instalará un plugin de tumbas hasta superar pruebas con dos jugadores: el jugador B no debe poder abrir ni recuperar la tumba del jugador A.
