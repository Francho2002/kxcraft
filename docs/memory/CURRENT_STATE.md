## 2026-12-27 — JEI 19.44.0.405 publicado para el cliente

Packwiz KxCraft 1.0.26 conserva 228 mods/233 entradas. JEI 19.64.0.455 se reemplazó por 19.44.0.405 con `side = "client"`. Updater 1.0.11 quedó en secuencia firmada 49. No se modificaron el servidor ni Prism. La regresión de inicio con Simulated 1.3.1 todavía requiere prueba en cliente. [Informe](../distribution/KXCRAFT-1.0.26-JEI-19.44.0.405-HOTFIX-20261227.md).

## 2026-12-17 — Gadgets & Gizmos retirado; escalas FTB restauradas

- Packwiz 1.0.25 quedó en 225 mods/230 entradas; `index.toml` SHA-256 `cdafb8656c43d381c0487c821f29cc4ff7ddc009aa1873063953726b5b790a19`, `pack.toml` `ed067ab49314892dabe680b82df357f5bd0778a7e0c61de0ba0288d6798ef920`.
- Updater 1.0.11 seq39 y contenido seq7/r6 firmados. Pages commit `8cf6991f8c5ae0a6713ca88e271afc367187a418`, workflow `49976978641` SUCCESS; siete archivos verificados por HTTPS con SHA-256 idéntico al candidato.
- Gadgets & Gizmos retirado de Packwiz y del servidor. JAR preservado en `server/_desechos/KxCraft-1.0.25-Gadgets-Gizmos-removal-20261217/`; SHA-256 `708a48204c956b3c228653d5050a7df6efbe8b716ce5b6685966f74060782ca0`. Loconautics sigue fuera.
- FTB escalas: minimapa 1.5 y texto 0.75; merge selectivo desde los valores forzados previos, conserva preferencias personalizadas.
- Servidor detenido, sin arranque posterior. No se modificaron Prism ni el mundo. Informe: `docs/distribution/KXCRAFT-1.0.25-GADGETS-GIZMOS-FTB-SCALES-HOTFIX-20261217.md`.

## 2026-12-16 — Retiro de Loconautics publicado para cliente y servidor

- Packwiz 1.0.25: 226 mods/231 entradas; `pack.toml` SHA-256 `8b710d56e42aba2e810b359670ce17b9526badb51f2ca802c2563b2b34b97435`; `index.toml` `28e8ec51602ee7e50b351fb3591202ca9e82f341189717da96a0634a376611db`.
- Updater 1.0.11, manifiesto firmado secuencia 38. Pages commit `8f98f7735f53eebfcb9788b8d26eacf5d1ba84a6`, workflow `49960885618` SUCCESS; firma y hashes HTTPS verificados.
- JAR de Loconautics archivado fuera de `server/mods`; servidor detenido, 215 JAR activos. Datos del mundo intactos; no se inició el servidor. Los clientes lo retirarán en su próximo prelaunch.
- Informe: `docs/distribution/KXCRAFT-1.0.25-LOCONAUTICS-REMOVAL-HOTFIX-20261216.md`.

## 2026-12-16 — Updater 1.0.11 y configuración FTB Chunks publicados

- Updater 1.0.11 secuencia 37 y contenido secuencia 6/config r5; Packwiz sigue en 1.0.25/227, sin cambios de mods.
- Configuración de FTB Chunks: escalas predeterminadas, bioma oculto, FPS visible. El merge conserva valores personalizados y el resto del SNBT.
- Bundle SHA-256 `a70c600d32137750d972188c88bc83b24675d898ad434d40420f08cac9d3ef4d`, manifiesto Updater `0ad2a64080c4d8f23ecc631976d6f21a1ba6b54d7ee27dd81007be2d93e328f5`, contenido `85838e8e26596a3b6db75c0732d675c1b2848a4690f290714002bddc8c7fcd69`.
- Pages workflow `49953282739` terminó SUCCESS. Firmas RSA y hashes HTTPS de los manifiestos, bundle y Packwiz verificados.
- Informe: `docs/distribution/KXCRAFT-1.0.25-FTBCHUNKS-CONFIG-HOTFIX-20261216.md`.

## Histórico — candidato privado de retirada de Loconautics — 2026-12-16

Este estado quedó superado por el hotfix publicado. Ver `docs/distribution/KXCRAFT-1.0.25-LOCONAUTICS-REMOVAL-HOTFIX-20261216.md`.

# 2026-12-16 — Limpieza de subniveles Sable

- Retiradas cuatro entidades activas pertenecientes a FranchoBro y sus referencias operativas. Solo permanece el subnivel protegido de maticana23; ver `docs/distribution/KXCRAFT-SABLE-ENTITIES-CLEANUP-20261216.md`.
- Servidor detenido. Sin respaldo ni arranque posterior. Payload e índice de maticana23 verificados byte por byte; la carga queda pendiente del próximo inicio.
## 2026-12-14 — KxCraft 1.0.25 publicado

- Release estable y `latest`: `kxc-1.0.25-final`. ZIP 510.670.415 bytes, SHA-256 `5a5d384ddcade70ac49773af547ab251a551ade3aa9df2a6140c0c56d7280aeb`.
- Packwiz 1.0.25: 227 mods/232 entradas; `pack.toml` `f45165d206e9d7e2099fb51a291619d397596d701c9611d8a8277f89e68ae866`, índice `9b060c281fca0bd317ef5e5fe3809dc4e4a360bcca9e4983d854b24f4fd31f7f`.
- Updater 1.0.9 secuencia firmada 36; contenido secuencia firmada 5/config r4. Bundle inmutable commit `dc376d703e7c123c91cdb9d841ccd56db2fe1667`; Pages commit `50a215e7dbca95168559e1eb8bb211d10683715c`; workflow `49415152313` SUCCESS. Firmas y ocho hashes HTTPS verificados.
- Configuración incluida: MakeUp Ultra Fast 9.6 es predeterminado pero se respeta `enableShaders=false`; Forgematica usa Ctrl+N y M sigue reservado para el mapa. Se retiraron los cuatro mods CBC/armas aprobados.
- No se iniciaron Minecraft ni el servidor; no hubo prueba de migración o validación jugable. Prism y el mundo no se tocaron durante la publicación. El delta del servidor fue aplicado antes, con el servidor detenido; ver `docs/distribution/KXCRAFT-1.0.25-SERVER-DELTA-APPLIED-20261214.md`.
- Informe: `docs/distribution/KXCRAFT-1.0.25-PUBLICATION-20261214.md`.

## Histórico — preparación de KxCraft 1.0.25 antes de publicar

- El bloque siguiente conserva la fotografía del candidato antes de la publicación del 2026-12-14; sus referencias a draft/no publicado son históricas.
- Ajustes incluidos: conservar el shader MakeUp Ultra Fast 9.6 seleccionado, pero respetar `enableShaders=false`; Forgematica `openGuiSettings` en `LEFT_CONTROL,N`, sin cambiar M para el menú principal.
- Cuatro retiros en Packwiz: Going Ballistic, CBC Enhanced Shells, Sable Long Range Warfare (`createarms`) y CBC Advanced Technologies (`cbc_at`). Auditoría estática no halló dependencias obligatorias inversas. El delta se aplicó con el servidor detenido: los cuatro JAR se movieron por hash a `server/_desechos/kxcraft-1.0.25-mod-removals-20261214-185428/`; el servidor quedó con 216 JAR y permanece detenido.
- ZIP privado candidato SHA-256 `5a5d384ddcade70ac49773af547ab251a551ade3aa9df2a6140c0c56d7280aeb`; bundle Updater 1.0.9 SHA-256 `b9e118c3b2d476b94deb11e91dedfe2735578cdc60366adf9a15529ef92e1572`. Sin pruebas runtime; no se modificaron Prism ni mundo. No se publicó ni firmó; el servidor está detenido. Informes: `docs/distribution/KXCRAFT-1.0.25-SERVER-DELTA-APPLIED-20261214.md` y `distribution-v1/private-update-manager/preparations/1.0.25-shader-forgematica-cbc-removals-private-20261214/candidate/REPORT.md`.

## 2026-12-13 — Revisión de crashes previos al reinicio

- Por instrucción se excluyó el crash report más nuevo, `crash-2026-12-12_23.10.43-server.txt`. El segundo más reciente (`23.02.22`) y los de `00.46.08` y `00.38.22` repiten el fallo Sable/Simulated del swivel bearing de `8a3dadb6-...`, todos anteriores a la limpieza del 12/12.
- Los informes del 09/12 13:29 y 11/12 03:25 son `OutOfMemoryError: Java heap space`, con `-Xmx8G` y 12–13 MiB libres. No identifican el componente que causó la presión del heap. El archivo actual `server/user_jvm_args.txt` aún contiene `-Xms8G -Xmx8G`.
- El nuevo arranque del administrador llegó a `Done (116.530s)` a las 18:29:54 del 13/12; proceso PID 30108 y TCP 25565 escuchando. El uso privado de proceso medido (~9,56 GB) incluye memoria no-heap. Errores de recetas, un mixin opcional y etiquetas Sable desconocidas aparecen en el log; no evitaron `Done` y no están demostrados como causas de crash.

## 2026-12-12 — Limpieza de subniveles Sable

- Archivados cuatro subniveles activos de FranchoBro y sus referencias; preservado byte por byte el subnivel de maticana23 (`65554155-7594-4057-89b2-a2b5aefbbbc0`).
- Respaldo íntegro y manifiesto de archivo: `server/rollback/sable-sublevels-pre-cleanup-20261212-232527/`; elementos retirados: `server/_desechos/sable-sublevels-cleanup-20261212-232527/`.
- Cuatro crashes (00:38, 00:46, 23:02 y 23:10) comparten la misma causa inmediata: `simulated:swivel_bearing` del subnivel `8a3dadb6-a855-431b-9c15-588243452091` falla en `checkPersistence → reattachConstraint → attachConstraints`; Sable rechaza una restricción cuyo segundo cuerpo no es subnivel mientras el anclaje está en plotgrid.
- En la copia NBT previa, el rodamiento guardó `SubLevelID=c6f54861-3323-4ed4-af23-70a5fc39b791`, ausente de los subniveles registrados en el snapshot del crash. El anclaje `SwivelPlate=[20481032,128,20505608]` cae en el plot `(0,12)`, ocupado por el registro UUID `7fab651c-e895-47c7-a4df-5f36c38d02f7`; sus link blocks apuntan al padre `8a3dadb6-...`. La referencia inconsistente está comprobada; su origen previo no.
- Los crashes ocurrieron antes del archivado de los cuatro subniveles. Tras la limpieza, el servidor llegó a `Done` a las 23:34; a las 23:40 seguía guardando subniveles, PID 11180 escuchando en TCP 25565. No se ha confirmado todavía la aproximación a esa región después de la limpieza.

## 2026-12-11 — Spectator Camera Fix 0.1.1 instalado para el próximo arranque

- Corregido el transformador de `DismountCameraPacket` para el `RETURN` real posterior a `PacketSet.sendTo` en Railways 0.2.1.
- JAR `0.1.1` en `server/mods`, 5.513 bytes, SHA-256 `C830CDF811B09A3ADAA7A0594E515A5530988AB8B425B3A3D0D85B960BE0B3FA`. El 0.1.0 anterior se preservó fuera de `mods/` con SHA verificado `EE7ED0A2B74C4A1AD42B9F9639C5409E26B542A33575728D42049557674D275F`.
- Runtime aislado confirmó ejecución de accessor/call-site/dismount transformadores y exportó `ServerPlayer` con `getCamera`/`setCamera` vanilla más accesores únicos `railways$camera$...`. No hubo sesión jugable ni llegada a `Done`; el proceso aislado se detuvo tras la aclaración del usuario.
- No se reinició el servidor; el CoreMod está instalado pero aún no cargado. Mundo y JAR originales de Railways/Create intactos; Packwiz y cliente no se modificaron. Informe: `docs/distribution/KXCRAFT-SPECTATOR-CAMERA-FIX-0.1.1-SERVER-STAGED-20261211.md`.

## KxCraft — lobby restaurado — 2026-12-11

- Se restauraron el JAR original `kxcraft-lobby-void-1.1.0.jar`, el registro persistido `lobby` y su hook de modo Aventura desde el respaldo verificado. Hashes y detalle: `docs/distribution/KXCRAFT-LOBBY-RESTORED-20261211.md`.
- La dimensión existente sigue en `server/world-normal/dimensions/worldswitcher/lobby`; no se tocó su contenido. Inventarios separados, respawn por mundo y carga automática siguen habilitados.
- El servidor está detenido y no se inició; el router y la carga del mundo se verificarán en el próximo arranque. El estado desactivado previo se preservó bajo `server/_desechos/lobby-router-disabled-20261211-170049/pre-restore-current-20261211-204659-467/`.

## KxCraft 1.0.24 — localización MineColonies 35 estilos publicada — 2026-12-11

- Packwiz 1.0.24 sigue con 231 mods/236 entradas; Updater 1.0.8 secuencia 35, manifiesto SHA-256 `a1e3c2a32cf44706da45b90fcee612cc6050b9b34793fb1c223519a89921e678`. Bundle sin cambios. `pack.toml` `d462a770873478c806c0c6dd200fb783977c76bb432ce9f44098348e43007a7e`; `index.toml` `6fed6f5e5b8dbfcfe6f02c7c1ca8a1993c5dbbb51f092b9513a02aa6b53eeec8`. Pages workflow `48852181923` SUCCESS; firma pública verificada.
- ZIP MineColonies Fase03: 464.435 bytes, SHA-256 `e4ec5c156685417f21023d61dda33da013f871020c23870512d58193a0c72a70`, URL raw inmutable bajo `payloads/paxi/resourcepacks/`. Hay un solo metafile Fase03; el path duplicado anterior devuelve 404.
- De 35 mapas, 34 estilos con carteles informativos tienen overlay; `Corrupted` solo tiene `level_placeholder`. 4.595 contextos mapeados y 268 grupos/468 filas de excepciones NBT pasaron verificación independiente. El ZIP reúne 12.075 claves por locale (`en_us`, `es_es`, `es_ar`) y conserva las 117 claves anteriores.
- Los 14.682 archivos de overlay en `server/blueprints` coinciden por SHA-256 con el candidato. Total actual: 15.189 archivos y 36 carpetas, incluidos Fortress y Create Colony Logistics previos. Servidor activo (PID 32096); Structurize aplicará los overlays en el próximo arranque. No se modificó el mundo ni se migraron carteles existentes.
- Gate Pages, regresiones Paxi 8/8 PS5.1/PS7 y flujo Bootstrap→Updater 1.0.8→Packwiz en copia temporal PASS. Primera pasada restauró el ZIP; segunda: 4 GET/0 Packwiz/3,54 s. Prism activo intacto. El Bootstrap de prueba estaba personalizado y omitió la migración; Minecraft no se inició.
- Se conservaron 301 contextos con ancho superior/no medible a 90 px. Un cartel propuesto de Steampunk está vacío en el NBT fuente. La cobertura anterior de Fortress/CCL sigue limitada al POC (builder1/builder2 y Freight Depot 1–5), no todos sus planos. Informe: `docs/distribution/KXCRAFT-1.0.24-MINECOLONIES-35-STYLES-HOTFIX-PUBLICATION-20261211.md`.

## Estado anterior — hotfix de ruta Paxi Fase03, secuencia 34 — 2026-12-11

- Publicada la secuencia firmada 34 de Updater 1.0.8. Packwiz sigue en 1.0.24/231 mods/236 entradas; el único cambio del índice es el hash del metafile Fase03. `pack.toml` SHA-256 `529fea6325bd47e07a22bc19540354a2fa4bf0a5e76450ddf3567dc6b19fe4f7`; índice `007d361878fb71b794869dd92d43487819e35ae04bb3cba76b6e80da7fdc886c`; manifiesto `12e33ecaa5802cf08a4e1f26c79f2114f2a1302eaf8ea680af3fe051e1cd536b`.
- El ZIP Fase03 conserva SHA-256 `0b3ce342aaf3b9c1947326c775572dfeea9cfb9f8a33ba1e2913af72a4bfaccc`; la URL raw usa el path admitido `payloads/paxi/resourcepacks/` y el commit inmutable `a26a1334c7e2dc64545d66f8f4042fba0d0f4fa6`.
- Gate Pages y firma RSA PASS; workflow `48827798566` SUCCESS. Regresiones Paxi 8/8 en PowerShell 5.1 y 7.
- Bootstrap real → Updater 1.0.8 → Packwiz PASS en copia desechable: primer run 0, restauró el ZIP con SHA esperado; segundo run 0, 4 GET y 0 Packwiz. Perfil Prism activo sin cambios; servidor y mundo no se tocaron.
- La primera sincronización de la copia atrasada (230 JAR frente a 231 del canal) midió 89,5 s; el segundo arranque 3,7 s. No se modificó Updater para optimizar el flujo.
- Informe: `docs/distribution/KXCRAFT-1.0.24-PAXI-RESOURCEPACK-PATH-HOTFIX-20261211.md`.

## KxCraft 1.0.24 — hotfix de Slate Crafting y blueprints MineColonies — 2026-12-11

- Packwiz y manifiesto firmado publicados en Updater 1.0.8 secuencia 33: pack 1.0.24/231 mods/236 entradas; Pages workflow `48816942478` SUCCESS. El ZIP de importación no se reconstruyó.
- Slate Crafting 1.1.0 quedó incorporado como client-only; Paxi distribuye el ZIP de traducciones Fase 03 desde una URL inmutable.
- `server/blueprints/Fortress` y `server/blueprints/Create Colony Logistics` contienen los overlays completos verificados (482 archivos `.blueprint` entre ambos). Se comparó cada archivo contra el POC.
- El servidor siguió en ejecución. Los overrides aún requieren el siguiente arranque de Structurize para cargar; no se tocaron mundo, colonias, mods de servidor o Prism. Validación visual y de construcción no realizada. Solo se cubren 2/37 estilos.
- Informe: `docs/distribution/KXCRAFT-1.0.24-SLATE-MINECOLONIES-BLUEPRINT-HOTFIX-20261211.md`.

## MineColonies sign localization — Fase 02 POC estático — 2026-12-11

- El POC traduce todos los renglones no vacíos de builder1/builder2 del pack Fortress con claves por contexto, conserva 11 valores/diagramas y actualiza 56 espejos legacy. Cobertura y NBT independiente PASS.
- Overlay Fortress completo (486 archivos), versión derivada del SHA del JAR; freshness gate automático. Una fixture con plano añadido rechazó el overlay anterior y copió el plano nuevo al reconstruir.
- POC ZIP privado: docs/research/minecolonies-sign-localization/MineColonies-Sign-POC-Fase02.zip, 1.747.238 bytes, SHA-256 6794cdf3ed8ac84c10827fe4aafa4f9a92ce030369c8f21db13dd3dd83e40cb6.
- Se conservaron los JAR originales; cliente/servidor tienen hashes iguales. Sin migración de carteles, prueba visual, Prism, servidor, mundo, Packwiz, publicación ni commits.
- PENDIENTE antes de despliegue: validación visual de ancho en píxeles y prueba aislada de colocación/mejora. El freshness gate debe ser obligatorio en cualquier futuro empaquetado.

Informe: docs/research/minecolonies-sign-localization/REPORT.md.

## KxCraft 1.0.24 — hotfix de animaciones de cliente publicado — 2026-12-11

- Updater 1.0.7 manifiesto firmado secuencia 31; SHA-256 `3352919af91f8b0b035ee4d7724cce2663276f029b696f500e0b0fbd7da227bc`. Packwiz 1.0.24/230, 234 entradas; índice `573c511bff9241bcf82b1ca3e7bac80db7b7120bd0875b5622b5f0055b13cf25`, pack.toml `4bfeca733d139976f7fb6bc2bd8df5ed0e91b37b012c478e2be8f0a275bd86bb`.
- EMF 3.3.16, ETF 7.2.9, Fresh Animations 1.11.2 y Fresh Colonists 3.0 se publicaron por Packwiz; los resource packs se descargan de Modrinth/CurseForge oficiales, no se rehostean.
- Contenido firmado permanece en seq4/config r3. Commit `8aa7c6b037f8e3099837345cf63b86dac612bb44`; Pages workflow `48717206058` SUCCESS; HTTPS y hashes comprobados.
- No se reconstruyó la release ZIP ni se tocó Prism, servidor o mundo. Sin arranque de cliente: la carga de EMF/ETF y la detección de Paxi quedan pendientes de observación.
- Informe: `docs/distribution/KXCRAFT-1.0.24-CLIENT-ANIMATIONS-HOTFIX-PUBLICATION-20261211.md`.
## Updater 1.0.7 Hotfix 3 publicado — `servers.dat`, configuración y Slate — 2026-12-11

- Updater firmado secuencia 30, ZIP 61.776 bytes, SHA-256 `1c2f7c97075204341070687e919ac1fe4af30f6641de7df44bc106d990715adc`; manifiesto SHA-256 `02e2cb8923dd71c7bfdaed434fa812503801fc44dde77960aeba4908c81d3b1d`.
- Contenido firmado secuencia 4/config r3/resourcepacks r1; manifiesto SHA-256 `41ac1a7eab30a9e296b3cf531348cf69c964bec3ddaa9362ce029b79e57fb666`. Incluye 15 entradas de configuración y un resource pack para FTB Chunks, alertas, traducciones y Slate.
- Publicación: commit de bytes inmutables `d41f193beb76f7cc7526c4d00c188310d3fe1d00`, activación `685db08b5d37e59bb51cbecf176e0cf5224f4d4d`; Pages workflow `48707793958` SUCCESS. Updater cambia la etiqueta inequívoca KxCraft por `mc.kabbix.com` en el próximo pre-launch.
- Firmas, secuencias y descargas HTTPS verificadas. No se inició Minecraft ni se modificaron Prism, servidor o mundo; el efecto en perfiles existentes queda pendiente del siguiente pre-launch.
- Informe: [publicación del Hotfix 3](../distribution/KXCRAFT-UPDATER-1.0.7-HOTFIX3-PUBLICATION-20261211.md).

## Addendum del candidato 1.0.24 — FTB Chunks y `servers.dat` — 2026-12-10

- El ZIP candidato privado se actualizó: FTB Chunks directo y seed usan `minimap.scale=1.75d`, `font_scale=1.0d`, con `ftbchunks:biome` oculto y fuera de `info_order`. En `servers.dat`, el nombre visible pasó de `KxCraft` a `mc.kabbix.com`; el host se mantiene.
- ZIP: 510.670.189 bytes, SHA-256 `a7ceee0ce4a7a5577f4246ce69f87c7caf3e71e9117dc34c7a567e41b47e9015`. Respaldo previo SHA-256 `576ff507032d3bd8d136143d315a79abe2e3dde08b940a90ba026335e04f5467`.
- **No distribuir aún a usuarios existentes:** Updater 1.0.7 no modifica `servers.dat` y Packwiz lo preserva. Se necesita una migración acotada del Updater. El manifiesto actual solo puede mergear `font_scale`; el tamaño y el orden de información del minimapa tampoco se propagan aún a instalaciones existentes.
- Informe: `docs/distribution/KXCRAFT-1.0.24-FTB-SERVERLIST-CANDIDATE-20261210.md`. No se tocó Prism, servidor, mundo, Packwiz público, GitHub, firmas ni commits.

## Retiro de CMI 0.1.0-dev — manifiesto firmado secuencia 29 — 2026-12-10

- CMI se retiró de Packwiz KxCraft 1.0.24: 229→228 mods; índice SHA-256 `d06971e5b0d7d02ab9a54165832d35479d6de019f48b1495119afc4b2382c766`; `pack.toml` SHA-256 `68dd56a1f637a9ba8b9e8fd0723d5ee1435847e5d912f7ccfd94650a4f1b319f`.
- Manifiesto firmado de Updater 1.0.7 secuencia 29: SHA-256 `d1cd1f076b0b494a68c60c00b32ad09c9b8b671e4e58a656bcacf00bb498c132`; firma RSA verificada. El bundle del Updater permanece sin cambios.
- El JAR servidor de 324.972 bytes, SHA-256 `433a42d15260fffae1e42832b3f44ceb1174870543a285a579f0dd643c9ea244`, se movió a `server/_desechos/KxCraft-CMI-0.1.0-dev-removal-20261210/`; inventario 219→218 JAR. La auditoría estática encontró únicamente una referencia inversa opcional desde CBC Security Breach, sin dependencia obligatoria.
- Servidor detenido; configuración CMI preservada; mundo y datos de jugadores intactos. No se inició el servidor. El crash reportado no se volvió a reproducir, por lo que falta validar el próximo arranque.
- Pages workflow `48677631521` SUCCESS. Los archivos Packwiz y el manifiesto respondieron por HTTPS con hashes esperados; firma válida y metafile CMI 404.
- Informe: `docs/distribution/KXCRAFT-CMI-0.1.0-DEV-REMOVAL-20261210.md`.

## Candidato privado 1.0.24 — FTB Chunks, iconos NCR y Slate (sin publicar)

- ZIP actualizado: 510.666.045 bytes, SHA-256 576ff507032d3bd8d136143d315a79abe2e3dde08b940a90ba026335e04f5467. Su seed FTB Chunks coincide byte por byte con el SNBT actual: font_scale=0.75d, orden de datos con biome y preferencias restantes; el SHA del manifest.json interno también coincide. El manifiesto conserva el merge selectivo de font_scale para perfiles existentes.
- Los dos iconos del chat se identificaron en No Chat Reports v2.9.1: candado = showEncryptionButton; tilde verde = showServerSafety. Ambos quedan desactivados en el ZIP y como operaciones merge del borrador secuencia 4/config r3. También siguen desactivados showNCRButton y showReloadButton del menú multijugador. Se preservan las demás preferencias NCR y Slate.
- Informe y hashes: distribution-v1/private-update-manager/preparations/1.0.24-ncr-slate-ui-private-20261210/candidate/REPORT.md y SHA256SUMS.txt. El manifiesto sigue en DRAFT con tres <COMMIT_SHA> sin resolver; no se puede firmar/publicar aún. El sembrador aplicó 48 archivos y el segundo pase fue ALREADY_APPLIED/0. Prism, Packwiz público, servidor y mundo no se modificaron; no se inició Minecraft.
## Histórico — Updater 1.0.7 secuencia 28, supersedida por la 29 — 2026-12-10

- Hotfix de StrictMode: Packwiz Installer 0.5.14 usa `linkedFileHash` en metafiles y `hash` en entradas directas; el lector ahora distingue ambos contratos y comprueba propiedades antes de acceder. También se auditó el acceso a campos JSON opcionales, `onMismatch` y `$minecraft`.
- La secuencia 27 tenía una regresión de `$packBytes` en la ruta de actualización; se reprodujo y quedó supersedida por la secuencia 28, que inicializa la variable antes de la bifurcación rápida/actualización.
- Bundle: 57.211 bytes, SHA-256 `719f87eab57fea2305abcda2aa80f642b213e1451b845969ab8c800ec61e0f3e`; manifiesto `be0c5c210f4572b040dd3127b13bbff19ba100f8fa3916f765b7f463b34e355f`, firma `27cbbf8a7e84cef0146ce484dbe7c47903e1b7a7e2d44fc31c94b6f3b6d51803`. Pages workflow `48673747905` SUCCESS.
- Regresión real en clon temporal: Packwiz completó y verificó 229 mods; dos prelaunch seguidos usaron `fast-online`, con cero ejecuciones de Packwiz. Suites PS5.1 y PS7: 23/23. No se inició Minecraft ni se modificó Prism activo, servidor o mundo.
- Informe: `docs/distribution/KXCRAFT-UPDATER-1.0.7-STRICTMODE-HOTFIX-20261210.md`.

## Histórico — hotfix CMI de compatibilidad con Create: Radars — supersedido por el retiro de CMI, 2026-12-10

- El JAR parcheado cambia únicamente el rango de Radars en `META-INF/neoforge.mods.toml`, de `[0.4.9.4-1.21.1]` a `[5.1.3-1.21.1]`. No se recompilaron ni modificaron clases o mixins.
- En el momento de ese hotfix, Packwiz 1.0.24 tenía 229 mods/231 entradas; índice SHA-256 `d16db857899a8e90b7d83b846b9b4f80546f7527a599e1e50b481b3a638787c4`, `pack.toml` SHA-256 `68853a7dc0f700a2692187cf62b9f2aad0afee56cde34e2051470d2d9f79142c`. Después, CMI se retiró y el manifiesto avanzó a secuencia 29; véase el estado vigente al inicio de este archivo.
- El JAR parcheado SHA-256 `433a42d15260fffae1e42832b3f44ceb1174870543a285a579f0dd643c9ea244` se instaló en `server/mods`; el original `d730eea48dc354283de43e3d988a43b5e010d473d3d6d5e8de7ce83a61457fe0` se respaldó bajo `server/_desechos/KxCraft-CMI-Radars-range-hotfix-20261210/`.
- Publicación verificada por HTTPS y firma RSA; Pages workflow `48663135070` SUCCESS. El servidor quedó detenido y el arranque runtime no se probó. Ver `docs/distribution/KXCRAFT-CMI-RADARS-RANGE-HOTFIX-20261210.md`.

## Historial — Updater 1.0.7 Hotfix 1 — secuencias 25/26 — 2026-12-10

- La secuencia 25 corrige el acceso a `$packBytes`; la secuencia firmada vigente 26 vuelve a fijar el mismo bundle y vincula el nuevo hash de Packwiz. Bundle 54.987 bytes; SHA-256 `11b94cbb6bcae819175a4bc5029fad2db9c6dbfd3ab47322cb6143c6239f5543`, commit inmutable `8ef7acd646c9a658fc23ca311f75fa1b96047ee6`.
- Manifiesto secuencia 26 SHA-256 `31a4a5099ddc7d3d146219ade6a7dbf7da09f5f0ec676cefe09a2a9101e629f9`; firma SHA-256 `24eea20591d4101ec230870a0b6daebfe2f0587065d2d4b9e84373cb000443f7`. Promoción `a74e256893e6669f9ac60ba99e2ea7ca0d750280`, Pages workflow `48663135070` SUCCESS. Este estado fue supersedido primero por secuencia 28 y luego por 29.
- Regresión del hotfix publicado en seq25: Bootstrap anterior con estado seq22 → manifiesto público seq25 → hotfix exacto → Packwiz real → recibo de 229 mods, sin iniciar Minecraft. Suites PS5.1 y PS7: 20/20 cada una. La promoción posterior a seq26 fijó el nuevo Packwiz; el contenido firmado, shaders y perfil Prism activo no cambiaron en esa promoción.
- Informe del hotfix de Updater: `docs/distribution/KXCRAFT-UPDATER-1.0.7-HOTFIX1-20261210.md`. Cambio de Packwiz/CMI: `docs/distribution/KXCRAFT-CMI-RADARS-RANGE-HOTFIX-20261210.md`.

## Publicación coordinada previa — Updater 1.0.7 y KxCraft 1.0.24 — 2026-12-10

- Updater 1.0.7 está publicado en secuencia firmada 24. Bundle inmutable: 54.995 bytes, SHA-256 `e009f75c6bfe910ade3ec269619d12ddb07b9494d86f1f4cb5cfd9e0811b570c`, commit `09083fbb6df32c60249e141ae7c359c8610bb66f`. Manifiesto SHA-256 `7f83ded7b32bed140f3406d3611e47b1c359fa015e4f2bd1e6bc171c0cfe1108`; firma RSA verificada por HTTPS.
- Packwiz sirve KxCraft 1.0.24 con 229 mods y 231 entradas; índice SHA-256 `f6c2fd9693bd151f6d2bea5551fbcc6569d9e7c4a927eaf6eb29acc53ff6e46f`. Añade MakeUp Ultra Fast 9.6 client-side, bytes oficiales 406.830, SHA-256 `71319ea5d0ad114143ef1c334890e315dbf1eeb2318d6bc35f3e5021fb3c8ba8`.
- Manifiesto firmado de contenido secuencia 3/config r2: 12 operaciones, incluido el merge SNBT selectivo `font_scale=0.75d` de FTB Chunks. SHA-256 del manifiesto `eb592d4d31dbe5bd06d35e636910f1e6af63413ccb5b288c5dfa9502693b54da`; firma verificada por HTTPS.
- Commit de promoción `5aa0b75d9e5676e4ca79b23f6a81875647a90866`; Pages workflow `48651271597` completó `build` y `deploy` con SUCCESS. Packwiz, manifiestos, firmas y shader respondieron HTTP 200; hash del shader descargado coincide con Packwiz.
- Release `kxc-1.0.24-final` ya era la release `latest` y se conserva sin reconstruir. No se ejecutaron las pruebas runtime pendientes por autorización expresa; no se tocó Prism activo, servidor ni mundo.
- Informe: `docs/distribution/KXCRAFT-UPDATER-1.0.7-PUBLICATION-20261210.md`.
## KxCraft 1.0.24 publicado — 2026-12-10

- GitHub Release `kxc-1.0.24-final` está publicado y marcado `latest`. ZIP: 510.664.955 bytes, SHA-256 `aa124b24a4c7e23bbd4bf7af94913e94a63371ab89a894f30325f37fbb0d56ce`.
- El canal permanente Packwiz sirve 1.0.24/229; índice SHA-256 `901265282de826d3965ee06671368d3f70fa8aaf38cd50e4e2d92084aa3b8f88`; Distant Horizons cliente 3.4.1. Updater 1.0.6 secuencia 23 y manifiesto de contenido firmado secuencia 2/config r1 (11 operaciones) están publicados. Pages workflow `48617431163` SUCCESS.
- El enlace `latest/download/KxCraft.zip` respondió HTTP 200 con el tamaño esperado; GitHub informa el SHA-256 aprobado. No se reconstruyó el ZIP.
- El delta de servidor se aplicó después con el servidor detenido: se incorporó Warium: Better Missiles, se actualizó Create: Radars a 5.1.3 y se habilitaron las cinco opciones experimentales de Loconautics del candidato. Inventario 218→219 JAR; respaldo verificado. El servidor sigue detenido; no se probó runtime. Prism y mundo intactos.
- Informe: `docs/distribution/KXCRAFT-1.0.24-PUBLICATION-20261210.md`.
- Aplicación del delta: `docs/distribution/KXCRAFT-1.0.24-SERVER-DELTA-APPLIED-20261210.md`.
## Updater vigente — 1.0.6 publicado — 2026-12-10

- Publicado en secuencia firmada 22. Bundle inmutable: 51.540 bytes, SHA-256 `4979f12b3c60d0f5b2124137fe4f773857cda6ee9bf4db5c385bae1d31bfcf8e`, fijado al commit `0bc1bf7d11dcb245b7d245f73f732503870dc7b6`. El commit `ca1f473b30aba81f0e11e971e99932cb635bf2ce` promovió el manifiesto; Pages workflow `48472847622` SUCCESS.
- Manifiesto secuencia 22 SHA-256 `10e8149500563125a14312af7708b5be135c184b2eead4dc874bae8a4448071f`; firma SHA-256 `96582d91aa7a43601687ee3af2407f634f62314d98abc4f9ffa33229c84ec149`. Firma RSA y descargas HTTPS verificadas.
- Prism 11.1.1 desechable importó el ZIP público exacto 1.0.23, migró desde Bootstrap anterior sin caché de contenido, sincronizó los 228 mods y llegó visualmente al menú.
- Cinco Pre-Launch estables contra producción: cuatro GET/2.361 bytes/cero Packwiz por corrida; mediana 2.542,863 ms, P95 de rango más cercano y máximo 3.534,256 ms. Dos de cinco pasaron de 3 s; espera HTTP 231–305 ms, hashes rutinarios 0 ms. La diferencia local restante no quedó aislada.
- Al publicarse Updater 1.0.6 el canal del modpack aún estaba en 1.0.23/228; KxCraft 1.0.24 se publicó después en la secuencia 23. Ver el estado vigente al inicio de este archivo.
- Fuentes oficiales sincronizadas localmente con hashes extraídos del bundle: Bootstrap `afa2641e5b4d1090f258490da72f22bc5b1cd2c9a8f724f4f4f1b7d37a962ae1`; Updater `788089ad64004754bdf7f328fb2567159d3ee4f9a4cbd74fb99678782b320023`; ManagedFiles `897ff86ea20b7c993306a77b4f1499f3b1c29169ecf3942e56722b2c1a37fbe6`.
- Sol revisó la publicación y dio **GO de distribución**. Señaló como observación que 2/5 mediciones superaron 3 s; no pidió revertir ni iniciar otra optimización.
- Informe de publicación: `docs/distribution/KXCRAFT-UPDATER-1.0.6-PUBLICATION-20261210.md`.

## Histórico prepublicación supersedido — Updater 1.0.6 — 2026-12-10

- Fotografía anterior a la autorización/publicación; el mismo ZIP se publicó después sin reconstrucción. Conservar los demás datos de esta sección como evidencia histórica, no como estado vigente.
- Migración Prism desechable desde Bootstrap anterior y sin caché de contenido previa: COMPLETE en secuencia fixture 22, Updater 1.0.6; Minecraft llegó visualmente al menú. Bundle fixture adaptado: 51.116 bytes, SHA-256 `75d366e072b2a76aa1e18ead457087ef92f22dc477c2db1284430a083402ba47`.
- Regresiones PS 5.1 y PS 7: 46/46 del Updater + 5/5 de migración sin caché. Cinco Pre-Launch estables: 4 GET/1.724 bytes/0 Packwiz por corrida; mediana 2.399,953 ms y máximo/P95 2.493,709 ms.
- Packwiz real restauró un mod ausente en copia temporal, 227→228, y el Updater verificó SHA-256 `586dee4e8d26d8c91bfcdc9bbaf9fea8c0a3d2a0e0831538a99f7f34258a2d40`.
- Fallback offline de fixture: 98,956 ms de espera de red, 2.135,997 ms de verificación local y 3.456,801 ms totales. La regresión de interrupción valida rollback con fixture; no se mató Packwiz real durante una transacción.
- Los cinco registros de tráfico estables están reconciliados: 20 respuestas HTTP 200 y 8.620 bytes; el HTTP 503 del test offline se reporta aparte. Sol confirmó GO después de esa corrección.
- Riesgo aceptado: el camino online rápido usa tamaño/mtime/recibo y no rehashea rutinariamente todos los JAR; el recibo offline es estado local, no una firma independiente del inventario histórico.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.6-prelaunch-performance-private-20261209/candidate/reports/UPDATER-1.0.6-FINAL-VALIDATION-20261210.md`. No se modificaron Prism activo, servidor, mundo, Packwiz público ni modpack; sin firma de producción, publicación, commit o push.
## Evidencia inicial supersedida — Updater 1.0.6 — 2026-12-09

- ZIP privado intacto: 50.640 bytes; SHA-256 `5a54e19d2a9df041f731aaf497f7e227eee13d2a5bdd4c8b7b5c4f575dc9761f`. **NO-GO para publicación**.
- Regresiones 46/46 en PS5.1/PS7. Cinco corridas Bootstrap→Updater por PowerShell: cuatro GET, 1.724 bytes y cero Packwiz; mediana 2.760,4 ms, máximo/P95 2.784,6 ms. No incluye carga de Prism.
- Migración en Prism desde Bootstrap anterior se bloqueó por falta de caché autenticada previa de contenido; Java no arrancó. La condición ausente puede deberse al fixture o existir en perfiles reales; no está resuelto.
- No se demostró reparación del JAR faltante: el test integrado se rechazó antes de Packwiz por HTTP; Packwiz directo con HTTPS devolvió 0 sin restaurarlo. Sol dictaminó NO-GO hasta una prueba integrada HTTPS que repare el mod y verifique hashes.
- El fallback offline en una prueba ya migrada lanzó Java en 9.343 ms externos (8.019 ms Updater), sin separar espera de red y hash de 228 JAR. Objetivo aproximado de 5 s no acreditado; menú principal no se confirmó visualmente.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.6-prelaunch-performance-private-20261209/candidate/reports/UPDATER-1.0.6-INTEGRATED-VALIDATION-20261209.md`.

## Evidencia inicial — candidato privado Updater 1.0.6 — 2026-12-09

- Preparado desde el bundle público exacto de Updater 1.0.5 Hotfix 1 (26.342 bytes; SHA-256 `8a87870fdaebacb98f78ef74c99127c8f2de9114118d6226750b62ce99539571`). ZIP candidato: `distribution-v1/private-update-manager/preparations/1.0.6-prelaunch-performance-private-20261209/candidate/packages/KxCraft-Updater-1.0.6-candidate.zip`, 50.640 bytes, SHA-256 `5a54e19d2a9df041f731aaf497f7e227eee13d2a5bdd4c8b7b5c4f575dc9761f`.
- Sol dio GO técnico para conservar el candidato privado. 46/46 regresiones y las suites de contenido firmado pasan en PowerShell 5.1 y 7, incluidos errores TLS anidados; el arranque rápido directo reduce el trabajo a 2 solicitudes de contenido y 0 ejecuciones de Packwiz. Las pruebas directas no equivalen al Pre-Launch completo.
- En cinco corridas directas del Updater: mediana de proceso 2.392 ms (PS 5.1) y 2.496 ms (PS 7); modo offline directo 3.677/4.289 ms, hasheando 228 JAR y sin HTTP/Packwiz. El baseline 1.0.5 completo tuvo gran variación (aprox. 77 s, 75.608 ms y 19.756 ms), así que no es una comparación controlada.
- **No GO para publicación todavía:** falta una secuencia 22 firmada para ejecutar Bootstrap→Updater→Prism completo y lanzar Minecraft en una instancia desechable. No se firmó ni publicó, no se modificó el modpack público, Packwiz, Prism activo, servidor o mundo, y no hubo commit/push.
- Riesgo documentado: el camino online rápido usa tamaño/mtime/recibo en lugar de rehashear cada JAR; offline vuelve a hashear. El recibo local no es una firma independiente del inventario histórico. Informe y mediciones: `distribution-v1/private-update-manager/preparations/1.0.6-prelaunch-performance-private-20261209/candidate/reports/UPDATER-1.0.6-CANDIDATE-RESULTS-20261209.md`.

## Estado anterior — Updater 1.0.5 Hotfix 1 publicado — 2026-12-09

- Manifiesto del Updater publicado en secuencia 21; SHA-256 51505ae763a07647376abc2a9d97fd6e28d0086c499095bcb6815d6ab6ce5e02. Firma RSA de producción verificada.
- Bundle exacto aprobado: 26.342 bytes, SHA-256 8a87870fdaebacb98f78ef74c99127c8f2de9114118d6226750b62ce99539571; URL raw fijada al commit 6b08d340f64636de71caf756cb924a37c50493f2. Commit de promoción 5558043851f4316260efc648ab81ea2d878a48c7; Pages workflow 48399400259 SUCCESS. Revisión post-publicación de Sol: PASS.
- Updater conserva la versión compatible 1.0.5. Packwiz continúa 1.0.23/228; la Release latest del modpack sigue kxc-1.0.23-final. No se publicó el modpack.
- 23/23 tests HTTP/reintentos en PowerShell 5.1 y 7; fixture Bootstrap→Updater hijo y Prism desechable PASS. El cliente desechable llegó al menú sin abrir mundo; el perfil activo no cambió.
- Límite residual: timeout 45 s, dos reintentos adicionales por solicitud y 12 globales; no hay deadline global ni fallback offline. El costo de inicio normal no se aisló.
- Se canceló la distribución de cachés LOD de Distant Horizons en Updater 1.0.6. Los objetivos restantes de 1.0.6 requieren instrucciones independientes.
- Informe: docs/distribution/KXCRAFT-UPDATER-1.0.5-HOTFIX1-PUBLICATION-20261209.md.

## Registro previo — candidato privado Updater 1.0.5 Hotfix 1 — 2026-12-09

- El Updater 1.0.5 público sigue intacto en secuencia 20. Se preparó candidato privado de secuencia 21, versión 1.0.5 / Hotfix 1, basado en el ZIP publicado exacto de 24.027 bytes (SHA-256 a0e3062f6449bdf6159bb08e710ab70c3e30dd1390057989675861bb83149e3e). El bundle candidato mide 26.342 bytes, SHA-256 8a87870fdaebacb98f78ef74c99127c8f2de9114118d6226750b62ce99539571. No está firmado ni publicado.
- Se añadieron reintentos de transporte tipados, limitados a dos por solicitud, 12 globales, backoff 1/2 s y timeout de 45 s; TLS, 4xx, firma, hash, secuencia, esquema y URL siguen fail-closed. Suite focalizada 23/23 en Windows PowerShell 5.1 y PowerShell 7.
- Sol dio GO técnico para publicar una vez que se firme la secuencia 21 con producción y se verifiquen manifiesto, ZIP y descargas HTTPS. La prueba integrada de copia del Bootstrap vigente + updater hijo terminó en 0, activó seq21 y verificó 228 JAR con 0 discrepancias. Prism desechable también llegó al menú con el candidato. La firma de producción no se generó y la latencia normal del updater no quedó aislada; no atribuirle los 268 s observados antes de la carga de componentes de Prism.
- Pages/CDN: una pasada pública de 234 solicitudes dio 64.670 ms baseline y 11.495 ms candidato, con cero reintentos. La variación de CDN/caché impide atribuirla al código. Microbenchmark de respuestas simuladas: mediana 17,976→33,717 ms PS7 y 26,153→41,339 ms PS5.1 para 234 llamadas; no es una medición de inicio completo.
- Estrategia DH: cancelada la distribución de cachés LOD mediante Updater 1.0.6 (sin SQLite, manifiestos ni deltas). El plan operativo futuro es completar pregeneración con Chunky y luego, en un cambio separado, retirarlo y agregar DH al servidor; no se modificaron ahora.
- Objetivos previstos para Updater 1.0.6: heredar el hotfix, investigar install-if-missing únicamente para options.txt sin sobrescritura, reducir las 234 solicitudes y evaluar después fallback offline autenticado. No implementados en este hotfix.
- Informe y evidencias: distribution-v1/private-update-manager/preparations/1.0.5-hotfix1-transient-http-20261209/candidate/reports/UPDATER-1.0.5-HOTFIX1-VALIDATION-20261209.md.

## Fotografía prepublicación del candidato privado 1.0.24 — supersedida por la publicación — 2026-12-10

- ZIP privado actualizado: 510.664.955 bytes, SHA-256 `aa124b24a4c7e23bbd4bf7af94913e94a63371ab89a894f30325f37fbb0d56ce`. Respaldo exacto inmediato: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/verification/before-dh341-slateclassic-jade-alerts-20261210/KxCraft-before-update.zip` (510.664.675 bytes, SHA-256 `0823e4bf7d58fd2a09add4383e2379439abc48d3e4a36cb1cafa1c2baa99bf6b`).
- En el ZIP, `options.txt` deja Iris `key_iris.keybind.reload` sin asignar, da F9 a `key_key.sablecleanup.open_list` y usa Ctrl+H para `key_key.sable_player_ragdoll.ragdoll`, evitando la pulsación simple H de Create Arms. La asignación no se probó en Minecraft.
- El propietario confirmó que la corrección anterior del primer inicio de YARL permitió importar y conservar las teclas del ZIP. La causa de Ctrl+H no está identificada y no se atribuye a YARL.
- Frente al respaldo inmediato, el ZIP conserva 130 entradas comunes: tres cambiaron (Slate Chat, manifiesto de semilla y TOML DH de semilla), se agregaron dos (Jade directo y config de Create Aeronautics: Structures) y no se retiró ninguna. 132 entradas únicas, sin duplicados; no hubo runtime.
- Slate Chat usa densidad `COMPACT`, la opción más cercana al estilo clásico soportada por la versión; Slate Core mantiene `VANILLA`, `customLayout=false`, historial activado y 200 líneas. No incluye el JSONL personal. FTB Chunks conserva `font_scale=0.75d` y escala de mapa `1.5d`.
- Packwiz privado tiene 229 entradas; DH cliente se actualizó a 3.4.1-1.21.1, versión Modrinth `BoqqUsRP`, índice SHA-256 `17ac83a016649dbc2013d9e858297c58600d73e81ade7db3f81c816193b819d1`. Create: Radars 5.1.3 y Better Missiles permanecen; sus detalles previos siguen en el informe enlazado abajo. El mod de servidor está staged, no aplicado.
- Distant Horizons 3.4.1 está configurado con `enableAutoUpdater=false` tanto en el TOML directo como en la semilla inicial; `enableSilentUpdates=false` se conserva. La inspección de bytecode muestra que esta opción retorna antes de consultar versiones y abrir el diálogo. Jade está en la ruta directa y en la semilla, anclado a la izquierda con 1% de margen. Create Aeronautics: Structures usa `showLoginMessage=false`; NoChatReports mantiene `hideWarningToast=true`.
- Updater 1.0.6 está publicado en secuencia 22. El manifiesto selectivo público sigue en secuencia 1, config/resourcepacks r0 vacíos. Se actualizó el plan privado para un futuro merge; los cambios del ZIP solo afectan perfiles nuevos hasta que se autorice una revisión firmada. No se modificó el manifiesto público.
- Tom's Simple Storage 2.4.2 no define tamaño de terminal como opción global de Common/Server config; “Auto” es un toggle almacenado en el NBT de cada terminal. No se alteró el mod ni el mundo.
- Informes: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-DH341-SLATE-JADE-ALERTS-20261210.md`, `KEYBINDINGS-CTRL-H-UPDATER-CONFIG-STATUS-20261210.md` y `CONFIG-FTBCHUNKS-SLATE-TOMS-STORAGE-20261210.md` en el mismo directorio.
- Plan privado de entradas futuras: `docs/distribution/KXCRAFT-1.0.24-CONTENT-MANIFEST-PLAN-20261210.md`; propuesta config seq2/r1 no firmada. Sin publicación ni actualización de perfiles existentes.

## Servidor — limpieza de subniveles Sable — 2026-12-07

- El servidor permanece detenido. De 436 subniveles, quedó activo únicamente el de maticana23 (UUID 65554155-7594-4057-89b2-a2b5aefbbbc0); los otros 435 se archivaron bajo server/_desechos/sable-sublevels-cleanup-20261207/.
- Solo siguen activos el payload de slot 3 y su holder de slot 159. Las referencias operativas a UUID retirados quedaron en cero; se preservaron 14 visitas históricas de Shtreimel al subnivel protegido.
- El respaldo previo comprende 3.659 archivos y pasó verificación SHA-256 sin discrepancias. Merchant Escort II se conserva intacto en su respaldo histórico.
- Informe/evidencia: ../../server/rollback/sable-sublevels-pre-cleanup-20261207-022513/SUBLEVEL-CLEANUP-REPORT.md.
## Estado anterior del candidato privado 1.0.24 — supersedido por la revisión Candidate de arriba — 2026-12-07

- Distant Horizons cliente-only vuelve a 3.3.3, SHA-256 JAR `864e70def5b0d54d619b940b66bb2784e91d3f3fc253064fdc1b3fc5786cbfab`. `config/DistantHorizons.toml` desactiva la comprobación automática de actualización (`enableAutoUpdater=false`); el auto-update silencioso sigue en false.
- Se retiró del ZIP privado `KxCraft-Texturas-Paxi-VanillaTweaks-Flores.zip` por indicación del propietario de que no funciona en la práctica. No se combinaron los otros dos resource packs. El pack español conserva nueve mensajes de muerte WariumCE en `es_ar`/`es_es`.
- Aero Camera Sync se conserva: sus valores funcionales replican defaults, pero `configSchemaVersion=5` evita un aviso de reinicio de config en arranques posteriores. Las 25 configs sembradas quedan: 18 con preferencias/efectos, el marcador de Aero, 5 de bajo valor y un orden JEI opcional. Ragdoll Corpse common permanece porque ajusta cadáveres en mundos individuales/integrados; en multijugador los valores del servidor tienen autoridad. Simple Voice Chat 2.6.27 queda por defecto en `VOICE`, onboarding terminado, volumen recibido 3.0, ganancia 0.0 y dispositivos del sistema. 3.0 es volumen de reproducción, no ganancia de entrada.
- En el ZIP, Iris shader reload está sin asignar; WariumCE conserva `R`. `options.txt` no está en el índice Packwiz ni en las categorías de contenido del Updater 1.0.5: aplica solo al importar perfiles nuevos y no sincroniza perfiles existentes.
- ZIP: 264.918.455 bytes, SHA-256 `fd1e45a9eada1df1f08ee7becb4a0b514695bef16115a3437c7963814f53986b`. Packwiz privado: 229 entradas, índice SHA-256 `1e07134b23804290d84ff84c53a5bf25acb83e72f668b2346c2b44b48b54d7f4`. Comparación del ZIP: 118 entradas idénticas al baseline 1.0.23, tres con contenido cambiado, una config DH agregada y solo VanillaTweaks/Flores retirada. Runtime NOT TESTED.
- Packwiz público sigue 1.0.23/228. Updater 1.0.5 seq20 está vigente, con content manifest seq1 y config/resourcepacks vacíos en r0; por ello no llega a perfiles existentes. Candidato privado, sin firma ni publicación; Prism, servidor y mundo intactos.
- Informe vigente: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-RESOURCEPACK-CONFIG-AUDIT-20261207.md`. No se modificaron Prism, el servidor, el updater, el Packwiz público ni el manifiesto firmado; sin publicación.

## Candidato privado — snapshot inicial 1.0.24, supersedido — 2026-12-07

- Candidato local consolidado desde 1.0.23 con configuración Slate, diseño personal `config/slate/layouts/minecraft.title.json` y No Chat Reports 2.9.1 cliente-only en el Packwiz privado.
- ZIP: 270.593.578 bytes, SHA-256 `EFB7DAC0B1D3977CDA18BA2EF0C983963CD77137650983F4444EF33278C6C53F`; el ZIP se conservó exacto. Packwiz privado: 229 entradas. `pack.toml` privado declara 1.0.24; el candidato anterior no se modificó.
- Validación estática de ZIP, configuraciones, JSON, índice y metafile: PASS. Arranque y descarga real del mod desde el índice candidato: NOT TESTED.
- El Packwiz público continúa en 1.0.23/228. Updater 1.0.5 seq20 está publicado; el manifiesto de contenido seq1 mantiene config/resourcepacks vacíos en r0, por lo que no distribuye estos cambios a perfiles ya instalados.
- Estado: privado, sin firma ni publicación. Prism, servidor, mundo, Packwiz público y manifiestos públicos no se modificaron. Informe: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-CANDIDATE-CONSOLIDATION-20261207.md`.

## Estado vigente — Updater 1.0.5 publicado — 2026-12-06

- Publicado: secuencia 20, Updater 1.0.5, ZIP 24.027 bytes con SHA-256 `a0e3062f6449bdf6159bb08e710ab70c3e30dd1390057989675861bb83149e3e`, raw URL fijada al commit `57d4cba0bdd911ceabd93b2b0aaf4a5da26e9c5d`.
- Manifiesto de contenido firmado: secuencia 1; config y resourcepacks vacíos en r0. Pages verificado. Packwiz productivo sigue 1.0.23/228.
- Prueba pública desechable: pre-launch y Packwiz PASS; dos arranques Java 21 (`-Xms4G -Xmx6G`) al menú. Hashes de preferencias, servidores, recursos existentes y shaders preservados.
- Payloads de contenido no vacío: NOT TESTED. La recuperación de secuencia 21 se probó en transporte loopback y no se usó en producción. NoChatReports con SHA-512 era del fixture privado, no del índice público.
- Revisión independiente: GO operativo. Evidencia: `docs/distribution/KXCRAFT-UPDATER-1.0.5-PUBLICATION-20261206.md`.

## Estado histórico supersedido — Updater 1.0.5 antes de publicación — 2026-12-06

- ZIP exacto intacto: 24.027 bytes, SHA-256 `a0e3062f6449bdf6159bb08e710ab70c3e30dd1390057989675861bb83149e3e`.
- A/B/C (Java 21.0.11, Xmx 4 GiB) agotaron heap antes del menú. A también reproduce con Updater 1.0.4; su pre-launch se bloqueó con exit 12 por el metafile NoChatReports sin SHA-256. No hay causa raíz más profunda ni atribución a un mod.
- Firmador de contenido: PS5.1 9/9 con RSA efímera; se corrige el helper intercambiable mediante SHA pin y ejecución desde bytes verificados. Recuperación seq21→bundle exacto 1.0.4 y rechazo de replay seq20 PASS limitado; el test omite el updater hijo.
- Sin firma de producción, commit/push ni URL raw inmutable del ZIP 1.0.5. El último estado conocido de los endpoints de contenido es 404, sin nueva consulta. Informe vigente: `distribution-v1/private-update-manager/preparations/KxCraft-Updater-1.0.5-selective-content-private-20261206/candidate/reports/UPDATER-1.0.5-FINAL-RESOLUTION-20261206.md`.
---
## Candidato privado — diseño Slate actualizado desde Prism Candidato — 2026-12-06

- La fuente fue exclusivamente `AppData/Roaming/PrismLauncher/instances/Candidato/.minecraft/config/slate/layouts/minecraft.title.json`, JSON válido de 2.827 bytes, SHA-256 `484AB1EDA3679645FD72A4079C36822195C3859FD13AFDB201347A7D766B2342`. No se usó el perfil Prism `KxCraft`.
- El ZIP privado contiene exactamente esos bytes en `KxCraft/.minecraft/config/slate/layouts/minecraft.title.json`; 122 entradas, solo esa entrada cambió. ZIP: 270.593.578 bytes, SHA-256 `EFB7DAC0B1D3977CDA18BA2EF0C983963CD77137650983F4444EF33278C6C53F`.
- Backup previo: `candidate/verification/KxCraft-before-slate-home-layout-update-20261206.zip`. No se modificó Prism, Packwiz, servidor, mundo ni publicación; no hubo prueba visual. Informe: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/SLATE-HOME-SCREEN-DESIGN-20261205.md`.

## Candidato privado — toast de Interacciones sociales corregido — 2026-12-06

- El aviso de la captura es el tutorial vanilla de Interacciones sociales, controlado por `joinedFirstServer` en `options.txt`; no es de Emotecraft. El ZIP de perfiles nuevos ahora fija `joinedFirstServer:true` y cambia `key_key.socialInteractions` a P porque el perfil Prism inspeccionado tenía N duplicada con `key_key.disable_voice_chat`.
- ZIP privado: 270.593.540 bytes, SHA-256 `F459ACB25B912C60F606199C31FB67BC37DD58CDAD32BADFE83A79A496A7A058`. Únicamente cambió `KxCraft/.minecraft/options.txt` entre las 122 entradas. Respaldo anterior: `candidate/verification/KxCraft-before-social-interactions-toast-fix-20261206.zip`.
- El perfil Prism existente no se tocó; ya registra `joinedFirstServer:true`. Las opciones del ZIP aplican a perfiles nuevos; Packwiz no sincroniza `options.txt`. No hubo inicio de Minecraft ni publicación. Informe: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/EMOTECRAFT-CHAT-WARNING-20261205.md`.

## Spark solo servidor y No Chat Reports solo en candidato cliente — 2026-12-05

- Spark 1.10.124-neoforge fue añadido únicamente a `server/mods/` con el servidor detenido. El inventario físico pasó de 217 a 218 JAR; SHA-256 `647E8A81AFBE414DBA1DF4BA15FD06C5D32D4CB544E68828405E8E074C2E16DB`. El servidor sigue detenido y no se inició.
- No Chat Reports NeoForge 1.21.1 v2.9.1 está únicamente en el staging Packwiz cliente privado, con `side="client"`; el servidor y Prism no lo tienen. El candidato Packwiz pasó de 228 a 229 entradas; índice SHA-256 `dea19f8de1e2489065eea80df900793f3db53af30f3c2dbb6ace4c5c61891c56`.
- El ZIP privado incluye `config/NoChatReports/NCR-Client.json` con `hideWarningToast=true`. Emotecraft conserva B y ahora parte de `config/emotecraft.json` con `hideWarning=true`, igual que el perfil `Candidate` tras su primer aviso. Voice chat: menú V; el perfil probado tiene toggle N, pero el ZIP lo deja sin asignar; Social Interactions N. ZIP actual: 270.593.523 bytes, SHA-256 `F8E7A6FB1B8CF6A1C22DE7A9BF6BF0C135F5AE174891B8B812054C3BCCA42A1A`.
- En el perfil Prism `Candidate`, `emotecraft.json` tiene `hideWarning=true`; fue el único campo semánticamente distinto del ZIP anterior. Su `options.txt` asigna N a `disable_voice_chat`, mientras el ZIP candidato deja esa acción sin asignar. El ZIP ahora incluye `hideWarning=true` para nuevos perfiles; falta probar el primer inicio de una importación limpia. Informe: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/EMOTECRAFT-VOICECHAT-KEYMAP-RECONCILIATION-20261205.md`.
- No Chat Reports modifica el manejo de firmas/reportabilidad del chat; se preparó solo para cliente y la prueba runtime queda pendiente. La copia de configuración en ZIP solo beneficia instalaciones nuevas; no se cambió el updater, Packwiz publicado ni la configuración de perfiles existentes. No se firmó ni publicó.
- Informes: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/EMOTECRAFT-VOICECHAT-KEYMAP-RECONCILIATION-20261205.md` y `SPARK-SERVER-NCR-CLIENT-CANDIDATE-20261205.md`.

## Candidato privado — Slate, Emotecraft, JEI y traducciones — 2026-12-05

- El ZIP privado para perfiles nuevos incluye las traducciones Paxi y los cinco archivos Slate copiados del perfil Prism `Candidato`; `setupDone=true`, `layout=OVERHAUL`, `skin=DARK`. No se modificó Prism. Se omitieron historiales y cachés.
- El orden JEI empaquetado tiene 129 nombres únicos y preserva el orden relativo de los 123 elementos compartidos con el perfil `KxCraft`; se integraron los nombres adicionales del perfil candidato. Sin prueba visual/runtime.
- Se agregó `config/slate/layouts/minecraft.title.json` desde el perfil candidato: JSON válido, 2.679 bytes, SHA `BEF118173323C78BA05580FB0411722FF9FC603EDC8A2290DA7DFDFE91CBA585`; no requiere assets locales.
- Se retiró del ZIP solo `config/create_submarine-client.toml`; Slate quedó con `devMode=false` y `devGrid=false`. Emotecraft ahora abre la rueda con `P` y Social Interactions conserva acceso en `N`. ZIP de esa etapa: 270.593.098 bytes, SHA-256 `18FC0A5CD965CD8413304BD9E19C892C7911CF5A824F7395A11E9C879239E8CD`; el estado nuevo de ZIP está arriba. La traducción Paxi conserva SHA `5E21C3B4E077F068F5D71223937702BB8589E1217C538D34D35C5C59B3AF8857`.
- Se archivaron 14 configuraciones huérfanas del servidor y de árboles antiguos a `server/_desechos/orphan-config-cleanup-20261205-220040/`; hashes y rutas de reversión en `SHA256-MANIFEST.txt`. Se preservó la configuración activa de Sable Ragdolls. El índice Packwiz público verificado y el candidato 1.0.23 excluyen Portable Hole; `packwiz-client/` local aún conserva una referencia histórica con URL placeholder, pendiente de reconciliación antes de reutilizar esa fuente.
- Los perfiles existentes siguen sin actualización de configuraciones; el updater permanece intacto por instrucción. Packwiz publicado, mundo y sitio oficial no se modificaron; el servidor recibió Spark en su carpeta local. No hubo publicación, firma, commit ni push.
- El aviso de chat se oculta en el candidato privado mediante No Chat Reports solo en el cliente; el informe correspondiente documenta también su efecto en firmas/reportabilidad.
- Informes vigentes: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/SPARK-SERVER-NCR-CLIENT-CANDIDATE-20261205.md`, `SLATE-JEI-PROFILE-ALIGNMENT-20261205.md`, `SLATE-HOME-SCREEN-DESIGN-20261205.md`, `ORPHAN-CONFIG-CLEANUP-20261205.md`, `SLATE-DEVELOPMENT-MODE-FIX-20261205.md` y `EMOTECRAFT-CHAT-WARNING-20261205.md`.

## Distribución vigente — KxCraft 1.0.23 publicado — 2026-12-05

- Release `kxc-1.0.23` quedó en `latest`; asset `KxCraft.zip`: 270.539.337 bytes, SHA-256 `ee37632c637f6313e13b9a9be8722cffea09063d33e3d83f2bf55d437042fad7`.
- Packwiz permanente: versión 1.0.23, 228 mods cliente, 233 entradas de índice; manifiesto RSA secuencia 18, SHA-256 `d42fbf29c51732321a137ce1ea54d18b1ada7b32814c46bde178e27d3e1396ef`. GitHub Pages workflow 47520762705 terminó `success`.
- Las pruebas funcionales se omitieron por autorización y siguen sin superarse. El delta se aplicó offline al servidor detenido; 216 JAR del objetivo más Lobby Void como extra manual preservado (217 físicos). Respaldo selectivo: `server/_desechos/KxCraft-1.0.23-server-delta-20261205-143207/`.
- Los dos datapacks están instalados y habilitados en `world-normal`; se conservaron 30 packs habilitados previos. `level.dat` quedó respaldado antes del cambio. Regiones, entidades, inventarios, datos de jugadores, Lobby Void y Prism permanecen intactos. El servidor no se inició después.
- Quedan pendientes el arranque/carga efectiva, las pruebas funcionales que realizará el propietario y el ajuste separado de dificultad Easy. Informes: `docs/distribution/KXCRAFT-1.0.23-PUBLICATION-20261205.md` y `docs/distribution/KXCRAFT-1.0.23-SERVER-DELTA-APPLIED-20261205.md`.
## Histórico prepublicación — candidato KxCraft 1.0.23 con validación runtime parcial — 2026-12-05

- El servidor aislado Java 25.0.5 / NeoForge 21.1.265 llegó a `Done` en dos arranques y tras `/reload`; el filtro retira exactamente las dos recetas primarias alternativas en startup, reload y reinicio. Se confirmó tras reload/reinicio que los tres lingotes están en las etiquetas comunes de acero.
- La validación de tags encontró y corrigió la omisión de `tfmg:steel_ingot` en `forge:ingots/steel`; la configuración corregida cliente/servidor ya está en el candidato. Packwiz real en clon local terminó sin faltantes, extras ni divergencias SHA.
- Tag runtime de Raw Uranium con ambos materiales pasó tras `/reload`; no hubo consulta directa tras reinicio. Las máquinas, crafting de conversiones, JEI/sync, shaders/cliente y persistencia de fábricas/inventarios en mundo existente permanecen sin probar. `wariumce:rusty_block` tiene auditoría estática, no prueba runtime.
- Dictamen actual **NO-GO** para publicar/aplicar. Candidato privado: 220 mods cliente, 224 entradas Packwiz, 211 JAR objetivo administrados. El extra manual `kxcraft-lobby-void-1.1.0.jar` (SHA `6AFBB09EE022A246386DC22AAD2D30A148B6C4CD93C9B5B866141E636B42F726`) queda fuera del inventario y se preserva; baseline local son 210 gestionados + ese extra, y el total físico futuro sería 212.
- Se usó una copia consistente del mundo con el servidor principal detenido; solo la copia se modificó. `server/world-normal/level.dat` permanece con SHA `768517D6D95CE44D825A7BC1A78119169748EC0AF417987D989D887423924E4E`. No se tocó Prism, servidor principal, publicación, firma, commit ni push. Informe consolidado: `distribution-v1/private-update-manager/preparations/1.0.23-steel-unification-20261203/candidate/reports/KXCRAFT-1.0.23-RUNTIME-VALIDATION-20261205.md`.

## Aviso de cambio de modo silenciado en hooks — 2026-12-05

- En los hooks de `lobby`, `creativo` y `default` se ejecuta primero `gamerule sendCommandFeedback false`; los comandos de aventura/creativo/supervivencia siguen intactos después. `perWorldGameRules=true` aísla el ajuste por grupo.
- Esto también silencia el feedback de éxito de otros comandos administrativos en esos mundos. No se tocó el anuncio separado `announceSwitches` ni la respuesta privada de `/ws`.
- JSON validado; falta confirmar al próximo arranque/cambio de mundo. El log confirmó guardado de todas las dimensiones; PID Java 7148 fue terminado y TCP 25565 está cerrado. Respaldo e informe: `docs/distribution/GAMEMODE-FEEDBACK-SILENCED-20261205.md`.

## Lobby/creativo restaurados en el servidor — 2026-12-04

- `lobby` y `creativo` están creados y cargados con el generador vacío de `kxcraft-lobby-void` 1.1.0; cada uno tiene spawn `(0,65,0)` y base de bedrock. El servidor permanece activo en PID 7148, puerto TCP 25565.
- WorldSwitcher mantiene inventarios separados por grupo: vanilla `default`, `lobby` y `creativo`; los vanilla dimensions siguen compartiendo `default`. Hooks: lobby aventura, creativo creativo y default supervivencia.
- El addon envía las sesiones nuevas a lobby; si no puede completar el traslado, desconecta. Falta validación con un login real. No hay portales: el propietario los pondrá con command blocks.
- Sin cambios a Prism, distribución o publicación. Detalle y respaldo: `docs/distribution/LOBBY-CREATIVO-RESTORE-20261204.md`.

## Candidato privado KxCraft 1.0.23 — rectificación siderúrgica — 2026-12-04

- El helper final elimina de RecipeManager solo `createbigcannons:mixing/alloy_steel` y `wariumce:machine/blast_furnace_052_steel_ingot`. Los volcados de startup, `/reload` y reinicio aislado muestran 14.943 recetas y cero IDs prohibidos. El JAR captura y restaura `RecipeManager.hasErrors` al reconstruir sus índices.
- Los tres lingotes comunes siguen registrados; los consumidores Warium expanden a los tres. Conversiones antiguas 1:1 están presentes. 15 recetas de Black Steel son idénticas baseline/postreinicio; Carbon Steel permanece registrado y fuera del tag común.
- TFMG conserva sus recursos primarios. Queda sin determinar la fuente/renovabilidad de `wariumce:rusty_block`; máquinas físicas, sincronización con cliente y prueba en copia actual del mundo siguen pendientes. Dictamen NO-GO.
- Candidato: 220 mods Packwiz/224 entradas; 211 JAR objetivo servidor. Delta privado sin aplicar. La auditoría previa observó el servidor principal activo; en la comprobación local más reciente no se encontró proceso Java de Minecraft ni listener en 25565. El runtime desechable está detenido. No se tocó Prism, sitio, firma, publicación, commit ni push. Evidencia: `KXCRAFT-1.0.23-STEEL-RECTIFICATION-20261204.md`.
## Catálogo privado conciliado — KxCraft 1.0.22 Hotfix 3 — 2026-12-03

- `data/catalog.json` se regeneró desde el mapa Packwiz publicado (220 archivos cliente) y el inventario aplicado del servidor (210 JAR; hashes/nombres coinciden con `server/mods`). El catálogo contiene 246 modIds y 430 observaciones por lado; 4 observaciones corresponden a dos JARs sin descriptor reconocido.
- La página canónica es solo `index.html` en la raíz; se retiró `dist/modpack-visual-catalog/index.html` y el generador ya no lo vuelve a crear. `dist/` conserva assets, JSON y manifiesto auxiliares. No se modificó `web/public/`.
- 184 editorialId únicos están enlazados; 62 modIds conservan fallback técnico por falta de enlace editorial. No se inventaron descripciones ni IDs. Hashes e informe: `docs/distribution/PRIVATE-CATALOG-RECONCILIATION-20261203.md`.

## Catálogo público local — selección actual y fotos completas — 2026-12-03

- `data/public-gameplay-mods.json` y `web/public/mods.html` se regeneraron desde la selección pública y evidencia de JAR idénticos en el perfil Prism local y servidor local: 100 fichas, siete categorías. Create, TFMG, MineColonies y Flight Control aparecen primero; 100/100 tarjetas tienen icono. El sitio se preparó localmente, sin despliegue.
- Camera Mod y Create cobblestone se excluyeron de la presentación por solicitud del propietario; Camerapture permanece. El `latest.log` local del 03-12 y Packwiz/server aún registran los JAR de Camera Mod y Create cobblestone. No se tocaron esos inventarios. Informe: `docs/distribution/KXCRAFT-PUBLIC-CATALOG-RECONCILIATION-20261203.md`.

## Arranque tras retirar Discovery — referencia del datapack corregida — 2026-12-02

- El log de arranque fallido señaló el registro sin enlazar aeronauticsdiscovery:balloon_loot. La causa exacta era un override residual en server/world-normal/datapacks/KxCraft-Structure-Frequency-20261118.zip.
- Se retiró solo ese override y su registro del manifiesto del datapack. El ZIP actualizado mide 276.002 bytes, SHA-256 04bc37aded27fa213920cf7dc202af0893e1f30ce2c9cb703aaf15ddb006b7b3; el original está respaldado en server/rollback/KxCraft-Structure-Frequency-before-discovery-cleanup-20261202.zip.
- No se borraron subniveles Sable, regiones ni datos de jugadores. La validación fue estática; no iniciar el servidor como parte de esta corrección. Falta confirmar el próximo arranque. Informe: docs/distribution/KXCRAFT-DISCOVERY-STRUCTURESET-CLEANUP-20261202.md.
## Distribución vigente — KxCraft 1.0.22 Hotfix 3 — 2026-12-02

- Release [`kxc-1.0.22`](https://github.com/Francho2002/kxcraft/releases/tag/kxc-1.0.22) está en `latest` con título Hotfix 3. Packwiz permanente: 1.0.22/220 y manifiesto RSA secuencia 17.
- Commit del pack/manifiesto `cf4036ecf9fa153870c3c7ea21f8bcccffa8fffb`; metadatos finales `92611c17b2af1f50e95e57855a2ed28c0e596bf6`; Pages workflow `47015603423` SUCCESS.
- Se retiraron AMBUSH 1.1.9 y Create Aeronautics: Discovery 2.3.0 del índice cliente; Manned Cannons ya estaba retirado. `pack.toml` SHA `839526e61308774c606f315dc92f57eec2c77f66a7a1e4b5c8703df8edf36a30`; `index.toml` SHA `1ec95ade4e2e464263a8102c2be84660a3af35c372dd8908908ed69b89bc0150`.
- Discovery también se retiró del servidor detenido y quedó respaldado en `server/_desechos/KxCraft-1.0.22-hotfix3-discovery-20261202/` (SHA `f84c16b01da7de19062a75e31898816a436352138a467e8a2f099aac166b00c3`). Inventario final: 210 JAR (205 oficiales + 5 extras); todos los hashes restantes coinciden. El servidor no se inició; no se tocaron Prism ni el mundo.
- ZIP shell intacto: 270.539.337 bytes, SHA `ee37632c637f6313e13b9a9be8722cffea09063d33e3d83f2bf55d437042fad7`. Se verificaron firma RSA, gate Pages e igualdad de hashes por HTTPS. No se ejecutaron pruebas de Minecraft/servidor; el arranque no se declara validado. Informe: `docs/distribution/KXCRAFT-1.0.22-HOTFIX3-PUBLICATION-20261202.md`.

## Estado operativo vigente — ragdolls de mobs Sable bloqueados — 2026-12-01

- Se creó la blacklist SavedData de Sable Ragdolls 0.8.1 en Overworld, Nether, End y Astral Realms para `minecraft` y los 318 namespaces de recursos/mods detectados en los 213 JAR instalados. La consulta de blacklist precede a la whitelist `allow_all=true`; los nuevos ragdolls de mobs actuales quedan bloqueados.
- Se conserva `enabled=true` del sistema general de Sable, por lo que los ragdolls de jugadores siguen activos. La opción `[mobs] enabled=false` de Ragdoll Reactions no controla este generador.
- NBT/compresión validada. Cada archivo: 2.438 bytes, SHA-256 `BFFBC0B0D5C6EDBF2AEBE7E36CEBE24FD28B3B74C36DB4868FBE5DA55DDE05A4`. No se limpiaron entidades existentes. Servidor no iniciado; falta confirmar carga en runtime. Ver `docs/distribution/SABLE-MOB-RAGDOLLS-DISABLED-20261201.md`.

## Estado operativo vigente — worldborder 6.600 — 2026-11-30

- `server/world-normal/level.dat`: diámetro `6600.0`, centro `(0.0, 0.0)`; radio 3.300 bloques. Antes, el archivo persistía el valor predeterminado `59.999.968`, no 80.000.
- Respaldo: `server/rollback/worldborder-before-6600-20261130-210429/level.dat`. No se eliminaron chunks; el servidor sigue detenido. Informe y hashes: `docs/distribution/WORLDBORDER-6600-20261130.md`.

## Estado operativo vigente — perfil aéreo pasivo y distancias 18/12 — 2026-11-30

- `server/server.properties`: `view-distance=18`, `simulation-distance=12`. La distancia local del cliente no se modificó.
- AMBUSH: topes naturales 2 por jugador/1 global. Hostile Skies: intentos cada 45 min, base 1%, máximo 6%, una incursión activa, cooldown de 90 min y patrulla de 10 min. Sable tracking: 384 bloques.
- El datapack activo limita adquisición de AMBUSH a 128 bloques, persecución a 192 y aplica visibilidad Sable a 384/448 desde 20 ticks operativos. No se tocaron chunks ni estructuras existentes.
- Respaldo del perfil: `server/rollback/aerial-passivity-before-20261130-191905/`; respaldo inmediato previo al valor final: `server/rollback/server-view-distance-before-18-20261130-195908/`. El servidor sigue detenido; no hubo prueba runtime. Informe y hashes: `docs/distribution/KXCRAFT-AERIAL-PASSIVITY-20261130.md`.

## Histórico operativo — distancias del servidor 18/18 — 2026-11-30 (supersedido)
- `server/server.properties`: `view-distance=18` y `simulation-distance=18` (antes 12/12). El servidor estaba detenido al editar y no se inició; queda listo para el próximo arranque.
- El aumento amplía los chunks enviados y simulados, y puede elevar CPU, memoria y tráfico. Informe histórico: `docs/distribution/SERVER-DISTANCES-20261130.md`.

## Estado operativo — addon de dispersión CIWS retirado — 2026-11-30

- El propietario reportó que las máquinas dejaron de funcionar tras incorporar el addon Warium CIWS Tuning y pidió descartarlo. Se retiró de `server/mods` con el servidor detenido; quedan 213 JAR activos. No se inició ni reinició el servidor.
- La causa no se reprodujo ni se aisló. El JAR se preservó en `server/_desechos/warium-ciws-tuning-rejected-20261130/` (SHA-256 `2FA720F2DF3498715B589D602C7123EACE5C1C1629F7A4D1D3A25522EC84EC6D`). No reinstalar sin nueva autorización.
- Warium CE original sigue intacto (SHA-256 `AA0DD2FA8B5C8C2B4FFF40B4FE2189D94BC9D07240F43A5E6AF95D109B39E27E`). No se modificaron Packwiz, Prism ni el mundo. Informe: `docs/distribution/WARIUM-CIWS-SPREAD-TUNING-20261130.md`.

## Histórico — KxCraft 1.0.22-hotfix publicado — 2026-11-30 (superado por Hotfix 2)

- Release `kxc-1.0.22-hotfix` está en `latest`; commit `26d870d6b6b7ab0fc37bbe7a775dac793cc2d927`; GitHub Pages workflow `46547347081` terminó SUCCESS.
- Packwiz permanente `/pack/KxCraft/`: versión 1.0.22, 223 mods cliente, manifiesto RSA secuencia 15. `pack.toml` SHA `b580cccc8aae998b192cb7a90294488f5c3f8b71cf97b096d7b31c0fa69b2c70`; `index.toml` SHA `698f9db660a2fc5ccfb60fed6562be52440c8bd6c6fef8d8f0bf8d22749682f1`.
- ZIP de importación reutilizado sin cambios: 270.539.337 bytes, SHA `ee37632c637f6313e13b9a9be8722cffea09063d33e3d83f2bf55d437042fad7`.
- Delta del servidor aplicado apagado: 213 JAR (208 oficiales + 5 extras). Packet Fixer retirado y respaldado; NoTimeOut 1.0.1 restaurado. SNF conservó su JAR y referencia Packwiz. Respaldo: `server/_desechos/KxCraft-1.0.22-hotfix-before-delta-20261130-214519/`.
- No se modificaron Prism, mundo, datos de jugadores ni configuraciones ajenas. El servidor sigue detenido. Pruebas funcionales omitidas por autorización expresa; no se declaran superadas. Causa de los timeouts no investigada aún. Informe: `docs/distribution/KXCRAFT-1.0.22-HOTFIX-PUBLICATION-20261130.md`.

## Histórico — KxCraft 1.0.22 original publicado — 2026-11-30

- Release `kxc-1.0.22-final` publicada y `latest`; commit `a8edeb978ab7009f59e52fced3c5bbec9077a577`; GitHub Pages workflow `46377220331` terminó SUCCESS.
- Packwiz permanente `/pack/KxCraft/`: 1.0.22/224; manifiesto RSA secuencia 14 verificado. `pack.toml` SHA `e6da9401239222505d3a8b70fc7731197ea0ac0c2e9eb02d6903b241b3641057`; `index.toml` SHA `c6ceff4f424c62f68685033cd312c535ccb21397b150d0fbd9be462ac38a346e`.
- ZIP `KxCraft.zip`: 270.539.337 bytes, SHA-256 `ee37632c637f6313e13b9a9be8722cffea09063d33e3d83f2bf55d437042fad7`; `latest/download/KxCraft.zip` se descargó por HTTPS y coincidió byte por byte.
- El delta se aplicó con el servidor detenido: 213 JAR finales (209 oficiales + 4 extras preservados), con hashes coincidentes. Se retiró Backpack Side GUI y se añadieron Astral Realms e Ill-Tempered. Respaldo íntegro `server/_desechos/KxCraft-1.0.22-before-delta-20261130-044641/`; manifiesto SHA `eec47272efc428b2d88b8e2b8540bd850b6612f97ddfda75d10d6f16633a22ce`.
- No se inició el servidor principal ni se tocaron mundo/jugadores, configuración persistente ni Prism. Al cierre: cero procesos Java y cero listener TCP/25565.
- El arranque técnico aislado alcanzó `Done`. Por autorización expresa del propietario, se omitieron las pruebas funcionales adicionales de cliente, shaders, multijugador y mecánicas nuevas; no están verificadas ni se declaran superadas. Ver `docs/distribution/KXCRAFT-1.0.22-PUBLICATION-20261130.md`.

---## Estado operativo vigente — Brutal Bosses muy escaso — 2026-11-30

- `server/config/brutalbosses.json`: `globalBossSpawnChance=5` (antes 30; porcentaje por cofre de tesoro elegible). `minDistance=100`, `damageMultiplier=1.0` y `healthMultiplier=1.0` no cambiaron.
- Respaldo: `server/rollback/brutalbosses-spawn-chance-before-20261130-033334/`; SHA antes `6cbc695c02d16f9c61f0b4c8352657ce9a32fc39558087137913a010f8683be8`; SHA nuevo `d7543f20b98b95342e0b59abfa9293f4150ae7e507295bd1b1071ada30e5c1bd`.
- El proceso de servidor PID 6916 aún existe, sin listener TCP 25565; no se detuvo ni reinició. El 5% queda pendiente del próximo arranque completo.
- Informe: `docs/distribution/BRUTAL-BOSSES-SPAWN-SCARCITY-20261130.md`.
## Estado operativo vigente — diagnósticos SNF silenciados en el próximo arranque — 2026-11-30

- `server/run.bat` consume `server/user_jvm_args.txt`; se añadió únicamente `-Dsable_network_fix.diagnostics.enabled=false`. SHA del archivo: `ef4516bd22678a500ea3b7d6c834175984626036100c28a966843ba5f3fac808` (anterior `56b97297764c39b1feb4e09e144583fc236fb53bb3392962e5ae81894f9a2960`).
- Los cuatro argumentos previos de memoria/GC quedaron intactos. `independentUdpKeepAlive=true` continúa en `server/config/sable_network_fix-common.toml`.
- Se contaron 48 líneas `SNF UDP diagnostics` en `latest.log`. El cambio todavía no se validó en runtime: el servidor principal permanece detenido y no se inició.
- Informe: `docs/distribution/SNF-DIAGNOSTICS-QUIET-START-20261130.md`.
## Estado operativo vigente — KxCraft 1.0.21 publicado — 2026-11-30

- Release `kxc-1.0.21-final` publicada y marcada como `latest`; ZIP 270.539.337 bytes, SHA-256 `ee37632c637f6313e13b9a9be8722cffea09063d33e3d83f2bf55d437042fad7`.
- Packwiz `/pack/KxCraft/`: 1.0.21/223, Updater 1.0.4, secuencia firmada 13. `pack.toml` SHA `037ce763d28bf5b795789cac9475a1d529c68042b5f3005bc5308a93d18f35eb`; `index.toml` SHA `f79f054b53d9cf5f6036aef52a7cb9a4a3b1ba03accc49651427e30a371223c3`; Pages PASS.
- Con el servidor detenido se aplicó el delta: cuatro JAR archivados y 14 añadidos; 212 JAR finales (208 oficiales + cuatro extras), inventario y hashes exactos. No se inició el servidor ni se modificaron mundos o configuraciones del juego durante el delta. Después se añadió solo `-Dsable_network_fix.diagnostics.enabled=false` a los argumentos JVM para el próximo arranque; ver `docs/distribution/SNF-DIAGNOSTICS-QUIET-START-20261130.md`. Archivo: `server/_desechos/kxcraft-1.0.21-server-delta-20261130-022501/`.
- El servidor experimental llegó a `Done` con SNF. No se validaron sesiones de cliente, autenticación UDP, snapshots ni fallback TCP; el servidor principal permanece detenido.
- Informe: `docs/distribution/KXCRAFT-1.0.21-PUBLICATION-20261130.md`.
## Estado operativo vigente — límite de naves naturales de AMBUSH — 2026-11-29
- `server/config/ambush-common.toml`: `maxNaturalActiveShipsGlobal=2`; `maxNaturalActiveShipsPerPlayer=8`. El tope global es blando y solo pausa nuevas oportunidades naturales; no elimina naves existentes ni reduce el tamaño de las formaciones.
- Configuración escrita mientras el servidor seguía activo (PID 32284); no se reinició ni se comprobó recarga en caliente. El valor persistido es 2, pero no se afirma que ya se aplique en la sesión actual.
- SHA-256 final: `A12459429052355E3D460A58C7200471E5173C2D18E09BE84B4D08991BB02776`. Detalle: `docs/distribution/KXCRAFT-AMBUSH-SPAWN-SCARCITY-20261129.md`.

## Estado operativo vigente — FarmCollisionless y Mutant Monsters — 2026-11-29

- Servidor detenido. Se añadieron FarmCollisionless 1.21.1-1.1.2 y Jsonate 1.0.1 a `server/mods`; inventario local: 202 JAR. Se verificaron SHA-256 y que ambos JAR instalados coinciden con los preparados en staging.
- En `server/config/mutantmonsters-common.toml`, los pesos de mutant Enderman, Zombie, Skeleton y Creeper quedaron en 0.06 (antes 0.05). El respaldo está en `server/rollback/farmcollisionless-mutant-spawns-before-20261129/`.
- No se hizo arranque de prueba; la carga del mod y los valores quedan pendientes hasta el próximo inicio. Prism, Packwiz, el mundo y publicación no se modificaron.
- Informe: `docs/distribution/FARMCOLLISIONLESS-MUTANT-SPAWN-ADJUSTMENT-20261129.md`.

## Estado operativo vigente — Encuentros aéreos — 2026-11-29

- Configuraciones aprobadas de AMBUSH, Hostile Skies y Aeronautics Discovery aplicadas al árbol del servidor para el próximo arranque. Los overrides del datapack activo de `world-normal` están validados y su manifiesto documenta los valores.
- Respaldo previo de configuraciones y datapack: `server/rollback/aerial-encounters-before-20261128/`.
- AMBUSH: único ajuste local, `maxNaturalActiveShipsGlobal=4` (antes 12); el tope por jugador sigue en 8. Es un límite blando para pausar nuevas oportunidades con cuatro registros naturales activos. Probabilidades, datapack, flotas, atributos e invasiones manuales siguen intactos. Respaldo: `server/rollback/ambush-natural-spawn-caps-before-20261129/`; informe: `docs/distribution/KXCRAFT-AMBUSH-SPAWN-SCARCITY-20261129.md`.
- El servidor sigue detenido; los valores nuevos no han sido cargados en runtime. No se alteraron vidas útiles de naves ni datos guardados del mundo; sí se ajustó el datapack activo indicado.
- Diagnóstico del barco y SHA-256: `docs/distribution/KXCRAFT-AERIAL-ENCOUNTER-TUNING-20261128.md`.
- Sable 2.0.6 quedó en `sub_level_substeps_per_tick=2` en `server/config/sable-server.toml`, restaurado desde el ensayo temporal a 1. El servidor estaba detenido al cambiarlo; se cargará en el próximo inicio. No se midió el valor 1 en runtime. El respaldo del estado previo permanece en `server/rollback/sable-substeps-before-20261128-125512/`; informe histórico: `docs/distribution/SABLE-SUBSTEPS-TEST-20261128.md`.

## Histórico — KxCraft 1.0.20 publicado — 2026-11-27

- `main` contiene el commit de publicación `a6be472a469923cb1ed93469e8e97d6c7c21daa8`; Pages workflow `45967536953` terminó SUCCESS. Release `kxc-1.0.20-final` está publicada y marcada como `latest`.
- Packwiz `/pack/KxCraft/`: 1.0.20/210; Updater 1.0.4, secuencia firmada 12. `pack.toml` SHA `c8c64f375a31f4125a109ecaba6035f931b3fa923f815b40ceec3dd1821b19f7`; `index.toml` SHA `a14737f30922306ef8167ae913126117e6f9875a37f6a415c4ff03a3a39b3a1c`; manifiesto `78facfb77a76c1cbd9a245f06968c2150a685d95026f75bc9f366959d899eca5`, firma `c4454165baadfee44c84fd5cf8742071d29d74a6d9ec7d120e6f7b37e22936ad`.
- ZIP liviano idéntico byte por byte a 1.0.19: 270.520.607 bytes, SHA-256 `3482297e0af08cab700abfa0ff9374f7712eb5e804e5de88f715675cc95392a0`. GitHub Release API informa ese digest y tamaño; `latest/download` redirige al asset versionado 1.0.20.
- Catálogo público: 111 fichas; Pages responde 200. La portada, pack.toml, index.toml, release.json, manifiesto y firma se cotejaron por HTTPS con el staging. El catálogo incluye Fieldframe y Create: Clothes; excluye RadioFM y Style & Threads.
- Con el servidor detenido, se añadieron y verificaron por SHA-256 EnhancedVisuals, Fieldframe y Create: Clothes. RadioFM ya estaba ausente. No se creó respaldo por indicación del propietario. La carpeta del servidor tiene 200 JAR activos: 198 del inventario candidato (197 oficiales + Chunky) y extras locales NoTimeOut y Sable Cleanup. Servidor aún detenido; no se inició Minecraft.
- Prism y el mundo permanecen intactos. Validación estática del candidato 32/32 y `node --check` PASS; no se ejecutó instalación Packwiz ni pruebas jugables. Las integraciones Fieldframe/CBC/Warium, los overlays y el audio requieren validación en juego.
- Informe: `docs/distribution/KXCRAFT-1.0.20-PUBLICATION-20261127.md`.

## Histórico — Candidato privado KxCraft 1.0.20 previo a publicación — 2026-11-27

- El snapshot y sus 32 aserciones estáticas están en `distribution-v1/private-update-manager/preparations/1.0.20-expanded-content-20261127/candidate/`; el informe previo queda enlazado en `docs/INDEX.md`. El candidato se publicó y su delta de servidor se aplicó después, según el informe anterior.

## Histórico — KxCraft 1.0.19 publicado — 2026-11-27

- `main`: commit final `019d2ce181aea17fc4fc70ee51cfbeaff32919e5`; Pages workflow 45949818155 terminó SUCCESS. Release `kxc-1.0.19-final` está publicada y marcada como `latest`.
- ZIP oficial: 270.520.607 bytes, SHA-256 `3482297e0af08cab700abfa0ff9374f7712eb5e804e5de88f715675cc95392a0`. Descarga HTTPS versionada y `latest/download` cotejadas byte por byte.
- Portada pública muestra Versión 1.0.19 y el SHA correcto. Release gate 1.0.19/204 por HTTPS, SHA-256 `a36ed5651fc00a7780abb723a9eea5624eca1aa1822b320c08d934359bf65a74`.
- Packwiz 1.0.19/204 y Updater 1.0.4 con manifiesto firmado secuencia 11 están publicados en el canal permanente. `pack.toml` SHA `7439d997eacf722617a1ba450b42795e1070b55f29fa47000538b2bc02014491`; manifiesto `f082c5c36114e7977b6b43f48fa582f1650f8527234525a9b631a21998f2792a`.
- Delta aplicado con el servidor apagado: cuatro altas, cero bajas; 198 JAR activos contando los extras locales. Backup íntegro en `server/_desechos/kxcraft-1.0.19-server-delta-20261127-024439/`. Prism y el mundo siguen intactos; servidor detenido, no se inició Minecraft.
- Informe: `docs/distribution/KXCRAFT-1.0.19-PUBLICATION-20261127.md`.

## Registro anterior — fixes de CBC y Warium — 2026-11-27 (reconciliado al cierre 1.0.19)

- Instalado en el mundo activo el datapack server/world-normal/datapacks/KxCraft-CBC-GB-Warium-Fixes-20261127.zip (4.504 bytes; SHA-256 89E2337F67273EC9C9B4428C39FF976AF4267769706AE8D4821819E5417218ED). Contiene pack.mcmeta y 11 overrides.
- Corrige 22 entradas de Going Ballistic: 18 mapeos de CBC-AT, 2 mapeos de CBC y 2 entradas de propelente de CBC. Corrige 8 recetas: cuatro de Warium y cuatro de CBC-AT.
- El serializer de la receta rocket_fuzing se cambió a cbc_at:rocket_fuzing, que es el ID derivado y registrado por RecipeRegister.ROCKET_FUZING en el JAR instalado.
- Hashes de los JAR fuente, sin cambios: Going Ballistic 0C06454DF5B7A2E6D1B82E001E761FC997E4EFC7C1028F2401B608149132DF25; CBC-AT 88FB40B3353308C90D68F4512B78B63FD7278D05915D9D8628CECAB9508EE58F; Warium AA0DD2FA8B5C8C2B4FFF40B4FE2189D94BC9D07240F43A5E6AF95D109B39E27E.
- Validación estática: ZIP íntegro, 12 rutas y los 11 JSON parsean correctamente. En el corte anterior, el proceso Java 28064 seguía activo y el listado de latest.log tenía 28 packs habilitados sin este datapack. En la verificación más reciente del 27-11 no había proceso Java ni listener TCP 25565; el datapack todavía no está aplicado.
- Tras el próximo arranque, habilitarlo una vez desde consola con /datapack enable "file/KxCraft-CBC-GB-Warium-Fixes-20261127.zip" last. En Minecraft 1.21.1 ese comando dispara una recarga de recursos; no se ejecutó. Confirmar el resultado en el log después de habilitarlo.

## Registro operativo — DirectAuth — 2026-11-26 (estado al cierre actualizado el 27-11)

- El servidor se observó activo desde `server/run.bat` (Java 25.0.5, PID 15616) en ese corte. La verificación posterior del 27-11 lo encontró detenido; no se envió comando ni se cambió su configuración durante la publicación 1.0.19.
- `server/defaultconfigs/DirectAuth-config.json` y `server/world-normal/serverconfig/DirectAuth-config.json` ahora tienen `sessionGracePeriod=0` y `loginTimeout=120`. Respaldos byte por byte y manifiesto: `server/rollback/directauth-autologin-off-timeout-120-20261126-170740/`.
- Lectura de solo lectura de `directauth.db`: 3 cuentas registradas, 0 con `isPremium=true`; el auto-login de Modo Online no estaba habilitado en ninguna cuenta. El autoingreso aplicable era la restauración temporal de sesión de 600 segundos.
- La configuración anterior entró en vigor solo al próximo arranque o mediante `/directauth reload`; el proceso del corte anterior ya no está activo. RCON sigue deshabilitado y la base de cuentas permanece intacta.

## Histórico — KxCraft 1.0.18 publicado — 2026-11-26

> Baseline sustituido por Packwiz 1.0.19 el 2026-11-27. El ZIP de importación 1.0.18 se conserva sin cambios.

- Release `kxc-1.0.18-final`; `main` en `f92c87048116cc01b89ca0df4a4d9bdcc4d62de3`; `latest` apunta a 1.0.18. ZIP: 270.521.009 bytes, SHA-256 `63aefb9745a1508e52853d4ef62d8a791dd55bf607aef3fe820c7139b16b080d`.
- Pages y Packwiz publicados: canal permanente `/pack/KxCraft/`, versión 1.0.18/198, `pack.toml` SHA-256 `478098a41d8c818fd635462419181983d31abe6bfdfc3f50b6b1edb8546328f7`; manifiesto Updater 1.0.4, secuencia 10, firma RSA válida. Schematics conserva 329/329 fichas. NoTimeOut está excluido del paquete público.
- Delta de servidor aplicado con el proceso detenido: 193 JAR reales (191 oficiales, Chunky y NoTimeOut local preservado). Corpse convencional fue archivado; siete JAR aprobados añadidos y verificados por SHA-256. Backup y registro en `server/_desechos/kxcraft-1.0.18-server-delta-20261126-014802/`.
- Configuración activa: Loconautics `enableCreateTrains=false`, `enableSableTrains=true`; Sable `sub_level_substeps_per_tick=2`; Ragdoll Corpse 60.0 minutos, despawn vacío 0.0 y cadáveres de inventario vacío habilitados. Voice Chat ya tenía UDP 24454; el archivo existente se preservó.
- Prism y el mundo no se tocaron. Durante las verificaciones de publicación no se inició Minecraft ni el servidor; el estado operativo posterior está documentado al inicio de este archivo.
- Informe: `docs/distribution/KXCRAFT-1.0.18-PUBLICATION-20261126.md`.
## Histórico — KxCraft 1.0.17 candidato privado (supersedido por 1.0.18) — 2026-11-25 (actualización final)

- La versión pública sigue en 1.0.16/200 mods y secuencia firmada 8. El candidato privado 1.0.17 conserva Updater 1.0.4, canal único y ZIP liviano; manifiesto de secuencia 9 sin firma.
- Packwiz candidato actualizado: 192 mods cliente. Loconautics 0.1.3 BETA permanece; Magnum Torch sigue retirado y Simple Voice Chat excluido. Create Deep Seas (`create_submarine-3.3.0.jar`) se quitó del candidato; el JAR también registraba `create_abyss` y `create_high_seas`, así que esos IDs quedan fuera. Corpse 1.21.1-1.1.22 y Create Aeronautics: Compatibility 1.1.3 permanecen.
- Inventario previsto: 185 JAR oficiales + Chunky = 186 JAR. Servidor activo: 192 JAR; no se aplicó el delta de ocho retiros/dos altas ni la configuración candidata de Loconautics. La configuración activa conserva `enableCreateTrains = true` y `enableSableTrains = true`; el candidato deja solo trenes Sable habilitados. Sable conserva `sub_level_substeps_per_tick = 2`.
- No se tocó el perfil Prism. El ZIP aprobado se reutilizó sin cambios (270.520.231 bytes; SHA-256 `dd929f7a7cd7d47a2a989ecadee24a66dfee256fad3b19de1bdd2eb36f4cbd6b`).
- El catálogo técnico refleja el candidato: 210 registros, sin los tres IDs empaquetados de Deep Seas. El catálogo público tiene 101 fichas e incluye Loconautics. Schematics conserva 329 fichas y marca Deep Seas/High Seas como faltantes; 41 elementos únicos afectados según el resumen (39 fichas públicas y 34 registros fuente, incluidos 2 registros fuente no expuestos como tarjetas). Se actualizaron localmente `dist/modpack-visual-catalog/index.html`, `web/public/mods.html` y `web/public/schematics.html` y sus fuentes/generadores.
- Verificador estático final: 32/32 PASS. Los generadores PowerShell y scripts Node cambiados pasan análisis sintáctico; los builds locales internos/públicos PASS. Packwiz CLI no está instalado: no hubo instalación ni verificación hash-aware de actualización. No se inició Minecraft, Prism ni servidor; no hubo firma, commit, push, Release ni Pages deployment.
- Informe y hashes: `distribution-v1/private-update-manager/preparations/1.0.17-mod-removals-corpse-hold-20261125/candidate/reports/KXCRAFT-1.0.17-FINAL-UPDATE-20261125.md` y `reports/SHA256SUMS.csv`.

## Histórico — Inventario conciliado antes del retiro de Magnum Torch; SuperChunk descartado — 2026-11-25

- En el corte anterior al retiro de Magnum Torch, el servidor estaba apagado y tenía 193 JAR. El inventario registrado para KxCraft 1.0.16 es 197 JAR; el manifiesto reconstruido previo a DH/addon contiene 195. La cifra 193 es histórica; ahora hay 192 tras retirar Magnum Torch. La comparación exacta atribuye 197→195 a `superchunk-0.6.0.jar` y Simple Voice Chat 2.6.27; 195→193 a Distant Horizons 3.3.3 y `kxcraft-cbc-camera-null-fix` 0.1.1-dev. Cero altas y cero sustituciones. No se restauró ni instaló nada.
- Los 193 JAR de ese corte coincidían exactamente con `server-mods-after.csv`; auditoría estática de 701 declaraciones de dependencias obligatorias del servidor: ninguna dependencia ausente por ID. Esto no prueba el próximo arranque. Chunky, Lithium, Railways, CBC y CMI original siguen presentes; SuperChunk está retirado y el proyecto fue descartado definitivamente.
- Diferencias, mod IDs, tamaños y hashes: `docs/distribution/KXCRAFT-INVENTORY-RECONCILIATION-20261125.md`.
- Se movieron solo Distant Horizons 3.3.3 y `kxcraft-cbc-camera-null-fix` 0.1.1-dev de `server/mods` a `server/rollback/dh-camera-addon-removal-20261125/`; hashes íntegros. El DH del cliente y su metafile Packwiz `side=client` permanecen. No se cambiaron Packwiz, Prism, ZIP público, sitio ni GitHub.
- Vista declara DH como opcional, `side=CLIENT`; ningún mod del servidor lo requiere. Los datos y configuraciones de DH están preservados según el informe enlazado abajo.
- `server/config/DistantHorizons.toml` y las 18 bases/archivos SQLite de DH del mundo se conservaron byte por byte; informe y hashes: `docs/distribution/KXCRAFT-DH-SERVER-REMOVAL-CAMERA02C-CLOSE-20261125.md`.
- CAMERA-02C queda archivado como candidato privado no instalado; CMI original sigue en producción. Su handler CBC transformado era `PATCHED_UNREFERENCED`, así que no se declara corregido el crash ni funcional la integración.
- Todos los “pendientes” y “próximos pasos” de desarrollo SuperChunk AC-03 que aparecen en los registros inferiores son históricos al corte del 24-11-2026; quedan cerrados sin implementar. No existe trabajo de desarrollo SuperChunk vigente.

## Historial — Crash CBC Camera Null y retiro de SuperChunk — 2026-11-25

- El servidor está detenido. Se quitó solo `server/mods/superchunk-0.6.0.jar`; backup íntegro verificado en `server/rollback/superchunk-retirement-20261125-015115/` (7.186.302 bytes; SHA-256 `78BDC8D6087BA64FEB4D55560BBD98F2EE4893B352E9DB80C37CABC0FF9BAAE8`). Chunky 1.4.23 y Lithium 0.15.4 permanecen. No se editó el mundo ni se modificaron cliente, Packwiz, GitHub, CMI o JAR originales de terceros.
- El crash `server/crash-reports/crash-2026-11-25_01.21.39-server.txt` prueba que la llamada de CBC recibió null de `ServerPlayer.getCamera()` en el callback `modifyExpressionValue$coj000$cbcmodernwarfare$getCameraSectionPos`. El addon 0.1.1-dev estaba instalado (3.766 bytes, SHA-256 `586DEE4E8D26D8C91BFCDC9BBAF9FEA8C0A3D2A0E0831538A99F7F34258A2D40`) y su mixin aparece mezclado en el log; no se conoce aún por qué su fallback no se ejecutó en la ruta efectiva.
- La inspección vanilla de `getCamera()` devuelve `this` cuando el campo `camera` es null. La posible colisión del accessor raw de Railways es una hipótesis, no causa confirmada. `server/.mixin.out` no contiene los targets finales; no se inició otro servidor para exportarlos. No se implementó 0.1.2.

## Histórico — SuperChunk AC-03G — splines fusionadas y referencias CPU/cache — 2026-11-24 (proyecto descartado 2026-11-25)

- En `_custom_mods/SuperChunk-CBC`, rama `feature/kxcraft-adaptive-compute`, se conserva HEAD base `02519acfb37c1d57135a1cdd81be8510c5c578ba` y el trabajo AC-03 anterior sin commit. La cadena de la captura pasa de 51 a 19 dispatches: tres grupos aritméticos y dieciséis splines con lectura/escritura directa de la tabla `double` compartida.
- El probe FP64 en AMD APP 3679.0 / `gfx1201` comparó los 3.144 nodos/60 expresiones con replay CPU uncached y baseline/fused, antes y después de mutar entradas; paridad no-NaN bit-exacta y clasificación equivalente de NaN en lotes 256/1.024/4.096/16.384.
- A capacidad 16.384: scratch 14.532.608 B, total de buffers 24.589.633 B y buffer máximo 7.864.320 B. El end-to-end fused pierde a 256 muestras y mejora en los lotes mayores; no representa chunks/s.
- Captura opt-in de los dos fallbacks `evalMulti` y eventos reales FlatCache/Cache2D, con SHA de artefacto y límites de batches, muestras y bytes; OFF por defecto. El SHA provisto por propiedad launch debe cotejarse externamente. No se capturaron datos runtime.
- Java 21, NeoForge 21.1.265, MC 1.21.1: `gradlew check --offline` PASS (41 tareas), regresiones focales PASS, probe OpenCL PASS, `git diff --check` PASS. No Minecraft, servidor, cliente, GameTest ni worldgen; sin JAR, commit, push o instalación.
- Sigue pendiente aplicación runtime de Mixins, captura CPU/cache real, paridad productiva de terreno y rendimiento Terralith. Informe y transcript: `_custom_mods/SuperChunk-CBC/analysis/AC-03G-TERRALITH-FUSED-SPLINES-CPU-REFERENCES-20261124.md` y `AC-03G-compact-full-ast-opencl-probe-20261124.txt`.

## FTB Chunks — protección territorial desactivada, forceloads preservados — 2026-11-24

- `disable_protection: true` en `server/config/ftbchunks-world.snbt` y el override del mundo `server/world-normal/serverconfig/ftbchunks-world.snbt`. El servidor estaba detenido; se aplicará en el próximo inicio.
- Las reclamaciones existentes no se borraron: quedan como marcadores de los chunks cargados. `force_load_mode: "default"` y `max_force_loaded_chunks: 25` no cambiaron; la carga offline sigue sujeta al permiso FTB correspondiente.
- El respaldo del archivo fuente y el manifiesto están en `server/rollback/ftb-chunk-protection-disabled-20261124-185743/`. Se verificó que los datos existentes de `server/world-normal/ftbchunks/` permanecen byte por byte intactos.## SuperChunk AC-03F — evaluación integral de AST Terralith offline — 2026-11-24

- En `_custom_mods/SuperChunk-CBC`, rama `feature/kxcraft-adaptive-compute`, se añadió un plan OpenCL uncached que evalúa las 60 expresiones estructurales de la captura completa en 51 despachos y mantiene resultados intermedios en VRAM. HEAD base `02519acfb37c1d57135a1cdd81be8510c5c578ba`; se preservaron cambios locales AC-03 anteriores. Sin commit, push ni instalación.
- La captura tiene 3.144 nodos AST, 131 nodos spline; SHA-256 del estado SCNR `5D2F56930070A449DF8897C15FE4B0249141D9756A9CAA6AE2CD60F1A95AFFD4`. Paridad FP64 PASS de todos los nodos, 25 coordenadas, 14 seleccionadas y la raíz, antes y después de mutar entradas, en lotes 256/1.024/4.096/16.384.
- `check --offline` con Java 21, Minecraft 1.21.1 y NeoForge 21.1.265: BUILD SUCCESSFUL, 39 tareas (33 ejecutadas, 6 actualizadas). Probe AMD APP `gfx1201` FP64 PASS; 51 dispatches/cadena, buffer total 24.393.025 bytes, scratch agregado 14.336.000 bytes. Métricas son microprobe uncached, no chunks/s ni rendimiento de worldgen.
- El probe previo de 14 coordenadas se repitió con `selectedCount=14` conservado en argumento 24 y salida diagnóstica apagada solo por argumento 25. Sus métricas son híbridas (11 valores replay CPU), separadas de la evaluación completa. Las cifras previas con selectedCount cero son inválidas.
- `git diff --check` PASS. No hubo Minecraft/cliente/servidor/GameTest/worldgen, commit, push, JAR ni instalación. Limitaciones y tablas: `_custom_mods/SuperChunk-CBC/analysis/AC-03F-COMPACT-FULL-TERRALITH-AST-OPENCL-20261124.md`.

## DirectAuth — timeout de autenticación 90 segundos — 2026-11-24

- `server/world-normal/serverconfig/DirectAuth-config.json` y `server/defaultconfigs/DirectAuth-config.json` están en `loginTimeout: 90` segundos. El cambio entra en efecto cuando se inicie el servidor.
- Ambos archivos se respaldaron antes de editarlos en `server/rollback/directauth-login-timeout-90-20261124-184401/`; los hashes originales eran idénticos. Verificación comparativa: no cambió ningún otro campo.## SuperChunk AC-03E — coordenadas de ruido compactas en OpenCL — 2026-11-24

- En `_custom_mods/SuperChunk-CBC`, `feature/kxcraft-adaptive-compute`, base `02519acfb37c1d57135a1cdd81be8510c5c578ba`; los cambios locales anteriores se preservaron. No commit/push/instalación.
- El prototipo offline evalúa 14 de las 25 coordenadas de una spline Terralith capturada y encadena el kernel spline sin readback intermedio. Replay `UNCACHED_DIAGNOSTIC`; las otras 11 coordenadas vienen del replay CPU. Paridad bit-exacta/NaN-class para muestras sintéticas en cuatro tamaños.
- Java 21.0.11, NeoForge 21.1.265 y Minecraft 1.21.1: `check --offline` PASS (38 tareas). Probe OpenCL AMD APP `gfx1201`, FP64: PASS; microprobe no acredita aumento de chunks/s, uso sostenido ni paridad del terreno.
- Guard 500 MB y autorización sin cambios. Sin Minecraft, cliente, servidor, GameTest, worldgen ni instalación. Informe: `_custom_mods/SuperChunk-CBC/analysis/AC-03E-COMPACT-NOISE-COORDINATES-OPENCL-20261124.md`.

## Perfil Prism local — KxCraft 1.0.16 aplicado por Pre-Launch — 2026-11-24

- Perfil `C:\Users\panch\AppData\Roaming\PrismLauncher\instances\KxCraft\.minecraft`: Pre-Launch terminó con código 0 usando la distribución publicada; Bootstrap aceptó secuencia 8 y Packwiz validó 200/200 mods. El JAR administrado `cr_aero_structures.jar` fue retirado.
- Permanecen los 262 controles del perfil 1.0.16 y las distancias 13/13. `options.txt` conserva SHA-256 `bc9175f874a4d6e23eada148f99287b0a24f413eb940068ed705c915d3b3ebf9` después de la actualización; se preservaron preferencias personales y configuración de voz.
- No se inició Minecraft ni el servidor; validación manual de controles y audio queda pendiente. Respaldo y registro de perfil: `distribution-v1/private-update-manager/preparations/1.0.16-structures-removal-voice-controls-20261124/candidate/records/`.
## Histórico — SuperChunk AC-03D — prototipo compacto de splines offline — 2026-11-24 (proyecto descartado 2026-11-25)

- Checkout `_custom_mods/SuperChunk-CBC`, rama `feature/kxcraft-adaptive-compute`, HEAD base `02519acfb37c1d57135a1cdd81be8510c5c578ba`; persisten los cambios locales AC-03C previos y los cambios de este ciclo. Sin commit/push/instalación.
- Se añadió un evaluador JVM/OpenCL de `CubicSpline` plano y el probe evaluó el spline real capturado de 103 nodos con coordenadas sintéticas. Salidas no-NaN bit exactas en 256/1.024/4.096/16.384 muestras; esto no prueba paridad de coordenadas AST ni del terreno.
- Java 21.0.11; `check --offline` con NeoForge 21.1.265 y Minecraft 1.21.1: BUILD SUCCESSFUL, 36 tareas. OpenCL AMD APP `gfx1201` con FP64: probe PASS; los tiempos son microsondas de una pasada, no benchmark ni evidencia de chunks/s.
- `git diff --check` PASS. No se inició Minecraft, servidor, cliente, GameTest ni worldgen; no se modificó autorización, el guard 500 MB ni la instalación.
- Informe y límites: `_custom_mods/SuperChunk-CBC/analysis/AC-03D-COMPACT-SPLINE-OPENCL-20261124.md`.

## Histórico — SuperChunk AC-03 — análisis y parche diagnóstico local — 2026-11-24 (proyecto descartado 2026-11-25)

- El código fuente local está en `_custom_mods/SuperChunk-CBC`, rama `feature/kxcraft-adaptive-compute`, HEAD `7f630a7678eb7ccfe834d46747a5332583ed1317`. El JAR del servidor SHA-256 `78BDC8D6087BA64FEB4D55560BBD98F2EE4893B352E9DB80C37CABC0FF9BAAE8` no coincide con el build local anterior SHA-256 `EECDBB8DAD32A03490ED23FED92856B5DDDDCCD589A07F7B0E2637CCC0EA34C8`.
- Evidencia de `server/logs/latest.log`: 14 rechazos preventivos por expansión estimada sobre el guard 500 MB (máximo 32.092 MB); no equivalen a consumo de memoria GPU ni a fallos reales del compilador. Las esperas POI observadas son independientes y sin causa atribuida.
- Patch local clasifica el guard, los intentos de build sin programa, el backend no disponible y la invalidación. `gradlew check --offline --no-daemon` PASS (32 tareas); no se ejecutó Minecraft ni OpenCL. No hay aumento de cobertura GPU demostrado.
- Informe: `_custom_mods/SuperChunk-CBC/analysis/AC-03-TERRALITH-GPU-COVERAGE-20261124.md`. Revisión independiente de Sol pendiente; no commit/push/instalación.

## Histórico — SuperChunk AC-03B — revisión estática pendiente — 2026-11-24 (proyecto descartado 2026-11-25)

- Source checkout permanece en `_custom_mods/SuperChunk-CBC`, `feature/kxcraft-adaptive-compute`, HEAD `7f630a7678eb7ccfe834d46747a5332583ed1317`. Hay cambios locales AC-03/AC-03B sin commit.
- Existe capturador opcional de fallos de expansión/build y prototipo de IR compacta FP64 comprobado en JVM y OpenCL sintético. No se conectó a worldgen: cobertura Terralith recuperada y rendimiento real = no demostrado.
- Guard preventivo de 500 MB y autorización GPU no cambiaron. Instalación conserva SHA `78BDC8D6087BA64FEB4D55560BBD98F2EE4893B352E9DB80C37CABC0FF9BAAE8`, distinto del JAR local antiguo `EECDBB8DAD32A03490ED23FED92856B5DDDDCCD589A07F7B0E2637CCC0EA34C8` y del source actual.
- No hubo Minecraft, servidor, mundo, chunks, instalación ni benchmark. Revisión de Sol pendiente. Informe: `_custom_mods/SuperChunk-CBC/analysis/AC-03B-GPU-COMPILER-EXPANSION-RECOVERY-20261124.md`.

## Histórico — SuperChunk AC-03C — captura de workload y revisión pendiente — 2026-11-24 (proyecto descartado 2026-11-25)

- El HEAD real del checkout es `02519acfb37c1d57135a1cdd81be8510c5c578ba`, no el `7f630a...` citado en los snapshots AC-03/AC-03B previos; la rama es `feature/kxcraft-adaptive-compute` y el trabajo actual sigue sin commit/push.
- Captura válida en mundo temporal: seis ZIP, dos AST únicos; guard de 500 MB intacto. Veinte rutas de expansión no generaron payload por el cap de serialización anterior. Los cambios locales del serializador no han sido probados en runtime.
- El candidato compilado con NeoForge 21.1.215 llegó a `Done` sobre NeoForge 21.1.265. Además, `compileJava --rerun-tasks --offline` contra .265 y `gradlew check --offline` pasan en Java 21.0.11. La anterior observación de bloqueo de ModDevGradle queda supersedida por esta evidencia.
- Harness offline evalúa los dos AST con muestras explícitas y modo `uncached`, pero faltan muestras de coordenadas/EvalType provenientes del servidor, referencias CPU y estado CacheLike; por tanto, no demuestra paridad ni reproducibilidad exacta del workload.
- No se demostró despacho GPU de los árboles Terralith, cobertura, utilización, chunks/s ni rendimiento. No se instaló JAR, no se cambió el servidor productivo y no hubo commit, push o release.
- Informe: `_custom_mods/SuperChunk-CBC/analysis/AC-03C-TERRALITH-REAL-WORKLOAD-CAPTURE-20261124.md`.

## Publicado — KxCraft 1.0.16 — 2026-11-24

- Release `kxc-1.0.16-final` está en `latest`. Commit `a027529521d840eac28a8795bb962d4bb0609e1f`; Pages workflow `45466326528`, build/deploy PASS. ZIP `KxCraft.zip`: 270.520.231 bytes, SHA-256 `dd929f7a7cd7d47a2a989ecadee24a66dfee256fad3b19de1bdd2eb36f4cbd6b`, verificado por HTTPS.
- Canal permanente `/pack/KxCraft/`: versión 1.0.16, 200 mods/200 entradas. `pack.toml` SHA-256 `a04eba47dc5ce9bd76a9803006adb86f3d6da335d59591d1aabf73954f9d8f15`; `index.toml` SHA-256 `aa45f4f1389a784767c73fb949fd4be2055a205a927fabc84c62c9fe8395a43c`. Manifiesto RSA válido, secuencia 8, Updater 1.0.4.
- Servidor real actualizado con el servidor detenido: 197 JAR (196 oficiales y Chunky extra). Se retiró solo `cr_aero_structures.jar`; su backup intacto está en `server/rollback/kxc-1.0.16-structures-removal-2026-11-24/`, SHA-256 `1444fb3a14fca0b05dc04358a9d94bc9f6f3503534bbd45e9150f1f2ee050384`. Perfil Prism post-Pre-Launch contiene 200 mods y no tiene ese JAR.
- Pre-Launch terminó exit 0 y validó los 200 mods. No se inició Minecraft ni el servidor; teclas, voz y desaparición visual del mensaje ruso no se comprobaron en runtime. El mod emisor está ausente de cliente y servidor.
- Informe: `docs/distribution/KXCRAFT-1.0.16-PUBLICATION-20261124.md`.
## Publicado — KxCraft 1.0.15 Hotfix 1 — 2026-11-24

- `latest` es `kxc-1.0.15-hotfix1`. El ZIP mide 270.511.737 bytes; SHA-256 `c917ce6768a483f605b11f12915952343145d04ac8b05d1455045758c41e983e`. La descarga HTTPS completa del endpoint `latest/download` coincidió.
- Commit `21a2f6079d0ac0728a424ee4ea25863131dd97c7`; Pages workflow `45356329994`, jobs build/deploy PASS. La release, página y `release.json` declaran el mismo artefacto.
- Packwiz queda en la URL permanente `/pack/KxCraft/pack.toml`, versión 1.0.15/201, SHA-256 `acfd5bb2e85b396d4713a53f360f1a945204738f278914895da5b43b96e4157a`; Updater 1.0.4 y manifiesto firmado secuencia 7 sin cambios.
- El ZIP corrige QSettings y el canal del Bootstrap, y agrega la configuración cliente `showLoginMessage = false`. Packwiz no administra configs, por lo que este TOML solo va en ZIP. `securitycraft-server.toml` local quedó en `disable_thanks_message = true`; respaldo previo preservado y ningún proceso Java estaba activo.
- Prueba regresiva: 16 aserciones PASS en PowerShell 7 y 5.1. Los payloads de Pre-Launch/Bootstrap son idénticos a los verificados con la importación Prism y el flujo aislado 201/201 aprobados. No se inició Minecraft ni servidor.
- Informe: `docs/distribution/KXCRAFT-1.0.15-HOTFIX1-BOOTSTRAP-PRELAUNCH-20261124.md`.

## Candidato anterior — Pre-Launch QSettings (supersedido) — 2026-11-24

- El ZIP público 1.0.15 sigue en 270.510.346 bytes, SHA-256 `26c6f2c26949b2529c98ca82f4f05ce57320682c78245211dbc6da900bee4e4a`. PrismLauncher-Cracked 11.1.1 reprodujo que las comillas sin escapar del `instance.cfg` se pierden al importar y `-Channel KxCraft` queda pegado a la ruta del script.
- El constructor ahora serializa comillas y barras invertidas según QSettings. Candidato privado: `distribution-v1/private-update-manager/preparations/1.0.15-shipmanager-removal-20261124/candidate/prelaunch-correction-20261124/KxCraft.zip`, 270.510.276 bytes, SHA-256 `d6daf6c58019e9e058209cf8e8270ccadfd61b4f1b45762649ded403e07bbb15`.
- `Test-KxCraftPrelaunchSerialization.ps1` pasa 7 aserciones en PowerShell 7 y Windows PowerShell 5.1. Importación Prism real en un perfil aislado, guardado, cierre completo y reapertura conservan el comando separado; el perfil de prueba contiene espacios y el parseo de argumentos PASS. No se inició Minecraft.
- No publicado ni firmado; release, `latest`, Packwiz 1.0.15/201, manifiesto secuencia 7, mods, servidor y página permanecen en el baseline público. Informe: `docs/distribution/KXCRAFT-1.0.15-PRELAUNCH-QSETTINGS-CORRECTION-20261124.md`.

## Release base — KxCraft 1.0.15 final (supersedida por Hotfix 1) — 2026-11-24

- Release `kxc-1.0.15-final`, `latest` y ZIP de 270.510.346 bytes verificados por HTTPS; SHA-256 `26c6f2c26949b2529c98ca82f4f05ce57320682c78245211dbc6da900bee4e4a`.
- Commit público `1e2e1ae982de43096f91cf44953dd110d1de37d6`; workflow Pages `45338845695`, build y deploy PASS.
- Canal permanente `/pack/KxCraft/`: 1.0.15, 201 mods, Packwiz SHA-256 `acfd5bb2e85b396d4713a53f360f1a945204738f278914895da5b43b96e4157a`. Los 201 metafiles fueron descargados por HTTPS y cotejados con sus hashes. Manifiesto firmado secuencia 7, Updater 1.0.4 y firma RSA válidos.
- Ship Manager se retiró del Packwiz y del servidor; 197 JAR oficiales de servidor y 198 reales, con Chunky conservado. Pruebas previas verificaron retirada automática del JAR administrado y protección del JAR modificado y datos personales.
- La web incorpora navegación SPA más rápida, descripciones actualizadas y tutorial de Litematica identificado como alternativa para Forgematica. La tienda estática pública conserva 329 registros, seis con precio definido. Se verificaron la firma, el ZIP, Pages y la ausencia de canales antiguos.
- El build de Pages necesitó dos ajustes puntuales en su validador: reconocer la versión dentro del span y verificar la nueva SPA sin esperar todas las imágenes. `web/public/` refleja el sitio publicado, pero el generador completo y sus fuentes históricas no están sincronizados con la tienda estática ni el tutorial; revisar antes de regenerar.
- Los apartados anteriores de 2026-11-23 que indican que la tienda o la publicación están pendientes son históricos y quedan reemplazados por este estado.
## Estado vigente — enlace completo y Tienda pendiente de datos estáticos — 2026-11-23

- La portada pública ahora permite mostrar el enlace completo a `KxCraft.zip`; `site/assets/site.css` quedó en 640 px. Commit `1ddb2ac8e12f7689f75ab5aea772bfc81d6ef743`, workflow Pages `45285103788` exitoso y HTTPS SHA-256 `E2CE971337D04425BE965D9EE89D492DAB0CE6A37AD6E73414F67F3A7CBB275D`.
- La Tienda pública/local sirve el mismo HTML/JS, pero su salida está desfasada: `web/public/tienda.html` tiene 329 fichas y `data/public-schematics.json` 270. Ambos carecen de importes publicados. Su JS busca los precios en `localStorage`, por eso una ubicación/origen sin esos overrides muestra cero productos.
- Conversión a precios estáticos pendiente del respaldo JSON V21 o lista exacta de importes. No cambiar ni inventar precios. No se modificó la Tienda; publicación futura requiere autorización aparte.
## Estado vigente — ajuste compacto de portada publicado — 2026-11-23

- El staging Pages contiene el diseño compacto y tres pasos de importación Prism. La etiqueta visible dice `Versión 1.0.12`; el SHA y URL `latest` se conservaron. El validador ahora acepta mostrar la versión base de Packwiz aunque `release.json` mantenga el sufijo interno `Hotfix 1`.
- Pruebas estáticas enfocadas PASS: secuencia de tres pasos, botón/copia/fallback, hash y layout CSS; sintaxis del validador y `git diff --check` PASS.
- Commit `9a8494c91c6bf4e7b5be1e95b1aa14899560a708`; workflow Pages `45277049037` terminó con `build` y `deploy` exitosos. HTTPS confirmó los archivos actualizados y el manifiesto Packwiz 1.0.12/201.
- El commit afecta únicamente la portada, CSS y validador Pages. `site/pack/`, release.json, ZIP y distribución no cambiaron.

## Estado vigente — KxCraft 1.0.12 Hotfix 1 publicada — 2026-11-23

- `main` y GitHub Pages están en `628a49ca123c6918086eab207769b083f4bc86cb`; workflow Pages `45269888967` terminó con `build` y `deploy` exitosos.
- `latest` es `kxc-1.0.12-hotfix1`. `KxCraft.zip`: 270.511.618 bytes, SHA-256 `75e9f7d6964baf65183b379b2ef0a11f7c94e298b356afaff693c09a1704dc4d`; `/pack/KxCraft/` sigue en 1.0.12/201. El inventario Packwiz no cambió.
- La página usa importación Prism por URL `https://github.com/Francho2002/kxcraft/releases/latest/download/KxCraft.zip`, con botón copiar y fallback seleccionable. La plantilla local se sincronizó preservando MineColonies, las tres tarjetas, la tienda y Linux/macOS.
- El constructor genera `KxCraft-Bootstrap.ps1 -Channel KxCraft`. Verificación HTTPS y validador Pages PASS. No se hizo una importación Prism real: el shell bloqueó iniciar el ejecutable en perfil aislado; la compatibilidad está respaldada por la documentación oficial. No se modificó un perfil real ni se inició Minecraft/servidor.
- Informe: `docs/distribution/KXCRAFT-1.0.12-HOTFIX1-PUBLICATION-20261123.md`. Las secciones de preparación anteriores más abajo describen el estado anterior a la publicación.
## Estado vigente — publicación HTTPS de CMI 1.0.12 bloqueada — 2026-11-23

- La publicación de un único binario estaba autorizada, pero aún no ocurrió. El JAR local conserva el tamaño/hash aprobado; `main` sigue en `669c6a32557c086eaf16ad721c44442e002c9a83`, y la nueva ruta bajo `binaries/mods/1.0.12/` responde 404.
- GitHub connector denegó `create_blob` con HTTP 403 `Resource not accessible by integration`; la mutación equivalente con `gh api` fue rechazada por política de ejecución. No hay commit/blob publicado ni cambios de ref.
- El candidato permanece con URI local, hashes previos y estado HOLD; no se probó Packwiz con los JAR porque falta la URL inmutable. Pages, paquete oficial, firmas y canal público no cambiaron. Ver informe privado `distribution-v1/private-update-manager/preparations/1.0.12-four-mods-20261123/candidate/CMI-HTTPS-PIN-BLOCKED-20261123.md`.

## Estado vigente — preparación privada KxCraft 1.0.12 — 2026-11-23

- Candidato separado en `distribution-v1/private-update-manager/preparations/1.0.12-four-mods-20261123/candidate`; sigue `CANDIDATE_HOLD`, no se seleccionó como candidato activo ni se publicó. El Packwiz público, `latest`, URL permanente `/pack/KxCraft/`, ZIP oficial, firmas y Pages no se modificaron en esta tarea.
- Inventario Packwiz cliente 201/201: frente al activo 1.0.11 son 2 altas (Numismatics y SecurityCraft), 0 retiros, un metafile CMI reemplazado y los otros 198 metafiles idénticos byte por byte. Inventario servidor simulado: 194 JAR baseline + delta de 4 (Numismatics, SecurityCraft y Security Breach agregados; CMI sustituido) = 197. No hubo instalación en perfiles ni servidor.
- CMI: 324.986 bytes, SHA `D730EEA48DC354283DE43E3D988A43B5E010D473D3D6D5E8DE7CE83A61457FE0`, descriptor BOTH y deps fijadas disponibles; el URI Packwiz es `file:///` dentro de la preparación local, bloqueo de portabilidad/distribución. Security Breach privado: servidor solamente, 474.179 bytes, SHA `4D9535FFEDE5092F1005AE87FC4D5C0A62F387FCF1D3C8FCBA13C4D298199C73`; `enabled=false` por defecto, sin habilitar permisos territoriales.
- Numismatics SHA `D33A33B46F923462AE6806A024851AFAEFA473CED0E95BF405F8EBC13ABCE767`; SecurityCraft SHA `75AC9E73C60CAF58DF7069F167DBACC00A640E1418207DFF654F56A5FDB5F229`. Ambos declaran BOTH. No se actualizó ninguna dependencia preexistente.
- FTB Quests queda fuera por falta de autorización escrita para distribución; además necesitaría FTB Library 2101.1.40 y no se modificó la versión existente. Security Breach no tiene validación en ejecución y conserva las limitaciones de identidad autenticada del proyectil/`fireShot`, permiso de edición efectivo de FTB Chunks y falta de política de guerra.
- Verificaciones locales: 201 metafiles/índice/hashes correctos; `pack.toml` pinnea el SHA real del índice; sin JAR cliente ni FTB Quests; 201 nombres cliente únicos; servidor 197 nombres únicos; delta de 3 altas y 1 reemplazo. `final-inventory.json` SHA `F65A533A6589B2B13088316B58198BE6A922D96DF83615071B9BBC053651B507`. Evidencia en `distribution-v1/private-update-manager/preparations/1.0.12-four-mods-20261123/candidate/CANDIDATE-STATUS.md`.

## Estado vigente — canal permanente KxCraft bloqueado antes de publicación — 2026-11-22

- URL Packwiz fijada de forma permanente: `https://francho2002.github.io/kxcraft/pack/KxCraft/pack.toml`. Las fuentes activas, prelaunch, Bootstrap, Updater, publicador y configuración del administrador están fijadas a `KxCraft`; no se admiten alias ni canales por cantidad de jugadores.
- Candidato local `1.0.11`: 199 mods/199 entradas; `Assert-KxSnapshot` confirmó hashes, estructura y correspondencia. El staging solo tiene `site/pack/KxCraft/`. No se modificó la selección.
- Bloqueo: el manifiesto RSA remoto aún nombra `managed-3players` y el Updater público está fijado a un bundle anterior. El gate de Pages rechaza el candidato; el constructor no puede producir un ZIP entregable sin resolver y revisar primero el bundle inmutable.
- `distribution-v1/packages/KxCraft.zip` queda intacto como artefacto anterior (270,520,299 bytes, SHA-256 `dc052893e0dab98d145ade26f86d8cbd92a9a534bedae50bf309b32638e546a1`); no representa 1.0.11.
- Los endpoints remotos antiguos todavía responden HTTP 200: la eliminación requiere despliegue autorizado. El perfil Prism local ya apunta a KxCraft; su backup está en `%LOCALAPPDATA%\KxCraft\profile-backups\single-channel-af80f4ec3e254faf9ebd2470f68f14fe\`. No hubo commit, push, publicación, firma de producción ni ejecución de Minecraft/servidor.
- Pruebas: 42 aserciones del publicador (incluido rechazo de rutas viejas y rollback firmado en el mismo canal); 16 runtime en PS7 y 16 en Windows PowerShell 5.1; seis verificaciones del constructor bloqueado; conteo y hashes 199/199 PASS. Informe: `docs/distribution/KXCRAFT-PERMANENT-CHANNEL-STABILIZATION-20261122.md`.
- Parser de los 66 scripts activos: PASS en PS7 y Windows PowerShell 5.1. Se corrigió la lectura de `Publicar-KxCraft.ps1` en 5.1 agregando BOM UTF-8; el archivo DPAPI de firma está presente pero no se abrió ni utilizó.

## Estado vigente — página local sin avisos eliminados — 2026-11-21

- `data/public-gameplay-index.template.html` y `web/public/index.html` conservan los pasos 1–3 y el único botón `Descargar KxCraft.zip`. Se quitaron el texto “Un nombre offline…” y el indicador de PackMod autoactualizable.
- El estado anterior de 1.0.9/SHA y la disponibilidad pública HTTP 200/270,510,458 bytes permanecen. No hubo commit, push o despliegue; Pages aún no refleja estas dos últimas retiradas.

## Estado remoto vigente — distribución única 1.0.9 — 2026-11-21

- GitHub Pages devuelve HTTP 200 con un único botón `Descargar KxCraft.zip`; no presenta Lite, Full ni migrador.
- `https://github.com/Francho2002/kxcraft/releases/latest/download/KxCraft.zip` responde HTTP 200 y reporta 270,510,458 bytes. SHA-256 aprobado: `a4411fc47e515243fcff7f6f601df401bb7510fb64670069d2252900a8328602`.
- El candidato Packwiz 1.0.10 permanece privado; la página y el paquete públicos indican 1.0.9.

## Estado del candidato privado Packwiz 1.0.10 — 2026-11-21

- Generador: `READY`, 198 JAR cliente; tres altas sobre baseline 1.0.9/195, sin actualizaciones ni retiros: Create Train Lights 1.2.0, Sable Cleanup 0.4.0 y Create Aeronautics: Ship Manager 1.1. Blur+ y MidnightLib quedaron fuera.
- El `READY` técnico no autoriza publicación: Ship Manager tiene licencia All Rights Reserved y sigue en HOLD de distribución según política de KxCraft. No se publicó ni se modificó el candidato en esta tarea.
- Informe: `docs/distribution/PACKWIZ-1.0.10-CANDIDATE-STATUS-20261121.md`.

## Estado vigente — tienda alineada al candidato privado 1.0.10 — 2026-11-21

- La tienda local contiene 270 schematics y coincide por IDs entre `data/public-schematics.json` y `web/public/tienda.html`.
- Se añadieron CRX-450 y V4NT0 “Loconautics”, ambos con imágenes originales de CreateMod y sin dependencias faltantes en el candidato READY 1.0.10 (198 JAR/202 mod IDs detectados).
- Doppelstockwagen V3 sigue excluido porque Create Train Utilities/Create Train Doors aporta puertas funcionales y ese mod no está en el candidato.
- El builder valida ahora el inventario READY del candidato al reconciliar equivalencias; Create Train Lights se reconoce mediante el ID `ctl`.
- Solo sitio y datos locales. No se publicó ni se modificó Packwiz, servidor, mundos o perfiles durante este cambio. Sin inspección visual, commit o push.

## Estado local — retiro de Blur+ y MidnightLib — 2026-11-21

- Blur+ 6.1.0 y MidnightLib 1.10.0 fueron retirados del perfil Prism `KxCraft` y preservados en `_desechos/blur-midnightlib-removal-20261121/`. Los SHA-256 coinciden con los JAR previamente instalados. No había proceso Java en ejecución.
- La revisión del perfil no encontró otros descriptores de mods que dependan de MidnightLib; es dependencia directa de Blur+. `PuzzlesLib` es distinto y quedó intacto.
- Ninguno de los dos aparece en `modpack/mods`, `packwiz-client` ni en los candidatos Packwiz 1.0.9 consultados. No había una entrada que retirar del índice actual; después se generó el candidato privado 1.0.10 READY, conservando ambos excluidos. No se cambiaron ZIPs ni se publicó nada.

## Estado vigente — presentación de precios de Schematics — 2026-11-21

- El precio de las fichas con importe aparece en la esquina superior derecha de la imagen. La insignia ahora dice `Seguro contra destrucción total` en formato compacto.
- La instrucción inferior es `Haz clic en la imagen para descargar los planos.` en todas las fichas; se retiró `Construcción armada`.
- Cambios locales en el JavaScript y CSS de Schematics. No hubo inspección visual, pruebas automatizadas ni publicación.

## Estado vigente — orden de destacados por precio — 2026-11-21

- La vista `Destacados` de Schematics ordena los precios interpretables de mayor a menor. Se admiten separadores monetarios con coma o punto; valores no numéricos quedan al final y los empates conservan el orden original.
- El cambio está solo en `web/public/assets/schematics.js`; no se modificaron precios, datos de fichas ni publicación remota.
- No se hizo inspección visual ni prueba automatizada. Sin commit/push/despliegue.

## Estado vigente — nota de CBC Neo Warfare — 2026-11-21

- El catálogo interno raíz `index.html` aclara que Compact Cannon Mount viene incluido como bloque de CBC Neo Warfare; no requiere instalar un mod separado.
- Actualizadas la fuente editorial `data/editorial.json` y su bloque incrustado en `index.html`. Inventario técnico sin cambios; no se regeneró `dist/` ni se publicó.
## Estado vigente — buscador y logo público — 2026-11-21

- Barra de búsqueda de Schematics arreglada: icono vectorial, placeholder alineado y etiqueta accesible sin texto visible duplicado.
- El logo generado de KxCraft se usa en header y footer de las tres páginas públicas (Inicio, Mods y Schematics), junto con sus plantillas.
- Revisión visual local de Schematics PASS. Sin commit, push ni despliegue.
## Estado vigente — scrollbar de la web pública — 2026-11-21

- Scrollbar pública reactivada en `web/public/assets/site.css`, con estilo fino y compacto en tonos oscuros/dorados.
- La tienda local tiene un botón flotante “Volver arriba” que aparece al bajar y respeta movimiento reducido. El template fuente y la página generada están alineados; el enlace redundante del footer fue quitado.
- Inspección visual local: scrollbar visible y botón presente al desplazarse por tarjetas. Sin commit, push ni despliegue.
## Estado vigente — corrección local de schematics — 2026-11-20

- La tienda local contiene 268 schematics. Se restauró SLP1M porque el único mod faltante es Create Train Lights, un bloque de iluminación decorativa. Se retiraron 12 esquemas con sistemas funcionales ausentes; las 11 advertencias restantes son decorativas y se conservaron. Todas las fichas tienen descripción.
- Create Aeronautics Structures 1.3 está instalado solo en `server/mods/structures-1.3.jar` (SHA-256 `64c5d76a6a2d289cd3eb5912dab7e460c149eec40b86a8a7df86b51246e7264f`). BFKG9 conserva el requisito y no marca dependencia faltante. No se inició el servidor.
- Se modificaron únicamente `data/public-schematics.json`, `web/public/tienda.html` y esta memoria. HTML y JSON contienen los mismos 268 IDs. No hubo commit/push, Packwiz ni despliegue Pages.
## Estado histórico al 2026-11-19 — distribución única KxCraft (supersedido)

- Packwiz sigue publicado en el canal firmado managed-3players, versión 1.0.9, 195 mods/195 entradas; no se cambió selección, versión, fuentes ni hashes.
- Candidato local único: distribution-v1/packages/KxCraft.zip, 270,510,458 bytes, SHA-256 a4411fc47e515243fcff7f6f601df401bb7510fb64670069d2252900a8328602. No contiene JAR de mods; conserva Prism, Bootstrap/Updater, configuraciones, resourcepack, shaderpacks, mapas iniciales FTB y la semilla inicial de Distant Horizons.
- distribution-v1/packages/ contiene solo KxCraft.zip y su sidecar SHA-256. Full, Lite, migrador y canal 1.0.8 se conservaron en distribution-v1/internal-archive/legacy-package-options-1.0.9-20261119/.
- El constructor ahora produce un solo KxCraft.zip, usa el manifiesto vigente de 195 JAR y acepta rutas de perfil/candidato explícitas. El gate Pages valida únicamente managed-3players y la página de un solo botón. El administrador Publicar-KxCraft quedó alineado con el canal managed-3players/1.0.9 y su baseline remoto pasó la comparación de 195 mods/entradas.
- En ese corte, el endpoint devolvía 404 y la Release remota todavía conservaba los assets históricos Full/Lite/Migrator. El bloqueo se resolvió posteriormente: ver el estado remoto vigente del 2026-11-21. Informe de aquel corte: docs/distribution/KXCRAFT-SINGLE-DISTRIBUTION-20261119.md.

Las secciones siguientes conservan fotografías y decisiones anteriores como historial.

## Historial — Gate de seguridad previo a 1.0.9 (superado al publicar 1.0.9) — 2026-11-19

- **No publicar 1.0.9 todavía.** El canal público continúa en 1.0.8/183 mods. El candidato sigue privado en 195 mods, 195 metafiles/entradas, +12 y sin retiros.
- Se corrigió en fuente el orden peligroso: ahora se valida la identidad anterior de los JAR gestionados por el registro KxCraft y el cache de Packwiz antes de arrancar Packwiz. Los archivos locales modificados y las colisiones de archivos personales se preservan y bloquean el prelaunch; no se ponen en cuarentena primero.
- Prueba focalizada: 20 aserciones PASS en Windows PowerShell 5.1 y PS7. Limpieza de estado PASS y loopback con Packwiz oficial v0.5.14 PASS. El test de compatibilidad Full/Lite detecta que los ZIP actuales siguen incluyendo el código anterior; no se regeneraron.
- **Bloqueo de actualización de helper:** el prelaunch 1.0.8 publicado carga helper local y no tiene mecanismo de self-update; su parser rechaza archivos de índice fuera de `mods/*.pw.toml` o JAR preservados. No puede recibir el helper corregido automáticamente con solo publicar 1.0.9. Se requiere una transición única de scripts o reinstalar ZIP; no se ejecutó ni autorizó. Por tanto, no hubo commit, push ni publicación.
- Evidencia detallada y resultados: `docs/distribution/KXCRAFT-1.0.9-PREPUBLICATION-SAFETY-20261119.md`.

## Estado anterior — Eliminación segura/reintentable de mods con Packwiz — 2026-11-19

- Bootstrap oficial v0.0.3 y Packwiz Installer oficial v0.5.14 están fijados por SHA. El código v0.5.14 intenta eliminar archivos retirados; si `Files.deleteIfExists` arroja IOException, registra la advertencia y aun así elimina la entrada de su caché interna. La reproducción local con los binarios oficiales confirmó ese caso.
- `tools/packwiz/KxCraft-ManagedFiles.ps1` conserva un registro separado de rutas+SHA del último snapshot completado. Retira solo JAR que sigan coincidiendo con su hash; conserva mods personales/desconocidos y modificaciones locales; en borrado ambiguo/bloqueado falla cerrado y no reemplaza el estado previo, para reintentar en el próximo prelaunch. Los saltos entre versiones están cubiertos. El preflight previo a Packwiz que comprueba edición local se agregó después, en esta revisión.
- Los ZIP Full y Lite actuales contienen la versión del helper/prelaunch anterior a la última corrección de preflight. Sus SHA anteriores se conservaron, pero el test de paridad con la fuente nueva ahora falla y ambos ZIP requieren regeneración antes de usarlos como paquetes corregidos.
- Las pruebas previas de eliminación/loopback verificaron el helper post-update; la nueva prueba separada verifica que no se permita a Packwiz tocar primero una edición o colisión. Test focalizado PASS PS 5.1/7 y loopback PASS en PS 5.1.
- Full SHA-256 `9d741fbd610a35b19c1b542ed9de43fd1ee8ef832461a8ac5214f2f32a0ab4ba` (901,763,840 bytes); Lite SHA-256 `05b32573b9d0c76583fd63a44382c5d99166d77638b301e751e31ab675a28a1f` (269,295,007 bytes). Cambiaron solo la semilla Full y el helper en ambos; payloads no-helper verificados intactos.
- El candidato 1.0.9 permanece en 195 mods/entradas: +12, cero retiros respecto a 1.0.8. No se modificó el canal remoto 1.0.8, Packwiz activo, perfil, servidor, mundos ni mods; no se inició Minecraft/servidor, ni hubo commit/push/publicación.
- Informe: `docs/distribution/PACKWIZ-MANAGED-REMOVAL-20261119.md`. Estado: `docs/procedures/REMOVE-MOD.md`. El test Full anterior con conteos 158/160 es obsoleto; se dejó intacto y se agregó verificación enfocada a la candidata 195.

## Estado vigente — Avisos falsos de tecnologías corregidos — 2026-11-19

- La tienda mantiene 213 fichas y se alinea con el candidato privado expandido 1.0.9 (195 mods cliente).
- Se corrigieron 24 avisos falsos en 14 fichas: alias de Aeronautics No Horizon y Create Warnautics; Drive-By-Wire se sustituyó por el fork instalado Drive-By-Sable; Sable Long Range Warfare/Create Modern Warfare, Create: The Air War y CBC Neo Warfare cubren sus respectivos registros/bloques; Create: Lights & Controls está presente.
- El JAR de The Air War contiene las clases de bloques Heattrap, Machinegun, Monitor y Camera; CBC Neo Warfare contiene CompactCannonMountBlock. Sus namespaces corresponden a mods presentes en el candidato.
- Quedan 37 avisos en 27 nombres de tecnología que no están en el candidato por nombre/ID. Se conservaron dependencias distintas como Create: Power Grid frente a Create: New Age y Create Aeronautics Structures frente a Create: Structures.
- tools/build_public_site.ps1 PASS; fuente y payload HTML coinciden en 213 fichas. Solo local; remoto Packwiz sigue 1.0.8 y no se publicó la web.

## Estado vigente — Packwiz 1.0.9 ampliado y catálogo privado — 2026-11-19

- Los perfiles locales están en cliente 195 JAR y servidor 191 JAR. La candidata privada detecta 12 altas respecto de Packwiz 1.0.8, sin actualizaciones ni retiros; 1.0.8 remoto sigue publicado y no se modificó.
- Candidato `READY`: `distribution-v1/private-update-manager/1.0.9-preparation-20261119/expanded-candidates/1.0.9-20261119T062302Z/`. Contiene 195 metafiles/entradas; validador de Pages PASS. `release.json` es `CANDIDATE`. No hubo commit, push o publicación.
- Altas: Copyfoxies, Additional Logistics, Loconautics, Let it Walk!, New Furnitures, Aeronautics: Stabilized, Warnautics CE, Sable Long-Range Warfare, Drive-By-Sable, Lights & Controls, Aeronautics: No Horizon y Create: The Air War. Simulated Extra ya estaba instalado y no se duplicó.
- Los seis JAR incorporados en esta ampliación están en cliente y servidor local; 18/18 verificaciones de fuente/copia coinciden por SHA-256. No hubo arranque runtime.
- El catálogo privado refleja el perfil activo: 218 IDs y 386 observaciones de JAR (195 cliente, 191 servidor). `index.html` y `dist/modpack-visual-catalog/index.html` son idénticos; The Air War tiene ficha editorial. `web/public/` no se tocó.
- `tools/catalog_sync.ps1` admite `-ClientModsPath` y `-ClientInventoryLabel`; el default histórico sigue en `modpack/mods/`. Informe: `docs/distribution/PACKWIZ-1.0.9-EXPANDED-LOCAL-20261119.md`.

## Actualización local — instalación de seis mods 1.0.9 — 2026-11-19

- Instalados en el perfil Prism activo `KxCraft` y en `server/mods/`: Copyfoxies, Additional Logistics, Loconautics (beta), Let it Walk!, New Furnitures y Aeronautics: Stabilized. Cliente: 189 JAR; servidor: 185 JAR. Los seis SHA-256 coincidieron en ambos destinos (13/13 copias).
- No se inició el juego ni el servidor. El canal remoto continúa en Packwiz 1.0.8; la candidata privada 1.0.9 sigue sin publicar. Estas altas aún no se entregan/administran para otros jugadores desde el canal remoto y no se regeneraron ZIPs.
- No se modificaron `modpack/mods/`, manifiestos activos, web, catálogo, ZIPs ni Git. Informe: `docs/distribution/PACKWIZ-1.0.9-LOCAL-INSTALL-20261119.md`.
## Estado vigente — Candidato Packwiz 1.0.9 — 2026-11-19

- Candidato local READY en `distribution-v1/private-update-manager/1.0.9-preparation-20261119/candidates/1.0.9-20261119T045337Z/`: 189 JAR y 189 entradas. Diferencia exacta contra 1.0.8: +6, sin actualizaciones ni retiros. Los 183 hashes anteriores permanecen idénticos.
- Altas: Copyfoxies 2.2.0, Additional Logistics 1.4.5, Loconautics 0.1.3BETA, Let it Walk! 0.1.5, New Furnitures 1.1.2 y Aeronautics: Stabilized 1.0.3b. SHA, fuentes oficiales y dependencias estáticas: `docs/distribution/PACKWIZ-1.0.9-CANDIDATE-20261119.md`.
- Validador Packwiz del candidato PASS; `Test-Publicar-KxCraft.ps1` PASS con 38 aserciones; seis descargas completas coinciden por SHA-256. Loconautics es beta; arranque/runtime no probado.
- El manifiesto remoto y `published-state.json` permanecen en 1.0.8. En la instalación local posterior del 19/11 se copiaron las seis altas a Prism y al servidor; no se publicó ni se regeneraron ZIPs. Ver `docs/distribution/PACKWIZ-1.0.9-LOCAL-INSTALL-20261119.md`.
- HTML público e interno siguen en la versión/catálogo de 1.0.8; no se modificaron durante esta preparación. Deben actualizarse antes de publicar 1.0.9 si se quiere paridad visible.
## Estado vigente — Tienda reducida — 2026-11-19

- Se retiraron Modern Drill Compact Survival Friendly, BR Class 43 Scotrail, Large Airship, Lightweight Mobile Artillery Unit y Car Body. `data/public-schematics.json` y `web/public/tienda.html` tienen 95 fichas.
- La ficha V22 Osprey Modified conserva “Create Aeronautics: Gyroscope Stabilizers” como presente y “Create Aeronautics: Stabilized” como ausente: son mods distintos según los namespaces de bloques de la ficha y el inventario 1.0.8 (`gyro` presente, `stabilized` ausente).
- Builder y validación de salida local PASS; sin publicación, commit ni push.

## Estado anterior — Tienda local corregida — 2026-11-18

- `data/public-schematics.json` conserva la base de Packwiz 1.0.8 (183 mods) y queda en 100 fichas: Dianne fue retirada.
- Las tarjetas Jumbo Green Airplane v3 y Landkreuzer P-1000 Ratte muestran las capturas originales que proporcionó el propietario. Los archivos fuente y sus copias públicas coinciden en SHA-256.
- Su-25 (8 tecnologías) y Fuel Tanker 2 (8) tienen los requisitos listados y ninguno figura como ausente en el candidato 1.0.8. Lightweight Mobile Artillery Unit tiene sus 10 requisitos y marca cuatro no presentes: Drive-By-Wire, Linear Bearings, Rolled Homogeneous y Framed Blocks.
- El builder de sitio terminó correctamente con 11 archivos públicos. `node --check web/public/assets/schematics.js` PASS. Sin publicación, commit, push ni cambios a Packwiz, ZIPs, cliente o servidor.

## Referencia previa — Catálogo privado reconciliado con inventarios actuales — 2026-11-18

- `index.html` y `dist/modpack-visual-catalog/index.html` contienen 206 IDs únicos; son idénticos (SHA-256 `B40EF04FAAECBB4A394A170B88FFBC33A6C1092283BEE2CC3ED52B4936C7CC72`).
- Fuente reconciliada: perfil Prism `KxCraft` (183 JAR; sus filenames coinciden exactamente con Packwiz 1.0.8) más `server/mods` (179 JAR). Total: 362 ubicaciones y 206 IDs únicos. Tres JAR no tienen descriptor de mod: Kotlin for Forge en cliente y servidor, y SuperChunk en servidor.
- Añadidos a la página los siete mods presentes en el perfil actual que faltaban del HTML. Retirados Better Caves, Better Mineshafts y Bridges por ausencia en ambos inventarios. AeroClaims y Carry On permanecen ausentes.
- `tools/build_site.ps1` PASS; la página privada solo presenta mods. `web/public/`, Packwiz, ZIPs, servidor, mundos y GitHub no se modificaron.
- Informe: `docs/distribution/PRIVATE-CATALOG-RECONCILIATION-20261118.md`.
## Histórico — Packwiz 1.0.8 y catálogos publicados — 2026-11-18

- Canal Packwiz PUBLISHED: versión 1.0.8, 183 mods/183 entradas, sin AeroClaims ni Carry On. Release commit b3d216330f3492e2771245ca17766a290147845b; manifiesto estable: https://francho2002.github.io/kxcraft/pack/private-3players/pack.toml.
- Altas: Create Tracks 1.0.1, Steel Armor Blocks 1.4.3, Create: Simulated Additions 0.2.3, Pretty in Pink 1.0.4, Sophisticated Storage 1.6.19.2234 y Create Compact Transmission 1.0.7.
- El perfil Prism KxCraft y el servidor no tenían un JAR AeroClaims al verificarlos. El último log del cliente con el error de canales faltantes fue de las 19:58 del 18/11, anterior a publicar 1.0.8. No se reinició ni se volvió a conectar al juego; comprobarlo en el siguiente inicio de Prism.
- Catálogo privado: index.html y dist/modpack-visual-catalog/index.html son iguales (SHA-256 15AEDACE5AE20F37AAFD391CA41E6A0C228C9AAB4BE0AF1DC030E2A52C355BC4), con 202 IDs técnicos, las seis altas, sin AeroClaims ni Carry On.
- Catálogo público: web/public/mods.html conserva 105 tarjetas/7 categorías, incluye las cinco altas clasificadas para el catálogo de contenido both-side y omite Create Tracks por ser server-only. web/public/index.html es la portada; web/public/tienda.html es la colección independiente de Schematics. CTA de KxCraft.zip sigue deshabilitado.
- GitHub Pages sirve los nueve archivos aprobados; commit de sitio 303c66f1c87c88009547a9fb2c17c74fc298d9ed, commit del allowlist exacto 66b5e282f5ac19e1201866c592dcce40c06a99be, workflow 44435821605 SUCCESS. HTTP 200 y SHA-256 remotos coinciden con los nueve archivos locales.
- La primera corrida de Pages falló porque el validador remoto solo permitía tres archivos web. El allowlist se ajustó a los nueve archivos exactos, conservando el rechazo de binarios, archivos privados y rutas Packwiz fuera de regla. La segunda corrida validó Packwiz 183/183 y desplegó correctamente.
- Los scripts privados tools/test_public_site.ps1 y tools/test_public_site_behavior.mjs tienen expectativas obsoletas (94 tarjetas y schematics.html) y fallan por esa discrepancia. No se corrigieron en este ciclo; el workflow y la verificación HTTPS fueron PASS.
- Informe: docs/distribution/PACKWIZ-1.0.8-PUBLIC-SITE-20261118.md.
## Estado vigente — editor JavaScript local e imágenes de Tienda — 2026-11-18

- `web/public/assets/schematics.js` ofrece edición inline con `?editar-precios=1`, únicamente en `file://` o loopback. Las modificaciones quedan en `localStorage`, se pueden exportar a JSON y no cambian los precios base ni aparecen en GitHub Pages.
- Se retiró `tools/Editar-Precios-Tienda.ps1`, que interpretaba mal la petición anterior. No se usó para cambiar precios; no hay cambios de precio aplicados.
- Se completaron las 21 `imageUrl` vacías con la primera imagen que cada página exacta de CreateMod declara como imagen destacada (`og:image`/enlace de vista previa). Las URLs siguen el patrón aprobado `https://createmod.com/api/files/schematics/...`; no se usaron imágenes de fichas similares.
- Se regeneró `web/public/tienda.html`. Build del sitio PASS; sin pruebas automatizadas, publicación, commit ni push. Packwiz, ZIPs, mods, perfiles, servidor y mundo no se tocaron.
- Guía: `docs/distribution/STORE-PRICE-EDITOR-20261118.md`.
## Estado vigente — tienda local de schematics — 2026-11-18

- `data/public-schematics.json` quedó en 101 fichas: se agregaron 21 URLs únicas; `v22-osprey-modified` y `starter-boat-aeronautics` ya existían y no se duplicaron; se retiraron The Hermes, Monorail Train, Amsterdam Metro M7, The Nautilus y Fuel Tank. `Fuel Tanker 2` permanece.
- Se retiraron todas las menciones “Unofficial Port”; los nombres de tecnología se normalizaron. La tarjeta abre la página CreateMod al hacer clic en la imagen, usa una alternativa clickeable si no hay imagen y ya no muestra “Plano gratis en CreateMod”. La etiqueta ahora dice “Tecnologías requeridas”.
- Se corrigió la ficha Corvus Z13 según la lista del propietario. Las fichas Blue Stuff y White Stuff explican que son recursos ficticios de Create: Broken Bad.
- Estado actualizado: las 21 imágenes destacadas exactas ya están registradas en `data/public-schematics.json` y en `tienda.html` regenerado.
- En las fichas se marcan como no confirmadas estas dependencias/bloques: Create: Additional Logistics, Create: Tracks, Create: Copyfoxies, Create: Loconautics, Create: Steel armor blocks, Sophisticated Storage, Drive-By-Wire, Create: Compact Transmission, Pretty in Pink, Create Lights & Controls, Chipped, Quark y Supplementaries. Para Create: Tracks, el inventario trae Bits 'n' Tracks CE; la inspección estática de su JAR no halló el registro `tracks:track_mount`, que la ficha Ratte requiere.
- `tools/build_public_site.ps1` regeneró localmente `web/public/`; quedan 9 archivos activos, `mods.html` con 99 fichas y `tienda.html` con 101. La suite existente se intentó y se detuvo en su primera comprobación: su allowlist fija de siete archivos no coincide con los nueve activos; no alcanzó las demás aserciones. No se publicó ni se modificaron GitHub, Packwiz, ZIPs, mods, cliente, servidor o mundos.

## Estado vigente — Packwiz 1.0.7 publicado — 2026-11-18

- El canal estable está en 1.0.7: **178 mods y 178 entradas**, seis altas sobre 1.0.6, sin actualizaciones ni retiros. Commit `abfc8843a69fe4ce0ed2a759c74d6d2b706f83e9`; Pages run `44256416944` terminó `success`. `release.json` remoto declara `PUBLISHED`.
- Altas: Aeronautics Claims 0.9.5, Bells & Whistles 0.4.7-1.21.1, Create Broken Bad 4.1.0, Create New Age 1.2.0+mc1.21.1, Create Railways Navigator 1.21.1-beta-0.10.0-C6 y DragonLib 3.0.29 como dependencia. SHA y evidencia: `docs/distribution/PACKWIZ-1.0.7-PUBLICATION-20261118.md`.
- Los seis JAR están en el perfil Prism `KxCraft` y en `server/mods/`, con SHA coincidente con el candidato. No se inició el servidor ni Minecraft; el servidor sigue sin una comprobación runtime de arranque.
- Aeronautics Claims está configurado para FTB en `server/world-normal/serverconfig/aeroclaims-server.toml` y `server/defaultconfigs/aeroclaims-server.toml`: `partyProvider="FTB_TEAMS"`, `claimProvider="FTB_CHUNKS"`. Se aplicó al mundo actual y a mundos nuevos.
- El catálogo privado quedó regenerado: 197 IDs, 329 observaciones de JAR, 224 fichas y nueve categorías. Carry On fue retirado de `data/catalog.json`, `data/editorial.json`, `index.html` y `dist/modpack-visual-catalog/`. `web/public/` no se modificó.
- El verificador del snapshot pasó (178/178); `Test-Publicar-KxCraft.ps1` en Windows PowerShell 5.1 pasó 36 aserciones; las seis URLs directas nuevas se descargaron completas y coincidieron por SHA-256. El publicador verificó también manifiestos y metafiles remotos.
- Los ZIP Full/Lite no se reconstruyeron: conservan la URL estable del prelaunch; los clientes actuales recibirán las altas en su próxima actualización. No se hizo push desde el checkout local; el publicador autorizado creó solo el commit remoto del snapshot Packwiz.

## Candidata privada Packwiz 1.0.7 — antecedente ya publicado — 2026-11-18

- La candidata `1.0.7-20261118T062311Z` fue superada por la candidata publicada `1.0.7-20261118T070325Z`. El informe original conserva el estado de revisión previo a resolver FTB y publicar: `docs/distribution/PACKWIZ-1.0.7-CREATE-ADDONS-CANDIDATE-20261118.md`.
## Estado vigente — Packwiz 1.0.6 publicado — 2026-11-18

- Packwiz 1.0.6 está publicado: 172 mods/entradas, con ocho altas sobre 1.0.5. El snapshot está en commit `2392148a649e2bcfea40126bc046314c6f593342`, Pages run `44245791559` terminó `success`, y el `release.json` público indica `PUBLISHED`.
- Las altas son Create: Pure Glass, Sophisticated Backpacks + Sophisticated Core, Bits 'n' Tracks CE, Aeronautics Gyroscope Stabilizers, Aeronautics Placeable Wheels, Copycats+ Additions y Kotlin for Forge requerido por Pure Glass. Paraglider sigue retirado; Gliders sigue presente.
- Copycats+ Additions 1.5.1 (CF file 9511957) declara Copycats+ `[3.0.4,3.0.12)`, compatible con el 3.0.9 instalado. SHA-256 `d59c9b86c86a167ff5c3608d9ef64b2b8a4a1c3186783eefcfa3f665646ddb7d`; fuente HTTPS directa CurseForge verificada mediante descarga completa. El JAR está en el perfil Prism `KxCraft` y `server/mods/` con hash coincidente.
- `pack.toml` público coincide con el SHA de `release.json`; `index.toml` y el release declaran 172 entradas/mods; el JAR de Copycats+ Additions se descargó desde el metafile público y coincidió byte por byte. Workflow Pages correcto.
- No se modificó el HTML del catálogo público ni se regeneraron ZIPs. La URL estable de Packwiz permite que los clientes existentes actualicen al siguiente prelaunch. No se inició el servidor ni Minecraft; el mod queda pendiente de cargarse en el próximo arranque del servidor.
- Informe: `docs/distribution/PACKWIZ-1.0.6-COPYCATS-PLUS-ADDITIONS-20261118.md`.

## Estado anterior — Paraglider retirado; Packwiz 1.0.5 — 2026-11-18

- Gliders 1.1.8 permanece en los mods del perfil, del servidor y de Packwiz. Paraglider 21.1.5 fue apartado de la instancia Prism KxCraft y server/mods; SHA-256 original 2f084b728383d9de7e9c652c3a92cad086e0b38f131b61f8900d25ba18734e44. JAR y configs se preservaron bajo _desechos/paraglider-removal-20261118/ con manifiesto SHA-256.
- Packwiz 1.0.5 está publicado: 164 mods/entradas, solo un retiro (Paraglider), sin altas ni reemplazos. release.json PUBLISHED; commit a68f6a2823e5b2b9b25911e5d0ba37e91f4dae2d; Pages run 44235521043 success. El índice no refiere Paraglider y conserva Gliders. La URL estable del prelaunch no cambió.
- Full y Lite existentes ya carecían de Paraglider y siguen apuntando al manifiesto estable; no se reconstruyeron. La fuente del catálogo público local se regeneró a 99 fichas y el catálogo técnico interno a 192 IDs. GitHub HTML no se editó ni se publicó.
- El servidor quedó apagado. Su último stop guardó todas las dimensiones y se atascó al descargar configs Puzzles Lib; tras la autorización del propietario, se terminó el proceso. No se alteraron mundos. Pueden perderse objetos/bloques de Paraglider que existan en inventarios o chunks al cargar sin el mod.
- Informe: docs/distribution/REMOVE-PARAGLIDER-UPDATE-20261118.md.
## Estado anterior — sitio público con portada y páginas independientes — 2026-11-18 (100 fichas; supersedido por el retiro de Paraglider)

- `web/public/index.html` presenta primero la guía para jugar y luego tres tarjetas con imagen —ingeniería/automatización, aeronaves/espacio y artillería/ferrocarriles—. El título pequeño de la guía es “Juega ahora”; ya no existe `h2#play-title`.
- El catálogo público se genera como `web/public/mods.html`; conserva búsqueda, filtros, fichas, iconos y videos. Schematics permanece independiente en `web/public/schematics.html`.
- En Inicio y Schematics la navegación empieza con “Instalación” y luego “Schematics”; el CTA dice “Explorar mods”. En Mods se prioriza Mods → Schematics → Instalación.
- La fuente de portada es `data/public-gameplay-index.template.html`; la ficha/catálogo usa `data/public-gameplay-mods.template.html`; Schematics usa `data/public-schematics-page.template.html`. `tools/build_public_site.ps1` genera las tres páginas y verifica una allowlist de nueve archivos, incluidas las tres imágenes.
- Build local: PASS; 100 fichas en Mods, siete categorías y cero schematics. No se ejecutaron suites ni inspección visual de navegador. La web no se publicó; sin commit/push ni cambios en Packwiz, ZIPs, cliente, servidor o mundos.
- Informe: `docs/distribution/PUBLIC-SITE-PAGES-20261118.md`.

## Estado histórico — sitio local simplificado y paridad con instalador interno — 2026-11-17 (superado 2026-11-18)

## Estado anterior del catálogo técnico — snapshot superado por 1.0.7 — 2026-11-18

- En ese snapshot, el inventario técnico regenerado tenía **193 mod IDs** y 325 observaciones de JAR entre `modpack/mods/` y `server/mods/`; `runtimeSideVerifiedCount` era 147 y 46 IDs seguían sin evidencia de lado verificada. Un JAR puede contener varios IDs y aparecer en ambas ubicaciones, por eso las observaciones no equivalen a mods.
- En ese corte, `carryon` seguía en `modpack/mods/` pero no estaba en el perfil Prism ni en el servidor. Este registro es histórico: la entrada Carry On se retiró posteriormente del catálogo interno; consultar el estado vigente al inicio de este archivo.
- `tools/catalog_sync.ps1 -ModsOnly` y `tools/build_site.ps1` habían regenerado los artefactos del catálogo privado en ese corte. El catálogo vigente después de 1.0.7 contiene 197 IDs, 329 observaciones de JAR y 224 fichas editoriales.
- El sitio público local queda en 100 fichas y siete categorías, con seis incorporaciones solicitadas. CBC y sus complementos visibles usan los nombres “CBC” y el prefijo “CBC:”. La insignia del paquete autoactualizable tiene un check. Carry On y Simple Voice Chat están ausentes de los archivos públicos.
- No se actualizó GitHub Pages, no hubo commit/push y no se alteraron Packwiz, ZIPs, mods, servidor o mundos. Build público local y captura de evidencia completados; no se inició Minecraft.
- Comparación histórica y explicación del corte: `docs/distribution/PUBLIC-MOD-EXCLUSIONS-AND-UI-20261117.md` (addendum 2026-11-18).

- El home público conserva 94 mods de contenido en siete categorías, todos con evidencia both-side cliente/servidor. Magnum Torch sigue excluido del catálogo por indicación del propietario; no se modificaron perfil, Packwiz, servidor ni distribución.
- Se retiró por completo “Construí tu mundo”: no queda la sección, el enlace de navegación ni los JPEG en web/public/. data/public-site-assets/ queda fuera del builder; los PNG originales no se tocaron.
- La sección “Cómo jugar” coincide exactamente en HTML con la sección id=jugar de dist/modpack-visual-catalog/index.html. Las reglas CSS base de sus paneles se comparan con el tema interno en las pruebas; su ZIP permanece deshabilitado.
- web/public/ contiene solo cinco archivos. Build, tools/test_public_site.ps1 y node tools/test_public_site_behavior.mjs web/public pasaron. La igualdad se verificó por comparación estática; no se hizo inspección visual de navegador.
- Cambios locales: sin commit, push, publicación, ni modificación de Pages. Informe: docs/distribution/PUBLIC-SITE-INSTALL-MATCH-20261117.md.
# Estado actual comprobado de KxCraft

## Actualización local — catálogo público e interno — 2026-11-17

- `web/public/index.html` conserva 100 fichas en siete categorías tras las seis adiciones locales del 2026-11-18. Se retiró la portada introductoria “MODPACK DE MINECRAFT / Mods y cómo jugar” y ya no se muestra ninguna leyenda sobre instalación en cliente/servidor. El dato de lado sigue usándose internamente para filtrar, sin aparecer en las fichas.
- CBC Enhanced Shells y Create High Seas muestran una captura oficial de su galería en la tarjeta y en el detalle. Create Cardan Shafts no tiene captura pública en su galería oficial; usa fallback de iniciales. Las dos URL de Forge CDN respondieron HTTP 200 `image/png`.
- Los paneles públicos de instalación reutilizan dos JPEG locales con máscara diagonal y blur. `web/public/` ahora contiene siete archivos: dos HTML, CSS/JS y dos JPG. CTA de ZIP sigue bloqueado y no se publicó ni modificó GitHub.
- La página interna privada se genera desde `data/private-mod-catalog-index.template.html`; muestra una sola sección de mods y embebe solo `kx-data-catalog` y `kx-data-editorial`. No incluye instalación, datapacks, FAQ, mundo, portada ni filas JAR sin ficha. `tools/build_site.ps1` y `tools/build_public_site.ps1` terminaron correctamente. No se ejecutaron las suites de tests ni se hizo revisión visual de navegador en este ciclo.
- La diferencia exacta de 92 registros técnicos sin ficha pública, clasificados por el catálogo histórico, está en `docs/distribution/PUBLIC-MOD-EXCLUSIONS-AND-UI-20261117.md`. Ocho fichas públicas no están en el catálogo técnico viejo; Carry On/Magnum Torch son registros técnicos históricos y no evidencia de instalación actual. DataPatched aún está marcado both-side en ese JSON aunque el propietario confirmó el JAR vigente como server-only.
- Todo queda local. Sin commit, push, GitHub Pages, modificación de Packwiz, ZIPs, perfil, servidor ni mundo.

## Historial — 94 mods, instalación aproximada y sección de experiencia — reemplazado 2026-11-17

- El sitio oficial local ahora muestra 94 fichas en siete categorías, todas con evidencia both-side cliente/servidor, excepto Magnum Torch, excluido de la selección pública por indicación del propietario. El perfil, `server/mods`, Packwiz local y el release remoto 1.0.4 todavía contienen su JAR; la web no altera esos artefactos. Esta discrepancia queda abierta para una actualización de distribución separada.
- La guía de instalación usa dos paneles inspirados en `dist/modpack-visual-catalog`; el CTA `KxCraft.zip` sigue deshabilitado. Se añadió “Construí tu mundo” con Create/automatización/trenes, aeronaves y artillería/misiles/espacio.
- Se incorporaron 31 iconos con URL CDN cotejada contra la metadata oficial de Modrinth y cuatro videos verificados por YouTube oEmbed; tres están en español y uno, de Project: Explosive, en inglés, marcado como showcase comunitario. La ficha carga el iframe `youtube-nocookie` de forma diferida y lo retira al cerrar.
- `web/public/` tiene ocho archivos activos: dos páginas HTML, CSS, dos JS y tres JPEG editoriales optimizados. La fuente sigue bajo `data/`; originales PNG en `assets/` quedaron intactos. Schematics sigue como página independiente.
- Cambios solo locales; no se actualizó GitHub Pages, Packwiz, ZIPs, perfil ni servidor. Informe: `docs/distribution/PUBLIC-SITE-MEDIA-AND-INSTALL-20261117.md`.

## Historial previo — Schematics separado y 95 mods both-side — 2026-11-17 (superado por la exclusión de Magnum Torch)

- `web/public/index.html` es la portada Mods/Cómo jugar; Schematics tiene página propia en `web/public/schematics.html`, no un widget. El catálogo público contiene 95 mods en siete categorías; cada JAR seleccionado aparece en el perfil Prism activo y `server/mods/` con SHA idéntico y con evidencia upstream both-side. La evidencia privada no se publica. Se excluyen client-only, server-only, optimizaciones, bibliotecas/APIs, complementos internos, datapacks y casos sin evidencia suficiente.
- `data/public-schematics.json` todavía no contiene fichas. Se mantiene el estado vacío hasta contar con URL e imagen verificables para cada schematic; la página no descarga ni rehostea archivos.
- El sitio activo tiene cinco archivos: `index.html`, `schematics.html`, `assets/site.css`, `assets/app.js`, `assets/schematics.js`. Generador, builder, verificador PowerShell y regresión Node pasaron. El CTA del ZIP continúa deshabilitado. Los cambios son locales: no se publicaron ni se cambió GitHub Pages; la última cifra remota documentada permanece en 114 fichas.
- No se tocó `dist/`, el catálogo visual completo del modpack, Packwiz, ZIPs, perfil cliente, servidor ni mundos. Informe: `docs/distribution/PUBLIC-SITE-BOTH-SIDE-SCHEMATICS-20261117.md`.

## Cambio local vigente — Emotecraft y sección Schematics — 2026-11-17

- **Actualización posterior del mismo día:** ya hay 23 emotes JSON CC0 en `modpack/emotes/` y en el perfil local Prism `KxCraft-FINAL`; los 23 están configurados como favoritos en tres páginas de ocho posiciones (8 + 8 + 7). Se actualizaron los ZIP local completo y Lite para instalaciones nuevas. No se modificaron Packwiz, GitHub, el servidor ni la web pública. Detalle, hashes y páginas: `docs/distribution/EMOTECRAFT-SECONDARY-EMOTES-20261117.md`.
- El sitio oficial local ahora tiene una sección de Schematics basada en `data/public-schematics.json`, vacía hasta recibir los enlaces del propietario. Las tarjetas usarán imagen, enlace HTTPS y apertura en pestaña nueva. `tools/build_public_site.ps1` generó `web/public/` con 115 fichas y la sección preparada.
- El sitio remoto de GitHub no se modificó; no hubo commit, push o publicación. Informe: `docs/distribution/EMOTES-SCHEMATICS-LOCAL-20261117.md`.

## Cambio local vigente — Longer Days — 2026-11-17

- Instalado el datapack oficial Longer Days 1.0.0, compatible con Minecraft 1.21.1, en `server/world-normal/datapacks/` y como fuente local en `modpack/datapacks/`.
- Archivo `longer-days+v1.0.0+mc1.20.3-1.21.8.zip`, 354,155 bytes, SHA-512 `fac856a9f1067aeb02bad4c8072177baac2193e8e67fdff2ebd47b27a7581ef0870c7a155882f3e434851283c50a14d85ce3e39a7a2e5a706147be73adb2497b`, coincide con la metadata de Modrinth.
- Comportamiento predeterminado: cinco pausas diurnas de 1,200 ticks cada una; día de 15 minutos y noche vanilla. El servidor estaba apagado; el datapack se cargará al próximo arranque. No se inició para validar carga.
- No se actualizó ningún HTML, GitHub, Packwiz ni ZIP; no hay commit ni publicación.

## Actualización vigente — Packwiz 1.0.4 y CBC Camera Null Fix 0.1.1-dev — 2026-11-17

- El addon aprobado está en `modpack/mods/` y `server/mods/`; ambos tienen SHA-256 `586DEE4E8D26D8C91BFCDC9BBAF9FEA8C0A3D2A0E0831538A99F7F34258A2D40`. La instancia Prism `KxCraft-FINAL` todavía no lo tiene en `mods/`; su prelaunch sí apunta al manifiesto estable y Packwiz lo instalará en el siguiente inicio. No se lanzó Minecraft para forzar esa actualización. No hay candidato 0.1.0 activo en las carpetas modpack/servidor.
- Packwiz 1.0.4 quedó `PUBLISHED` con 165 entradas. JAR remoto exacto en commit inmutable `e761ef483640d2df5f44ee1b54b2478cf3437cfb`; commit de manifiestos `bc3fabf43b4e330110745076b13a89a0ec72af37`; Pages workflow 44164103081 terminó success. Hashes y URL: `docs/distribution/CBC-CAMERA-NULL-FIX-1.0.4-PUBLICATION-20261117.md`.
- ZIP completo local: 947,751,269 bytes, SHA-256 `D40FF2A84962DB8E1D531C6DB0CF61ADB27C703FB3DDE3F6997154358B927BB3`, con 159 JAR y el addon 0.1.1. ZIP Lite local sin JAR: 270,464,660 bytes, SHA-256 `784B81642AD1CE3B0D380B7BCC87ED2B07434EDDC5E90A0BBE9BD864C1F42A5F`; el canal estable le entrega 1.0.4. El Desktop contiene únicamente esos dos ZIP KxCraft.
- Catálogo local: 115 fichas. La única diferencia frente al HTML remoto son la ficha aprobada y sus datos. No se publicó: GitHub Contents API denegó escritura con 403 `Resource not accessible by integration`; el sitio conserva 114 fichas. CTA de descarga permanece deshabilitado.
- No se inició Minecraft ni el servidor. La prueba de juego reportada por el propietario es el respaldo de aceptación manual previo; esta entrega solo valida artefactos, hashes y publicación estática.

## Actualización vigente — CBC Camera Null Fix 0.1.1-dev — 2026-11-17

- Retiré de las carpetas activas los candidatos 0.1.0-dev que fallaron en `preApply` y `postApply`, preservándolos en `_custom_mods/kxcraft-cbc-camera-null-fix/evidence/`.
- Causa: CBC usa `@ModifyExpressionValue` de MixinExtras 0.5.0, que encola la generación del callback para `LateInjectionApplicatorExtension.postApply`; cambiar la prioridad no hace que ese callback exista durante el plugin postApply. El log muestra CBC antes del marcador de KxCraft; el callback efectivo aparece en el stack de runtime previo.
- Nuevo hook: Mixin estándar requerido, prioridad 2000, `@Inject(require=1)` en el retorno descriptor-exacto de `ServerPlayer.getCamera()`. Railways y CBC son prioridad predeterminada; la ordenación de Mixin aplica el hook después del accessor de Railways. Null vuelve al jugador; cámaras válidas no se modifican.
- Build `clean build --offline`: PASS, 30 aserciones JVM/ASM. JAR 3,766 bytes, SHA-256 `586DEE4E8D26D8C91BFCDC9BBAF9FEA8C0A3D2A0E0831538A99F7F34258A2D40`.
- Instalado y SHA verificado en Prism `KxCraft-FINAL/.minecraft/mods/` y `server/mods/`. No se inició cliente/servidor; falta que el propietario compruebe el arranque manual. Packwiz, distribución, JARs de terceros y mundo siguen intactos.

## Historial — CBC Camera Null Fix 0.1.0-dev que falló en `postApply` (superado por 0.1.1-dev) — 2026-11-17

- El primer candidato (`9D6DA011…787C74E8`) falló al iniciar porque buscaba el callback sintético de CBC dentro de `preApply`, antes de la pasada de inyección de Mixin. La identidad del callback era correcta; el momento de inspección era prematuro.
- El plugin ahora valida el target en `preApply` y parchea/verifica de forma fail-closed en `postApply`. Build `clean build --offline` PASS; 31 aserciones JVM/ASM.
- Candidato: `_custom_mods/kxcraft-cbc-camera-null-fix/build/libs/kxcraft-cbc-camera-null-fix-0.1.0-dev.jar`, 9,023 bytes, SHA-256 `E2FCAB383936DD1EBAC2FA33ECD29BED4AC492DE062B58CB0AF00E530F7196B7`.
- Instalado con hash coincidente en el perfil Prism `KxCraft-FINAL` y `server/mods/`. El candidato anterior se preservó en `_custom_mods/kxcraft-cbc-camera-null-fix/evidence/failed-application-20261117-153946/`.
- No se inició Minecraft ni el servidor; no hubo prueba runtime del candidato corregido. Packwiz, modpack, distribución y mundo no se modificaron. Próximo paso: prueba manual de arranque/carga por el propietario; revisar el log si aparece otro error.

## Estado vigente — distribución oficial 2026-11-17

- Packwiz 1.0.3 está publicado: 164 entradas, release PUBLISHED y hashes remotos de pack.toml e index.toml verificados. CustomNPCs MarkData Fix, SHA-256 `788B72EEC12A7C9EFA48D56FE38456F4708F0DAF8942ECCA0456E65F1AF7C2DF`, está instalado en el perfil cliente y en `server/mods`, y se administra con Packwiz. No se inició el servidor durante esta entrega.
- I'm Fast 1.0.3 está únicamente en `server/mods`, SHA-256 `59BEF0451A2045CC357B601FB1FF88DA60E761867B1FD6EEAFF63FA215B51C8B`; ausente de perfil cliente, `modpack/mods` y Packwiz. Inspección estática pass; carga runtime pendiente.
- Sitio público: https://francho2002.github.io/kxcraft/; 114 fichas, siete categorías. Commit `9dfffe738e0f85bbe9a39fb29644fa7e4e43c099`, Pages run `44009652608` success. MarkData Fix e I'm Fast figuran. CTA de ZIP apagado; no hay ZIP público.
- ZIP completo local actualizado: `C:\Users\panch\OneDrive\Desktop\KxCraft-Private-3Players-AutoUpdate-Maps-Configs-DH-Jade-FINAL-20261117.zip`, 947,747,297 bytes, SHA-256 `d3d5be7b69ab9950b1b0b83b8b0a9e482b8d0cd3a592524ce204623d49f60a7d`; contiene 158 JAR. KxCraft Lite: `C:\Users\panch\OneDrive\Desktop\KxCraft-Lite-Maps-Configs-DH-Jade-FINAL-20261117.zip`, 270,464,660 bytes, SHA-256 `784b81642ad1ce3b0d380b7bcc87ed2b07434eddc5e90a0bbe9bd864c1f42a5f`; cero JAR. Ambos conservan Packwiz 1.0.3 y el prelaunch.
- Ambos ZIP siembran 44 archivos FTB sin cambios, cuatro configuraciones de cliente y una SQLite de Distant Horizons de 205,422,592 bytes. El snapshot coherente tiene SHA-256 `9306108007d9b5107ece7e0065857841f3f250ad6153a6717b7779560e62eb49`; se instala solamente si el destino falta y no está en Packwiz. El ID exacto usado por la sesión DH de `mc.kabbix.com` fue `6e0hov97iecve@minecraft@@overworld`; el ID derivado estáticamente `ir72528hfo692@minecraft@@overworld` sigue sin explicación y no se consideran intercambiables. En la sesión registrada DH emitió un error al cerrar/reabrir su nivel; la caché requiere confirmación visual manual.
- Jade 15.10.6: el perfil propietario conserva su tema `jade:dark` y `overlaySquare=false`, con posición `overlayPosX=0.01`, `overlayPosY=0.99`, `overlayAnchorX=0.0`, `overlayAnchorY=0.0`. El valor predeterminado se siembra en las instancias nuevas y se migra solo a destinos inexistentes; no pisa preferencias existentes.
- Validación: ambas pruebas del sembrador pasaron 30 aserciones en PowerShell 7.6.9 y Windows PowerShell 5.1; builder Packwiz PASS; SQLite `integrity_check=ok`; los 44 registros FTB son idénticos a los del ZIP previo. No se inició Minecraft, Prism ni servidor y no se publicó ningún ZIP. Detalle: `docs/distribution/DH-JADE-INITIAL-SEED-20261117.md`.
- No se iniciaron Minecraft, Prism ni servidor. Las secciones fechadas debajo son históricas; usar este bloque como estado actual.

## Histórico — CustomNPCs MarkData aún no instalado al 2026-11-16

- El JAR CustomNPCs de servidor, modpack y perfil `KxCraft-Lite` coincide: SHA-256 `06EDF28BB7B1887FA67EEF6B3FA5DB7A969BBBD4647CFE3DB8838C68B11A3211`.
- El fallo del 16-11 a las 15:03:26.416 fue `ConcurrentModificationException` en `HashMap.computeIfAbsent` de `MarkData.get`, durante guardado NBT de un Vex agregado desde un template durante features. Se preparó un addon que añade solo `ACC_SYNCHRONIZED` a ese método bajo contrato estricto.
- `clean build --offline` pasó con 203 aserciones JVM/ASM. Candidato: `_custom_mods/kxcraft-customnpcs-markdata-fix/build/libs/kxcraft-customnpcs-markdata-fix-0.1.0-dev.jar`, SHA-256 `788B72EEC12A7C9EFA48D56FE38456F4708F0DAF8942ECCA0456E65F1AF7C2DF`.
- Prueba local autorizada, separada de instalaciones habituales: servidor de prueba bajo `_custom_mods/kxcraft-customnpcs-markdata-fix/runtime-smoke-20261116/`, con `world-normal` copiado y listener solo en `127.0.0.1:25574`; instancia Prism separada `KxCraft-MarkData-Test-20261116`. El candidato exacto está solo en los mods de ambas copias.
- Servidor llegó a `Done (12.019s)` y CustomNPCs registró permisos. En este arranque no se cargó `MarkData`; la aplicación Mixin está confirmada en el runtime aislado previo con probe. No hubo aún conexión ni vuelo manual; CME/Error upgrading chunk ausentes solo durante inicio. La generación del escenario sigue sin probarse.
- Servidor de prueba queda activo para vuelo manual del propietario. No se alteraron `server/mods`, `modpack/mods`, perfil `KxCraft-Lite`, Packwiz, servidor habitual ni mundo original. Informe: `docs/distribution/CUSTOMNPCS-MARKDATA-LOCAL-TEST-20261116.md`.
- NBT y resto del código de CustomNPCs permanecen sin cambios; las listas/valores mutables posteriores a `get()` no quedan globalmente sincronizados. Informe técnico del candidato: `docs/distribution/CUSTOMNPCS-MARKDATA-FIX-20261116.md`.

## DirectAuth: última ubicación de ingreso — 2026-11-16

- Corregida la fuente local `_custom_mods/DirectAuth-login-work`: DirectAuth devuelve la posición inmediatamente después de `PlayerStateManager.switchPlayer`, antes de solicitar `/login`; autenticar o registrarse ya no teletransporta.
- `gradlew.bat jar --offline --no-daemon` pasó. Candidato `server/_staging/directauth-last-location-20261116/directauth-neoforge-1.21.1-1.3.1.jar`, SHA-256 `0E562A534EF3F5EDF6094311F779B1C10E467437594B8063413CFE11B76E92BF`.
- Instalado en `server/mods/directauth-neoforge-1.21.1-1.3.1.jar`, SHA-256 `0E562A534EF3F5EDF6094311F779B1C10E467437594B8063413CFE11B76E92BF`; el JAR anterior fue preservado en `server/_desechos/directauth-before-last-location-20261116/`. El servidor quedó apagado y el comportamiento de login aún requiere verificación runtime al próximo inicio.
- Evidencia y alcance: `../distribution/DIRECTAUTH-LAST-LOCATION-20261116.md`.

## Sitio público — directorio único — 2026-11-16

- El único sitio activo es `web/public/`, con `index.html`, `assets/site.css` y `assets/app.js`. La fuente HTML, el catálogo de compilación y la configuración están fuera del sitio, bajo `data/`.
- `tools/build_public_site.ps1` ahora genera directamente dentro de `web/public/`; `dist/public-site-preview/` fue movido a `_desechos/public-site-preview-before-single-folder-20261116/` y dejó de ser una segunda salida activa.
- `dist/modpack-visual-catalog/index.html` es el catálogo visual completo del modpack generado desde el `index.html` raíz, con datos de mods cliente/servidor/both-side y datapacks. Se reorganizó sin alterar su contenido.
- El sitio conserva 112 fichas en siete categorías y mantiene deshabilitada la descarga del ZIP. No se publicó ningún cambio.
- No se genera `CNAME`: `mc.kabbix.com` sigue sirviendo Kabbix; el sitio conserva la URL de GitHub Pages. Decisión: `docs/decisions/0009-single-public-site-directory.md`.
- El build se regeneró después de consolidar las rutas. No se ejecutaron suites de prueba en este ciclo.

## Organización del checkout — 2026-11-16

- Se movieron seis fuentes de mods personalizados a `_custom_mods/`; el detalle y los estados Git preservados están en `_custom_mods/README.md` y `docs/distribution/CHECKOUT-HOUSEKEEPING-20261116.md`.
- El staging histórico externo se preservó bajo `_desechos/KxCraft-public-release-staging-20261116/`. El instalador anterior y `1. Leeme.txt` están en `_desechos/housekeeping-20261116/`.
- Los cuatro informes del borrador de distribución antiguo están en `_desechos/legacy-distribution-docs-20261116/`; el estado JSON de Packwiz se queda en raíz porque lo usan herramientas existentes.
- `packwiz-client/` permanece en su sitio porque sigue siendo la fuente activa de los manifiestos del cliente. No se alteraron JAR, servidor, mundos, perfil, ZIP Lite, sitio, índice ni Packwiz.

## Catálogo web local actualizado a 112 fichas — 2026-11-16 (estado anterior a la consolidación)

- La fuente editorial anterior y el preview histórico tenían 112 fichas en siete categorías, seis mods añadidos y Carry On retirado. Incluye Paragliders, los tres complementos jugables de Sable, Camera Mod y Yours Truly. El preview se archivó tras la decisión de directorio único.
- El catálogo genera desde `data/distribution-client-inventory-v2.json`, cotejado con Packwiz 1.0.2 y con los 165 JAR físicos del perfil (163 cliente + 2 exclusiones server-only). SHA-256 del inventario v2: `2d6bc6ccca6365be547fdf663d56989e8ef8cc0ab4c6a02a555e4c7474493c43`. El baseline v1 de 160 JAR permanece intacto como historia.
- Generador, builder, validador PowerShell, tests Node de interacciones y `node --check` pasaron. El sitio remoto sigue con 107 fichas: no se hizo commit, push ni despliegue. Informe: `docs/distribution/PUBLIC-CATALOG-UPDATE-20261116.md`.

## Packwiz 1.0.2: seis mods agregados — 2026-11-16

- Se añadieron Paragliders 21.1.5, Sable: Ragdoll Corpse 0.4.0, Sable: Ragdolls Reactions 0.8.0, Sable: Ragdolls 0.8.1, Camera Mod 1.21.1-1.0.22 y Yours Truly 1.0.1 al perfil cliente fuente y a `server/mods`. Los seis JAR tienen SHA-256 verificado en ambos destinos y en el staging; no se reemplazó ningún archivo.
- Publicado Packwiz 1.0.2: 163 mods/163 entradas, seis altas y ninguna baja/cambio de hash en las 157 entradas anteriores. Commit `c684e1e3075437b85465a2e581332488e9a4defc`; GitHub Pages Action `43807408423` success. `release.json` remoto está en `PUBLISHED`; el verificador remoto confirmó hashes de pack/index y los seis metafiles nuevos.
- `Verify-RequestedModPayloads-20261116.ps1` descargó las seis fuentes oficiales HTTPS y confirmó tamaño y SHA-256 de contenido completo: 6/6 PASS.
- `Test-Publicar-KxCraft.ps1` corrió con Windows PowerShell 5.1: 34 aserciones PASS de regresión del administrador.
- El índice 1.0.1 usado como baseline tenía 157 entradas. El número histórico de 170 corresponde a una versión anterior del artefacto y no describe el canal 1.0.1; no se perdieron entradas al pasar a 1.0.2.
- Prism activo no fue editado directamente; Packwiz aplicará las altas en el siguiente prelaunch. Los JAR ya están en `server/mods`, pero no se inició el servidor. Debe arrancarse/reiniciarse para cargarlos antes de conectar clientes.
- Versiones y dependencias verificadas estáticamente para 1.21.1/NeoForge; no se inició Minecraft/cliente/servidor ni se hizo prueba runtime. Informe: `docs/distribution/ADD-MODS-20261116.md`.

## Packwiz 1.0.1: retirar Carry On y revisión del stop — 2026-11-16

- Se publicó el retiro de `carryon-neoforge-1.21.1-2.2.6.13.jar` como snapshot 1.0.1: 157 mods/157 entradas, Carry On ausente del índice. Commit `542ce28d5a7f2a5ca80bafa3ea79cb832ee92e3e`; Pages Action `43801683615` terminó `success`. `release.json`, `pack.toml` e `index.toml` fueron descargados por HTTPS; la huella del pack coincide y el índice no contiene Carry On.
- Las copias cliente fuente y servidor se archivaron sin cambios en `_desechos/carryon-removal-20261116/`; ambas tienen SHA-256 `d4f9576b6593db9486a89d35c1d84c31ee89141d99dbae2aa470350ab53c4e09`. La metadata identifica Carry On 2.2.6 como requerido cliente y servidor y contiene networking; servidor apagado durante el movimiento.
- La instancia Prism `KxCraft-Lite` se dejó intacta antes de la prueba: tenía 158 registros administrados y el Carry On exacto. Luego Francho confirmó que la actualización funcionó y Packwiz lo retiró de su perfil. El agente no ejecutó el prelaunch/Minecraft en esa instancia.
- `Test-Publicar-KxCraft.ps1`: 34 aserciones PASS en Windows PowerShell 5.1, incluyendo altas/bajas, retirada real del helper sobre una instancia fixture, preservación de config personal, rollback y resultado limpio de publicación. El administrador informó un error local después del despliegue por salidas diagnósticas filtradas; se corrigió el helper local y se restauró `published-state.json` a partir del candidato publicado y validado. La revisión posterior detectó 0 cambios y 157 sin cambios.
- La suite larga antigua `Test-Private3PlayerPackwizUpdates.ps1` no corrió porque falta su ZIP/seed histórico en la ruta configurada; la comprobación runtime del propietario confirmó la retirada en el perfil real.
- `server/logs/latest.log`: el stop del 16-11-2026 guardó todas las dimensiones a `00:44:32.430`. SuperChunk aparece esperando 868 chunks y en la ruta de lectura C2ME usada por escaneos de Distant Horizons, que luego terminan con cancelaciones/`Failed to scan chunk` hasta `00:45:03.704`. Puzzles Lib solo emite descargas INFO de configs en el extracto. Evidencia correlacional: SuperChunk participa en errores de scan durante shutdown; no prueba que sea la causa única del cierre tardío. Servidor sigue apagado.
- Informe: `docs/distribution/REMOVE-CARRYON-UPDATE-20261116.md`.

## Servidor incluido, GUI scale y Distant Horizons — 2026-11-16

- El `servers.dat` de `modpack/client-defaults/servers.dat` y el del ZIP Lite se copiaron byte por byte del perfil del propietario después de que agregara KxCraft. Contienen solo `KxCraft` → `mc.kabbix.com`, 66 bytes, SHA-256 `d1bb4fc009f4b1543028b81913c07171a7c86d483e79290f2528197baddf7309`. El builder valida NBT comprimido o sin comprimir.
- Default fuente de GUI pasó de `guiScale:2` a `guiScale:3`; Lite y ZIP completo validan ese valor. El perfil ya mostraba 3 en disco; quedó intacto. No se inició Minecraft para validar visualmente la escala.
- Distant Horizons cliente y seed inicial: `lodChunkRenderDistanceRadius=384` (6144 bloques de radio), desde 256. Los límites locales de generación/sync permanecen 4096 chunks. Más radio dibuja LOD existentes/sincronizados, no precarga terreno inexplorado; caché de otra clave de mundo continúa excluida. El servidor no se modificó y la sincronización fuera de su rango no se verificó runtime.
- Nuevo Lite: `C:\Users\panch\OneDrive\Desktop\KxCraft-Lite.zip`, 74.648.385 bytes, SHA-256 `bd37189b597854cd00aeb90c930f9c9ebe1f51546b701937e6084633c4084b4b`, 53 entradas, cero JAR de mods. Anterior preservado como `KxCraft-Lite-before-profile-serversdat-20261116.zip`.
- Informe: `docs/distribution/LITE-SERVERS-GUISCALE-DH-20261116.md`. Servidor Minecraft no iniciado ni modificado.

## Avisos de chat en KxCraft Lite — 2026-11-15 (estado actual)

- Causa comprobada en el perfil Prism `KxCraft-Lite`: `create_avionics-client.toml` tenía `announceUpdates=true`; `CustomNpcs.cfg` tenía `EnableUpdateChecker=true`; faltaban `.minecraft/.analoglib/bin/ffmpeg.exe` y `yt-dlp.exe`. `dependencyWelcomeScreen=false` por sí solo solo oculta el asistente, no proporciona los ejecutables que AnalogLib detecta.
- Corrección fuente y ZIP: ambos avisos de actualización quedaron apagados en los configs de `modpack/`, y el ZIP Lite ahora incluye FFmpeg/yt-dlp locales bajo `.minecraft/.analoglib/bin/`. La guía de login del servidor no fue modificada.
- ZIP Lite actualizado: `C:\Users\panch\OneDrive\Desktop\KxCraft-Lite.zip`, 74.648.476 bytes, SHA-256 `fc2e48c5fde9870d60f456a5aa936b9044f74f468317a68a7a30355f1bf67aa5`, 53 entradas y cero JAR de mods. El anterior se preservó como `KxCraft-Lite-before-chat-notice-fix-20261115.zip`.
- `build_kxcraft_lite_zip.ps1` completó en Windows PowerShell 5.1; validó configs, hashes de dependencias, recursos incluidos, ausencia de JAR de mods y el prelaunch PS 5.1. No se hizo prueba de Minecraft.
- Tras confirmar el cierre de Minecraft, el perfil instalado recibió `announceUpdates=false`, `EnableUpdateChecker=false` y ambos ejecutables AnalogLib. La comparación con respaldos verificó que solo cambiaron esos booleanos en las dos configuraciones. Respaldos en `C:\Users\panch\OneDrive\Desktop\KxCraft\_desechos\client-quiet-notices-20261115\`. No se inició el juego para comprobar el chat; el servidor seguía activo y no se modificó.
- Informe: `docs/distribution/LITE-QUIET-CHAT-NOTICES-20261115.md`.

## Defaults silenciosos de instalación nueva — estado anterior, supersedido — 2026-11-15

- ZIP Lite definitivo: `C:\Users\panch\OneDrive\Desktop\KxCraft-Lite.zip`, 12.414.970 bytes, SHA-256 `e6afb29b28899773eec4c2edf70c127f0f173295bb438dca4fb347eb75ff4569`; 49 entradas, sin JAR de mods. El ZIP Lite anterior se conserva como `KxCraft-Lite-before-no-prompts-20261115.zip`.
- El constructor copia `modpack/client-defaults/options.txt`, con `narrator:0`, `onboardAccessibility:false`, `lang:es_ar`, FOV `1.0` y `skipMultiplayerWarning:true`. Minecraft 1.21.1 verificado localmente agrega `AccessibilityOnboardingScreen` cuando `onboardAccessibility` es true; el valor false evita esa pantalla.
- El constructor añade `modpack/config/rocketnautics-client.toml`, con `hasShownWorldBorderWarning=true`, ausente en el ZIP base. Esto evita el primer aviso de límite de mundo de Cosmonautics/Sable en la instancia nueva.
- El perfil instalado `KxCraft-Lite` ya tenía `narrator:0`, `onboardAccessibility:false` y el TOML Cosmonautics con el aviso marcado como visto; no se modificó. El ZIP completo fuente también quedó intacto.
- Construcción y verificación estructural PASS; scripts parseados con Windows PowerShell 5.1. No se inició Minecraft/Prism/servidor, por lo que la supresión se acredita por los valores y bytecode, no por una sesión jugable.
- Informe: `docs/distribution/LITE-SUPPRESS-COSMONAUTICS-AND-ACCESSIBILITY-20261115.md`.

## KxCraft Lite — instalación Packwiz desde cero — evidencia heredada del ZIP anterior — 2026-11-15

- ZIP final privado: `C:\Users\panch\OneDrive\Desktop\KxCraft-Lite.zip`, 12.411.717 bytes, SHA-256 `57ae3c64a929ebc9ce954f9e4eae04941234983099b9b13d23f097f370281feb`. ZIP Lite de 48 entradas, sin los 158 JAR de mods; conserva los dos JAR de herramienta Packwiz, configuraciones iniciales, cuatro shaders, resourcepack de flores, `servers.dat` con KxCraft y payload inicial FTB.
- Se partió del archivo privado verificado `KxCraft-Private-3Players-AutoUpdate-NoPopups-20261115.zip` (SHA-256 `3b2700d67fd301fc2156d0f6fc771ab90019660bedef58cc4e0bcd03719fb7ab`), porque el ZIP con el nombre exacto indicado no existía. La base completa no se modificó. El Lite anterior quedó conservado en `KxCraft-Lite-before-Java21-fallback.zip`.
- La fuente canónica del prelaunch es `tools/distribution/KxCraft-PrivateSeed-PreLaunch.ps1` (SHA-256 `dd3df18f2ae539740b21a5b2dbe7b32522fe89a01dce4f90350efbbe19e713c1`). No consulta `$LASTEXITCODE`; ejecuta Packwiz con `Start-Process -Wait -PassThru`, valida códigos y hashes, y ante `INST_JAVA` inválido usa `instance.cfg` o Java 21 administrado por Prism. La instancia portable no incluye un `JavaPath` específico de este equipo.
- Instancia temporal limpia, `mods/` ausente al inicio: Windows PowerShell 5.1 ejecutó el prelaunch con `INST_JAVA` apuntando a la carpeta Prism y descargó por HTTPS los **158/158** JAR. Nombre/tamaño/SHA-256 comparados independientemente con la base completa: **158/158 PASS**. Salida 0.
- Segunda ejecución: salida 0, cero JAR descargados. Al borrar AppleSkin: una descarga y reparación. Al truncar Aeronautics Camera Sync: una descarga, bytes corruptos conservados como `.backup` fuera de `*.jar`, SHA esperado restaurado. El tile FTB y un archivo de configuración personal de prueba sobrevivieron.
- `Test-PrivateSeedPowerShell51.ps1`: PASS con fallback Java 21 administrado y rechazo cuando no hay Java disponible. `Test-KxCraftCorruptModQuarantine.ps1`: seis aserciones PASS. `Test-Private3PlayerPackwizUpdates.ps1`: 184 aserciones PASS. No se inició Prism GUI, Minecraft o el servidor; no se interrumpió una respuesta HTTP activa.
- FTB: se sembraron 20 archivos solo al faltar y tres configs iniciales. Config DH apunta a `mc.kabbix.com`; la caché LOD DH se excluyó porque pertenece a otra clave de mundo. No se modificó Packwiz público, GitHub, el perfil activo, servidor, mundos ni `mc.kabbix.com`.
- Informe: `docs/distribution/KXCRAFT-LITE-INITIAL-INSTALL-20261115.md`; construcción: `tools/distribution/build_kxcraft_lite_zip.ps1`.

## Valores iniciales silenciosos del cliente — estado original, reemplazado para nuevas instancias — 2026-11-15

- Perfil Prism activo `KxCraft-AutoUpdate-FINAL`: `lang:es_ar`, FOV `1.0` (Quake Pro), `onboardAccessibility:true`, `narrator:0` y `skipMultiplayerWarning:true`. Se preservaron las demás opciones. Copias originales en `_desechos/client-first-run-settings-20261115/`.
- AnalogLib: prompt de herramientas opcionales oculto con `dependencyWelcomeScreen=false`; no se descargó FFmpeg/yt-dlp. Vista: `ffmpeg_enabled=false`, evita su primer aviso y deja desactivado el backend Wave Gate FFmpeg. Camera Sync 1.4.0 usa schema 5; tanto modpack como ZIP contienen ese schema vigente.
- ZIP privado para los otros jugadores: `C:\Users\panch\OneDrive\Desktop\KxCraft-Private-3Players-AutoUpdate-NoPopups-20261115.zip`, 753,047,411 bytes, SHA-256 `3b2700d67fd301fc2156d0f6fc771ab90019660bedef58cc4e0bcd03719fb7ab`; 206 entradas, 158/158 JAR originales verificados y cuatro defaults añadidos. No publicado.
- Error de entrada: Analog Audio registra parlantes/walkie-talkies solo si detecta Voice Chat. Por petición del propietario, `voicechat-neoforge-1.21.1-2.6.22.jar` se movió desde `server/mods` a `server/_desechos/voicechat-removed-20261115/` (SHA-256 conservado `63116a4d21bd57221482d971dd85822f7c723c210b60411670cdb0aa26873cac`). No había proceso/listener de servidor y el log confirmó guardado de todas las dimensiones antes del bloqueo PuzzlesLib. El servidor permanece apagado; el siguiente inicio y la conexión aún requieren verificación.
- Informe: `docs/distribution/PRIVATE-FIRST-RUN-QUIET-DEFAULTS-20261115.md`.

## Prelaunch recupera Java desde `instance.cfg` si Prism entrega ruta inválida — 2026-11-15 (vigente)

- El error del perfil activo no era un bootstrap ausente: el JAR oficial estaba presente y con hash correcto. El prelaunch recibió la raíz `C:\Users\panch\AppData\Roaming\PrismLauncher` como `INST_JAVA`; el `JavaPath` real de la instancia apunta a `javaw.exe`.
- Fuente canónica y copia de `KxCraft-AutoUpdate-FINAL\.minecraft`: SHA-256 `a576201ac6245651e246d604a3ce8ab4fef33b34bff41c0fe3536ea4dd38b954`. Si `INST_JAVA` no es un archivo `java.exe`/`javaw.exe`, el script usa y valida el `JavaPath` de `instance.cfg`; si tampoco sirve, bloquea con código 12.
- Ejecución real del prelaunch mediante Windows PowerShell 5.1, reproduciendo `INST_JAVA` como la carpeta Prism: Packwiz validó 158/158 archivos sembrados, sin payloads de mods, y el prelaunch terminó en código 0. El sembrador copió 20 datos FTB y tres configuraciones cliente y guardó el marcador local. Minecraft no se inició.
- `Test-PrivateSeedPowerShell51.ps1`: PASS. `Test-Private3PlayerPackwizUpdates.ps1`: 184/184 PASS, con los prelaunch de su fixture ejecutados con `INST_JAVA` inválido y `JavaPath` válido.
- ZIP actualizado para los otros dos jugadores: `C:\Users\panch\OneDrive\Desktop\KxCraft-AutoUpdate-FINAL-JavaPathFix-20261115.zip`, 753,042,419 bytes, SHA-256 `17c4258d6df87d986aaa9a4d2fd306792c47c301a74c8f7a6f2398b102b76e65`; 202 entradas y 158/158 hashes de mods correctos. El ZIP anterior se conserva.
- Informe: [PRELAUNCH-INSTJAVA-FALLBACK-20261115.md](../distribution/PRELAUNCH-INSTJAVA-FALLBACK-20261115.md). No se inició el juego/servidor ni se publicó o hizo commit/push. Prism GUI ya estaba abierta y no se operó; se actualizó únicamente el script de prelaunch del perfil.

## Histórico — ZIP privado con mapa/configuración inicial — 2026-11-15 (supersedido por la actualización DH/Jade del 2026-11-17)

- ZIP derivado para los otros dos jugadores: `C:\Users\panch\OneDrive\Desktop\KxCraft-Private-3Players-AutoUpdate-Maps-Configs-20261115-FINAL.zip`, 753,045,451 bytes, SHA-256 `de4b1365f531427759418ac9b25ad6a68ae7ea891186020c74e602e4c4a971c2`. Se conserva intacto el ZIP base anterior. No copiar el candidate inicial sin sufijo `FINAL`: quedó marcado inválido/supersedido.
- Conserva los 158 JAR originales exactos y añade 20 tiles/metadatos de FTB Chunks para el TeamManager UUID del `world-normal`, más `DistantHorizons.toml`, `ftbchunks-client.snbt` y `ftblibrary-client.snbt` como configs iniciales. El helper corre tras Packwiz, valida SHA-256, copia solo si falta el destino, deja un marcador de una sola aplicación y no administra estos archivos mediante Packwiz.
- La base cliente LOD de Distant Horizons no se incluye: su clave `6e0hov97iecve` no coincide con la clave del seed de `world-normal` (`ir72528hfo692`). Su integridad SQLite es correcta, pero no es el mundo correcto. La config DH sí fija `IP_ONLY` para `mc.kabbix.com`.
- `Test-PrivateInitialClientState.ps1`: 20 PASS bajo Windows PowerShell 5.1. `Test-Private3PlayerPackwizUpdates.ps1`: 184 PASS, incluidas dos pasadas reales del prelaunch PS 5.1 y comprobación de los 158 JAR sin payloads. `Test-PrivateSeedPowerShell51.ps1`: PASS. ZIP: 202 entradas, 158/158 mods y 23/23 payloads con hash exacto.
- No se modificó la instancia Prism ya instalada, el servidor, mundos, Packwiz, el sitio, los manifiestos públicos ni `mc.kabbix.com`. No se lanzó juego/servidor, commit, push ni publicación. Detalle y limitaciones en [informe](../distribution/PRIVATE-INITIAL-MAP-CONFIG-SEED-20261115.md).

## Corrección del prelaunch PowerShell 5.1 — 2026-11-15 (vigente)

- Causa corregida: el prelaunch leía `$LASTEXITCODE` bajo `Set-StrictMode -Version Latest` después de invocar `javaw.exe`; en una sesión nueva ese programa no define la variable. La copia instalada fallaba antes de iniciar el actualizador. Detalle y evidencia en [informe de corrección](../distribution/PRELAUNCH-LASTEXITCODE-FIX-20261115.md).
- Los prelaunch canónicos de distribución y Packwiz usan ahora `Start-Process -Wait -PassThru` y capturan inmediatamente `Process.ExitCode`; los errores de PowerShell y los códigos no-cero siguen bloqueando la ejecución.
- La fuente canónica, la copia de la instancia Prism instalada y el script empaquetado coinciden en SHA-256 `0ccf609158a935cf96ac43a2b3a7dec84567817e2f3929fa5423c8346a4405e9`.
- Con Windows PowerShell 5.1, el comando y las variables efectivos del prelaunch de Prism devolvieron código 0 contra el manifiesto público. Packwiz validó 158/158 JAR ya sembrados sin solicitar payloads. Una prueba negativa real propagó código 2 del ejecutable y bloqueó con salida 12 y diagnóstico concreto.
- ZIP privado corregido: `C:\Users\panch\OneDrive\Desktop\KxCraft-Private-3Players-AutoUpdate-Final.zip`, 751.345.553 bytes, SHA-256 `84c8b56cd3489cba13c30792718eb30eac8e010c388d3bff35de27c1c8293904`. Contiene 158 JAR originales intactos. Reemplaza el ZIP de 751.344.282 bytes con SHA `98838b9117f67a38d07823b42d4c2b55307e95787566966a4d0190990c7f408d` como candidato privado vigente.
- No se inició Minecraft, Prism GUI ni el servidor; no se cambiaron manifiestos públicos, `release.json`, web, mods, mundos ni `mc.kabbix.com`. No hubo commit ni push. El ZIP sigue privado.

## Administrador permanente de actualizaciones — 2026-11-15

- Implementado `tools/distribution/Publicar-KxCraft.ps1` con menú 1 revisar, 2 preparar, 3 publicar, 4 salir; es compatible con Windows PowerShell 5.1. La guía está en `docs/distribution/UPDATE-MANAGER.md`.
- Se cotejó el perfil real: 158 JAR cliente, DataPatched y WorldEdit excluidos por nombre+SHA exactos, sin cambios frente al snapshot `1.0.0`. El canal remoto continúa `PUBLISHED`; branch observado `0b50dd4478009386707ef5e9d839abb4bc826b77`. No se preparó ni publicó una versión nueva.
- El validador Pages dejó de exigir recuentos, versión y commit fijos; deriva mods, entradas y proveedores del candidato, y conserva los requisitos de hashes, orígenes permitidos, URLs inmutables, archivo privado, runtime fijado y gate. El workflow remoto comprobado despliega solo `site/` y ejecuta el validador.
- Regresión `Test-Publicar-KxCraft.ps1`: 30 aserciones PASS en Windows PowerShell 5.1, con múltiples actualizaciones, alta/baja, no-op, 159.º mod, exclusions server-only, lado cliente fail-closed, verificación de hash sobre transporte fixture completo/interrumpido (simulado), hashes incorrectos, preservación de archivos personales y rollback fixture.
- No hubo commit, push ni publicación; el checkout canónico local continúa sin `.git`. No se inició Minecraft, Prism ni servidor; no se cambió ZIP, sitio, servidor ni `mc.kabbix.com`.
- Verificaciones finales y límites: [handoff vigente](HANDOFF.md) y [guía del administrador](../distribution/UPDATE-MANAGER.md).

## Cierre de Copycats+ y canal Packwiz — 2026-11-15 (estado vigente)

- Copycats+ local exacto, `copycats-3.0.9+mc.1.21.1-neoforge.jar`, fue publicado en `Francho2002/kxcraft` en el commit `d878793f83283257c038e54d7b0a1bac0bf2e37d`; SHA-256 remoto y del perfil: `8649a23c36deca5c67cf916de58f756413581de3664c4ea99fecdee4359763b6` (1.800.584 bytes). No se sustituyó por el JAR oficial.
- La comparación con el release oficial 3.0.9 confirmó que el cambio funcional local elimina el selector inválido `copycats:copycat_catwalk` de `copycat_catwalk.json` para Sable; el issue upstream #437 describe el ID de bloque correcto. Los demás cambios de recursos son normalizaciones de JSON/newlines; el bytecode auxiliar `PlatformMethods` conserva el mismo contenido con su paquete generado. La comparación es estática, no una prueba Minecraft.
- El snapshot Packwiz de 158 mods está publicado y su `release.json` remoto dice `PUBLISHED`. Commit del snapshot/workflow `0b50dd4478009386707ef5e9d839abb4bc826b77`; Pages action `43734123926` terminó `success`. `pack.toml` SHA-256 `7baacd6237e26edf7e8528bc2f9fbe015f69e5df77dcee8469bd95bd6f47d6e8`; `index.toml` SHA-256 `22277d0ec275592f518455fd585b02c06f55397f9f0030e4319532b4824481cf`. El snapshot contiene 20 URLs raw GitHub inmutables, 123 URLs directas Modrinth y 15 CurseForge; no tiene placeholders ni fuentes sin resolver.
- ZIP privado de esa primera generación: `C:\Users\panch\OneDrive\Desktop\KxCraft-Private-3Players-AutoUpdate-Final.zip`, 751.344.282 bytes, SHA-256 `98838b9117f67a38d07823b42d4c2b55307e95787566966a4d0190990c7f408d`; fue supersedido por la corrección del prelaunch documentada arriba. Contenía los 158 JAR originales, bootstrap Packwiz v0.0.3 e instalador oficial Packwiz v0.5.14.
- Validación del ZIP: 177 entradas, 158/158 SHA-256/tamaños correctos; sin mundos, datapacks, caches de mapas ni archivos server-only. Suite de actualizaciones: 184 aserciones PASS; dos prelaunch reales del ZIP bajo Windows PowerShell 5.1 contra el canal publicado, no-download para los mods sembrados, reparación remota de AppleSkin y Copycats+ por URL/hash, y fixtures de update/add/no-op/remove/conflicto con archivos personales preservados. Loopback completo: 158/158 instalados, segunda pasada 0 payloads. Política de fuentes: 48 PASS.
- El ZIP sigue privado y no se subió a GitHub; el CTA web permanece deshabilitado. No se abrió Prism ni Minecraft, no se inició el servidor y no se modificó `mc.kabbix.com`, mundos, CMI ni JAR del perfil.
- Informe vigente: `docs/distribution/DISTRIBUTION-V1-COPYCATS-FINAL-20261115.md`. Los estados de retención documentales anteriores se conservan como historial, pero no describen este canal publicado.

Las secciones fechadas más abajo conservan cortes históricos. Si un estado de distribución allí difiere del cierre vigente, prevalece este bloque.



## Instancia privada completa para tres jugadores — 2026-11-14

- ZIP externo al checkout público: `C:\Users\panch\OneDrive\Desktop\KxCraft-Private-3Players.zip`, 746.837.470 bytes, SHA-256 `42b9473ba8d984203afe1a4b5f69d1ba0a97d130f2f9bbc34af26342504a8ce8`.
- 170 entradas: 158 JAR cliente originales cotejados byte por byte con el inventario y 12 archivos Prism/config/recursos. Excluye DataPatched y WorldEdit server-only, mundos, datapacks y datos personales.
- Minecraft 1.21.1/NeoForge 21.1.265. La copia privada no ejecuta prelaunch de Packwiz; `servers.dat` tiene una sola entrada KxCraft → `mc.kabbix.com`. MakeUp UltraFast queda seleccionado y los shaderpacks y texturas Paxi están incluidos en el ZIP privado. Los derechos públicos de shaders/texturas siguen en HOLD; no hubo publicación.
- Verificación estructural y hashes PASS mediante `tools/distribution/build_private_3player_instance.ps1`. No se abrió Prism ni Minecraft, así que importación runtime no está verificada. El Packwiz público y su estado HOLD no se modificaron.
- Informe: `docs/distribution/PRIVATE-3PLAYERS-INSTANCE-20261114.md`.

## Distribución completa cliente — verificación local y estado público — 2026-11-14

- `tools/distribution/Test-FullClientPackwizLoopback.ps1` instaló los 158 JAR exactos del perfil mediante Packwiz bootstrap oficial y loopback; verificó tamaños/SHA-256, preservó un archivo personal y confirmó que la repetición sin cambios descargó cero payloads. Prueba temporal, no jugable.
- `verify_reconciled_packwiz.ps1`: 1.541 PASS; `test_prism_prelaunch_policy.ps1`: 18 PASS. Índice intacto: 158 metafiles/170 entradas.
- GitHub publica 16/158 JAR, verificados por HTTPS contra `1b179e32391fbdb0a615fcdfb003368216493777`; 28 existen en candidato privado sin publicar y 114 no tienen asset público. Los 158 metafiles aún usan `COMMIT_SHA_PLACEHOLDER`.
- Pages publica solo el sitio; el manifiesto Packwiz no está publicado. El ZIP Prism es estructuralmente importable y fail-closed, pero todavía no es entregable a jugadores.
- Los 158 JAR suman 739.096.791 bytes (704,86 MiB); tres superan 50 MB, ninguno supera 100 MB. Faltan los 142 assets restantes con disponibilidad autorizada, URLs inmutables y manifiestos públicos. Sin cambios a los originales, índice, ZIP, web, servidor, mundos o repo público.

## Segundo lote privado de redistribución — 2026-11-14

- Se preparó `distribution-v1/second-binary-batch-review-20261114/` desde las 87 filas históricas `REQUIRES_COMPLIANCE`, cotejadas por nombre, tamaño y SHA-256 con el inventario vigente y los JAR del perfil cliente: 28 `READY`, 49 `PENDING`, 10 `BLOCKED`.
- Los 28 candidatos suman 51.979.642 bytes. El paquete de revisión incorpora materiales de licencia/avisos y cuatro archivos fuente seleccionados para componentes copyleft; hashes y alcance constan en los manifiestos del candidato. Los 59 restantes están excluidos del directorio binario candidato.
- El verificador pasó 749 checks. Packwiz activo sigue intacto: 158 metafiles, 170 entradas, índice SHA-256 `a4aa6c95e20ed94557c02666174d1cd643f166c88288aa22d5f7968d78fd23be`.
- Esto es un candidato privado para revisión, no una autorización general de redistribución. `publicationAuthorized=false`, `packwizActivated=false`; sin commit/push/publicación y sin cambios a web, servidor, mundos, perfil o JAR originales. El primer lote de 16 sigue como estaba.
- Informe: `distribution-v1/second-binary-batch-review-20261114/SECOND-BATCH-REPORT.md`.

## Publicación del primer lote binario — 2026-11-14

- Publicado en `Francho2002/kxcraft`, rama `main`, commit `1b179e32391fbdb0a615fcdfb003368216493777` (fast-forward desde `ee1abce59265bc0a33d555039b1cb35bf5e3b7c1`). El árbol del commit contiene exactamente 48 archivos nuevos: 16 JAR y 32 materiales de cumplimiento.
- Los 16 JAR conservan sus nombres, tamaños y SHA-256 aprobados; los 32 materiales (licencias/avisos, fuentes y manifiestos) también coinciden byte por byte. `Test-PublishedFirstBinaryBatch.ps1`: PASS, 79 aserciones; verificó 16/16 JAR y 32/32 materiales por raw HTTPS fijado al SHA completo, y 404 para un JAR retenido.
- La prueba Packwiz con el bootstrap oficial v0.0.3 y Java 21 instaló un JAR real publicado, rechazó una actualización con SHA-256 deliberadamente incorrecto y preservó el JAR válido y un archivo personal no administrado. GitHub Pages siguió sirviendo HTML, CSS y JavaScript (HTTP 200); ZIP, Packwiz y la ruta del archivo retenido devolvieron 404.
- Antes del push se validaron los SHA-256 del candidato y de los blobs staged; el escaneo de 27 JAR/ZIP no halló rutas de secretos ni marcadores de credenciales. El commit no modificó `site/` ni workflows. La última ejecución conocida de Pages (`43647126221`) continúa en éxito; la página también fue comprobada por HTTP durante la prueba remota.
- Estado global sin cambios: Packwiz continúa HOLD (158 metafiles/170 entradas intactas; `packwiz-client/index.toml` SHA-256 `a4aa6c95e20ed94557c02666174d1cd643f166c88288aa22d5f7968d78fd23be`); `KxCraft.zip` no publicado; CMI permanece HOLD; los 142 JAR restantes siguen excluidos; allowlist activa sin habilitar. El campo `publicationAuthorized=false` del manifiesto privado describe el corte original del candidato y no se editó.
- Checkout público limpio en `main`, `origin/main` = `1b179e32391fbdb0a615fcdfb003368216493777`. No se inició Minecraft, Prism ni el servidor.

## Estado anterior — web pública simplificada antes de recibir las seis fichas — 2026-11-14

- En ese corte se separó la página simplificada del `index.html` técnico histórico de la raíz y se generó una vista previa separada. La duplicación y ese flujo quedaron supersedidos por la decisión 0009 del 2026-11-16.
- El catálogo tiene 107 fichas de mods jugables, siete categorías y 23 destacados. Su generación cruza `data/public-gameplay-mod-selection.json` con el inventario cliente reconciliado de 158 JAR. Se excluyó la biblioteca Sable porque el propietario pidió omitir librerías/APIs. El JSON público solo contiene nombre, categoría, breve descripción, destacado, icono/alt e iniciales; no expone IDs, versiones, dependencias, lados, hashes, estado de distribución, datapacks o rutas privadas.
- Se excluyen bibliotecas/APIs, dependencias técnicas, herramientas internas, datapacks y mods no presentes en el conjunto cliente seleccionado. El sitio no cambia Packwiz ni el inventario.
- La sección de instalación tiene tres pasos; usa el enlace directo aprobado a PrismLauncher-Cracked 11.1.1. El botón `KxCraft.zip` permanece deshabilitado y no se inventa una dirección de servidor.
- Se añadieron `tools/generate_public_gameplay_catalog.ps1`, `tools/build_public_site.ps1`, `tools/test_public_site.ps1` y `tools/test_public_site_behavior.mjs`. El generador verifica el hash del inventario y la URL contra `data/launcher.json`; el builder tiene allowlist; las pruebas cubren datos, CTA, pasos, filtros/búsqueda, normalización de acentos, fallback, diálogo y breakpoints.
- El repo público `Francho2002/kxcraft` fue creado únicamente con la página informativa y su workflow; el commit inicial `312d214facca337c7aeacc8280eba8349ca7bb00` contiene cuatro archivos y no incluye CNAME. GitHub Pages publica solo `site/` mediante GitHub Actions. El antiguo `site/` (189 archivos, incluyendo el candidato Packwiz/ZIP y recursos retenidos) se preservó fuera del árbol unificado con inventario SHA-256. No se modificó el gate completo de Packwiz; el paquete sigue en HOLD.
- Revisión editorial del 2026-11-14 corrigió los nombres visibles a `Hot's Aerostuff`, `Vista` e `Iris`; los tres JAR aparecen en el perfil cliente y sus fichas describen funciones visibles (piezas de Aeronautics, audiovisuales y shaders).
- Mejora de tarjetas publicada el 2026-11-14 mediante el commit `ee1abce59265bc0a33d555039b1cb35bf5e3b7c1`, único cambio `site/assets/site.css`: título/categoría apilados, wrapping seguro para nombres largos, «Destacado» más discreto, mejor espaciado y una columna hasta 480 px.
- Validación de la mejora: generador, builder, `tools/test_public_site.ps1`, suite Node de búsqueda/acentos/filtros/vacío/fallback/detalle, `node --check`, reglas de cascada/responsive y HTTP loopback PASS. El CSS remoto responde 200 y su SHA-256 `b96297ffdb5a3394980e6585a51028bc5f6c69377a479939c288ba23ab3da2cd` coincide con el commit; HTML/JS remotos también coinciden byte por byte. El servidor local temporal se cerró.
- El propietario aprobó visualmente la versión base. No se hizo una nueva revisión visual automatizada de la modificación CSS: la herramienta integrada ya había bloqueado esa inspección y no se intentó eludir el bloqueo. La legibilidad móvil está comprobada por las reglas responsive y HTTP, pero la apariencia final del cambio queda pendiente de inspección visual.
- Estado de publicación informativa: publicada en `https://francho2002.github.io/kxcraft/`. Pages confirma `build_type=workflow`, HTTPS enforced y ningún dominio personalizado. El workflow `43647126221` terminó success; `main` y `origin/main` apuntan a `ee1abce59265bc0a33d555039b1cb35bf5e3b7c1`.
- Estado DNS observado: `mc.kabbix.com` resuelve actualmente a A `186.123.147.28`, no al CNAME previsto. HTTP responde 200 con nginx y la página titulada `Kabbix - El metaverso que buscabas`; la negociación HTTPS falla desde esta estación. No se cambió DNS: ese contenido existente podría ser un servicio que el cambio reemplazaría.
- HTTP remoto devuelve 200 para HTML, CSS y JS, con SHA-256 idénticos a los blobs del commit vigente; el HTML publicado contiene 107 fichas/siete categorías, mantiene el ZIP deshabilitado y usa rutas relativas válidas en `/kxcraft/`. Búsqueda/filtros/fallback/detalle pasan la suite Node local sobre el HTML/JS exactos publicados. Rutas de Packwiz, ZIP y mods devuelven 404.
- La inspección visual automatizada de la publicación anterior sigue pendiente por el bloqueo de la herramienta. Para el CSS nuevo tampoco se declara aprobación visual automatizada. `mc.kabbix.com` sigue sin cambio: A `186.123.147.28`, HTTP sirve el sitio Kabbix existente y GitHub Pages no tiene CNAME.
- El árbol Git publicado está en `C:\Users\panch\OneDrive\Desktop\KxCraft\_desechos\KxCraft-public-release-staging-20261116\distribution-v1\public-site-repository-review-20261114\` y contiene únicamente `.github/workflows/deploy-pages.yml`, `site/index.html`, `site/assets/site.css` y `site/assets/app.js`. No contiene manifiestos, JAR, ZIP, shaders, resourcepacks, mundos ni documentos privados.
- El sitio referencia 72 iconos externos (50 `cdn.modrinth.com`, 22 `media.forgecdn.net`); la visita solicita dichas imágenes a esos hosts. Criterios y decisión en `docs/decisions/0008-public-site-playable-mods.md`.

## Checkpoint — GitHub + Packwiz probado con fixture propio — 2026-11-14

- GET HTTPS real sin redirects desde dos commits inmutables de `Francho2002/kxcraft` devolvió el CSS propio exacto: 11.700 bytes/SHA `a267b0bfde095a221f82738b6dc1bf17db58814dbf8d7737ebf932215c458604` en `312d214f...`, y 12.455 bytes/SHA `b96297ffdb5a3394980e6585a51028bc5f6c69377a479939c288ba23ab3da2cd` en `ee1abce...`.
- `Test-PackwizGitHubIntegration.ps1`: **18 PASS**, bootstrap Packwiz v0.0.3 con Java 21 en una instancia temporal; instalación real de esas URLs raw, repetición sin reescribir el payload, actualización al commit nuevo, rechazo de hash incorrecto y respuesta truncada, conservación del último archivo válido y de archivo personal no indexado. Manifiestos y fallo de red servidos solo por loopback; nada se publicó.
- El prelaunch de la instancia y su fuente canónica ahora restringen descargas a `raw.githubusercontent.com/Francho2002/kxcraft/<SHA-40>/binaries/mods/<filename>.jar`. Se corrigió la discrepancia anterior `/mods/` vs `/binaries/mods/`. ZIP Prism candidato reconstruido por esa corrección: 7 archivos, 98.842 bytes, SHA-256 `9756c5abb134120b74cc85aff41206f6463c90434296f207c799dc09872bdebb`.
- `test_prism_prelaunch_policy.ps1` PASS (18); `Test-GitHubDistributionPipeline.ps1` PASS (24); `verify_reconciled_packwiz.ps1` PASS (1.541). El manifiesto real sigue sin commit binario ni URL activa y la allowlist continúa vacía; el paquete permanece HOLD y el prelaunch no inicia Minecraft si el gate no está publicado.
- CMI sigue en HOLD: el perfil cliente (`8ad901b6…a443134`, 212.206 bytes) y servidor (`7c72d6a6…8d7425`, 290.179 bytes) son builds distintos pese a mismo mod ID/versión. No reemplazar; falta demostrar el commit fuente del build cliente.
- No se modificó la web ni el repositorio público (`main` sigue `ee1abce59265bc0a33d555039b1cb35bf5e3b7c1`); no se tocó `mc.kabbix.com`, DNS, servidor, mundos o JAR originales. Sin commit, push, release, Prism, Minecraft ni servidor.
- Informe: `docs/distribution/DISTRIBUTION-V1-GITHUB-PACKWIZ-INTEGRATION-20261114.md`.

## Estado de Distribution V1 — paquete completo sigue HOLD — 2026-11-14

- Arquitectura aprobada: un único repositorio `Francho2002/kxcraft`; Pages carga solo `site/`; cuando el gate legal lo permita, JAR autorizados podrán ir en `binaries/mods/` y Packwiz usará URLs `raw.githubusercontent.com` fijadas al SHA binario. La decisión vigente es `docs/decisions/0007-kxcraft-distribution-v1-unified-repository.md`; 0006 está supersedida.
- La web informativa ya está publicada en ese repositorio/Pages. El contenido de Packwiz sigue privado/HOLD: allowlist vacía, `publicationEnabled=false`, URLs con placeholders y cero JAR de mods en el sitio público. `distribution-v1/unified-repository/` permanece staging privado; no publicarlo íntegro.
- Baseline regenerado desde el perfil cliente: 160 JAR observados, 157 filename+SHA exactos comunes con `modpack/mods`, 158 cliente y dos exclusiones confirmadas por el propietario. `data/distribution-client-inventory-v1.json` con sidecar; SHA-256 `e8ddb5d7703d7075b5d4fdad6bfbc9020a546e26aafa7e20709c5df40ef14450`. El baseline histórico de 149 JAR no se debe reutilizar.
- `datapatched-2.2.2-neoforge-21.1.jar` y `worldedit-mod-7.3.8.jar` permanecen en servidor, pero el propietario los confirma exclusivamente server-side para su política de instalación y están excluidos de los 158 JAR cliente. Metadata del hash exacto de DataPatched: `server_only`, cliente no soportado, servidor requerido. WorldEdit: metadata exacta `server_only`; los campos de lado no demuestran incompatibilidad NeoForge cliente. Esto no constituye prueba runtime ni altera los JAR del servidor.
- `packwiz-client/`: 158 metafiles, 170 entradas. Los 12 payloads directos fueron revisados en el candidato Packwiz previo; no están dentro del `site/` Pages actual. La copia anterior de 189 archivos se preserva fuera del árbol unificado con su inventario de hashes; no hay JAR de mods autorizado en Pages.
- El ZIP Prism candidato privado contiene siete archivos, 98.842 bytes, SHA-256 `9756c5abb134120b74cc85aff41206f6463c90434296f207c799dc09872bdebb`; el `site/` Pages público sigue sin ZIP. El workflow público compila únicamente la web informativa y no ejecuta el gate completo del modpack.
- Validaciones actuales: `Test-GitHubDistributionPipeline.ps1` 24 PASS; `verify_reconciled_packwiz.ps1` 1.541 PASS; política de URL del prelaunch 18 PASS; prueba Packwiz/GitHub con bootstrap oficial 18 PASS. El gate de publicación sigue BLOCKED por allowlist/commit/binaries/manifiestos finales ausentes. La ruta del helper JAR directo en Packwiz continúa validada y no se clasifica como mod.
- Paquete observado históricamente: 158 JAR del perfil ~704,86 MiB; tres superan el aviso 50 MiB, ninguno supera 100 MiB. Los tamaños de candidato no describen el sitio público actual de cuatro archivos. El gate completo conserva sus límites internos; el límite no es una cuota oficial.
- Estado derechos heredado: 16 READY, 87 REQUIRES_COMPLIANCE, 33 REQUIRES_PERMISSION, 12 BLOCKED, 10 sin revisar. CMI del perfil (`8ad901b6…`) difiere del JAR local/servidor (`7c72d6a6…`); no se sustituyó. Shaders/Paxi conservan HOLD. Sin verificación remota porque no existe repo/commit real.
- Se conservaron el diseño web y catálogo (178 modIds, 15 datapacks en JSON); no se tocó ningún datapack, mundo, servidor o perfil activo. No se inició Minecraft, Prism ni servidor.
- Informe: `docs/distribution/DISTRIBUTION-V1-UNIFIED-REPOSITORY-20261114.md`.

## Estado vigente — Simple Voice Chat retirado del cliente y paquete — 13 de noviembre de 2026

- Se apartaron del perfil `Documents/MinecraftProfiles/NeoForge-1.21.1-Aeronautics` y de `modpack/` el JAR `voicechat-neoforge-1.21.1-2.6.22.jar` y sus carpetas `config/voicechat/`, sin borrarlos. Los archivos se conservan bajo `_desechos/voicechat-removal-20261113-232541/` en cada ubicación. SHA-256 del JAR conservado: `63116a4d21bd57221482d971dd85822f7c723c210b60411670cdb0aa26873cac`.
- La carpeta activa tiene 160 JAR tanto en `modpack/mods/` como en el perfil; no queda el JAR ni la configuración de Voice Chat en ninguno. Railways y Analog Audio declaran Voice Chat como dependencia opcional.
- Se agregó `data/client-mod-exclusions.json` para impedir que el constructor de Packwiz vuelva a incluir el archivo; se actualizaron constructor, verificador y regresión del borrador. `packwiz-client/` ahora tiene 128 metafiles de mods, una exclusión explícita, 22 fuentes pendientes y sigue siendo `INCOMPLETE_DRAFT_NOT_DISTRIBUTABLE`.
- `modpack/LEEME.txt` ya no afirma que Simple Voice Chat está instalado. No se modificó el servidor ni su copia del mod. No se inició Minecraft ni se publicó el borrador.

## Estado vigente — cierre de cambios de mapa/shaders — 13 de noviembre de 2026

- El cliente está cerrado y el servidor quedó apagado; el guardado confirmó todas las dimensiones guardadas antes de que el cierre se atascara en PuzzlesLib. El proceso Java se cerró después de esa confirmación y TCP 25565 quedó sin listener.
- Se reinició el worldborder de `server/world-normal` a su tamaño predeterminado (`59.999.968`, centro `0.5,0.5`) y se quitó la referencia al datapack temporal `kxcraft-temp-worldborder-1000x1000.zip`. El ZIP y los `level.dat` originales se conservaron en `_desechos/definitive-world-assets-20261113-211321/`.
- Se archivaron los datos del UUID `c1c06686-0d2d-386c-b34a-1785604c3b37` (la identidad local usada por FranchoBro/Francho2002): playerdata, backup, advancements, stats, CustomNPCs, FTB Chunks y FTB Teams. La cuenta/base de DirectAuth no se borró. No hay playerdata activo para ese UUID; el siguiente ingreso debe usar el spawn global guardado `(0,67,32)`, pendiente de comprobar en runtime.
- DirectAuth está configurado con `language=es` en el `serverconfig` del mundo actual.
- Distant Horizons usa `serverFolderNameMode = "IP_ONLY"` en el perfil cliente y en el paquete. Conectarse como `mc.kabbix.com`; el caché ya está copiado bajo `Distant_Horizons_server_data/mc.kabbix.com/6e0hov97iecve@minecraft@@overworld/`. El caché bajo el nombre anterior se conserva.
- El modpack contiene los cuatro shaderpacks existentes. `modpack/config/iris.properties` selecciona `MakeUp-UltraFast-9.6.zip` con shaders habilitados; los otros tres quedan disponibles pero no seleccionados. Las preferencias del jugador se preservan después de la primera instalación.
- Se incorporaron 20 archivos de mapa FTB Chunks del mundo actual y una instantánea SQLite de Distant Horizons (SHA-256 `75E3B80F3C586147E948E08839B361B33F1C0A1FE02830E312EFDBB56BA8BC2F`, `integrity_check=ok`, sin WAL/SHM). Se excluyeron waypoints personales. Es cobertura parcial ya cacheada, no pregeneración completa.
- `tools/build_packwiz_client.ps1` y `tools/packwiz/KxCraft-PreLaunch.ps1` admiten estos paths con SHA-256 y política de preservación. El borrador privado se actualizó después para excluir Simple Voice Chat: 128 referencias de mods resueltas, 22 pendientes; sigue `INCOMPLETE_DRAFT_NOT_DISTRIBUTABLE`, sin ZIP público. No se inició Minecraft ni el servidor.

## Estado vigente — séptimo mundo survival regenerado — 13 de noviembre de 2026

- El guardado anterior se archivó intacto en `server/_desechos/world-normal-before-regeneration-20261113-194043/`: 136 archivos, 118.253.891 bytes. Manifiesto SHA-256: `server/_desechos/world-normal-before-regeneration-20261113-194043-SHA256.txt` (136 entradas).
- `latest.log` confirmó que todas las dimensiones estaban guardadas a las 19:40:08. El servidor quedó atascado otra vez durante la descarga de PuzzlesLib; se forzó el cierre de PID 4956 tras confirmar el guardado completo.
- Se generó un nuevo `server/world-normal` desde carpeta limpia. `latest.log` registró `Done (22.300s)` a las 19:41:45; servidor activo en TCP 25565, PID 2404.
- La semilla sigue sin fijarse (`level-seed=` vacío). Se conservaron 13 datapacks, 7 archivos de `serverconfig` y la base DirectAuth; no se trasladaron `level.dat`, regiones ni playerdata antiguos.
- El mundo nuevo tiene cinco bases DH recién creadas, cero archivos FTB y cero playerdata. No se modificó la caché del cliente.
- No se ha conectado un jugador a este guardado; el spawn no está validado.

## Historial — sexto mundo survival regenerado — 13 de noviembre de 2026

- El guardado previo se archivó intacto en `server/_desechos/world-normal-before-regeneration-20261113-192747/`: 116 archivos, 73.205.383 bytes. Manifiesto SHA-256: `server/_desechos/world-normal-before-regeneration-20261113-192747-SHA256.txt` (116 entradas).
- El servidor confirmó `All dimensions are saved` a las 19:27:12; se forzó el cierre de PID 34116 después de completar el guardado, cuando volvió a quedarse en la descarga de PuzzlesLib.
- El nuevo `server/world-normal` se generó desde carpeta limpia. `latest.log` registró `Done (17.266s)` a las 19:28:42; el servidor está activo en TCP 25565, PID 4956.
- Se conservan `level-seed=` vacío, 13 datapacks, 7 archivos `serverconfig` y la base DirectAuth. No se copiaron regiones, `level.dat` ni `playerdata` anteriores.
- El mundo nuevo tiene cinco bases DH recién creadas, cero datos FTB y cero archivos de jugador. El perfil y la caché local del cliente no se tocaron.
- La aparición todavía no fue comprobada con un jugador.

## Historial — quinto mundo survival regenerado — 13 de noviembre de 2026

- El guardado anterior se archivó intacto en `server/_desechos/world-normal-before-regeneration-20261113-192110/`: 154 archivos, 230.808.317 bytes. Manifiesto SHA-256: `server/_desechos/world-normal-before-regeneration-20261113-192110-SHA256.txt` (154 entradas).
- El servidor registró `All dimensions are saved` a las 19:20:34; se forzó el cierre de PID 39992 después del guardado completo, cuando volvió a quedar detenido durante la descarga de PuzzlesLib.
- El nuevo `server/world-normal` se generó desde carpeta limpia y `latest.log` registró `Done (20.201s)` a las 19:22:17. Servidor activo en TCP 25565, PID 34116.
- `level-seed=` sigue vacío. Se conservaron los 13 datapacks y 7 archivos de `serverconfig`, incluida la base DirectAuth. No se copiaron `level.dat`, regiones ni `playerdata` anteriores.
- El mundo nuevo tiene cinco bases DH nuevas, cero archivos FTB y cero archivos de jugador. No se tocó la caché local del cliente.
- Un jugador todavía no ha ingresado; spawn y respawn siguen sin verificar.

## Historial — cuarto mundo survival regenerado — 13 de noviembre de 2026

- El mundo anterior se archivó intacto en `server/_desechos/world-normal-before-regeneration-20261113-190503/`: 126 archivos, 69.869.504 bytes. Manifiesto SHA-256: `server/_desechos/world-normal-before-regeneration-20261113-190503-SHA256.txt` (126 entradas).
- El log confirmó `ThreadedAnvilChunkStorage: All dimensions are saved` a las 19:04:16. El servidor volvió a atascarse durante la descarga de PuzzlesLib; se forzó el cierre de PID 33480 después del guardado completo y el puerto 25565 quedó cerrado antes del archivo.
- Se creó un `server/world-normal` limpio y se inició mediante `server/run.bat`. `latest.log` registró `Done (22.115s)` a las 19:06:05; servidor activo en TCP 25565, PID 39992.
- `server.properties` mantiene `level-seed=` vacío. Se conservaron 13 datapacks y 7 archivos de `serverconfig`, incluida `directauth.db`; los 19 hashes que se pudieron leer coinciden con el archivo. SQLite mantiene abierta la base activa, así que no se pudo comparar su hash con el servidor en marcha.
- El mundo recién generado tiene `level.dat`, cero archivos de jugador, cinco bases Distant Horizons nuevas y cero archivos FTB. No se alteró el perfil ni la caché local del cliente.
- El spawn no está validado con una conexión de jugador después del reset.

## Historial — tercer mundo survival regenerado — 13 de noviembre de 2026

- El guardado previo se archivó intacto en `server/_desechos/world-normal-before-regeneration-20261113-184955/`: 155 archivos, 181.517.636 bytes. Manifiesto SHA-256: `server/_desechos/world-normal-before-regeneration-20261113-184955-SHA256.txt`.
- El servidor recibió `stop`; el log confirmó `ThreadedAnvilChunkStorage: All dimensions are saved` a las 18:47:40, y después quedó colgado durante la descarga de PuzzlesLib. Se forzó el cierre del PID 37684 únicamente tras ese marcador; el puerto 25565 quedó cerrado antes de mover el mundo.
- Se creó `server/world-normal` desde una carpeta limpia y se inició con `server/run.bat`. `latest.log` registró `Done (17.891s)` a las 18:51:00; el servidor queda activo en TCP 25565, PID 33480.
- `server.properties` conserva `level-seed=` vacío. Se conservaron 13 archivos de datapacks y 7 de `serverconfig`, incluida la base `directauth.db`; no se copiaron `level.dat`, regiones ni `playerdata` antiguos. Los hashes de los 19 archivos no bloqueados coinciden; el servidor mantiene abierta la base SQLite, por lo que su hash activo no se pudo releer.
- El mundo nuevo tiene cinco bases Distant Horizons recién creadas y cero archivos de datos FTB. No se modificó esta vez la caché local del cliente, que permanece abierto.
- No hubo ingreso de jugador después del reset; por tanto, la aparición y el respawn aún no están comprobados y la regeneración por sí sola no demuestra que el síntoma de coordenadas 0,0 esté resuelto.

## Historial — segundo guardado generado — 13 de noviembre de 2026

- El guardado de prueba anterior se archivó íntegro en server/_desechos/world-normal-before-regeneration-20261113-181738/ (119 archivos; 102.604.784 bytes). Se archivaron también las cachés cliente de Distant Horizons y FTB; nota del reset: server/_desechos/world-normal-reset-20261113-181738-NOTE.md.
- server/world-normal se regeneró mediante server/run.bat. latest.log registra Done a las 18:18:49; Java PID 37684 escucha en TCP 25565. El servidor queda activo.
- server.properties conserva level-seed vacío; el nivel nuevo tiene level.dat y regiones recién creadas. No se copió playerdata ni DirectAuth_positions.json; directauth.db y la cuenta se conservaron.
- Se conservaron y verificaron los 13 datapacks y 7 archivos serverconfig. No se cambió la selección de datapacks.
- Cachés: los 5 DistantHorizons.sqlite activos fueron creados para el guardado nuevo después del arranque; la carpeta Distant_Horizons_server_data del cliente está vacía. El caché de mapas FTB del perfil está vacío; los mapas y waypoints anteriores están archivados. No se tocaron otras partidas singleplayer ni sus mapas.
- La generación inicial del spawn terminó y el servidor alcanzó Done. No hubo conexión de jugador después de este reset; el punto de aparición efectivo queda pendiente de validar al entrar.

## Historial: primer reinicio preparado antes de generar el mundo de prueba — 13 de noviembre de 2026

- El servidor está apagado: no hay proceso Java asociado a server ni listener en TCP 25565.
- Se movió íntegramente el guardado anterior a server/_desechos/world-normal-failed-20261113-173045 (115 archivos, 64.719.973 bytes); no se borró. Nota: server/_desechos/world-normal-failed-20261113-173045-ARCHIVE-NOTE.md.
- server/world-normal es ahora un directorio nuevo que conserva 13 archivos de datapacks y 8 archivos de serverconfig, verificados por SHA-256. Incluye la base y configuración de DirectAuth. No contiene level.dat, regiones, dimensiones ni playerdata antiguos.
- server.properties mantiene level-name=world-normal, level-seed vacío y los 13 datapacks de archivo en initial-enabled-packs. No se modificaron mods, datapacks ni otros directorios de mundo.
- El siguiente inicio creará el guardado nuevo con una semilla aleatoria; todavía no se ha iniciado ni comprobado el spawn en runtime. Los inventarios y progreso anteriores siguen en el archivo y no se trasladaron al mundo nuevo.
## Historial del arreglo de spawn del guardado archivado — 13 de noviembre de 2026

- Causa comprobada: `server/world-normal/level.dat` guardaba `Data.SpawnX/Y/Z = 0,-64,0`; el chunk Overworld `(0,0)` tiene superficie de agua. `playerdata/c1c06686-0d2d-386c-b34a-1785604c3b37.dat` guardaba la posición del jugador en `(0.2368,-69.3563,0.3220)`, por debajo del mundo. El origen no era la dimensión lobby.
- Se eligió una superficie generada en `(703,64,-674)`: el chunk `(43,-43)` está `full`; `MOTION_BLOCKING_NO_LEAVES` da Y=63 y el punto está sobre césped/suelo sólido. El bytecode exacto de `Entity.adjustSpawnLocation` confirma que el respawn compartido usa el X/Z guardado y la altura de ese heightmap +1.
- Con el servidor apagado se actualizaron solo el spawn global de `level.dat` a `(703,64,-674)` y la posición guardada del UUID del propietario a `(703.5,64,-673.5)`. También se persistió modo supervivencia (`playerGameType=0`), coherente con el último comando del jugador en `latest.log`. No se tocó el JAR DirectAuth, datapacks ni otros mundos.
- Copias originales y manifiesto SHA-256: `server/_desechos/spawn-origin-fix-20261113195023/`. Hashes nuevos: `level.dat` `C8FFC92F7D737B559D9DB3A1C8582C51A7ADD3BF94DD2995D6A626B403353695`; playerdata `E8F97D6CB4BB0D31F0E03226314D6EAE19BA8BFFA41A84D86F3463D2D6D64BFF`. La comparación NBT confirmó que no cambiaron otros bytes aparte de los tres campos de spawn, las tres coordenadas del jugador y el modo.
- Después hubo un arranque registrado en latest.log: FranchoBro ingresó en (703.5, 64.0, -673.5), luego el log registró una muerte en lava y apagado. Ante el reporte de que el problema persistía, el propietario pidió archivar el mundo; ese guardado completo ya no está activo.


## Evento posterior — crash de servidor 21:10, 12 de noviembre de 2026

- El servidor lanzó una excepción fatal durante el tick: ServerPlayer.getCamera() devolvió null y el mixin cbcmodernwarfare$getCameraSectionPos de CBC Neo Warfare lanzó NPE desde ChunkMap.getPlayers.
- La ruta de llamada incluye ChunkHolder.broadcastChanges y ServerChunkCache.tickChunks. SuperChunk/C2ME también transforma esa ruta; su relación como interacción no está demostrada.
- Durante el cierre, SuperChunk reportó 961 chunks esperando unload y el blast watchdog registró un tick de 287 ms bloqueado en lectura de SectionStorage/POI. Luego el log confirma todos los chunks y dimensiones guardados.
- PuzzlesLib volvió a atascar el cierre. Tras verificar guardado completo y puerto 25565 cerrado, se terminó el PID del servidor 39336 conforme a la autorización previa. El servidor está apagado.
## Corte operativo — 12 de noviembre de 2026, corrección de recursos posterior

- `server/world-normal` fue recreado limpio con `server.properties` `level-seed=` vacío. El NBT de `level.dat` registra semilla aleatoria `-5284364001648502480`; `level.dat` SHA-256 `E1F80B34243989D240737AECDB27F857C1B750A9EA503771EBE36BD40B4745DD`.
- El mundo previo íntegro está preservado en `server/_desechos/survival-before-regeneration-20261112-201455/world-normal/`. Se detectó y corrigió una copia preservada que había quedado anidada: `server/_desechos/survival-reset-correction-20261112-213000/misnested-world-copy/world-normal/`. La carpeta activa contiene el mundo nuevo, no la copia anterior.
- La carpeta activa recibió los 13 datapacks de la configuración anterior. El crash report y el NBT confirman activos Terralith 2.5.8, Terratonic 3.0.18 y el datapack temporal de borde 1000×1000, entre otros. No se realizó inspección visual del terreno.
- El servidor llegó a `Done` a las 20:26:41 y se cerró por `NullPointerException`: Create intentó acceder a `create:vertical_gearbox` sin valor registrado durante el rebuild de la pestaña creativa invocado por ComputerCraft `CommonHooks.onServerStarted`. Todas las dimensiones se guardaron. El cierre volvió a atascarse en el unload de PuzzlesLib; se terminó únicamente el PID Java 38512 tras confirmar el crash, el guardado completo y puerto 25565 cerrado. El servidor quedó apagado; no reiniciar hasta resolver el error de registro.
- En el perfil cliente real se archivaron las cachés de mapa de FTB Chunks y los 22 JSON de waypoints; el directorio activo `local/ftbchunks/data` está vacío. Se archivaron también los dos archivos DH previos (33.026.048 bytes) y el árbol DH vacío remanente. No se encontró Xaero instalado ni datos Xaero.
- Se reactivó el JAR existente `Paxi-1.21.1-NeoForge-5.1.3.jar` en el perfil y se copió el mismo binario a `modpack/mods/`; SHA-256 `4B60F8EB3B8B8880EFF7C3AC825CDE84394848EAC3915ED61ADE607CDD331CE7`. Paxi quedó solo en cliente/modpack, no en el servidor.
- El último intento del cliente llegó a iniciar, pero Iris falló al recargar recursos: particle.vsh reportó que fog_distance no tenía una sobrecarga compatible. La causa estaba en assets/minecraft/shaders/include/fog.glsl, heredado de svresources; el ZIP VanillaTweaks original no lo contiene. Se retiró solo ese override, manteniendo las texturas/flores. El ZIP final tiene 3.297 entradas, pack_format 34, 6.440.428 bytes y SHA-256 3987B294791F117E78DF882E8E075292BB5C4CF35FFA3C1FDB342D2B0935E17F; el archivo causante original está preservado en server/_desechos/resourcepacks-before-merge-20261112-204121/. Mismo hash en perfil y modpack; Paxi lo autoselecciona estáticamente. El cliente no se volvió a iniciar tras la corrección.
- La carpeta de shaderpacks del perfil estaba vacía y `iris.properties` ya tenía `enableShaders=false`/`shaderPack=`. Se instalaron cuatro opciones sin activar ninguna: MakeUp Ultra Fast, Complementary Reimagined, Sildur's Vibrant Lite y Sildur's Enhanced Default Fast.
- El cliente permaneció cerrado. No se tocaron otros mundos, claims, servidor mods, datapacks del servidor ajenos al mundo, ni archivos fuente de Vanilla Tweaks o del pack anterior.

Verificado en archivos, hashes, bytecode del Paxi instalado, logs, crash report y NBT. El log del intento anterior al fix confirma el fallo de compilación GLSL; el ZIP corregido todavía requiere una apertura del cliente para confirmar la recarga visual.

## Sitio

- La fuente es `index.html` en la raíz; `dist/modpack-visual-catalog/index.html` es generado por `tools/build_site.ps1`.
- El generador publica 11 archivos permitidos más site-manifest.json e incorpora cinco bloques JSON de catálogo/launcher dentro del HTML. assets/catalog.js consume esos bloques con JSON.parse, sin fetch().
- La última generación pasó después de agregar Create: Aquatic Ambitions y Create: Framed. `index.html` raíz y el índice generado son byte a byte iguales; los cinco bloques JSON y los 11 hashes del manifiesto fueron generados.
- Ciclo editorial 02 aceptado: 35 descripciones ampliadas de mods limpiadas, cinco descripciones breves ajustadas dentro de esos mismos registros y cuatro descripciones de datapacks traducidas. Esos textos quedan congelados.
- Catálogo técnico actual, reanalizado el 2026-11-18: 193 modId, 175 editorialId enlazados y 219 registros editoriales fuente. Las cifras antiguas de 178 pertenecen al corte anterior. Las necesidades de imágenes/videos se deben recalcular antes de usarse como estado actual.

## Modelo del catálogo: no confundir estos conteos

Conteos del JSON fuente y del artefacto público:

| Concepto | Cantidad | Significado |
|---|---:|---|
| modId del catálogo técnico | 193 | 193 IDs distintos de mods; no son 193 registros editoriales. |
| editorialId usados por los mods | 175 | 175 fichas editoriales enlazadas; `create_submarine` representa tres modId. |
| Registros en data/editorial.json | 219 | Fuente editorial completa; sus 219 IDs son únicos. |
| Registros editoriales no referenciados actualmente | 44 | Se conservan en la fuente; no se publican como fichas del catálogo actual. |
| Categorías técnicas | 9 | Categorías del catálogo de mods. |
| Datapacks publicados en data/datapacks.json | 15 | El corte local del 12/11 encontró 20 ZIPs en modpack/datapacks y 14 en server/world-normal/datapacks; el catálogo no se sincronizó y Terratonic sigue sin reconciliación editorial. |

La relación no es uno a uno. Un solo editorialId, create_submarine, está asociado a create_abyss, create_high_seas y create_submarine. El modId `ohthetreesyoullgrow` sigue sin ficha/categoría editorial verificada. No crear fichas duplicadas ni borrar los 44 registros fuente no referenciados sin revisar sus correspondencias.

El JSON publicado de datapacks no se actualizó en el cambio del 12/11. El sync anterior detectaba terratonic-3.0.18.zip sin coincidencia editorial; las nuevas cinco compat packs también requieren entradas editoriales. La presencia local no prueba estado enabled/applied.

## Modpack y distribución

- Inventario local al 12/11 después de agregar Lootr: 160 JAR en modpack/mods, 159 en server/mods y 160 en el perfil cliente Documents/MinecraftProfiles/NeoForge-1.21.1-Aeronautics/mods. El perfil recibió Cataclysm, Curios API, Lionfish API y Lootr de las nuevas incorporaciones; WITS, Repurposed Structures y MNS se mantienen fuera del perfil. Las huellas de copias coinciden. No se probaron en runtime.
- El cierre privado de redistribución del 2026-11-05 cubre los 149 JAR de aquel inventario; clasificación 16 READY, 87 REQUIRES_COMPLIANCE, 34 REQUIRES_PERMISSION y 12 BLOCKED. Los mods añadidos después no se incorporaron a esa auditoría ni al snapshot Packwiz. La clasificación histórica no autoriza publicación.
- Decisión vigente: **KxCraft Distribution V1 — GitHub Pages + repositorio GitHub separado para JAR servidos por raw.githubusercontent.com fijado a commit + Packwiz + PrismLauncher-Cracked 11.1.1**. Ver `docs/decisions/0006-kxcraft-distribution-v1-github-pages-raw-packwiz.md`.
- Destino Pages previsto: `https://mc.kabbix.com/`; manifiesto estable previsto: `https://mc.kabbix.com/pack/pack.toml`. No hay repositorios/remotos KxCraft creados ni archivos publicados; owner/repo/commit de los binarios permanece sin configurar.
- El ZIP Prism candidato actual es una instancia liviana sin JAR de mods; incluye el `servers.dat` del perfil. La descarga de `KxCraft.zip` sigue deshabilitada hasta que exista un snapshot completo, autorizado y servido.
- El staging `distribution-v1/` mantiene separados Pages, plantilla vacía de binarios, Packwiz HOLD y la instancia Prism. La candidata Packwiz contiene 149 metafiles y 153 entradas privadas (149 + cuatro allowlist); no se activó ni se copió a Pages y aún no incluye los dos mods añadidos localmente. El índice histórico de 127 metafiles y 22 pendientes permanece intacto.
- El perfil, `modpack/servers.dat`, Packwiz HOLD y la instancia Prism contienen la misma entrada `Servidor de Minecraft` para `mc.kabbix.com`. SHA-256 `a5d0d41badd05f10cdff6bd1a53d1eb3e549fdbaf99dbf788e69bf678c4f8191`; NBT raw válido con una entrada. Packwiz la marca `preserve=true`; los constructores verifican igualdad byte a byte para que la lista llegue ya poblada en la primera importación. La red no se probó.
- Actualización del candidato de distribución privado: Packwiz HOLD se regeneró desde el inventario de 149 JAR y ahora toma `servers.dat` de `modpack/servers.dat`; su índice conserva `preserve=true`. El ZIP Prism candidato también incluye ese mismo archivo; SHA-256 ZIP `c77a7e38277d2f43e4f06b81d5fb0c0d4351aa44b7e115c4806d0d11a873691e`. `verify_packwiz_hold.ps1` pasó 2.148 comprobaciones y el constructor Prism pasó. La verificación global todavía falla en una discrepancia previa de catálogo Pages/dist y no se publicó nada. El snapshot sigue HOLD por 22 JAR del borrador activo y los estados legales pendientes.
- Validaciones anteriores Distribution V1: sitio generado PASS; Packwiz HOLD 2.141 comprobaciones; política prelaunch 8 aserciones; candidato completo 84 comprobaciones. La revisión actual volvió a validar Packwiz HOLD y Prism, pero el verificador global ahora se detiene en la diferencia entre el catálogo de Pages y el inventario esperado de 177 IDs únicos. El gate de publicación permanece BLOCKED por licencias, URLs de binarios provisionales, 22 JAR sin resolver y esa discrepancia del sitio. Informe: `docs/distribution/DISTRIBUTION-V1-IMPLEMENTATION-REPORT.md`.
- La única configuración de juego distribuible confirmada sigue siendo `config/create_submarine-client.toml`; el resourcepack `Recursos_Fabric_Adaptados.zip` permanece excluido. Datapacks, mundos, server-only, secretos y preferencias personales quedan fuera del cliente.
- Evidencia principal: `C:\\Users\\panch\\OneDrive\\Desktop\\KxCraft\\_desechos\\KxCraft-public-release-staging-20261116\\redistribution-review\\COMPLIANCE-CLOSURE-149.md`; auditoría SHA-256 `1d3a7f63d443c72ea2088a398230c509239505437e9fdf6b60a819adada6570d`; validación SHA-256 `d3f4570f108c66234b60b607beb1e1a254d07f9d8e17c39850f42227d36bd353`.

## Launcher, publicación y control de versiones

- Launcher elegido: PrismLauncher-Cracked 11.1.1, Windows x64, enlace directo upstream. Cuenta offline permitida; no exigir Microsoft OAuth.
- No hay remoto Git configurado en la raíz KxCraft; tampoco hay repositorio GitHub KxCraft, Pages público o snapshot binario publicado.
- No iniciar servicios ni publicar durante una tarea documental.

## Rutas de referencia

Para detalles históricos por archivo y licencias, ver `../../_desechos/legacy-distribution-docs-20261116/DISTRIBUTION-READINESS.md` y `../../_desechos/legacy-distribution-docs-20261116/DISTRIBUTION-SOURCES-22.md`. El diseño anterior del updater está en `../../_desechos/legacy-distribution-docs-20261116/DISTRIBUTION-INSTALLER.md`; la arquitectura vigente está en `../distribution/ARCHITECTURE.md`.

## Integración opcional Tellus + Terralith (TT-02)

- Fuente archivada: `_custom_mods/kxcraft-tellus-terralith/`, addon NeoForge 21.1.265 / Minecraft 1.21.1; TT-02 preserva el SPI TT-01 y añade dos Mixins acotados.
- Tellus 0.8.3 SHA-256 `FE3287F5B7CB1E8EF9395B71462DB8C4455C21EBDCA5EA33EEE7CD0C5B62FCB6`; Terralith 2.5.8 ZIP SHA-256 `D0F5B0F88152D494CB51C6C06F2B5E52617DF9860B2F383D00C85338D81AB164`.
- Inventario directo del ZIP: 95 biomas; 94 candidatos con ruta y `gravel_beach` bloqueado por señal costera ausente. El SPI `allBiomeKeys()` enumera candidatos por categorías, no verifica registry/flags; mixins chequean registro en los call sites auditados, cuevas/agua dependen de settings Tellus.
- Compilación offline Java 21 y creación de JAR para revisión pasaron. No se ejecutaron pruebas JVM/test suite, Minecraft, servidor, cliente ni worldgen. No se instaló, commiteó, publicó o hizo push.
- Paquete autocontenido `outputs/KxCraft-TT-02-Review-20261105.zip`, SHA-256 `ab21b78aed47d1344a55a72d3412bf0ee4778322dd2f32ba78f0a8d1c6829f36`; JAR SHA-256 `FEF12E1EBC2029B829FAB1247034F5DBAF87A4B15C19D5482975BCDAC78E00A9`.
- Integración estática, no completa/runtime: vegetación/superficies, tags/estructuras MineColonies, Mixins/ServiceLoader y behavior del datapack activo requieren revisión y futura validación autorizada. Ver `_custom_mods/kxcraft-tellus-terralith/docs/TT-02-REPORT.md`.





## Retiro del lobby — 12 de noviembre de 2026
- Se archivaron los JAR instalados de dimworldborder, kxcraft-lobby-void y el DirectAuth previo; el DirectAuth nuevo fue compilado desde la fuente local y elimina la desconexión/teletransporte a worldswitcher:lobby.
- Se quitó el alias /lobby de CustomPerm. WorldSwitcher y /ws para los otros destinos se conservaron.
- Se archivaron los mapas candidatos, el datapack del mundo de prueba y la configuración del borde. No se halló un guardado de lobby activo en world-normal.
- El servidor permaneció apagado; no se ejecutó Minecraft. SHA-256 del DirectAuth instalado: 3B66073914B16D7651C3E68EC24ADEA04A3585284A365EE0DAE378B1EC35BD1C.
## Intento de arranque fallido — 12 de noviembre de 2026, 21:40
El intento registrado en server/logs/latest.log no llegó a iniciar el servidor. El crash report server/crash-reports/crash-2026-11-12_21.40.12-fml.txt apunta a Create 6.0.10 durante RegisterEvent: ExceptionInInitializerError por el holder no enlazado minecraft:item/create:belt_connector, desde AllAdvancements al construir un ItemStack. El router de DirectAuth y los mods de lobby no aparecen en esa cadena. Ya había otro fallo anterior del día con create:vertical_gearbox; esto apunta a un problema Create/registro más amplio, pero la causa raíz todavía no está identificada. Servidor apagado y TCP 25565 sin listener. No se volvió a iniciar para esta inspección.

## Reaparición tras login — 12 de noviembre de 2026, evidencia 21:57
- El log de un arranque posterior muestra que el servidor llegó a `Done` y FranchoBro se conectó en `(0.5, -57.0, 0.5)`. Se detuvo a las 21:59; ahora TCP 25565 no tiene listener.
- Causa confirmada en la fuente instalada: DirectAuth llama a `PlayerStateManager.switchPlayer` al entrar, pero las modificaciones locales habían quitado el guardado/restauración de posición en auto-login, `/login` y `/register`. El usuario quedaba en el spawn compartido después de autenticarse.
- Corregido en fuente candidata: se guarda la posición viva de jugadores conocidos antes del cambio al grupo de supervivencia; se restaura para sesión/premium, `/login` y `/register`, con el respawn vanilla como fallback para jugadores sin posición guardada. Mientras no se autentican, permanecen retenidos en el spawn por la jaula de DirectAuth.
- Build offline `jar` aprobado en `_custom_mods/DirectAuth-login-work`; no se iniciaron Minecraft ni el servidor. El candidato `build/libs/directauth-neoforge-1.21.1-1.3.1.jar`, SHA-256 `14409D3FF782B950275835EE63DBAD70860E0631AEC97D28FD683D5811A673CB`, fue instalado en `server/mods` el 12/11 a las 22:12. El JAR anterior `3B66073914B16D7651C3E68EC24ADEA04A3585284A365EE0DAE378B1EC35BD1C` quedó archivado en `server/_desechos/directauth-position-fix-20261112-221219/` y su manifiesto verificó PASS. No hay listener/proceso de servidor; runtime pendiente. No existe el archivo de ubicaciones previas de DirectAuth; la posición actual se tomará del playerdata del mundo.
- No se modificó `build.gradle` permanentemente; la dependencia local de WorldSwitcher se añadió solo durante la compilación y luego se retiró. No se tocó el cliente.







## 2026-11-18 — ajustes locales de worldgen, JEI y DH
- El usuario informó que el test manual de 1.0.7 cliente/servidor resultó exitoso; esta sesión no inició el juego ni servidor.
- En server/world-normal/level.dat: borde diámetro 2100.0, centro conservado (0.5,0.5), datapack file/KxCraft-Structure-Frequency-20261118.zip habilitado al final de la prioridad. El pack contiene 44 overrides; aldeas vanilla y RS spacing 180/separation 45; estructuras RS con spacing >1 y las familias YUNG elegidas reducidas aproximadamente a un tercio; sets RS spacing=1 sin cambio. Solo se afecta terreno nuevo. SHA datapack edb1c40848e7cedad8b086cb04d4ef37fe3b3825d550121bd1f5590bf3a4ee5a.
- server.properties view-distance=12 y simulation-distance=12; se quitó la referencia temporal a un datapack inexistente. YUNG Better Caves, Bridges y Better Mineshafts se archivaron desde server/mods bajo server/_desechos/world-structure-settings-20261118-181428/. API y ocho módulos YUNG restantes siguen instalados.
- Cliente: defaults de render/simulation distance 8, 3x, español argentino, FOV Quake Pro. JEI ajustado a MOD_NAME, ALPHABETICAL, INGREDIENT_TYPE, CREATIVE_MENU; aplicado al perfil Prism cerrado, fuente del pack y ZIP privados candidatos. El índice Packwiz público vigente no gestiona esa config, por lo que los clientes existentes no la reciben automáticamente todavía.
- Distant Horizons: 4 hilos, maxHorizontalResolution=FOUR_BLOCKS, LOD radius 256 chunks, quality MEDIUM; aviso de memoria sigue activo. Aplicado también al perfil local. La traducción española del aviso no es posible con resource pack: el texto está hardcoded en DH 3.3.3. No se generan ni precargan LOD por este ajuste.
- No se identificó con evidencia el sonido nocturno de tierra de AmbientSounds; no se silenció ninguno.
- Auditoría estática AeroClaims/CMI: protección contra jugadores ajenos sí, excepción de daño CBC dentro de claims no. AeroClaims bloquea proyectiles/explosiones y CMI hace fail-closed sobre claims; no se debilitó la protección global. Requiere parche de integración específico.
- ZIPs privados candidatos en distribution-v1/packages/, no publicados: Lite SHA 4dbe3dbafef84048baa3359a42dbb6fd14b42ca1c387cd6a280fec1d83a9f46a; Full SHA 22b8d491d9d7f4f5fc5be02ddf3f0d082683406c25a198c1276027f006a041d8.
- Respaldo y evidencia: server/_desechos/world-structure-settings-20261118-181428/SHA256-MANIFEST.txt; informe docs/distribution/MODPACK-SETTINGS-WORLDGEN-20261118.md. Sin runtime/start; pendiente validar en próximo arranque autorizado.
## 2026-11-18 — cambios locales de mods (candidato 1.0.8)
- AeroClaims 0.9.5 se retiró del perfil Prism y server/mods; 2 JAR y 3 configs/backups se preservaron con SHA en server/_desechos/aeroclaims-retired-20261118/. Sin cambios a datos del mundo, claims o equipos FTB.
- Añadidos seis mods 1.21.1 NeoForge a modpack/mods, perfil Prism KxCraft y server/mods: Create Tracks 1.0.1, S.A.B. 1.4.3, Create Simulated Additions 0.2.3, Pretty in Pink 1.0.4, Sophisticated Storage 1.6.19.2234 y Create Compact Transmission 1.0.7. Hashes completos documentados en docs/distribution/LOCAL-MODS-UPDATE-20261118.md.
- El administrador Packwiz detectó +6/-1, 177 sin cambios y preparó 1.0.8 READY con 183 mods y 183 entradas; validador local PASS. Canal remoto 1.0.7, paquetes ZIP y HTML siguen intactos; no hubo commit/push/publicación ni inicio de cliente/servidor.
- El prelaunch del perfil aún consulta el canal remoto 1.0.7; hasta que se publique 1.0.8, no iniciar el perfil esperando esta selección porque el snapshot remoto todavía referencia AeroClaims.


- Seguimiento: candidato activo corregido tras documentar la etiqueta ambigua de Create Tracks; ruta `C:\Users\panch\OneDrive\Desktop\KxCraft\distribution-v1\private-update-manager\candidates\1.0.8-20261118T224347Z`. No HTML/ZIP/publicación. Ver docs/distribution/LOCAL-MODS-UPDATE-20261118.md.




## Estado local — Sable Cleanup, Ship Manager y Blur+ — 2026-11-21

- Perfil Prism KxCraft: instalados Sable Cleanup 0.4.0, Ship Manager 1.1, Blur+ 6.1.0 NeoForge para 1.21.1 y MidnightLib 1.10.0 requerido por Blur+. `shipmanager-1.1.jar` también está en `server/mods/`. Cliente 199 JAR; servidor local 193 JAR.
- Ship Manager es Client & Server. Inspección estática del JAR: no hay retorno automático al login; el retorno se invoca manualmente desde GUI/comandos. `/ship teleportmode ops` impide el teletransporte a no operadores; default `teleport_requires_op=false`. Runtime no probado.
- Packwiz, modpack fuente, HTML y ZIPs no cambiaron. La licencia All Rights Reserved de Ship Manager bloquea agregar su binario al índice público/rehost hasta resolver permiso/canal permitido. Sin commit/push/publicación.
- Detalle y hashes: `docs/distribution/LOCAL-SABLE-CLEANUP-SHIP-MANAGER-BLUR-20261121.md`.

## Estado vigente — KxCraft 1.0.13 Updater 1.0.3 bloqueado antes de Packwiz — 2026-11-23

- Commit `5de516234cb19ae9aa7f214783583e84ba0617f9` publicó el bundle inmutable Updater 1.0.3 (9.612 bytes; SHA-256 `d4357fb7462ebd02568d6fe1a623a93a7a25e5cf17ccdff7ec5431b0b4e13cd8`). Su regla estricta de URL GitHub versionada pasó en PS 5.1/7; 22 enlaces GitHub pasan y responden HTTP 200.
- La prueba aislada con Bootstrap extraído del ZIP público aceptó el manifiesto firmado local, descargó/verificó y preparó Updater 1.0.3. El updater se detuvo antes de Packwiz (exit 12) por `mediafilez.forgecdn.net` en `shipmanager-1.1.jar.pw.toml`; no se instalaron mods y el registro activo conserva 1.0.2. Ver informe `docs/distribution/KXCRAFT-UPDATER-1.0.3-HOTFIX-20261123.md`.
- Secuencia pública sigue en 5 / Updater 1.0.2; no se desplegó el manifiesto ni Pages. `latest` sigue kxc-1.0.13 y el ZIP 270.511.612 bytes conserva SHA-256 `af61a791256bf18c2001435f73d1fbb88a27005a14cf942ef4c491f376bf3666`. Packwiz sigue 1.0.13/202 con hash `4a145325f888d11392b142b62ff272b8eb53b93871b05e7d5058eab0b11985c9`.

## Estado vigente — KxCraft 1.0.13 con Updater 1.0.4 — 2026-11-24

- Secuencia pública 6, Updater 1.0.4; manifiesto PUBLISHED SHA-256 `ccbfb667a27c6620062366f8e90958b30f6b45ae1bd3baec4333deb2aeef4fb1`, firma RSA válida. Bundle inmutable commit `187b90b81aaf31a7c59bac0e54d70e86c0f14276`, 9.646 bytes, SHA-256 `62665ded22c4369539e436e00dab79f0e71faadbbb893dc6e5053d140a99118a`.
- Pages commit `f5866c210b9cdafc0703b6b3992993b9a15f194d`, workflow `45318992580` build/deploy PASS. `latest` se mantiene en KxCraft 1.0.13; el ZIP conserva SHA-256 `af61a791256bf18c2001435f73d1fbb88a27005a14cf942ef4c491f376bf3666`. Packwiz único `/pack/KxCraft/`, 1.0.13/202, hash `4a145325f888d11392b142b62ff272b8eb53b93871b05e7d5058eab0b11985c9`.
- Prueba aislada desde el ZIP público: Bootstrap aceptó manifiesto/firma, activó 1.0.4, Packwiz instaló 202 JAR y los 202 SHA-256 coincidieron; Pre-Launch finalizó código 0. Se verificó preservación de datos de prueba. No se inició Minecraft/servidor ni se tocaron perfiles reales. Ver informe de publicación 1.0.4.


## Histórico — SuperChunk AC-03 / AC-03B — revisión independiente — 2026-11-24 (proyecto descartado 2026-11-25)

- Código experimental aceptado para revisión en rama: commit `02519acfb37c1d57135a1cdd81be8510c5c578ba`, remoto `origin/feature/kxcraft-adaptive-compute`. No se publicó release ni se instaló JAR.
- `RejectedDensityCapture` es opt-in y guarda fuente OpenCL exacta, estado de ruido, metadatos AST acotados y checksums; falta producir capturas reales de Terralith en instancia desechable. `CompactDensityIrProgram` solo admite cinco clases aritméticas puras y no está conectado a worldgen/autorización.
- Validación: `gradlew check --offline` PASS (Java 21.0.11); probe sintético OpenCL FP64 AMD `gfx1201` PASS (9 casos, 256 muestras); sin Minecraft/servidor/GameTests/worldgen.
- Límite de verificación: build del checkout fijado en NeoForge 21.1.215. El override 21.1.265 no configuró ModDevGradle 2.0.119. El JAR instalado en server/mods no coincide con el candidato actual. No afirmar cobertura, paridad o aceleración de Terralith.
- Informe: `_custom_mods/SuperChunk-CBC/analysis/SOL-AC-03-AUDIT-20261124.md`.

## Estado vigente — KxCraft 1.0.17 — 2026-11-25

- Publicado: release/tag `kxc-1.0.17-final`, ZIP en `latest` con SHA-256 `dd929f7a7cd7d47a2a989ecadee24a66dfee256fad3b19de1bdd2eb36f4cbd6b`; Pages commit de release `0e6ab0f5830076e3412e37f036156cb506d36eba`, workflow 45730280488 PASS. El arreglo para retirar un aviso privado quedó en commit `b3116723c9f9e998c6ea997698706188955a8832`, workflow 45731104019 PASS.
- Packwiz único 1.0.17/192, Updater 1.0.4 y manifiesto firmado secuencia 9. Sin cambios en Prism.
- Servidor: 186 JAR activos; delta aprobado aplicado. Mundo regenerado, seed verificada `-7580083150718628719`; el mundo anterior se conserva en `_desechos` (749 archivos, SHA-256 inventariado). Se preservaron datapacks y configs aprobadas. El servidor alcanzó `Done` y quedó activo.
- Informe de cierre: `docs/distribution/KXCRAFT-1.0.17-PUBLICATION-20261125.md`.

## Estado operativo vigente — Repurposed Structures sincronizado — 2026-11-29

- Se sincronizaron los 38 JSON `repurposed_structures/worldgen/structure_set` del datapack de `server/world-normal` con los valores del ZIP fuente en `modpack/datapacks`. La validación del manifiesto dio 45/45 coincidencias y 0 discrepancias.
- Se preservaron los overrides existentes de Aeronautics Discovery, los tres JSON de AMBUSH, el manifiesto y las demás entradas del ZIP del mundo. No se cambió `level.dat`, `server.properties`, regiones ni ningún otro datapack.
- ZIP del mundo resultante: SHA-256 `7eda3fc298c64f915f7846bc50cdf1e769bbab311bad63a4c00c3de1ef1aad04`. Fuente del modpack: `edb1c40848e7cedad8b086cb04d4ef37fe3b3825d550121bd1f5590bf3a4ee5a`. Copia previa: `server/rollback/repurposed-structure-frequency-world-copy-before-modpack-sync-20261129.zip`, SHA-256 `404fa7aae46bc91baad0a68b0401339192441199aa6901a2264c11700c558f94`.
- El servidor estaba detenido y el nombre del datapack sigue en `initial-enabled-packs`. No se inició para comprobar carga runtime; la generación afectará únicamente chunks nuevos.

## Estado operativo vigente — FarmCollisionless y Mutant Monsters — 2026-11-29

## Estado operativo vigente — Candidato privado KxCraft 1.0.21 — 2026-11-30

- More Mob Variants fue retirado del candidato con autorización tras el crash aislado referido en el informe. Inventario activo: cliente 222; servidor 207 oficiales + 4 extras preservados. Packwiz estático PASS, 33 aserciones.
- Dos servidores técnicos aislados alcanzaron `Done` (81.118 s sin SNF; 82.190 s con SNF como overlay). SNF abrió UDP, pero no hubo clientes y no se validaron auth, snapshots, fallback ni reconexiones. El cliente tampoco se probó.
- Esta fotografía era anterior a la publicación final 1.0.21. El release público incorporó SNF con una URL raw fijada al commit `0c7c15ad3e95e1fde8df9baab60e56229f4133fa`; no usar el estado intermedio “sin fuente HTTPS” para describir la distribución vigente. Las pruebas de sesión UDP seguían pendientes en aquella publicación.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.21-private-implementation-20261129/candidate/reports/KXCRAFT-1.0.21-IMPLEMENTATION-STATUS-20261130.md`.




## Estado del candidato privado KxCraft 1.0.22 — 2026-11-30

- Candidato privado derivado de la publicación 1.0.21, sin firma ni publicación. Cliente Packwiz 224; servidor candidato 213 JAR (209 oficiales + 4 extras). Delta e inventario exactos: dos adiciones de mods de contenido al servidor, retiro de Backpack Side GUI, DH original solo cliente.
- Prueba estática PASS; arranque técnico aislado de servidor PASS (`Done (117.128s)`, Java 25.0.5/NeoForge 21.1.265). Sin prueba client-side de shaders ni pruebas jugables de hechizos, incursiones o compatibilidad de Sable.
- El ZIP candidate shell permanece byte a byte idéntico al wrapper 1.0.21; secuencia 14 no firmada. No es una instalación 1.0.22 hasta publicar el manifiesto.
- El propietario confirmó que el servidor principal está apagado. Verificación local: no había procesos `java/javaw` ni listener 25565. No se aplicó delta, no se tocaron Prism ni mundos activos.
- Informe y hashes: `distribution-v1/private-update-manager/preparations/1.0.22-astral-dh-restoration-20261130/candidate/reports/KXCRAFT-1.0.22-CANDIDATE-STATUS-20261130.md`.

## Estado operativo previo — Brutal Bosses muy escaso — 2026-11-30
## Estado operativo vigente — worldborder 6.600 — 2026-11-30

- `server/world-normal/level.dat`: diámetro `6600.0`, centro `(0.0, 0.0)`; radio 3.300 bloques. Antes, el archivo persistía el valor predeterminado `59.999.968`, no 80.000.
- Respaldo: `server/rollback/worldborder-before-6600-20261130-210429/level.dat`. No se eliminaron chunks; el servidor sigue detenido. Informe y hashes: `docs/distribution/WORLDBORDER-6600-20261130.md`.


## Histórico — candidato privado KxCraft 1.0.23, estado previo al cierre runtime — 2026-12-03

- Packwiz candidato: 221 mods cliente; servidor: 207 JAR oficiales + 5 extras preservados = 212. DH 3.4.0-1.21.1 está fijado como cliente con SHA-256 `f7fb18da888cd0cdb7130f7e654a6544ef35f788ccf2279f2cbc280d82596730`. La publicación estable continúa en 1.0.22.
- 48 validaciones estáticas PASS; smoke test de Packwiz con seis entradas PASS; servidor técnico aislado PASS hasta `Done (127.448s)` y recarga datapack PASS. No se instaló nada en Prism ni se tocó el servidor/mundo productivo.
- El candidato es **NO-GO para publicación**: falta verificación funcional de recetas y conversiones de acero, ejecución del helper Warium, prueba gráfica de DH/shaders y pruebas jugables/rendimiento. El informe suplementario contiene la matriz y los límites.

## Ragdoll Reactions — caída de jugadores desactivada en configuración — 2026-12-04

- `server/config/ragdoll_reactions-server.toml`: `[triggers.fall].enabled=false`; no se alteraron otros triggers. La opción regula la reacción de caída de Ragdoll Reactions para jugadores, no los ragdolls propios de Sable.
- No se reinició ni recargó el servidor para aplicar el cambio. En la comprobación local actual no apareció un proceso de Minecraft escuchando en 25565; el efecto runtime queda pendiente de confirmar en el próximo arranque.
## Estado vigente — KxCraft 1.0.23 Hotfix 1 — 2026-12-05

- Publicado y `latest`: tag `kxc-1.0.23-final`; 228 mods cliente, manifiesto firmado secuencia 19, Updater 1.0.4.
- Se quitaron cinco entradas de configuración del canal Packwiz cliente; las copias correspondientes de `server/config` permanecen intactas. El ZIP publicado mide 270.539.465 bytes, SHA-256 `4cf1fdc1240493f3c6d7fba769830e884f4424c896c636ee545e5e9bb4bc47b0`.
- Pre-launch real con el ZIP/Bootstrap anterior: PASS, 228/228 JAR verificados. No se ejecutó Minecraft ni hubo login de prueba; sincronización multijugador sigue NOT TESTED.
- El servidor estaba detenido (sin proceso Java ni listener 25565); no se modificaron sus archivos, el mundo ni Prism. Informe: `docs/distribution/KXCRAFT-1.0.23-HOTFIX1-PUBLICATION-20261205.md`.

## Estado vigente — KxCraft Updater 1.0.5 — 2026-12-06

- Publicado y promovido: Updater 1.0.5, secuencia 20; bundle exacto 24.027 bytes, SHA-256 `a0e3062f6449bdf6159bb08e710ab70c3e30dd1390057989675861bb83149e3e`. El manifiesto de contenido firmado permanece en secuencia 1 con config y resourcepacks vacíos en r0.
- Validación posterior en perfil desechable derivado de `Candidato`: Bootstrap 1.0.0/Updater 1.0.4 migró a 1.0.5; Packwiz aceptó el canal permanente (228 mods). Dos arranques llegaron al menú con Java 21, `-Xms4096m -Xmx6144m`; el segundo no volvió a aplicar el manifiesto vacío. Preferencias personales, servidores guardados, resource pack existente y shaders conservaron sus hashes.
- El canal permanente de Packwiz y KxCraft 1.0.23 no se modificaron. No hubo intervención de Prism activo, servidor o mundo. Actualizaciones de configuración y recursos no vacías quedan NOT TESTED. Informe: `docs/distribution/KXCRAFT-UPDATER-1.0.5-PUBLICATION-20261206.md`.

## Estado operativo — Starfall Crater de Astral Realms — 2026-12-07

- En `server/world-normal/datapacks/KxCraft-Structure-Frequency-20261118.zip` se vació la etiqueta de bioma de `astralrealms:has_structure/starfall_crater`; la estructura queda sin biomas elegibles cuando el datapack se cargue. No se tocó el mod ni otras estructuras.
- El servidor permanece detenido. No se validó runtime; la configuración aplicará al próximo arranque o recarga de datapacks. Starfall Crater ya generado en chunks existentes no se elimina.
- ZIP actualizado: 124 entradas; todas las 123 anteriores conservan contenido. SHA-256 `9058086967E3825E26D6C40D8FFBD372F8C36862BC7FDF4C3EF5B0FAA807C47D`. Respaldo anterior y hash constan en `docs/distribution/ASTRALREALMS-STARFALL-CRATER-DISABLED-20261207.md`.
## Estado histórico de distribución — KxCraft 1.0.24 / Updater 1.0.7, antes de secuencia 24 — 2026-12-11

- Packwiz público KxCraft 1.0.24: 228 mods; Updater 1.0.7 manifiesto secuencia 30; contenido secuencia 4 (`config r3`, `resourcepacks r1`).
- Hotfix privado de Fresh Animations/Colonists preparado en `distribution-v1/private-update-manager/preparations/1.0.24-client-animations-hotfix-20261211/`: EMF y ETF client-only; los dos resourcepacks por Paxi. Candidate Packwiz 230 mods, manifiestos propuestos seq. 31 y seq. 5.
- El candidato no está firmado ni publicado. Se conservaron intactos `site/`, Prism, servidor y mundo. Falta commit inmutable para los payloads, firma de producción y despliegue autorizado.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.24-client-animations-hotfix-20261211/REPORT.md`.
## Updater 1.0.8 — metafiles Paxi publicado — 2026-12-11

- Updater firmado secuencia 32. Bundle inmutable: 63.663 bytes, SHA-256 `a231e8d9689f098f7b03cbb746a9278c2197c47d5ed3d392a714f2d96c841c3d`; manifiesto SHA-256 `6981f3d81a51f1939bbb0a39a461530230f05be5b2884942e9d0a555b555d717`.
- Soporte genérico para metafiles Paxi de resource packs; se validan, descargan, verifican, actualizan y retiran dentro de la transacción del Updater. 8/8 regresiones Paxi y 23/23 regresiones previas, en PS5.1 y PS7.
- Prueba desechable: Updater 1.0.7 reprodujo el rechazo; 1.0.8 instaló ambos paquetes, el segundo prelaunch no ejecutó Packwiz ni volvió a descargarlos, y Prism alcanzó el menú. El log de recursos enumeró los dos packs; no se verificaron visualmente sus efectos dentro de un mundo.
- Firma, bundle HTTPS y Packwiz 1.0.24/230 verificados; Pages workflow `48728165378` SUCCESS. No se tocó Prism activo, servidor, mundo ni `options.txt`.
- Informe: `docs/distribution/KXCRAFT-UPDATER-1.0.8-PAXI-METAFILES-PUBLICATION-20261211.md`.

## MineColonies — localización de carteles, primera etapa — 2026-12-11

- Versiones idénticas cliente/servidor: MineColonies 1.1.1403, Structurize 1.0.832, Stylecolonies 1.15.64, Create Colony Logistics 1.3.3 y Paxi 5.1.3. Inventario: 14.774 planos en 37 packs; 23.141 líneas no vacías, 4.550 textos visibles únicos.
- POC privada en `docs/research/minecolonies-sign-localization/`: cinco niveles de Freight Depot; NBT verificado, solo cambian las dos líneas de cartel por nivel, pack ID/rutas conservados. JARs originales y contenido distribuido no se tocaron.
- MineColonies ya traduce el cartel dinámico de edificio con idioma del cliente. Paxi permite cargar el resource pack de traducciones globalmente. Los carteles literales ya construidos no se migraron porque el NBT no acredita autoría.
- Cliente Prism conectado detectado; no se usó para probar. La visualización real, el ancho y la construcción/mejora aisladas quedan pendientes; no iniciar traducción masiva.
- Informe, inventarios y ZIP privado del POC: `docs/research/minecolonies-sign-localization/REPORT.md`.


## Estado operativo — subniveles Sable de FranchoBro retirados — 2026-12-14

- Retirados del mundo world-normal los tres subniveles persistidos correspondientes a 5ed14d61-4263-4e89-a3ca-1115118bdf8e, 7ffeca5a-12e4-42f9-b774-62497f00fa97 y 082bd2bc-1028-4bbc-92bd-e4c3743f798b; la referencia anidada 529091d1-82b9-4547-a952-a7bf41aa68d9 desapareció con esos datos.
- La única estructura activa restante en los archivos inspeccionados es la protegida de maticana23 (65554155-7594-4057-89b2-a2b5aefbbbc0). Ocupación conservada: bit 128.
- Servidor detenido; sin respaldo nuevo, sin arranque y sin cambios en regiones normales del mundo. La causa raíz de la restricción fallida sigue sin verificarse.
