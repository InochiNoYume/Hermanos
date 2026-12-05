# GraveVault — privacidad de tumbas

## Configuración que está en GitHub

Archivo: `plugins/GraveVault/config.yml`

- `grave-lifetime-seconds: 1800`: duración prevista de 30 minutos.
- `language: none`: valor actual conservado; falta confirmar en el servidor qué comportamiento produce.

## Protección de acceso

La ficha de GraveVault declara compatibilidad con Minecraft 1.21–1.21.8 y acceso exclusivo del propietario, pero también una excepción para operadores (OP). Para el servidor 1.21.4, seleccionar una versión publicada cuya ficha incluya esa versión. Por eso, para cumplir la regla estricta del servidor:

- No asignar OP a ninguna cuenta de jugador, incluido el propietario.
- Administrar el servidor desde la consola de McServerHost.
- No conceder permisos de acceso a tumbas ajenas.
- Probar con dos cuentas normales: crear una tumba con la primera e intentar abrirla con la segunda. La segunda no debe poder abrirla ni recuperar objetos.

## Idioma

La ficha publicada indica soporte para inglés y francés; no anuncia español. No inventar valores de idioma en el YAML. Mantener el valor actual hasta comprobar en la versión instalada el comportamiento de `language: none` y los idiomas admitidos.

## Estado

La configuración del repositorio no prueba el comportamiento real. Falta instalar/arrancar el plugin en McServerHost y realizar la prueba de privacidad antes de abrir el servidor.
