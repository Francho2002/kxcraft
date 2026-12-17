# KxCraft 1.0.25 — retiro de Gadgets & Gizmos y restauración de escalas FTB — 2026-12-17

## Publicación

- El hotfix quedó publicado en el canal permanente `KxCraft` mediante el commit `8cf6991f8c5ae0a6713ca88e271afc367187a418`. El despliegue de GitHub Pages terminó `success` en el workflow `49976978641`.
- Packwiz mantiene la versión 1.0.25 con **225 mods y 230 entradas**. `index.toml` SHA-256 `cdafb8656c43d381c0487c821f29cc4ff7ddc009aa1873063953726b5b790a19`; `pack.toml` `ed067ab49314892dabe680b82df357f5bd0778a7e0c61de0ba0288d6798ef920`.
- Updater sigue en 1.0.11. Manifiesto firmado: secuencia 39, SHA-256 `dc781853b88988e03a4c3a23c96e8a988895fd04db38ae0725f532ab100547f5`.
- Manifiesto de contenido firmado: secuencia 7, revisión de configuración r6, SHA-256 `6700a934569362c3355cc7e4aca67d0cdae16612cc0b8c808bb75e2b310109dc`.
- Los siete archivos publicados de Packwiz, manifiestos y firmas coinciden byte por byte con los candidatos locales por SHA-256. El metafile público de Gadgets & Gizmos devuelve HTTP 404. El bundle de Updater 1.0.11 no cambió.

## Cambios

- Se retiró **Create Gadgets & Gizmos** del índice cliente. El escaneo estático de dependencias inversas obligatorias no encontró otros mods activos que lo requieran.
- Se retiró del servidor el JAR `gadgets-and-gizmos-bundled-2.0.0-Pre-Release-5.jar`. Se conservó en `server/_desechos/KxCraft-1.0.25-Gadgets-Gizmos-removal-20261217/mods/`, con tamaño 39.321.412 bytes y SHA-256 `708a48204c956b3c228653d5050a7df6efbe8b716ce5b6685966f74060782ca0`.
- FTB Chunks vuelve a la escala solicitada anteriormente: minimapa `scale=1.5d` y texto `font_scale=0.75d`. El manifiesto los migra selectivamente desde los valores impuestos anteriormente (1.0 y 0.5) y conserva valores personalizados diferentes y las demás preferencias.
- **Loconautics permanece fuera** del candidato cliente y de `server/mods`, conforme a la instrucción más reciente. No se restauró.

## Verificación y límites

- El verificador del candidato pasó: conteos, hashes de metafiles Packwiz, políticas HTTPS, manifiestos y firmas RSA.
- La prueba auxiliar histórica `Test-KxCraftUpdaterUrlPolicy.ps1` no sirve como gate para este inventario porque todavía exige un conteo fijo de 202 mods. Se detuvo por esa aserción obsoleta; el verificador actualizado del candidato, con 225 mods, sí pasó.
- El servidor permanece **detenido**: no hay proceso Java ni listener en el puerto 25565. No se inició Minecraft, no se tocaron el mundo ni Prism y no se hizo prueba jugable. La retirada cliente se aplicará en el próximo prelaunch.
