# KxCraft 1.0.25 — configuración FTB Chunks y Updater 1.0.11 — 2026-12-16

## Publicación

- Packwiz permanece en KxCraft 1.0.25, 227 mods/232 entradas. No cambió ningún mod ni metafile.
- Se publicó Updater 1.0.11, manifiesto secuencia 37, y contenido secuencia 6/configuración r5.
- Bundle inmutable: `distribution-v1/updater/releases/1.0.11/KxCraft-Updater.zip`, commit `b8bcb40e878261c7e385769fc72e2206ea7370d0`, 64.042 bytes, SHA-256 `a70c600d32137750d972188c88bc83b24675d898ad434d40420f08cac9d3ef4d`.
- Helper incluido: 113.720 bytes, SHA-256 `76fabfb5c29351a562c00fd5ff4cdd1abd5fb36ce7255fd04e89b6684797bc65`.
- Manifiesto Updater SHA-256 `0ad2a64080c4d8f23ecc631976d6f21a1ba6b54d7ee27dd81007be2d93e328f5`.
- Manifiesto de contenido SHA-256 `85838e8e26596a3b6db75c0732d675c1b2848a4690f290714002bddc8c7fcd69`.
- Commits: bundle inmutable `b8bcb40e878261c7e385769fc72e2206ea7370d0`; manifiestos `576b6913bec2dc15c75b0c5ea9ad0ac10fa4dd28`.
- Despliegue Pages: [workflow 49953282739](https://github.com/Francho2002/kxcraft/actions/runs/49953282739), **SUCCESS**. Los cuatro archivos de ambos manifiestos coinciden por HTTPS byte por byte con los archivos firmados.
- Firmas publicadas: updater `a95a676ddc08e0c7598f6b4712967cfe92d76fabf774d51b095fb49b38bf9b51`; contenido `5116137e8b99d83c45e00a535fb2ee393ed4d5fa46b06ad7a5d77e5856c3dddd`.

## Ajustes FTB Chunks

El merge selectivo establece los valores predeterminados de escala del minimapa (`1.0d`) y texto (`font_scale: 0.5d`), oculta `ftbchunks:biome` y deja visible `ftbchunks:fps`. Solo migra escalas previamente impuestas por KxCraft (`1.75d`/`1.5d` y `1.0d`/`0.75d`); si el usuario tiene otro valor, la operación se omite. Se conservan las demás opciones y comentarios del archivo.

Se amplió la validación SNBT para permitir únicamente operaciones de lista sobre `ftbchunks:biome` y `ftbchunks:fps`. La prueba focalizada confirmó el resultado y la idempotencia.

## Verificación y límites

- La firma RSA de ambos manifiestos pasó verificación local con la clave pública fijada.
- El firmador de publicación descargó el bundle desde la URL raw inmutable y comprobó tamaño y SHA-256; validó que Packwiz siga en 1.0.25/227.
- El artefacto inmutable y los archivos servidos por Pages pasaron la comparación HTTPS de tamaños y SHA-256. Packwiz conserva sus hashes publicados.
- El validador SNBT aprobó el esquema, ocultamiento de bioma, visibilidad de FPS, valores y aplicación repetida.
- No se inició Minecraft ni se realizó prueba jugable; no se modificaron Prism, servidor ni mundo. Los clientes aplicarán el manifiesto de configuración al siguiente prelaunch compatible con Updater 1.0.11 y acceso a la distribución.
- La retirada de Loconautics no forma parte de esta publicación; Packwiz conserva sus 227 mods.

## Incidente de empaquetado durante la publicación

Un primer upload no superó la comprobación de longitud/hash y nunca fue referenciado por un manifiesto firmado. El bundle sin verificar fue retirado de `main`; el manifiesto público y el contenido activo no cambiaron durante ese intento. Se generó y verificó la versión 1.0.11 antes de firmar la secuencia 37.
