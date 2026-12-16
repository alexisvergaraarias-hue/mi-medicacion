# Mi medicación

App familiar de salud y medicación (Android).

- **apk/Mi-medicacion.apk**: la última versión para instalar.
- **version.json**: la versión publicada. La app lo consulta desde *Ajustes › Buscar actualización*.
- **web/**: la app (HTML, datos de CIMA, OMS, iconos, sonidos y librerías).
- **android/**: el proyecto del APK (apktool), el código nativo en Java y el script que mete la web dentro.

## Publicar una versión nueva

1. Subir `versionCode` y `versionName` en `android/app/apktool.yml` y `android/app/AndroidManifest.xml`.
2. Construir y firmar el APK con la **misma clave de siempre** (no está en el repositorio).
3. Copiarlo como `apk/Mi-medicacion.apk` y poner el nuevo `code` y `name` en `version.json`.

Los datos de salud de cada persona se guardan solo en su móvil: no hay ninguno en este repositorio.
