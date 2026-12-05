# Seguridad para servidor privado no premium

- El modo offline requiere una capa de autenticación; `online-mode=false` no verifica identidades de Microsoft/Mojang.
- Activar whitelist y AuthMe Reloaded solo después de validar su versión y configuración.
- No reutilizar contraseñas personales. Cada jugador debe usar una contraseña única para este servidor.
- Probar el registro/login, nombres permitidos, UUID, permisos y propiedad de tumbas antes de abrirlo.
- No confiar solo en whitelist como defensa contra suplantación en modo offline.
- No publicar IP, credenciales, tokens, `ops.json`, `whitelist.json`, `usercache.json`, bases de datos ni mundos privados.
- Mantener backups fuera del repositorio Git.
