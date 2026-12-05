# Matriz de compatibilidad de plugins

Objetivo: Purpur 1.21.4, Java 21. Se fijan versiones conocidas que declaran compatibilidad con Minecraft 1.21.4; no se actualizarán automáticamente a releases diseñadas para versiones posteriores.

| Plugin | Versión objetivo | Uso | Compatibilidad / validación |
|---|---:|---|---|
| EssentialsX | 2.21.0 | Comandos y hogares | Release que declara soporte específico para 1.21.4. |
| LuckPerms Bukkit | 5.5.71-bukkit | Permisos | Build Bukkit que declara soporte 1.21.x; validar arranque en Purpur 1.21.4. |
| CoreProtect CE | 23.0 | Registro y rollback de bloques | Declara soporte Bukkit/Paper 1.16–1.21.8, incluyendo 1.21.4. |
| AuraSkills | 2.2.8 | Habilidades y progresión RPG | Release que declara 1.17–1.21.4. |
| GraveVault | Build publicada compatible con 1.21.4 | Tumbas privadas | Declara 1.21–1.21.8 y acceso exclusivo del dueño; verificar el JAR exacto y probar que otro jugador no pueda abrir la tumba. |

## Datapack

| Contenido | Versión | Uso | Validación |
|---|---:|---|---|
| Dungeons and Taverns | 4.6.3 | Estructuras y exploración | Build listada para Minecraft 1.21.4. Instalar antes de explorar chunks nuevos. |

## Pruebas obligatorias

- Arranque sin errores ni dependencias ausentes.
- Comprobar que todos los plugins aparecen habilitados.
- LuckPerms aplica solo los permisos definidos.
- CoreProtect registra una colocación y rotura de prueba.
- AuraSkills guarda la progresión tras reiniciar.
- GraveVault: jugador A muere; jugador B no puede abrir ni recuperar la tumba; jugador A sí puede hacerlo.
- Dungeons and Taverns genera estructuras en chunks nuevos sin errores de datapack.

La compatibilidad declarada por el autor no sustituye la prueba real en el servidor de Embotic.
