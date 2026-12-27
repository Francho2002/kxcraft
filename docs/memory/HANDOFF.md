## Handoff vigente — JEI 19.44.0.405 cliente — 2026-12-27

- Packwiz KxCraft 1.0.26 conserva 228 mods/233 entradas; Updater 1.0.11 secuencia 49, firma verificada.
- JEI `19.64.0.455` fue reemplazado por `19.44.0.405` con distribución client-only. EMI y el resto del inventario no cambiaron.
- No se inició Minecraft ni se modificó Prism, el servidor o el mundo. La prueba real de inicio del cliente sigue pendiente. El cambio es una medida ante el fallo del mixin JEI de Simulated 1.3.1, no una resolución de runtime confirmada.
- Informe: `../distribution/KXCRAFT-1.0.26-JEI-19.44.0.405-HOTFIX-20261227.md`.

## Handoff vigente — hotfix Gadgets & Gizmos / FTB Chunks — 2026-12-17

- Publicado en `main`: commit `8cf6991f8c5ae0a6713ca88e271afc367187a418`; Pages workflow `49976978641` terminó SUCCESS.
- Packwiz 1.0.25: 225 mods/230 entradas. Updater 1.0.11 seq39; contenido seq7/config r6. Hashes de los siete manifiestos/archivos publicados verificados por HTTPS.
- Gadgets & Gizmos no está en Packwiz ni `server/mods`. JAR archivado por hash en `server/_desechos/KxCraft-1.0.25-Gadgets-Gizmos-removal-20261217/`.
- FTB Chunks: minimapa `scale=1.5d`, texto `font_scale=0.75d`; el merge firmado migra los dos valores anteriores y mantiene otras preferencias. Loconautics continúa fuera.
- Servidor detenido; no iniciar como parte de este ciclo. Mundo y Prism intactos. El siguiente prelaunch de cliente consumirá la actualización.
- No hubo validación en juego. Un test auxiliar antiguo conserva una expectativa fija de 202 mods; el verificador del candidato actualizado pasó con 225.
- Informe: `docs/distribution/KXCRAFT-1.0.25-GADGETS-GIZMOS-FTB-SCALES-HOTFIX-20261217.md`.

## Handoff vigente — retiro de Loconautics en cliente y servidor — 2026-12-16

- Packwiz 1.0.25 publicado con 226 mods/231 entradas; Updater 1.0.11, manifiesto firmado secuencia 38. Pages workflow `49960885618` SUCCESS.
- Loconautics no está en `server/mods`; el JAR de 4.614.886 bytes se archivó en `server/_desechos/KxCraft-1.0.25-Loconautics-removal-20261216/` (SHA-256 `2cd0b33189b2ebdb3551b59aa8fb5cfef6b4b89d238b99b0185cf45bec05e5de`). Configuraciones preservadas en el mismo archivo.
- Servidor detenido y no iniciado; 215 JAR activos. No se modificaron mundos. Los clientes recibirán la retirada al siguiente prelaunch.
- Informe: `docs/distribution/KXCRAFT-1.0.25-LOCONAUTICS-REMOVAL-HOTFIX-20261216.md`.

## Handoff vigente — publicación FTB Chunks 1.0.25 — 2026-12-16

- Updater 1.0.11 secuencia 37 y contenido secuencia 6/config r5 publicados; Packwiz permanece 1.0.25 con 227 mods/232 entradas. No hubo cambio de inventario.
- FTB Chunks vuelve a defaults de escala (minimapa 1.0, texto 0.5), bioma oculto y FPS visible; el merge migra solo valores impuestos anteriormente y conserva preferencias diferentes.
- Bundle SHA-256 `a70c600d32137750d972188c88bc83b24675d898ad434d40420f08cac9d3ef4d`, commit inmutable `b8bcb40e878261c7e385769fc72e2206ea7370d0`. Manifiestos firmados en commit `576b6913bec2dc15c75b0c5ea9ad0ac10fa4dd28`.
- Pages workflow `49953282739` terminó SUCCESS; ambos manifiestos, firmas, Packwiz y bundle se verificaron por HTTPS y SHA-256. No se inició Minecraft ni se tocó Prism, servidor o mundo.
- Informe: `docs/distribution/KXCRAFT-1.0.25-FTBCHUNKS-CONFIG-HOTFIX-20261216.md`.

## Histórico — candidato privado de retirada de Loconautics — 2026-12-16

El estado anterior fue reemplazado por el hotfix publicado. Ver el informe final.

## Handoff vigente — limpieza Sable del 2026-12-16

- Se eliminaron del mundo detenido los cuatro subniveles activos de FranchoBro (`158b244d-...`, `c5b9b495-...`, `b890e02a-...`, `f45f94ca-...`). Quedó activo solo maticana23 (`65554155-7594-4057-89b2-a2b5aefbbbc0`).
- Se limpiaron las referencias operativas y bits de ocupación; los dos archivos regionales de maticana quedaron byte por byte intactos. No se hizo respaldo ni se arrancó el servidor.
- Informe: `docs/distribution/KXCRAFT-SABLE-ENTITIES-CLEANUP-20261216.md`. La carga al próximo arranque aún no se ha probado.
## Handoff vigente — KxCraft 1.0.25 publicado — 2026-12-14

- GitHub Release `kxc-1.0.25-final` está estable y `latest`: https://github.com/Francho2002/kxcraft/releases/tag/kxc-1.0.25-final. ZIP 510.670.415 bytes; SHA-256 `5a5d384ddcade70ac49773af547ab251a551ade3aa9df2a6140c0c56d7280aeb`.
- Packwiz 1.0.25/227 mods/232 entradas. Updater 1.0.9, secuencia 36; contenido firmado secuencia 5/config r4. Bundle commit inmutable `dc376d703e7c123c91cdb9d841ccd56db2fe1667`; Pages commit `50a215e7dbca95168559e1eb8bb211d10683715c`, workflow `49415152313` SUCCESS. Hashes live y ambas firmas verificados.
- Funciones publicadas: shader predeterminado con desactivación manual respetada, Forgematica Ctrl+N, y retiros de Going Ballistic, CBC Enhanced Shells, Sable Long Range Warfare y CBC Advanced Technologies.
- No arrancar servidor por esta publicación: no fue tocado y la última documentación previa indica que quedó detenido tras aplicar el delta. Prism y mundo no se tocaron. Minecraft/runtime y migración a un perfil no se probaron; la validación se limitó al empaquetado, firmas, HTTPS y despliegue Pages.
- Informe: `docs/distribution/KXCRAFT-1.0.25-PUBLICATION-20261214.md`. Candidato de preparación: `distribution-v1/private-update-manager/preparations/1.0.25-shader-forgematica-cbc-removals-private-20261214/candidate/REPORT.md`.

## Handoff histórico — delta de servidor KxCraft 1.0.25 aplicado antes de publicar — 2026-12-14

- El candidato privado 1.0.25 se preparó sobre Packwiz 1.0.24 publicado (231 mods/236 entradas), conservando como base el ZIP de configuración privado 1.0.24 más reciente. Staging Packwiz: 227 mods/232 entradas; Updater 1.0.9 y contenido seq5/config r4 siguen en draft. El ZIP candidato mide 510.670.415 bytes (SHA-256 `5a5d384ddcade70ac49773af547ab251a551ade3aa9df2a6140c0c56d7280aeb`); bundle Updater 1.0.9: 63.996 bytes (SHA-256 `b9e118c3b2d476b94deb11e91dedfe2735578cdc60366adf9a15529ef92e1572`). No se publicó ni firmó.
- Con autorización del usuario, se aplicó el delta en el servidor detenido. Se movieron `cbc_going_ballistic-0.3.1.jar`, `CBCmoreshells-1.5.1.jar`, `cbc_at_Neoforge_1.21.1_0.1.4c.jar` y `createarms-1.0.0.jar` desde `server/mods/` a `server/_desechos/kxcraft-1.0.25-mod-removals-20261214-185428/`. Los cuatro SHA-256 se verificaron; el inventario del servidor quedó en 216 JAR. Los archivos se movieron, no se copiaron. Servidor sigue detenido; no se inició, no se tocaron mundo, configuraciones ni Prism.
- Warium: Better Missiles y Create Big Cannons base permanecen. Sin pruebas runtime. Informe de aplicación: `docs/distribution/KXCRAFT-1.0.25-SERVER-DELTA-APPLIED-20261214.md`; candidato: `distribution-v1/private-update-manager/preparations/1.0.25-shader-forgematica-cbc-removals-private-20261214/candidate/REPORT.md`.

## Handoff vigente — Limpieza de subniveles Sable, preservada estructura de maticana23 — 2026-12-12

- Con el servidor detenido, se archivaron los cuatro subniveles de FranchoBro que estaban activos: UUID `8a3dadb6-a855-431b-9c15-588243452091`, `e79f776f-8a03-415c-8b7d-e51213047ddc`, `dca1833c-1532-4d14-89a0-8c2a11a6859a` y `7fab651c-e895-47c7-a4df-5f36c38d02f7`.
- Se preservó byte por byte el subnivel de maticana23, UUID `65554155-7594-4057-89b2-a2b5aefbbbc0`, junto con su índice. Se respaldaron los datos previos y se verificaron hashes.
- Informe: `server/rollback/sable-sublevels-pre-cleanup-20261212-232527/SUBLEVEL-CLEANUP-REPORT.md`; archivos archivados en `server/_desechos/sable-sublevels-cleanup-20261212-232527/`.
- Se limpiaron referencias operativas a los cuatro UUID retirados. No se modificaron terreno, chunks, mods ni configuraciones.
- Causa inmediata confirmada en los cuatro crash reports del 2026-12-12 (00:38, 00:46, 23:02 y 23:10): el `simulated:swivel_bearing` del subnivel `8a3dadb6-a855-431b-9c15-588243452091`, plot `(0,6)`, reintentó restaurar una restricción y Sable rechazó el segundo anclaje porque su cuerpo no era un subnivel aunque la posición seguía en la plotgrid.
- El respaldo previo muestra `SubLevelID=c6f54861-3323-4ed4-af23-70a5fc39b791`, ausente de los cinco subniveles del snapshot del crash. El bloque guardó `SwivelPlate=[20481032,128,20505608]`; el registro del plot `(0,12)` era otro UUID (`7fab651c-e895-47c7-a4df-5f36c38d02f7`), y sus bloques de enlace apuntaban al padre `8a3dadb6-...`. Esto confirma una referencia persistida inconsistente; cómo se volvió obsoleta todavía no está demostrado.
- La secuencia confirmada es lookup de `SubLevelID` en `checkPersistence` → `reattachConstraint` → `attachConstraints` → validación de Sable. El error fatal se dispara al cargar/tickear esa estructura; acercarse al grupo podía provocar esa carga. La causa inmediata no fue la limpieza: los crash reports son anteriores a ella.
- Después de la limpieza, el log llegó a `Done` a las 23:34; el servidor está corriendo (PID 11180, TCP 25565 escuchando) al momento de esta nota. El log posterior no muestra la misma excepción, pero no acredita una prueba de acercamiento a la región. El origen histórico del UUID inválido sigue sin determinarse.
- Revisión del 2026-12-13: se excluyó por instrucción `crash-2026-12-12_23.10.43-server.txt`; el segundo más reciente (`23.02.22`) y los previos `00.46.08`/`00.38.22` repiten la misma excepción del swivel bearing anterior a la limpieza. Además, los reportes del 12-11 03:25 y 12-09 13:29 son OOM distintos, con heap máximo 8192 MiB y solo 12–13 MiB libres; no identifican un mod asignador concreto.
- El proceso iniciado por el administrador el 2026-12-13 alcanzó `Done (116.530s)` a las 18:29:54, PID 30108, puerto 25565 escuchando. `server/user_jvm_args.txt` seguía en `-Xms8G -Xmx8G` durante ese arranque; la memoria privada medida (~9,56 GB) es memoria total del proceso, no heap Java. El arranque también registró fallos de parsing de dos recetas, un mixin opcional de Create Flight Control y advertencias Sable por `gyro:removed_block_placeholder`; no se observó que impidieran `Done` ni se probaron como causa de los crashes.

## Handoff vigente — Spectator Camera Fix 0.1.1 instalado para el próximo arranque — 2026-12-11

- Se corrigió el guard de `DismountCameraPacket`: el bytecode real termina el envío con `RETURN`, no con `GOTO`. El parche desvía al retorno solo la rama no conductora y preserva el `GOTO` de la ruta de conductor.
- JAR instalado en `server/mods/kxcraft-spectator-camera-fix-0.1.1.jar`, 5.513 bytes, SHA-256 `C830CDF811B09A3ADAA7A0594E515A5530988AB8B425B3A3D0D85B960BE0B3FA`.
- Runtime desechable: logs confirman las tres transformaciones; `ServerPlayer.class` exportado conserva `getCamera`/`setCamera` vanilla y contiene los accesores `railways$camera$...`. Se detuvo tras la aclaración del usuario. No hubo prueba jugable ni `Done`.
- El JAR 0.1.0 se respaldó fuera de `mods/` en `server/_desechos/spectator-camera-fix-0.1.0-replaced-20261211/`, hash verificado. Railways, Create y el mundo permanecen intactos. No se reinició el servidor; el CoreMod queda pendiente del próximo arranque. Informe: `docs/distribution/KXCRAFT-SPECTATOR-CAMERA-FIX-0.1.1-SERVER-STAGED-20261211.md`.
- Pendiente para una sesión autorizada: probar posesión/desposesión de conductor, espectador vanilla, SecurityCraft y Aeronautics. No afirmar compatibilidad funcional aún.

## Estado actual — lobby restaurado — 2026-12-11

- JAR original, registro persistido `lobby` y hook de modo Aventura restaurados desde los respaldos con hashes verificados. La dimensión guardada ya existía y no se modificó.
- WorldSwitcher mantiene inventarios separados, respawn por mundo, carga automática y cambio de modo. El servidor está detenido; no hubo arranque ni prueba de login.
- Estado desactivado previo preservado en `server/_desechos/lobby-router-disabled-20261211-170049/pre-restore-current-20261211-204659-467/`.
- Informe: `docs/distribution/KXCRAFT-LOBBY-RESTORED-20261211.md`.

## Handoff anterior — MineColonies 35 estilos publicado — 2026-12-11

- Packwiz 1.0.24/231 mods/236 entradas y Updater 1.0.8 seq35 están publicados. ZIP Fase03: SHA-256 `e4ec5c156685417f21023d61dda33da013f871020c23870512d58193a0c72a70`, URL inmutable `https://raw.githubusercontent.com/Francho2002/kxcraft/b9292aec5a9dcdce653b7a40611fc9695231fcb5/distribution-v1/updater/content/payloads/paxi/resourcepacks/KxCraft-MineColonies-Localization-Fase03.zip`. Pages workflow `48852181923` SUCCESS; firmas RSA verificadas.
- En aquel momento, los overlays de 34 estilos estaban instalados en `server/blueprints`; sus 14.682 archivos tenían hashes correctos y el servidor estaba activo PID 32096.
- El prelaunch temporal restauró el ZIP en la primera pasada y usó fast-online (4 GET/0 Packwiz) en la segunda. Prism activo y mundo intactos; Minecraft no se inició.
- Excepciones: 301 contextos retenidos por el límite de 90 px, un cartel propuesto de Steampunk falta en NBT fuente y Corrupted solo tiene `level_placeholder`. No se migraron carteles existentes. Fortress/CCL conserva el alcance de traducción previo, no todos sus planos. Informe: `docs/distribution/KXCRAFT-1.0.24-MINECOLONIES-35-STYLES-HOTFIX-PUBLICATION-20261211.md`.

## Handoff anterior — hotfix de ruta Paxi Fase03, secuencia 34 — 2026-12-11

- Updater 1.0.8 continúa sin cambios; manifiesto firmado secuencia 34 y Packwiz 1.0.24/231 mods/236 entradas.
- URL Paxi Fase03 corregida al path raw inmutable `payloads/paxi/resourcepacks/`; ZIP conserva SHA-256 `0b3ce342aaf3b9c1947326c775572dfeea9cfb9f8a33ba1e2913af72a4bfaccc`.
- Pack SHA `529fea6325bd47e07a22bc19540354a2fa4bf0a5e76450ddf3567dc6b19fe4f7`; índice SHA `007d361878fb71b794869dd92d43487819e35ae04bb3cba76b6e80da7fdc886c`; manifiesto SHA `12e33ecaa5802cf08a4e1f26c79f2114f2a1302eaf8ea680af3fe051e1cd536b`.
- Pages workflow `48827798566` SUCCESS. Prueba integrada Bootstrap→Updater→Packwiz PASS en copia desechable; el segundo arranque fue 4 GET/0 Packwiz. No se modificaron Prism activo, mods, servidor ni mundo.
- Primera sincronización del perfil de prueba (230 JAR antes de actualizar al inventario público 231) tardó 89,5 s; registrar el antecedente, no atribuirlo a la nueva URL únicamente. Informe: `docs/distribution/KXCRAFT-1.0.24-PAXI-RESOURCEPACK-PATH-HOTFIX-20261211.md`.

## Handoff vigente — KxCraft 1.0.24 hotfix de Slate y blueprints MineColonies — 2026-12-11

- Publicada la secuencia firmada 33 de Updater 1.0.8: Packwiz 1.0.24/231 mods/236 entradas. Pack TOML SHA-256 `01e10ee6a663aee734c04a6a4d8f54a621541da736d1a7d35aa6e92f085736bf`; index `1228ac06fef9644d3aa5eaeff8c85b6980bbfe3115596420c0263c83de9da2c2`; manifest `2067cf53735644b7f11b35277cc3e2309a1072bbd15aa456b0cab89c6ee60054`. Pages workflow `48816942478` SUCCESS.
- Slate Crafting 1.1.0 client-only y el ZIP Paxi de localización se distribuyen por los metafiles públicos. SHA del JAR Slate `da0deba0c4e8edda8b7816f9642b2a9acc79f4f7cc12aa54dd7f383e1d676c8d`; ZIP Paxi `0b3ce342aaf3b9c1947326c775572dfeea9cfb9f8a33ba1e2913af72a4bfaccc`.
- Se copiaron a `server/blueprints` Fortress (486 archivos, 466 planos) y Create Colony Logistics (21 archivos, 16 planos); cada ruta, tamaño y SHA-256 coincide con el POC fuente. El servidor continuó activo (PID 25732); Structurize los tomará al próximo arranque. No se modificaron mundo ni colonias.
- El POC cubre 2 de 37 estilos y no tuvo validación visual/constructiva. Informe: `docs/distribution/KXCRAFT-1.0.24-SLATE-MINECOLONIES-BLUEPRINT-HOTFIX-20261211.md`.

## Handoff — MineColonies localization Fase 02 — 2026-12-11

- Candidato privado completo: docs/research/minecolonies-sign-localization/MineColonies-Sign-POC-Fase02.zip; SHA-256 6794cdf3ed8ac84c10827fe4aafa4f9a92ce030369c8f21db13dd3dd83e40cb6.
- Fortress builder1/builder2: 33 contextos, 182 ranuras (171 traducciones, 11 diagramas/valores preservados); 121/121 y 61/61 líneas de origen cubiertas. NBT independiente PASS; 56 espejos legacy.
- CCL Freight Depot niveles 1–5 incorporado al ZIP y su generador ahora exige coordenadas y llama al verificador independiente.
- es_es/es_ar se generan por separado. Prueba sintética confirmó claves/contextos distintos con mismo literal y traducciones distintas.
- El generador Fortress recalcula hashes finales y ejecuta freshness gate. Fixture con un plano futuro: el overlay previo fue rechazado y la reconstrucción conservó el archivo nuevo.
- No usar/intervenir Prism, JARs, Packwiz, servidor o mundo; no publicar ni commit.
- Próximo paso solo si se autoriza: prueba visual/constructiva en entorno desechable. El ancho en píxeles y el comportamiento de colocación/mejora no están verificados.

Informe: docs/research/minecolonies-sign-localization/REPORT.md.

## Handoff vigente — KxCraft 1.0.24 hotfix de cliente publicado — 2026-12-11

- Secuencia Updater 31 verificada; Packwiz queda en 1.0.24/230 mods/234 entradas. Pages workflow `48717206058` SUCCESS y los endpoints públicos coinciden en SHA-256 con los artefactos locales.
- EMF/ETF y Fresh Animations/Fresh Colonists se incorporaron al cliente. Los dos resource packs se bajan desde sus CDNs oficiales; no se subieron los ZIPs a KxCraft. El manifiesto de contenido sigue seq4/config r3.
- En el siguiente Pre-Launch, los perfiles existentes deben recibir los metafiles/JAR y Paxi cargar los resource packs. No se hizo prueba de Minecraft.
- `KxCraft.zip` de la Release existente no se reconstruyó; clientes existentes se actualizan vía Updater/Packwiz. Prism activo, servidor y mundo permanecen intactos.
- Informe: `docs/distribution/KXCRAFT-1.0.24-CLIENT-ANIMATIONS-HOTFIX-PUBLICATION-20261211.md`.
## Handoff vigente — Updater 1.0.7 Hotfix 3 publicado — 2026-12-11

- Updater seq30 y contenido seq4 firmados, publicados y verificados por HTTPS. ZIP: 61.776 bytes, SHA-256 `1c2f7c97075204341070687e919ac1fe4af30f6641de7df44bc106d990715adc`. Contenido config r3/resourcepacks r1, 15 configs y un resource pack.
- Los bytes inmutables están en commit `d41f193beb76f7cc7526c4d00c188310d3fe1d00`; ambos manifiestos se activaron juntos en `685db08b5d37e59bb51cbecf176e0cf5224f4d4d`. Pages workflow `48707793958` SUCCESS.
- La migración acotada de `servers.dat` y las configuraciones/Slate se ejecutarán en el siguiente pre-launch de cada usuario. No se ejecutó un pre-launch real ni Minecraft, así que la aplicación en un perfil queda pendiente.
- Packwiz sigue en 1.0.24/228 mods. Prism activo, servidor y mundo no se modificaron.
- Informe: `docs/distribution/KXCRAFT-UPDATER-1.0.7-HOTFIX3-PUBLICATION-20261211.md`.

## Handoff vigente — corrección del ZIP candidato 1.0.24 — 2026-12-10

- El ZIP privado se actualizó en la ruta efectiva y el seed de FTB Chunks: `minimap.scale=1.75d`, `font_scale=1.0d`, sin `ftbchunks:biome` en `info_order` y con el biome en `info_hidden`. El nombre visible de la entrada de `servers.dat` cambió de `KxCraft` a `mc.kabbix.com`; el host ya era y sigue siendo `mc.kabbix.com`.
- Los iconos de las capturas se identificaron con sprites de NCR 2.9.1. Candado: NCR-Encryption.json/showEncryptionButton=false; tilde verde: NCR-Client.json/showServerSafety=false. El manifiesto DRAFT fusiona ambos valores sin sustituir el resto de opciones. showNCRButton/showReloadButton=false son ajustes separados del menú multijugador.
- ZIP: 510.670.189 bytes, SHA-256 `a7ceee0ce4a7a5577f4246ce69f87c7caf3e71e9117dc34c7a567e41b47e9015`; respaldo pre-cambio SHA-256 `576ff507032d3bd8d136143d315a79abe2e3dde08b940a90ba026335e04f5467`. Verificación estática: 134 entradas únicas, config directo igual al seed y hash del manifest interno correcto. No se volvió a ejecutar el helper de seed ni se inició Minecraft.
- **Bloqueo de distribución a perfiles existentes:** Updater 1.0.7 no modifica `servers.dat`, y Packwiz lo preserva. Su merge SNBT tampoco admite `minimap.scale` o `info_order`. Hace falta una migración del Updater antes de afirmar que esos cambios llegan a usuarios actuales. Informe: `docs/distribution/KXCRAFT-1.0.24-FTB-SERVERLIST-CANDIDATE-20261210.md`; propuesta de contenido secuencia 4 sigue DRAFT con URLs `<COMMIT_SHA>`.
- Prism, el servidor, el mundo, Packwiz público y GitHub quedaron intactos. No firma, publicación, commit ni push.
## Handoff anterior — retiro de CMI y secuencia 29 — 2026-12-10

- CMI `0.1.0-dev` fue retirado del Packwiz publicado y del servidor detenido. El JAR de servidor está preservado en `server/_desechos/KxCraft-CMI-0.1.0-dev-removal-20261210/`, hash `433a42d15260fffae1e42832b3f44ceb1174870543a285a579f0dd643c9ea244`; los configs de CMI y el mundo no se modificaron.
- Packwiz 1.0.24 queda en 228 mods. Updater 1.0.7 manifiesto firmado seq29 apunta a `pack.toml` SHA-256 `68dd56a1f637a9ba8b9e8fd0723d5ee1435847e5d912f7ccfd94650a4f1b319f`. La firma RSA y los endpoints HTTPS se verificaron; Pages workflow `48677631521` terminó SUCCESS.
- No hay dependencias inversas obligatorias; CBC Security Breach tiene referencia opcional a CMI. El servidor quedó detenido y el arranque/runtime no se probó.
- Próximo paso operativo: el administrador puede arrancar el servidor cuando decida y comprobar la carga sin CMI. No reinstalar CMI hasta contar con una versión compatible.
- Informe: `docs/distribution/KXCRAFT-CMI-0.1.0-DEV-REMOVAL-20261210.md`.

# Handoff histórico — publicación y aplicación del hotfix CMI — supersedido el 2026-12-10

## CMI — hotfix de compatibilidad publicado y aplicado

- Se publicó en Packwiz KxCraft 1.0.24 el JAR con el único cambio en `META-INF/neoforge.mods.toml`: rango de Radars `[5.1.3-1.21.1]`. SHA-256 del JAR distribuido e instalado: `433a42d15260fffae1e42832b3f44ceb1174870543a285a579f0dd643c9ea244`.
- Manifiesto firmado del Updater 1.0.7: secuencia 26; Packwiz 229 mods/231 entradas. Pages workflow `48663135070` terminó SUCCESS y el JAR/índice/manifiesto se verificaron por HTTPS.
- El servidor estaba detenido durante el reemplazo y sigue detenido. El JAR original está respaldado; no se tocó Prism ni el mundo. No se probó el arranque/runtime.
- Informe vigente: `docs/distribution/KXCRAFT-CMI-RADARS-RANGE-HOTFIX-20261210.md`. Preparación inicial preservada en `distribution-v1/private-update-manager/preparations/1.0.24-cmi-radars-range-hotfix-20261210/` como evidencia histórica.

## Delta anterior de KxCraft 1.0.24

- Delta aplicado con el servidor detenido; inventario de 218 a 219 JAR. Se agregó Warium: Better Missiles 1.1.0, se reemplazó Create: Radars 0.4.9.4 por 5.1.3 y se actualizaron cinco opciones experimentales de Loconautics.
- Respaldo verificado: `server/_desechos/KxCraft-1.0.24-server-delta-20261210/`. El servidor sigue detenido y el arranque/runtime quedan pendientes; mundo y Prism intactos.
- Informe: `docs/distribution/KXCRAFT-1.0.24-SERVER-DELTA-APPLIED-20261210.md`.

## Handoff previo — Updater 1.0.7 Hotfix 1 publicado — 2026-12-10

- Secuencia firmada 25; bundle 54.987 bytes, SHA-256 `11b94cbb6bcae819175a4bc5029fad2db9c6dbfd3ab47322cb6143c6239f5543`, commit inmutable `8ef7acd646c9a658fc23ca311f75fa1b96047ee6`.
- El flujo real de actualización pasó desde una copia del perfil 1.0.6/228: Bootstrap público → hotfix → Packwiz real → 229 mods y configuración firmada. Primer prelaunch medido: aproximadamente 87 segundos. La suite pasó 20/20 en PS5.1 y PS7.
- Manifiesto/firma y Pages verificados públicamente. No se tocó Prism activo, modpack, shaders ni servidor. El usuario puede volver a iniciar Prism para actualizar automáticamente.
- Informe: `docs/distribution/KXCRAFT-UPDATER-1.0.7-HOTFIX1-20261210.md`.
- Subagentes no disponibles en esta conversación; trabajo y revisión realizados secuencialmente.

## Handoff previo — publicación coordinada KxCraft 1.0.24 / Updater 1.0.7 — 2026-12-10

- Packwiz permanente: 1.0.24/229 mods, 231 entradas, índice SHA-256 `f6c2fd9693bd151f6d2bea5551fbcc6569d9e7c4a927eaf6eb29acc53ff6e46f`; MakeUp Ultra Fast 9.6 client-side está fijado por URL y SHA-256 oficial.
- Updater 1.0.7 secuencia firmada 24; bundle 54.995 bytes, SHA-256 `e009f75c6bfe910ade3ec269619d12ddb07b9494d86f1f4cb5cfd9e0811b570c`, commit inmutable `09083fbb6df32c60249e141ae7c359c8610bb66f`.
- Manifiesto de contenido firmado secuencia 3/config r2 con 12 operaciones. Pages workflow `48651271597`: build y deploy SUCCESS. Los endpoints y firmas se verificaron por HTTPS.
- Release `kxc-1.0.24-final` sigue en `latest`; no se reconstruyó el ZIP. Se omitieron pruebas runtime por instrucción expresa. Prism activo, servidor y mundo no se tocaron.
- Informe: `docs/distribution/KXCRAFT-UPDATER-1.0.7-PUBLICATION-20261210.md`.

## Evidencia previa al lanzamiento — Updater 1.0.7 — supersedida

- Los datos privados del candidato y las pruebas estáticas previas quedan archivados en `distribution-v1/private-update-manager/preparations/1.0.7-config-shader-snbt-private-20261210/candidate/reports/KXCRAFT-UPDATER-1.0.7-PRIVATE-CANDIDATE-20261210.md`.

## Release ZIP KxCraft 1.0.24 — publicación anterior — 2026-12-10

- Release `kxc-1.0.24-final` está en `latest`; ZIP 510.664.955 bytes, SHA-256 `aa124b24a4c7e23bbd4bf7af94913e94a63371ab89a894f30325f37fbb0d56ce`. Release: https://github.com/Francho2002/kxcraft/releases/tag/kxc-1.0.24-final.
- La release asset se conserva sin reconstruir; el canal Packwiz y los manifiestos vigentes se describen en el handoff coordinado al inicio del archivo.
- Al publicarse el ZIP aún no se había aplicado el delta del servidor; se aplicó posteriormente, según el informe de delta enlazado arriba.
- Informe del ZIP: `docs/distribution/KXCRAFT-1.0.24-PUBLICATION-20261210.md`.
## Registro de Updater 1.0.6 al momento de su publicación — 2026-12-10

- Updater 1.0.6 está publicado en secuencia firmada 22. Bundle inmutable: 51.540 bytes, SHA-256 `4979f12b3c60d0f5b2124137fe4f773857cda6ee9bf4db5c385bae1d31bfcf8e`; manifest y firma verificados por HTTPS. Pages workflow `48472847622` SUCCESS.
- Migración real en Prism 11.1.1 desechable desde el ZIP público exacto 1.0.23 y Bootstrap anterior, sin caché de contenido: pasó, instaló 228/228 mods y Minecraft alcanzó el menú principal. No se conectó a un servidor.
- Cinco arranques estables contra producción: 4 GET/2.361 bytes/0 Packwiz cada uno. Pre-Launch mediana 2.542,863 ms, P95/máximo 3.534,256 ms; dos corridas superaron 3 s. No iniciar otra optimización sin autorización.
- Packwiz sigue 1.0.23/228 y `latest` sigue `kxc-1.0.23-final`. No se tocaron Packwiz, manifiestos de contenido, KxCraft 1.0.24, Prism activo, servidor ni mundo.
- Fuentes localmente sincronizadas: Bootstrap `afa2641e…a962ae1`; Updater `788089ad…b320023`; ManagedFiles `897ff86e…c1a37fbe6`. Informe: `docs/distribution/KXCRAFT-UPDATER-1.0.6-PUBLICATION-20261210.md`.
- Revisión final independiente de Sol: **GO de distribución**. Confirmó por HTTPS la secuencia, firma, ZIP, workflow Pages y que Packwiz/latest permanecen en 1.0.23/228. Registró el rendimiento como observación: 2/5 corridas sobre 3 s; no pidió cambios ni reversión.
- Para una reversión compatible usar secuencia nueva 23 con el bundle 1.0.5; nunca volver a publicar secuencia 21. No se ejecutó reversión de producción.

## Evidencia prepublicación supersedida — Updater 1.0.6 — 2026-12-10

- Fotografía previa al despliegue; el ZIP exacto y sus resultados están preservados como evidencia de preparación, pero el artefacto ya está publicado en secuencia 22.
- Prism de prueba migró desde Bootstrap anterior sin caché selectiva previa a secuencia temporal 22 / Updater 1.0.6 y alcanzó visualmente el menú. Fixture bundle 51.116 bytes, SHA `75d366e072b2a76aa1e18ead457087ef92f22dc477c2db1284430a083402ba47`; utilizó endpoints loopback y clave temporal.
- Cinco recorridos de Pre-Launch: 4 GET, 1.724 bytes, cero Packwiz; mediana 2.399,953 ms y máximo/P95 2.493,709 ms. Cinco corridas confirmadas por 20 respuestas 200 / 8.620 bytes total. Offline: 1 GET 503, 0 bytes; red 98,956 ms, verificación local 2.135,997 ms, total 3.456,801 ms.
- Reparación real de un mod faltante con los scripts exactos del ZIP: 227→228, SHA esperado restaurado. Rollback de interrupción pasa regresión fixture; proceso Packwiz no fue terminado forzosamente.
- Evidencia completa en `distribution-v1/private-update-manager/preparations/1.0.6-prelaunch-performance-private-20261209/candidate/reports/UPDATER-1.0.6-FINAL-VALIDATION-20261210.md`. No se tocaron Prism activo, servidor, mundo, Packwiz público o modpack; no firma de producción/publicación/commit/push.
## Evidencia histórica supersedida — Updater 1.0.6 — 2026-12-09

- El candidato permanece privado, intacto y en **NO-GO**: ZIP 50.640 bytes, SHA-256 `5a54e19d2a9df041f731aaf497f7e227eee13d2a5bdd4c8b7b5c4f575dc9761f`.
- Las suites siguen 46/46 PASS en PS5.1/PS7; cinco recorridos Bootstrap→Updater desde PS dieron 4 GET/1.724 bytes, 0 Packwiz, mediana 2.760,4 ms y máximo/P95 2.784,6 ms. No es una medición completa de Prism.
- La migración Prism desde Bootstrap anterior descargó el bundle candidato, pero falló por falta de caché autenticada previa del manifiesto selectivo y no inició Minecraft. No se determinó si el fixture omitió un requisito o si perfiles reales pueden carecer de esa caché.
- Packwiz integrado no se probó porque el endpoint HTTP local fue rechazado por HTTPS allowlist; Packwiz directo, usando HTTPS, devolvió 0 pero dejó un JAR ausente sin restaurar. Sol dictaminó NO-GO hasta validar la reparación integrada y sus hashes.
- Fallback offline en Prism desechable lanzó Java, pero tardó 9.343 ms externamente (updater 8.019 ms); no se aisló la red del hash completo de 228 JAR. No acredita el objetivo aproximado de 5 s. Se cerraron solo el Prism de prueba y el servidor fixture; el servidor productivo PID 19212 quedó intacto.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.6-prelaunch-performance-private-20261209/candidate/reports/UPDATER-1.0.6-INTEGRATED-VALIDATION-20261209.md`. No se modificaron candidato, Packwiz público, Prism activo, servidor, mundo ni GitHub; sin firma de producción, publicación, commit o push.

## Evidencia previa — candidato privado Updater 1.0.6 — 2026-12-09

- Candidato privado ZIP: `distribution-v1/private-update-manager/preparations/1.0.6-prelaunch-performance-private-20261209/candidate/packages/KxCraft-Updater-1.0.6-candidate.zip`, 50.640 bytes, SHA-256 `5a54e19d2a9df041f731aaf497f7e227eee13d2a5bdd4c8b7b5c4f575dc9761f`. Artefacto exacto revisado por Sol: GO técnico para conservarlo; **no publicar** con la evidencia actual.
- Suite final 46/46 en PS5.1 y 46/46 en PS7; `Test-SelectiveContent` y `Test-AuthenticatedContentCache` también pasan en ambos con el `ManagedFiles` final. Bootstrap firma/caché actual pasa por función en ambos runtimes. Medición directa de cinco arranques: mediana de proceso Updater 2.392 ms / 2.496 ms (PS5.1/PS7), 2 solicitudes de contenido y cero Packwiz. Fallback offline directo: 3.677 ms / 4.289 ms, 228 hashes, cero HTTP.
- Sigue sin ejecutar el recorrido completo Bootstrap→Updater→Prism para una secuencia 22 autenticada y no se lanzó Minecraft desechable. No afirmar el objetivo de <3 s para Pre-Launch completo. Los cinco tiempos de updater excluyen Bootstrap/Prism; baseline 1.0.5 fue completo y tuvo alta variación de red.
- La revisión externa halló y se corrigieron dos rutas TLS anidadas que podían habilitar fallback transitorio: clasificador del Bootstrap y manejo interno de `GetResponse()` de contenido. Las regresiones cubren excepciones Authentication/Cryptographic/TLS anidadas.
- Riesgos pendientes: camino online rápido confía en tamaño/mtime/recibo en vez de recalcular 228 hashes; fallback offline sí hashea, pero el recibo local no tiene firma independiente. El Bootstrap anterior no migrado necesita una conexión satisfactoria antes de obtener el fallback nuevo.
- Informe, resultados, hashes y logs: `distribution-v1/private-update-manager/preparations/1.0.6-prelaunch-performance-private-20261209/candidate/reports/UPDATER-1.0.6-CANDIDATE-RESULTS-20261209.md`. No se firmó producción, no se publicó ni se tocaron modpack público, Prism activo, servidor, mundo o GitHub. No commit ni push.

## Handoff vigente — KxCraft Updater 1.0.5 Hotfix 1 publicado — 2026-12-09

- Publicación terminada: el manifiesto de producción ahora tiene secuencia 21, Updater 1.0.5; firma RSA válida y SHA del manifiesto 51505ae763a07647376abc2a9d97fd6e28d0086c499095bcb6815d6ab6ce5e02.
- Bundle exacto de 26.342 bytes, SHA-256 8a87870fdaebacb98f78ef74c99127c8f2de9114118d6226750b62ce99539571, fijado a 6b08d340f64636de71caf756cb924a37c50493f2. Commit de promoción 5558043851f4316260efc648ab81ea2d878a48c7; Pages run 48399400259 SUCCESS.
- Sol revisó el estado publicado por HTTPS: PASS. Packwiz sigue 1.0.23/228 y GitHub Release latest sigue en kxc-1.0.23-final.
- Candidato validado: 23/23 pruebas en PS 5.1 y 7; fixture integrado Bootstrap→updater hijo exit 0, 228 JAR sin discrepancias; Prism desechable alcanzó el menú. No mundo abierto ni cambios en el perfil activo.
- Updater 1.0.6 ya está autorizado para desarrollo privado; consultar el handoff vigente al inicio. El plan de cachés LOD de Distant Horizons sigue cancelado; no hubo cambios al servidor ni al mundo.
- Reporte final: docs/distribution/KXCRAFT-UPDATER-1.0.5-HOTFIX1-PUBLICATION-20261209.md. Evidencia candidata: distribution-v1/private-update-manager/preparations/1.0.5-hotfix1-transient-http-20261209/candidate/reports/UPDATER-1.0.5-HOTFIX1-VALIDATION-20261209.md.

## Evidencia de preparación previa — candidato privado Hotfix 1 — 2026-12-09

- Candidato privado en distribution-v1/private-update-manager/preparations/1.0.5-hotfix1-transient-http-20261209/candidate/. ZIP 26.342 bytes, SHA-256 8a87870fdaebacb98f78ef74c99127c8f2de9114118d6226750b62ce99539571; updater script SHA-256 66d722299f66ff65b23c978451951c7feff516e48b335eb47b9c4098ad85433d; ManagedFiles idéntico al publicado. Baseline exacto 24.027 bytes / SHA a0e3062f6449bdf6159bb08e710ab70c3e30dd1390057989675861bb83149e3e.
- 23/23 pruebas de retries/safety pasan en Windows PowerShell 5.1 y PowerShell 7.6.9. Activación de secuencia 20→21 pasa con RSA efímera y loopback. La prueba no ejecuta el updater hijo.
- Prism desechable ejecutó el updater candidato desde wrapper privado, verificó estado Packwiz de 228 JAR con 0 hashes erróneos y alcanzó el menú. No se abrió un mundo ni se modificó el perfil activo. Falta la corrida única del Bootstrap vigente que active y ejecute el hijo, con salida/estado completos.
- Sol: GO técnico para publicar después de firmar secuencia 21 con producción y verificar manifiesto, ZIP y descargas HTTPS. No se firmó ni publicó. La prueba E2E integrada terminó en 0, activó seq21 y comprobó 228 archivos con 0 hashes erróneos; el runtime Prism con wrapper llegó al menú.
- La medición normal de arranque no quedó aislada. La pasada pública de 234 GET mide la red/CDN y caché; no atribuir su variación al código ni los 268 s previos a la carga de componentes al updater.
- Cambio de arquitectura documentado: no habrá distribución de cachés LOD de DH en 1.0.6. El orden operativo futuro es terminar la pregeneración con Chunky y luego valorar retirar Chunky/agregar DH server-side en una tarea separada.
- Reporte: distribution-v1/private-update-manager/preparations/1.0.5-hotfix1-transient-http-20261209/candidate/reports/UPDATER-1.0.5-HOTFIX1-VALIDATION-20261209.md. No se realizó commit, push, publicación, firma de producción, cambio en Packwiz, Prism activo, servidor ni mundo.

## Handoff histórico — candidato KxCraft 1.0.24 antes de la publicación — 2026-12-08


- ZIP: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/packages/KxCraft.zip`; 512.047.945 bytes, SHA-256 `a65aef70cda42d10b61836dd90be4df0df3b11a2d0ca832a9fdffc92473458f0`. Respaldo anterior: `candidate/verification/KxCraft-before-keybinding-review-20261207.zip` (512.047.951 bytes, SHA-256 `f74cd0a35cb4af9e5e3418ac147a60f93f7fa3e6909a6b82e9f7cf6280bb589c`).
- `options.txt` del ZIP: Iris reload sin asignar, Sable Cleanup `OPEN_LIST` en F9 y ragdoll de Sable en H simple. La causa directa anterior era `H:CONTROL` (Ctrl+H), no H sola. H también está asignada a Create Arms HUD en el ZIP y a Locknar helmet devices en los perfiles Prism leídos; no se cambiaron esos bindings y su interacción requiere prueba manual.
- Solo cambió `KxCraft/.minecraft/options.txt` dentro del ZIP; las otras 129 entradas siguen iguales tras descomprimir. Perfil Candidate de Prism leído pero no escrito. No se inició Minecraft: la nueva asignación todavía requiere prueba manual.
- El propietario confirmó que el arreglo previo del primer guardado de YARL ya funcionó en su importación limpia. La causa de la asignación Ctrl+H no está identificada; no atribuirla a YARL.
- Packwiz privado: 229 entradas; Better Missiles 1.1.0-NEOFORGE y Create: Radars 5.1.3 fijados; índice SHA-256 `a4e9fa703fb3d8e3347c94b8fe5caef1e7d3e8f7145a863285d605201547e027`. Required deps de Radars y rango opcional de Better Missiles satisfechos estáticamente. Sable Long Range no está en el candidato actual; sus dos fichas se quitaron localmente (270→268). El delta de servidor está staged, no aplicado; ZIP, Prism, servidor y Packwiz público no cambiaron. Runtime no probado. Informe: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-SABLE-LONG-RANGE-CREATE-RADARS-20261208.md`.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KEYBINDINGS-RAGDOLL-IRIS-SABLE-CLEANUP-20261207.md`. No se tocó Prism, servidor, mundo, Packwiz público; no se firmó ni publicó ni se hizo commit/push.

# Handoff anterior — candidato privado KxCraft 1.0.24 — supersedido

- El ZIP privado ya no contiene `KxCraft-Texturas-Paxi-VanillaTweaks-Flores.zip`, descartado por el propietario por no funcionar en la práctica. Se mantuvieron separados `KxCraft-Mods-Espanol.zip` y `KxCraft-SimpleVoiceChat-es_ar.zip`.
- En `options.txt`, Iris shader reload está sin asignar; WariumCE conserva `R`. `options.txt` no está administrado por Packwiz ni por el manifiesto de contenido del Updater; el cambio solo viene en el ZIP de importación para perfiles nuevos.
- Aero Camera Sync 1.4.0 conserva su config porque el marcador `configSchemaVersion=5` evita el aviso de reinicio que podría salir en un segundo arranque si la config se regeneró con versión 0. `ragdoll_corpse-common.toml` permanece porque controla cadáveres en singleplayer/integrated server; el servidor controla los valores en multiplayer.
- ZIP actual: 264.918.455 bytes, SHA-256 `fd1e45a9eada1df1f08ee7becb4a0b514695bef16115a3437c7963814f53986b`. El ZIP actual coincide con `verification/KxCraft-before-aerosync-default-config-removal-20261207.zip`; backup previo a la reasignación de Iris: `verification/KxCraft-before-iris-reload-unassigned-20261207.zip`, SHA-256 `705c8b13fe47488c68908ed8c37a8598591d7aa71f375fb4580ffddfbd1d858f`.
- Auditoría estática de 25 configs sembradas: 18 llevan preferencias/efectos; Aero conserva su marcador de esquema para evitar el aviso de reinicio; 5 son candidatos de bajo valor (dos JSON Paxi vacíos, dos fuentes JEI legacy cuyo destino actual ya se incluye y un `jei-client.ini` con defaults); el orden de tipos JEI moderno es opcional. No se quitaron otros candidatos.
- DH 3.3.3, traducción Warium y VoiceChat permanecen como documentados. Packwiz privado 229 entradas; Packwiz público 1.0.23/228; manifiesto de contenido Updater sigue seq1/r0 vacío. No afecta perfiles existentes.
- Inicio de Minecraft, carga Paxi/resource packs y lectura runtime de configuraciones: NOT TESTED. No se modificaron Prism, servidor, mundo, publicación ni firma.
- Informe vigente: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-RESOURCEPACK-CONFIG-AUDIT-20261207.md`. La acción pendiente es cualquier limpieza adicional de configs y validación runtime; no se inició Minecraft.

# Handoff — snapshot inicial del candidato 1.0.24, supersedido — 2026-12-07

- Se consolidó el candidato privado 1.0.24 desde el material local de 1.0.23. Incluye configuración y preferencias de Slate, el diseño personal `minecraft.title.json` y No Chat Reports 2.9.1 cliente-only en el Packwiz privado.
- ZIP de importación: 270.593.578 bytes, SHA-256 `EFB7DAC0B1D3977CDA18BA2EF0C983963CD77137650983F4444EF33278C6C53F`; se copió byte por byte. El índice privado tiene 229 entradas; NoChatReports tiene URL Modrinth fijada y SHA-512. No contiene el JAR: Packwiz lo descarga según el metafile.
- La copia de `pack.toml` privada declara 1.0.24; la fuente de 1.0.23 permanece intacta. Candidato e informe: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/` y `.../reports/KXCRAFT-1.0.24-CANDIDATE-CONSOLIDATION-20261207.md`.
- Comprobaciones estáticas de empaquetado y metadatos: PASS. Runtime/descarga real con el índice candidato: NOT TESTED. No Chat Reports no está aún en el índice público.
- Updater 1.0.5 está publicado, pero el manifiesto público de contenido permanece en secuencia 1 con config y resourcepacks vacíos en r0; por tanto, perfiles existentes aún no reciben estas configuraciones. El ZIP candidato sí las entrega en importaciones nuevas.
- No se publicó ni firmó 1.0.24; no hubo commit/push ni cambios a Prism, servidor o mundo. Siguiente paso: revisión del candidato y decidir futuras validaciones/publicación.

# Handoff — KxCraft Updater 1.0.5 publicado — 2026-12-06

- Estado vigente: bundle exacto de 24.027 bytes, SHA-256 `a0e3062f6449bdf6159bb08e710ab70c3e30dd1390057989675861bb83149e3e`, fijado al commit `57d4cba0bdd911ceabd93b2b0aaf4a5da26e9c5d`.
- Manifiesto productivo firmado: secuencia 20, Updater 1.0.5; SHA-256 `74c2bd1d064a2be3e25b09e8a4a7dc3c1faac59becdcdf268673d832e40af48b`. El manifiesto de contenido está en secuencia 1, con config y resourcepacks vacíos en r0.
- Pages y firmas públicas verificadas; Packwiz permanece en 1.0.23/228 mods. No se publicaron configuraciones ni paquetes de recursos nuevos.
- Validación desechable: Bootstrap 1.0.4 actualizó a 1.0.5; Packwiz verificó 228 mods; dos arranques con Java 21 y `-Xms4G -Xmx6G` llegaron al menú. Preferencias, servidores guardados, pack existente y shaders conservaron sus hashes.
- Contenido con payload no vacío: NOT TESTED, consistente con ambas categorías vacías. Recuperación monotónica de laboratorio: secuencia 21 reinstaló Updater 1.0.4 y ejecutó su hijo/Packwiz por transporte loopback; replay de secuencia 20 rechazado. No fue necesario usar rollback productivo.
- NoChatReports: el metafile SHA-512 pertenecía al fixture privado de prueba; el índice Packwiz público actual no contiene ese mod.
- Revisión independiente: GO operativo, con la limitación de payloads no vacíos NOT TESTED. Informe: `docs/distribution/KXCRAFT-UPDATER-1.0.5-PUBLICATION-20261206.md`.
- No se modificaron KxCraft 1.0.23, el perfil Prism activo, servidor ni mundo.

## Histórico prepublicación — Updater 1.0.5 (supersedido el 2026-12-06)

- ZIP candidato exacto intacto: 24.027 bytes, SHA-256 `a0e3062f6449bdf6159bb08e710ab70c3e30dd1390057989675861bb83149e3e`.
- A/B/C con Java 21.0.11 y Xmx 4 GiB terminan en `OutOfMemoryError: Java heap space` antes del menú; A lo reproduce con Updater 1.0.4. A tuvo pre-launch exit 12 por el metafile NoChatReports sin SHA-256; B/C pasaron pre-launch. No se atribuye causalidad al updater ni a mods.
- El firmador corregido pasó 9/9 en Windows PowerShell 5.1 con RSA efímera. Recuperación monotónica limitada PASS: secuencia 21 instala bytes exactos de 1.0.4 y replay de secuencia 20 se rechaza; la prueba omite ejecutar el updater hijo.
- No se firmó con producción ni hubo commit, push, publicación, cambio de Packwiz, Prism activo, servidor o mundo. Candidato NO-GO para producción. Consultar `distribution-v1/private-update-manager/preparations/KxCraft-Updater-1.0.5-selective-content-private-20261206/candidate/reports/UPDATER-1.0.5-FINAL-RESOLUTION-20261206.md` y `UPDATER-1.0.5-PRODUCTION-PROCEDURE-20261206.md`.
---
## Handoff vigente — diseño Slate desde perfil Candidato — 2026-12-06

- Se actualizó el ZIP privado tomando como única fuente el archivo Slate del perfil Prism `Candidato`; no se utilizó el perfil `KxCraft` ni se modificó ningún perfil.
- JSON fuente e integrado idénticos: 2.827 bytes, SHA-256 `484AB1EDA3679645FD72A4079C36822195C3859FD13AFDB201347A7D766B2342`. Solo cambió esa entrada en el ZIP de 122 archivos.
- ZIP: 270.593.578 bytes, SHA-256 `EFB7DAC0B1D3977CDA18BA2EF0C983963CD77137650983F4444EF33278C6C53F`. Backup previo en `candidate/verification/KxCraft-before-slate-home-layout-update-20261206.zip`. Sin inicio de Minecraft, prueba visual, publicación ni cambios a Packwiz. Informe: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/SLATE-HOME-SCREEN-DESIGN-20261205.md`.

## Handoff vigente — toast de Interacciones sociales — 2026-12-06

- El ZIP privado de KxCraft 1.0.23 se corrigió para perfiles nuevos: `joinedFirstServer:true` oculta el tutorial vanilla de Interacciones sociales y su tecla queda en P. El perfil Prism leído tenía `joinedFirstServer:true`, pero N duplicada entre `socialInteractions` y `disable_voice_chat`; no se modificó.
- ZIP: 270.593.540 bytes, SHA-256 `F459ACB25B912C60F606199C31FB67BC37DD58CDAD32BADFE83A79A496A7A058`; 122 entradas, solo cambió `KxCraft/.minecraft/options.txt`. Backup previo está en `candidate/verification/KxCraft-before-social-interactions-toast-fix-20261206.zip`.
- `options.txt` no se sincroniza por Packwiz: el ajuste sirve para nuevas importaciones del ZIP. No se inició Minecraft, no se tocó Prism, el servidor, mundo ni publicación. Informe: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/EMOTECRAFT-CHAT-WARNING-20261205.md`.

## Handoff vigente — Spark servidor / No Chat Reports candidato cliente — 2026-12-05

- Spark 1.10.124-neoforge quedó instalado solo en `server/mods/`. El directorio pasó de 217 a 218 JAR; SHA-256 `647E8A81AFBE414DBA1DF4BA15FD06C5D32D4CB544E68828405E8E074C2E16DB`. El proceso Java y el listener 25565 siguen ausentes; no iniciar sin autorización.
- No Chat Reports 2.9.1 NeoForge 1.21.1 quedó solo en el candidato Packwiz cliente privado, no en el servidor ni Prism. El staging `candidate/site/pack/KxCraft/` parte del índice publicado verificado de 228 entradas y agrega la entrada cliente (229; SHA del índice `dea19f8de1e2489065eea80df900793f3db53af30f3c2dbb6ace4c5c61891c56`). El Packwiz publicado permanece sin cambios.
- El ZIP privado conserva `config/NoChatReports/NCR-Client.json` con `hideWarningToast=true`. El perfil Prism `Candidate` tenía `config/emotecraft.json` con `hideWarning=true`; el ZIP llevaba `false`, así que se fijó `true` para perfiles nuevos. Voice chat: menú V; el perfil probado asigna `disable_voice_chat=N`, mientras el ZIP lo deja sin asignar; Social Interactions N. ZIP candidato: 270.593.523 bytes, SHA-256 `F8E7A6FB1B8CF6A1C22DE7A9BF6BF0C135F5AE174891B8B812054C3BCCA42A1A`. Solo cambió la configuración de Emotecraft; no se modificó Prism ni se inició Minecraft.
- En el perfil probado, `emotecraft.json` tiene `hideWarning=true`; ese fue el único campo distinto respecto al ZIP previo. Su `options.txt` tiene `disable_voice_chat=N`, lo que explica que N abra el toggle de voz allí; el candidato mantiene ese toggle sin asignar. La rueda Emotecraft sigue en B. Falta probar el primer inicio de una importación nueva para confirmar que no aparezca la alerta.
- No Chat Reports también cambia el manejo de firmas/reportabilidad del cliente. Solo validaciones estáticas; no arranqué Minecraft ni el servidor y no hice prueba de chat. No firmé, publiqué, hice commit ni push. El updater no se modificó; perfiles ya instalados no reciben configuraciones del ZIP.
- Informes: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/EMOTECRAFT-VOICECHAT-KEYMAP-RECONCILIATION-20261205.md` y `SPARK-SERVER-NCR-CLIENT-CANDIDATE-20261205.md`.

## Handoff histórico — ZIP privado: Slate y Emotecraft corregidos — 2026-12-05

- Candidato bajo `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/`. ZIP `KxCraft.zip`: 270.593.098 bytes, SHA-256 `18FC0A5CD965CD8413304BD9E19C892C7911CF5A824F7395A11E9C879239E8CD`. Backup inmediato previo al cambio de Emotecraft: `candidate/verification/KxCraft-before-emotecraft-keyfix-20261205.zip`.
- El ZIP contiene las traducciones Paxi (1.369 claves Festive Skies y 826 Slate), las preferencias Slate (`setupDone=true`, `devMode=false`, `devGrid=false`), el orden JEI reconstruido y `config/slate/layouts/minecraft.title.json` (SHA `BEF118173323C78BA05580FB0411722FF9FC603EDC8A2290DA7DFDFE91CBA585`).
- Tras la alineación inicial (siete entradas añadidas y una JEI raíz actualizada), se retiró únicamente `config/create_submarine-client.toml`; comparación con el backup: 1 entrada retirada, 0 añadidas, 0 modificadas. Las configuraciones personales de Slate, el diseño de home, JEI y traducciones se conservaron.
- Se archivaron 14 archivos de configuración huérfanos desde `server/config/` y el árbol `modpack/` histórico, con hashes verificables en `server/_desechos/orphan-config-cleanup-20261205-220040/SHA256-MANIFEST.txt`. No se detuvo el proceso servidor, no se modificaron JAR ni el mundo. El índice Packwiz publicado de 1.0.23 no incluye Portable Hole; la fuente local `packwiz-client/` sí conserva un metafile viejo con URL placeholder y debe reconciliarse antes de reutilizarla.
- `options.txt` ahora vincula `key_key.emotecraft.fastchoose` (Open Emote Wheel) a `P`; Interacciones sociales se movió a `N`, sin colisión con otras teclas sin modificador. Solo cambió esa entrada del ZIP; sin prueba visual/runtime.
- En esa etapa No Chat Reports no estaba autorizado; su incorporación posterior solo al candidato cliente está en el handoff vigente.
- Prism, updater, Bootstrap, Packwiz publicado, servidor, mundo y web oficial permanecen intactos. No hubo publicación, firma, commit ni push. Perfiles existentes no reciben estas preferencias automáticamente; esa integración sigue bloqueada, no se cambió el updater.
- Informes actuales: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/SLATE-JEI-PROFILE-ALIGNMENT-20261205.md`, `SLATE-HOME-SCREEN-DESIGN-20261205.md`, `ORPHAN-CONFIG-CLEANUP-20261205.md`, `SLATE-DEVELOPMENT-MODE-FIX-20261205.md` y `EMOTECRAFT-CHAT-WARNING-20261205.md`. La primera iteración de traducción está preservada como histórico en el informe anterior.

## Handoff vigente — KxCraft 1.0.23 publicado y delta aplicado — 2026-12-05

- Release `kxc-1.0.23` está en `latest`; Packwiz 1.0.23/228; manifiesto RSA seq. 18. ZIP SHA-256 `ee37632c637f6313e13b9a9be8722cffea09063d33e3d83f2bf55d437042fad7`. Pages workflow 47520762705: `success`.
- Bloqueos de hashes/metadatos, `duplicates.json` y metafiles cliente corregidos; validaciones estáticas del publicador 78/78 y del candidato 55/55.
- Pruebas funcionales de Minecraft omitidas por instrucción del propietario; siguen `NOT TESTED`. El delta se aplicó offline con respaldo; el servidor no se inició después y no hubo cambios al contenido del mundo. Lobby Void y Prism están intactos.
- Los datapacks quedaron instalados y habilitados en `world-normal/datapacks`; 30 selecciones previas siguen habilitadas. Inventario: 216 JAR del objetivo más Lobby Void externo (217 físicos). La carga runtime y pruebas jugables siguen pendientes; Easy sigue sin aplicarse.
- Informe de delta: `docs/distribution/KXCRAFT-1.0.23-SERVER-DELTA-APPLIED-20261205.md`; publicación: `docs/distribution/KXCRAFT-1.0.23-PUBLICATION-20261205.md`.
## Handoff histórico — candidato KxCraft 1.0.23 antes de la publicación — 2026-12-05

- Candidato en `distribution-v1/private-update-manager/preparations/1.0.23-steel-unification-20261203/candidate`, privado y no aplicado. Conteos: 220 cliente / 224 Packwiz / 211 JAR objetivo de servidor (206 oficiales + 5 extras del objetivo). Lobby Void es extra manual externo con SHA `6AFBB09EE022A246386DC22AAD2D30A148B6C4CD93C9B5B866141E636B42F726`; no está en el objetivo. Baseline local es 210 gestionados + 1 manual; futuro total después de objetivo + extra: 212.
- Validadores estáticos: `Validate-KxCraft1.0.23Candidate.ps1` 52/52 y `Verify-KxCraftRawUraniumCompatibility.ps1` 32/32. Packwiz real en clon temporal: 220/220 mods, 0 faltantes/extras/hash mismatches.
- Servidor aislado Java 25.0.5 / NeoForge 21.1.265 arrancó dos veces; el filtro eliminó `createbigcannons:mixing/alloy_steel` y `wariumce:machine/blast_furnace_052_steel_ingot` en startup/reload/reinicio. Se corrigieron etiquetas para permitir los tres aceros como ingredientes; pruebas item/tag pasaron tras reload y dump de reinicio confirma memberships. Raw uranium tag pasó para ambos materiales tras reload, no se consultó directamente después del reinicio. Las conversiones aparecen 1:1 en el registro, pero no se fabricaron.
- Pendiente para GO: máquinas/procesos físicos (TFMG, CBC, Warium, raw uranium), crafting/reciclaje, JEI y sincronización con cliente, DH/shaders/Festive Skies, carga de datapack a ruta `<level-name>/datapacks/` mediante aplicación real, y persistencia de fábricas/inventarios/entidades en mundo existente. `rusty_block` solo tiene auditoría estática. **NO-GO**.
- La copia consistente fue hecha con el servidor principal detenido y luego modificada en el entorno desechable. La consola del segundo proceso de prueba tenía stdin cerrado, por lo que se terminó el proceso sin confirmar guardado limpio; no tratar el clon como copia consistente posterior al test. `server/world-normal/level.dat` conserva SHA `768517D6D95CE44D825A7BC1A78119169748EC0AF417987D989D887423924E4E`. No tocar Prism ni iniciar/aplicar al principal sin nueva autorización. Informe: `distribution-v1/private-update-manager/preparations/1.0.23-steel-unification-20261203/candidate/reports/KXCRAFT-1.0.23-RUNTIME-VALIDATION-20261205.md`.

## Handoff — feedback del cambio de modo silenciado en hooks — 2026-12-05

`worldswitcher-hooks.json` ejecuta `gamerule sendCommandFeedback false` antes de conservar los comandos gamemode para `lobby` (adventure), `creativo` (creative) y `default` (survival). JSON parseado y validado con dos comandos por grupo. El alcance suprime también broadcasts de éxito de otros comandos administrativos dentro de esos grupos; `announceSwitches` no se cambió. Original en `server/rollback/gamemode-feedback-silence-20261205/worldswitcher-hooks.json`. El log confirmó todas las dimensiones guardadas; PID 7148 fue terminado y TCP 25565 está cerrado. Confirmar aviso/modos en el próximo arranque. Informe: `docs/distribution/GAMEMODE-FEEDBACK-SILENCED-20261205.md`.

## Handoff vigente — lobby/creativo activos — 2026-12-04

El servidor está activo en PID 7148, iniciado con `server/run.bat`. WorldSwitcher listó `default`, `lobby` y `creativo`; ambos mundos custom se inicializaron vacíos con spawn `(0,65,0)` y base de bedrock. Se conservan grupos de inventario independientes y modos por mundo. El addon 1.1.0 enruta logins nuevos al lobby, pero aún falta probar con un jugador real. No se crearon portales. Informe, SHA y respaldo: `docs/distribution/LOBBY-CREATIVO-RESTORE-20261204.md`.

## Handoff vigente — candidato privado KxCraft 1.0.23 — 2026-12-04

- La rectificación elimina las dos rutas primarias en RecipeManager mediante un filtro específico al final de la reconstrucción. Arranque, `/reload` y reinicio aislado reportaron cero IDs prohibidos. El runtime posterior conserva 14.943 recetas y cinco dimensiones.
- Se conserva el tag de consumo con TFMG, Warium y CBC; las dos conversiones 1:1 siguen presentes. No se cambió ninguna receta consumidora ni la lista custom de Warium. Las máquinas físicas y las conversiones no se ejecutaron.
- La fuente/renovabilidad de `wariumce:rusty_block` no está cerrada. Tampoco se probó el cliente, la sincronización de recetas ni una copia actual del mundo. **NO-GO** hasta terminar esas pruebas sin usar el mundo productivo activo.
- Candidato 220/224 cliente y 211 JAR objetivo servidor. El delta sigue sin aplicar. La auditoría previa observó el servidor principal en PID 7668; en la comprobación más reciente no se encontró proceso Java de Minecraft ni listener local en 25565. No se inició ni modificó el servidor. Runtime aislado detenido tras guardado limpio. Informe: `distribution-v1/private-update-manager/preparations/1.0.23-steel-unification-20261203/candidate/reports/KXCRAFT-1.0.23-STEEL-RECTIFICATION-20261204.md`; el cierre anterior queda como evidencia histórica.
- Portable Hole se retiró de la composición privada: 220 mods Packwiz, 224 entradas, 211 JAR objetivo servidor; delta aún PENDING con backup requerido. Informe: `distribution-v1/private-update-manager/preparations/1.0.23-steel-unification-20261203/candidate/reports/PORTABLE-HOLE-REMOVAL-20261204.md`.
- Ragdoll Reactions: `server/config/ragdoll_reactions-server.toml` ahora tiene `[triggers.fall].enabled=false`; el umbral `minDamage=4.0` y los demás triggers se conservaron. No se confirmó recarga en runtime. Sable Ragdolls core es independiente y no expone aquí un switch exclusivo de caída para ragdolls de mobs.
# Handoff — catálogo público local corregido — 2026-12-03

- Se regeneró `web/public/mods.html` desde los mods coincidentes del Prism local y servidor local: 100 fichas; Create, TFMG, MineColonies y Create: Flight Control van primero; filtros por categoría reordenados y todos los iconos completos.
- Camera Mod y Create cobblestone se ocultaron por solicitud del propietario; Camerapture se conserva. No se retiraron JAR ni se modificaron Packwiz/Prism/servidor. El log y el inventario locales aún registran ambos excluidos, así que no afirmar que la página representa absolutamente todo el inventario. Reconciliar esa diferencia en una tarea distinta.
- Generador y builder de `mods.html` pasaron; 7 iconos nuevos respondieron HTTP 200. No hubo inicio de juego, commit, push ni despliegue. Informe: `docs/distribution/KXCRAFT-PUBLIC-CATALOG-RECONCILIATION-20261203.md`.

## Handoff — catálogo privado único y alineado — 2026-12-03

El catálogo privado se regeneró desde KxCraft 1.0.22 Hotfix 3: 220 archivos del Packwiz cliente, 210 JAR del servidor (inventario y hashes exactos), 246 modIds, 430 observaciones laterales. Se reemplazó la lista técnica obsoleta por la unión de inventarios vigente; 62 fichas quedan con fallback editorial y dos JARs no exponen descriptor reconocido. `index.html` raíz es la única página; `dist/modpack-visual-catalog/index.html` fue retirado y el builder ya no lo recrea. Detalle y hashes en `docs/distribution/PRIVATE-CATALOG-RECONCILIATION-20261203.md`.

## Handoff — registro faltante tras retirar Discovery — 2026-12-02

El error fatal del último intento no lo causaban los subniveles Sable. KxCraft-Structure-Frequency-20261118.zip contenía un structure_set para aeronauticsdiscovery:balloon_loot después de retirar el mod. Se quitó ese único archivo y su entrada de manifiesto. ZIP actualizado SHA-256 04bc37aded27fa213920cf7dc202af0893e1f30ce2c9cb703aaf15ddb006b7b3; respaldo exacto con SHA 84e1876e6717b8cde2df0c6495be9cbb4afa178a143bd41e0c74808324efa28d en server/rollback/KxCraft-Structure-Frequency-before-discovery-cleanup-20261202.zip.

Servidor apagado en la última comprobación; no se inició. Subniveles y datos de mundo intactos. Próximo paso: administrador inicia cuando quiera y revisa si NeoForge completa carga de registros. No declarar el arranque reparado hasta verificarlo. Informe: docs/distribution/KXCRAFT-DISCOVERY-STRUCTURESET-CLEANUP-20261202.md.
# HANDOFF — KxCraft 1.0.22 Hotfix 3 publicado — 2026-12-02

- Release [`kxc-1.0.22`](https://github.com/Francho2002/kxcraft/releases/tag/kxc-1.0.22) está en `latest` como Hotfix 3. Pages workflow `47015603423` SUCCESS; commit final de metadatos `92611c17b2af1f50e95e57855a2ed28c0e596bf6`.
- Packwiz `KxCraft` 1.0.22/220, manifiesto RSA secuencia 17. `pack.toml` SHA `839526e61308774c606f315dc92f57eec2c77f66a7a1e4b5c8703df8edf36a30`; `index.toml` SHA `1ec95ade4e2e464263a8102c2be84660a3af35c372dd8908908ed69b89bc0150`.
- Se quitaron del cliente AMBUSH y Create Aeronautics: Discovery; Manned Cannons ya estaba fuera desde Hotfix 2. Discovery se retiró también del servidor detenido, con backup SHA verificado. Inventario: 210 JAR (205 oficiales + 5 extras); no iniciar el servidor como parte de esta entrega.
- ZIP intacto: 270.539.337 bytes, SHA `ee37632c637f6313e13b9a9be8722cffea09063d33e3d83f2bf55d437042fad7`. La instancia existente recibe la secuencia por el canal Pre-Launch; no se tocó Prism.
- RSA, 220 hashes de metafiles, HTTPS, gate Pages y hashes del servidor: PASS. Minecraft/servidor no se iniciaron; pruebas funcionales pendientes. Detalle: `docs/distribution/KXCRAFT-1.0.22-HOTFIX3-PUBLICATION-20261202.md`.

## Handoff vigente — ragdolls de mobs Sable bloqueados — 2026-12-01
- Se añadieron las blacklist SavedData de Sable en las cuatro dimensiones existentes, bloqueando `minecraft` y los namespaces presentes en los JAR del servidor. Los ragdolls de jugadores se conservaron; no se borraron cuerpos ni datos de chunks.
- El NBT y el gzip pasaron validación estática. No iniciar el servidor como parte de esta tarea: confirmar la carga cuando el administrador realice su próximo arranque. Detalle y hashes: `docs/distribution/SABLE-MOB-RAGDOLLS-DISABLED-20261201.md`.

## Handoff vigente — worldborder de `world-normal` a 6.600 — 2026-11-30
- `level.dat` guarda diámetro 6.600, centro `(0,0)`; antes persistía 59.999.968 (default vanilla), no 80.000.
- Respaldo exacto en `server/rollback/worldborder-before-6600-20261130-210429/level.dat`. Servidor no iniciado; ningún chunk fue eliminado. Informe: `docs/distribution/WORLDBORDER-6600-20261130.md`.

## Handoff vigente — addon de dispersión CIWS retirado — 2026-11-30

- El propietario reportó que las máquinas dejaron de funcionar después de instalar el addon de dispersión CIWS y pidió retirarlo. El servidor estaba detenido; se movió el JAR fuera de `server/mods` a `server/_desechos/warium-ciws-tuning-rejected-20261130/`.
- Inventario activo volvió de 214 a 213 JAR. SHA archivado `2FA720F2DF3498715B589D602C7123EACE5C1C1629F7A4D1D3A25522EC84EC6D`; Warium original sigue intacto. Causa no aislada y mixin nunca validado en runtime.
- No iniciar ni reinstalar este addon sin nueva autorización. Packwiz, Prism, mundo y distribución no cambiaron. Ver `docs/distribution/WARIUM-CIWS-SPREAD-TUNING-20261130.md`.

## Histórico — KxCraft 1.0.22-hotfix publicado — 2026-11-30 (superado por Hotfix 2)

## Estado vigente — publicación y delta completados
- `kxc-1.0.22-hotfix` está en `latest`; commit `26d870d6b6b7ab0fc37bbe7a775dac793cc2d927`; Pages workflow `46547347081` SUCCESS.
- Packwiz: 1.0.22/223, manifiesto RSA secuencia 15. Se retiró Packet Fixer; NoTimeOut 1.0.1 está instalado solo en el servidor.
- Servidor: 213 JAR (208 oficiales + 5 extras), hashes conciliados; apagado y no iniciado. Packet Fixer quedó respaldado en `server/_desechos/KxCraft-1.0.22-hotfix-before-delta-20261130-214519/`.
- SNF permanece byte por byte igual; su JAR SHA-256 es `100c3746d61f0d0b399e2cce54a64b7b65db5fd102647238d25f59930ae9048f`. No se tocó Prism, mundo, jugadores ni configuraciones ajenas.
- No se ejecutaron pruebas funcionales por autorización expresa. Próximo paso: investigar los timeouts en una tarea autorizada y arrancar el servidor solo cuando lo decida el administrador. Informe: `docs/distribution/KXCRAFT-1.0.22-HOTFIX-PUBLICATION-20261130.md`.

## Histórico — estado inicial de KxCraft 1.0.22

## Handoff vigente — perfil aéreo pasivo y distancias 18/12 — 2026-11-30
- Aplicados los límites de AMBUSH, Hostile Skies y seguimiento/renderizado Sable; `server.properties` queda en view/simulation 18/12. El datapack activo contiene los overrides correspondientes y sus JSON pasan validación estática.
- Respaldo exacto: `server/rollback/aerial-passivity-before-20261130-191905/`. El servidor sigue detenido; no se inició ni se probó en runtime. La distancia de render local de clientes no se modificó.
- Informe, hashes y parámetros: `docs/distribution/KXCRAFT-AERIAL-PASSIVITY-20261130.md`.

## Histórico — distancias del servidor anteriores — 2026-11-30 (supersedido)
- `server.properties` pasó por valores anteriores de 18/18, 24/12 y 12/12 antes de quedar en 18/12. Informe histórico inicial: `docs/distribution/SERVER-DISTANCES-20261130.md`.


- Publicación completada: commit `a8edeb978ab7009f59e52fced3c5bbec9077a577`, Pages workflow `46377220331` SUCCESS, Release `kxc-1.0.22-final` en `latest`, manifiesto RSA secuencia 14.
- Packwiz 224/224; ZIP `KxCraft.zip` 270.539.337 bytes, SHA-256 `ee37632c637f6313e13b9a9be8722cffea09063d33e3d83f2bf55d437042fad7`. Descarga `latest/download` verificada por HTTPS.
- Delta aplicado con respaldo al servidor detenido: 213 JAR (209 oficiales + 4 extras), coincidentes por nombre/tamaño/SHA-256. Backup `server/_desechos/KxCraft-1.0.22-before-delta-20261130-044641/`; manifiesto SHA `eec47272efc428b2d88b8e2b8540bd850b6612f97ddfda75d10d6f16633a22ce`.
- Servidor principal no iniciado; Prism, mundo, jugadores y configuraciones persistentes intactos. Cero procesos Java y listener TCP/25565 al cierre.
- Cliente/shaders/multijugador/mecánicas nuevas: omitidos por autorización expresa; no afirmar PASS. Informe: `docs/distribution/KXCRAFT-1.0.22-PUBLICATION-20261130.md`.

---
# Histórico — HANDOFF de KxCraft 1.0.22 antes de publicación

- Preparación desde el inventario público 1.0.21. Candidato en `distribution-v1/private-update-manager/preparations/1.0.22-astral-dh-restoration-20261130/candidate/`; informe en `reports/KXCRAFT-1.0.22-CANDIDATE-STATUS-20261130.md`.
- Cliente: 224 mods; servidor: 209 oficiales + 4 extras preservados = 213. Cambios únicos de inventario comprobados: retirar Backpack Side GUI; reemplazar Better Distant Horizons 3.3.4+cubic.24 por Distant Horizons 3.3.3 cliente; añadir Astral Realms 1.4.1 e Ill-Tempered 1.0.0 cliente/servidor. Otros JAR y hashes conservados.
- SNF 0.1.0-dev permanece idéntico y fijado al commit `0c7c15ad3e95e1fde8df9baab60e56229f4133fa` (SHA-256 `100c3746d61f0d0b399e2cce54a64b7b65db5fd102647238d25f59930ae9048f`). Packet Fixer está; NoTimeOut y More Mob Variants no.
- Gate estático privado PASS. Arranque aislado Java 25.0.5 / NeoForge 21.1.265 alcanzó `Done (117.128s)` con 213/213 hashes; no se usó ni tocó el mundo productivo. Cliente/shaders y mecánicas nuevas siguen sin prueba jugable.
- ZIP import shell: 270.539.337 bytes, SHA-256 `ee37632c637f6313e13b9a9be8722cffea09063d33e3d83f2bf55d437042fad7`; sigue siendo el wrapper 1.0.21 y no actualiza a 1.0.22 hasta publicar el manifiesto. Secuencia 14 está sin firma.
- El servidor principal estaba detenido por confirmación del propietario; en la comprobación final no había proceso Java ni listener en 25565. No se aplicó el delta ni se tocó Prism, mundo, firma, Release, `latest`, Pages, commit o push. No continuar a publicación sin aprobación y revisión visual.

---

# HANDOFF — Brutal Bosses: probabilidad de aparición en 5%

Fecha: 2026-11-30

Se bajó `globalBossSpawnChance` en `server/config/brutalbosses.json` de 30 a 5, equivalente a 5/100 por cofre elegible. Distancia mínima 100 y multiplicadores 1.0 conservados. Respaldo y hashes en `docs/distribution/BRUTAL-BOSSES-SPAWN-SCARCITY-20261130.md`.

No se reinició ni detuvo el servidor. El proceso Java PID 6916 permanece sin listener TCP 25565; la configuración no está validada en runtime y se cargará en el próximo arranque.

---
# HANDOFF — SNF: ocultar resúmenes de diagnóstico en el próximo arranque

Fecha: 2026-11-30

Se agregó `-Dsable_network_fix.diagnostics.enabled=false` a `server/user_jvm_args.txt`. Se verificó que `server/run.bat` realmente lo lee con `@user_jvm_args.txt`; no se modificaron los otros cuatro argumentos ni `independentUdpKeepAlive=true`. Se contaron 48 líneas `SNF UDP diagnostics` en el último log. El servidor no tenía proceso del runtime ni listener en 25565 y no se inició. Archivo actualizado SHA-256 `ef4516bd22678a500ea3b7d6c834175984626036100c28a966843ba5f3fac808`. Informe: `docs/distribution/SNF-DIAGNOSTICS-QUIET-START-20261130.md`.

En el siguiente arranque, verificar que no reaparezcan las líneas periódicas y que siga funcionando AUTH/ALIVE UDP con el keep-alive independiente habilitado. Rollback: quitar solo esa opción JVM. No afirmar aún validación runtime.

---
# HANDOFF — KxCraft 1.0.21 publicado

Fecha: 2026-11-30

KxCraft 1.0.21 está publicado en `kxc-1.0.21-final` y `latest`. ZIP: 270.539.337 bytes, SHA-256 `ee37632c637f6313e13b9a9be8722cffea09063d33e3d83f2bf55d437042fad7`. Packwiz `/pack/KxCraft/` tiene 223/223 entradas; manifiesto RSA secuencia 13 verificado. GitHub Pages pasó finalmente en workflow 46359949717. Ver `docs/distribution/KXCRAFT-1.0.21-PUBLICATION-20261130.md`.

El delta se aplicó con el servidor detenido: 4 JAR archivados y 14 añadidos; 212 JAR finales coinciden con el inventario candidato (208 oficiales + cuatro extras). Backup en `server/_desechos/kxcraft-1.0.21-server-delta-20261130-022501/`. No se inició el servidor principal ni se tocaron mundos/configs durante el delta; posteriormente se añadió el flag de diagnóstico de SNF para el próximo arranque, documentado en `docs/distribution/SNF-DIAGNOSTICS-QUIET-START-20261130.md`. El servidor de prueba aislado alcanzó `Done` con SNF, pero no hay prueba de sesión cliente de UDP/snapshots/fallback TCP; no afirmar esas funciones verificadas.

Próximo paso operativo: el administrador puede decidir cuándo iniciar el servidor. Prism no se modificó. Mantener presente el límite de validación de SNF descrito en KNOWN_ISSUES.md.

---
## Handoff vigente — límite de naves naturales de AMBUSH — 2026-11-29
- Ajuste solicitado: tope global natural 4→2 en `server/config/ambush-common.toml`; tope por jugador permanece 8. El servidor PID 32284 siguió activo, sin reinicio ni validación de recarga en caliente. Hash final `A12459429052355E3D460A58C7200471E5173C2D18E09BE84B4D08991BB02776`. Informe: `docs/distribution/KXCRAFT-AMBUSH-SPAWN-SCARCITY-20261129.md`.

## Handoff vigente — FarmCollisionless y Mutant Monsters — 2026-11-29
- El servidor quedó detenido. `server/mods` contiene 202 JAR después de añadir FarmCollisionless 1.21.1-1.1.2 y su dependencia Jsonate 1.0.1. SHA-256 comprobados contra los JAR de staging.
- `server/config/mutantmonsters-common.toml`: cuatro pesos (Enderman, Zombie, Skeleton, Creeper) cambiados de 0.05 a 0.06; respaldo previo en `server/rollback/farmcollisionless-mutant-spawns-before-20261129/`.
- No iniciar el servidor como parte de esta tarea. La carga de mods y efecto de configuración no se han probado en runtime. No se tocó Prism, Packwiz, mundo ni publicación.
- Evidencia y fuentes: `docs/distribution/FARMCOLLISIONLESS-MUTANT-SPAWN-ADJUSTMENT-20261129.md`; manifiesto local: `server/_staging/farmcollisionless-server-delta-20261129/delta-manifest.json`.

## Handoff vigente — AMBUSH más escaso y Sable restaurado — 2026-11-29

- AMBUSH: único ajuste de configuración para el próximo arranque: `maxNaturalActiveShipsGlobal=4` (antes 12). Tope por jugador sin cambios en 8; datapack, probabilidades, flotas e invasiones manuales intactos. Límite blando; no reduce una flota ya iniciada.
- Sable 2.0.6: `sub_level_substeps_per_tick=2`.
- El servidor está detenido; los cambios todavía no se han cargado en runtime. Respaldo previo del TOML y del datapack: `server/rollback/ambush-natural-spawn-caps-before-20261129/`.
- SHA-256 del `ambush-common.toml`: `0487c2e630db9bf1a5386d3e635538aed1ca93853beead875ebebeb09154ae62`. El datapack conserva SHA-256 `404fa7aae46bc91baad0a68b0401339192441199aa6901a2264c11700c558f94`.
- Informe y verificaciones: `docs/distribution/KXCRAFT-AMBUSH-SPAWN-SCARCITY-20261129.md`. No se tocaron el perfil Prism, Packwiz, mods, GitHub ni el mundo fuera del datapack indicado.

## Handoff histórico — KxCraft 1.0.20 y ajustes operativos — 2026-11-28

- Release [`kxc-1.0.20-final`](https://github.com/Francho2002/kxcraft/releases/tag/kxc-1.0.20-final) está publicada y en `latest`. Commit de la publicación Pages/Packwiz: `a6be472a469923cb1ed93469e8e97d6c7c21daa8`; Pages workflow `45967536953` SUCCESS.
- Canal único Packwiz: 1.0.20/210, Updater 1.0.4, manifiesto firmado secuencia 12. `pack.toml` SHA `c8c64f375a31f4125a109ecaba6035f931b3fa923f815b40ceec3dd1821b19f7`; `index.toml` SHA `a14737f30922306ef8167ae913126117e6f9875a37f6a415c4ff03a3a39b3a1c`.
- ZIP `KxCraft.zip`: 270.520.607 bytes, SHA-256 `3482297e0af08cab700abfa0ff9374f7712eb5e804e5de88f715675cc95392a0`, igual al wrapper 1.0.19; GitHub Release informa el digest esperado. `latest/download` redirige al tag 1.0.20.
- El delta se aplicó con el servidor detenido, sin crear respaldo por indicación del propietario: tres altas con SHA verificado. RadioFM ya estaba ausente. La carpeta del servidor quedó con 200 JAR activos incluyendo extras locales NoTimeOut y Sable Cleanup; Chunky, Packet Fixer, Sable, configuración y mundo se preservaron. No iniciar el servidor sin indicación del administrador.
- No modificar Prism; quedó intacto. No se inició Minecraft ni se hicieron pruebas jugables. Packwiz CLI no está instalado; la integración Fieldframe/CBC/Warium, overlays y audio permanecen pendientes de validación en juego.
- Informe: `docs/distribution/KXCRAFT-1.0.20-PUBLICATION-20261127.md`. El snapshot de candidato previo y sus pruebas estáticas están en la carpeta enlazada por `docs/INDEX.md`.
- El servidor sigue detenido. Los valores aprobados para reducir encuentros aéreos se aplicaron a las configuraciones y al datapack activo de `world-normal` para el próximo inicio. Respaldos verificados en `server/rollback/aerial-encounters-before-20261128/`.
- Sable 2.0.6 volvió a `sub_level_substeps_per_tick=2` en `server/config/sable-server.toml`. El servidor estaba detenido al hacer el cambio, así que el valor entrará en efecto en el próximo inicio. El ensayo previo con valor 1 no tiene medición runtime; el respaldo permanece en `server/rollback/sable-substeps-before-20261128-125512/`.
- Hay reglas de AMBUSH que retiran convoyes naturales tras 40 minutos cuando están lejos; el log muestra cinco escorts despawned sin jugadores a las 04:08. La atribución del barco denunciado queda pendiente; Hostile Skies también descartó dos Karve al no restaurar sus subniveles.
- Informe de cambios, evidencia y hashes: `docs/distribution/KXCRAFT-AERIAL-ENCOUNTER-TUNING-20261128.md`.
- Informe de prueba Sable: `docs/distribution/SABLE-SUBSTEPS-TEST-20261128.md`.

## Handoff histórico — KxCraft 1.0.19 publicado — 2026-11-27

- Publicación completa: Release [`kxc-1.0.19-final`](https://github.com/Francho2002/kxcraft/releases/tag/kxc-1.0.19-final) en `latest`; ZIP 270.520.607 bytes, SHA-256 `3482297e0af08cab700abfa0ff9374f7712eb5e804e5de88f715675cc95392a0` verificado por HTTPS en el asset versionado y `latest/download`.
- Pages terminó SUCCESS en workflow 45949818155; la portada muestra versión/hash 1.0.19 y Packwiz 1.0.19/204. Manifiesto Updater 1.0.4 secuencia 11 firmado permanece sin cambios.
- Commit final de `main`: `019d2ce181aea17fc4fc70ee51cfbeaff32919e5`; tag del Release creado sobre snapshot 1.0.19 commit `9f3bf5d242e94426b5bd2a5fd412cd5d79b59978`.
- Delta de cuatro JAR aplicado con respaldo verificado al servidor detenido. Prism y mundo no se tocaron. No iniciar servidor sin indicación del administrador.
- Informe: `docs/distribution/KXCRAFT-1.0.19-PUBLICATION-20261127.md`.

## 2026-11-27 - datapack CBC Going Ballistic y Warium

- El datapack de corrección está instalado en server/world-normal/datapacks/KxCraft-CBC-GB-Warium-Fixes-20261127.zip; 4.504 bytes, SHA-256 89E2337F67273EC9C9B4428C39FF976AF4267769706AE8D4821819E5417218ED.
- Incluye 22 correcciones de mapeos/propelente y ocho overrides de recetas CBC/Warium. Los 11 JSON pasan parseo estático; los JAR fuente no se modificaron.
- Servidor Java 25.0.5 PID 28064 activo. No se hizo reload ni reinicio. El pack todavía no aparece en la lista habilitada.
- Próximo paso: después del próximo arranque ejecutar /datapack enable "file/KxCraft-CBC-GB-Warium-Fixes-20261127.zip" last desde consola. El comando hace reload de recursos de inmediato. Revisar el nuevo latest.log; no declarar validación runtime hasta que las tablas y ocho recetas no presenten esos errores.
- SHA-256 de los mods fuente: Going Ballistic 0C06454DF5B7A2E6D1B82E001E761FC997E4EFC7C1028F2401B608149132DF25; CBC-AT 88FB40B3353308C90D68F4512B78B63FD7278D05915D9D8628CECAB9508EE58F; Warium AA0DD2FA8B5C8C2B4FFF40B4FE2189D94BC9D07240F43A5E6AF95D109B39E27E.

## Handoff vigente — DirectAuth: restauración automática desactivada en config — 2026-11-26

- Ambos `DirectAuth-config.json` (default y world-normal) quedaron con `sessionGracePeriod=0` y `loginTimeout=120`; backup y hashes originales/nuevos en `server/rollback/directauth-autologin-off-timeout-120-20261126-170740/backup-manifest.json`.
- `directauth.db` se consultó en modo solo lectura: 3 cuentas, ninguna con `isPremium=true`; no había auto-login de Modo Online activo. Se dejó intacta la base.
- Servidor Java 25.0.5 sigue activo; `server.properties` tiene `enable-rcon=false`. No reiniciar ni afirmar que el cambio ya rige en memoria. Para aplicarlo en vivo, el administrador debe ejecutar `directauth reload` en consola o `/directauth reload` como operador. La gracia de sesiones ya creada antes de la recarga puede subsistir hasta 600 s desde su creación.

## Handoff vigente — KxCraft 1.0.18 candidato privado — 2026-11-25

- Candidato staging en distribution-v1/private-update-manager/preparations/1.0.18-mod-restoration-20261125/candidate/: 198 cliente, 191 oficiales + Chunky = 192 servidor. Siete altas y una baja contra 1.0.17; el delta no se aplicó.
- Se reemplazó Corpse convencional por Sable: Ragdoll Corpse 0.4.0, y se incorporaron Simple Voice Chat 2.6.27, Patch 1.9.2, Hostile Skies 0.2.6, Discovery 2.3.0, AMBUSH 1.1.9 y Structures 1.1.0-Beta-3.1. Inventario reconciliado; el JAR activo de Corpse no se tocó.
- Ambos catálogos y Schematics están en staging; las 329 fichas se preservaron. Valores de configuración staged; hashes finales están en el informe del candidato.
- Validación estática PASS. No Packwiz install, cliente/servidor runtime, ZIP nuevo, firma, publicación, commit o push. Prism, servidor activo y mundo intactos.
- Informe: distribution-v1/private-update-manager/preparations/1.0.18-mod-restoration-20261125/candidate/reports/KXCRAFT-1.0.18-CANDIDATE-STATUS-20261125.md.
## Histórico — Handoff KxCraft 1.0.17 (supersedido por 1.0.18) — 2026-11-25

- Inventario Packwiz candidato: 192 mods cliente; Create Deep Seas se retiró. Su JAR registraba `create_submarine`, `create_abyss` y `create_high_seas`, ahora ausentes del candidato. Corpse y Create Aeronautics: Compatibility 1.1.3 permanecen; Loconautics se conserva con configuración candidata `enableCreateTrains=false`, `enableSableTrains=true`; Sable sigue en 2 substeps/tick.
- Servidor activo: 192 JAR tras el retiro previo respaldado de Magnum Torch. Delta sin aplicar: ocho retiros aprobados (incluido Deep Seas), dos altas y configuración candidata; resultado esperado 185 oficiales + Chunky =186. No iniciar ni aplicar.
- No tocar perfil Prism. El ZIP 1.0.16 se reutiliza byte por byte; transición de mods corresponde al mecanismo de actualización futuro, aún no ejecutado.
- Candidato secuencia 9 sin firma; estado público 1.0.16/200/secuencia 8. No commit, push, Release, promoción de latest ni Pages deployment.
- Catálogo técnico y páginas de Mods/Schematics regeneradas desde las fuentes del candidato. 210 registros técnicos, 101 fichas públicas, 329 schematics; Loconautics figura en el catálogo y no como faltante. El resumen marca 41 elementos afectados, 39 tarjetas públicas y 34 registros fuente (dos source-only). Deep Seas/High Seas se muestran faltantes donde corresponde.
- Verificación focalizada 32/32 PASS; sintaxis de los scripts cambiados y builds locales PASS. Packwiz CLI no disponible; no hubo instalación, Minecraft, Prism, servidor ni validación runtime.
- Informe final: `distribution-v1/private-update-manager/preparations/1.0.17-mod-removals-corpse-hold-20261125/candidate/reports/KXCRAFT-1.0.17-FINAL-UPDATE-20261125.md`. Auditorías: `CREATE-AERONAUTICS-COMPATIBILITY-AUDIT.md`, `LOCONAUTICS-COEXISTENCE-AUDIT.md` y `SABLE-PHYSICS-PERFORMANCE.md` bajo `candidate/reports/`.

## Histórico — Inventario conciliado antes del retiro de Magnum Torch; SuperChunk descartado — 2026-11-25

- Servidor apagado y no iniciado. El registro candidato 1.0.16 contiene 197 JAR; el inventario previo a los retiros DH/addon tiene 195 y el actual 193. 197→195: `superchunk-0.6.0.jar` y Simple Voice Chat 2.6.27; 195→193: Distant Horizons 3.3.3 y el addon CBC 0.1.1-dev. No hay altas ni sustituciones; no se restauró ni instaló nada.
- En ese corte previo al retiro de Magnum Torch, los 193 JAR activos concordaban exactamente con el manifiesto SHA-256; ahora son 192 tras la retirada respaldada. La auditoría de metadatos, incluidas bibliotecas Jar-in-Jar, encontró cero dependencias obligatorias ausentes por ID. Es estática y no equivale a un arranque verificado. Inventario, IDs, bytes y hashes: `docs/distribution/KXCRAFT-INVENTORY-RECONCILIATION-20261125.md`.
- Chunky 1.4.23, Lithium 0.15.4, Railways 0.2.1, CBC Neo Warfare y CMI original siguen instalados con hashes verificados. SuperChunk sigue ausente. Los datos/configuración de DH no se tocaron; 19 archivos activos coinciden por SHA antes/después.
- Inventarios SHA-256 completos: `server/rollback/dh-camera-addon-removal-20261125/server-mods-before.csv` (195; SHA `8A1A891FD1C8800D56D61B032576E43CCF6131DDD2539F5A7716F10C94E8F1CE`) y `server-mods-after.csv` (193; SHA `75358FF9CB1CE72AD1BE8173F3C25CC0A03E6D4215560688E3408070580B5FF1`). El baseline documentado de 197 quedó conciliado; véase docs/distribution/KXCRAFT-INVENTORY-RECONCILIATION-20261125.md.
- Única referencia de dependencia en metadatos del servidor: Vista → DH `optional`, `CLIENT`; no hay dependencia obligatoria. El DH cliente y el metafile Packwiz `side=client` permanecen.
- CAMERA-02C se conserva privado, sin instalación/publicación. La exportación mostraba `PATCHED_UNREFERENCED`; no declarar el crash CBC resuelto.
- Informe completo, opciones upstream, hashes de preservación y bytecode: `docs/distribution/KXCRAFT-DH-SERVER-REMOVAL-CAMERA02C-CLOSE-20261125.md`. No commit/push.

> Estado de SuperChunk: el proyecto fue descartado definitivamente el 2026-11-25. Las tareas, revisiones y pasos siguientes AC-03 documentados más abajo describen el estado histórico al 24-11 y ya no están vigentes.

## Handoff anterior — CBC Camera Null P0 y retiro de SuperChunk — 2026-11-25

- El servidor permanece detenido. Se retiró únicamente `server/mods/superchunk-0.6.0.jar`; copia verificada en `server/rollback/superchunk-retirement-20261125-015115/superchunk-0.6.0.jar` (7.186.302 bytes, SHA-256 `78BDC8D6087BA64FEB4D55560BBD98F2EE4893B352E9DB80C37CABC0FF9BAAE8`). Chunky y Lithium permanecen instalados. No se tocaron cliente, Packwiz, CMI, mundo ni JAR de terceros.
- El crash del 25-11-2026 01:21:39 confirma que `ServerPlayer.getCamera()` devolvió null dentro de `ChunkMap.modifyExpressionValue$coj000$cbcmodernwarfare$getCameraSectionPos`; el addon 0.1.1-dev (SHA-256 `586DEE4E8D26D8C91BFCDC9BBAF9FEA8C0A3D2A0E0831538A99F7F34258A2D40`) estaba instalado y su mixin figura cargado. El motivo exacto por el que el fallback no estuvo efectivo queda sin demostrar.
- No hay exportación Mixin de `ServerPlayer.class` ni `ChunkMap.class`; `server/.mixin.out` solo tiene seis clases de Create. No iniciar el servidor principal ni implementar 0.1.2 en este ciclo. Próximo paso, con autorización: obtener la clase transformada en una instalación desechable y aislada con `-Dmixin.debug.export=true`.
- El informe, bytecode, cronología y límites de evidencia se entregaron en esta sesión; crash: `server/crash-reports/crash-2026-11-25_01.21.39-server.txt`.

## Histórico — SuperChunk AC-03G — 2026-11-24 (proyecto descartado 2026-11-25)

- Checkout canónico `_custom_mods/SuperChunk-CBC`, rama `feature/kxcraft-adaptive-compute`, HEAD base `02519acfb37c1d57135a1cdd81be8510c5c578ba`; cambios AC-03 anteriores preservados, sin commit/push/instalación.
- La variante spline directa reduce el AST capturado de 51 a 19 dispatches. Probe AMD APP `gfx1201` FP64: paridad con replay CPU uncached y baseline bit-exacta (NaN por clase), antes/después de mutación y en cuatro tamaños. La mediana end-to-end fused fue 2,802 / 2,741 / 2,925 / 2,675 ms para 256 / 1.024 / 4.096 / 16.384; baseline 2,600 / 2,923 / 3,730 / 3,034 ms.
- Scratch a capacidad 16.384: 14.532.608 B; buffers totales: 24.589.633 B. Se añadió captura CPU/cache opt-in, acotada y apagada por defecto; el SHA explícito del JAR debe cotejarse externamente. La sesión real no se ejecutó.
- `gradlew check --offline`: PASS, 41 tareas; regresiones focales, probe y `git diff --check`: PASS, Java 21 / NeoForge 21.1.265 / MC 1.21.1. Sin Minecraft, servidor, cliente, GameTest o worldgen.
- Próximo paso: revisión independiente; después, si se autoriza, obtener referencias en instancia aislada con `superchunk.gpu.captureCpuReferences=true`, `superchunk.gpu.captureDir`, `superchunk.buildId` y SHA-256 del JAR cargado. Esto no integra los kernels en worldgen ni demuestra semántica productiva de cache.
- Informe: `_custom_mods/SuperChunk-CBC/analysis/AC-03G-TERRALITH-FUSED-SPLINES-CPU-REFERENCES-20261124.md`.

## Handoff — FTB Chunks sin protección territorial, con carga conservada — 2026-11-24

- FTB Chunks queda con `disable_protection: true` en el config predeterminado y override de `world-normal`; los claims/datos de mundo no se eliminaron.
- Forceload permanece en `force_load_mode: "default"`, límite 25. La carga offline requiere el permiso FTB; no se cambió ese modo.
- Backup: `server/rollback/ftb-chunk-protection-disabled-20261124-185743/`. No se inició el servidor; el cambio entra en vigor al próximo inicio.## Handoff vigente — SuperChunk AC-03F — 2026-11-24

- Se añadió una evaluación completa, experimental y offline de la captura Terralith: canonicalizador estructural, niveles topológicos, grupos de ruido/aritmética, etapas spline y buffer `double` común en VRAM. El host no calcula las coordenadas ni lee resultados intermedios durante el camino medido.
- La captura original (3.144 AST) se reduce a 60 expresiones y 51 dispatches. Estado SCNR SHA-256 `5D2F56930070A449DF8897C15FE4B0249141D9756A9CAA6AE2CD60F1A95AFFD4`. Todos los AST originales, 25 coordenadas principales, 14 seleccionadas y la raíz coinciden bit a bit salvo NaN comparados por clasificación, antes y después de mutar entradas en los cuatro lotes.
- Se corrigió el probe de coordenadas: argumento 24 conserva `selectedCount=14`, argumento 25 desactiva solo salida diagnóstica. El probe previo de 14 coordenadas fue repetido y permanece híbrido; usar las mediciones full-AST para describir la cadena integral.
- `gradlew check --offline --no-daemon` con `neo_version=21.1.265`, `minecraft_version=1.21.1`: PASS, 39 tareas, 33 ejecutadas/6 actualizadas. Ambos probes OpenCL AMD `gfx1201` FP64 PASS. `git diff --check` PASS.
- Sin inicio de Minecraft, cliente, servidor, GameTest o worldgen; no commit/push/instalación. No afirmar paridad de terreno, aceleración productiva, TPS ni chunks/s. El prototipo usa `UNCACHED_DIAGNOSTIC` y no implementa semántica runtime de FlatCache/Cache2D.
- Checkout y rama conservan cambios AC-03 preexistentes, sin stage/commit. Informe, tablas de medidas y memoria exacta: `_custom_mods/SuperChunk-CBC/analysis/AC-03F-COMPACT-FULL-TERRALITH-AST-OPENCL-20261124.md`.

## Handoff — DirectAuth login timeout 90s — 2026-11-24

- Timeout de autenticación DirectAuth configurado a 90 segundos en el mundo activo y en los valores predeterminados: `server/world-normal/serverconfig/DirectAuth-config.json` y `server/defaultconfigs/DirectAuth-config.json`.
- El servidor estaba cerrado durante el cambio. Se preservaron copias byte por byte en `server/rollback/directauth-login-timeout-90-20261124-184401/`; solo cambió `loginTimeout`. No se modificó el cliente ni la configuración de Simple Voice Chat.## Handoff vigente — SuperChunk AC-03E — 2026-11-24

- Checkout `_custom_mods/SuperChunk-CBC`, rama `feature/kxcraft-adaptive-compute`, HEAD base `02519acfb37c1d57135a1cdd81be8510c5c578ba`; se preservaron los cambios AC-03C/AC-03D. Sin commit/push/instalación.
- Prototipo experimental compilado en test sources: intérprete plano de coordenadas para los AST IDs de esta captura, reutiliza `df_noise_value`/estado SCNR y comparte el buffer coordinate-major con el kernel spline. Calcula 14/25 coordenadas en GPU; las otras 11 son replay CPU. `CacheLike` se aplana solamente como `UNCACHED_DIAGNOSTIC`.
- `check --offline --no-daemon` con Java 21.0.11, NeoForge 21.1.265, Minecraft 1.21.1: PASS, 38 tareas (34 ejecutadas, 4 up-to-date). Probe OpenCL FP64 PASS: batches 256/1.024/4.096/16.384, cinco calentamientos y veinte muestras medidas; resultados exactos en la semántica uncached de la captura.
- No se inició Minecraft/servidor/cliente/GameTest ni se generaron chunks. Sin instalación, commit o push. No afirmar integración worldgen, cache parity, rendimiento de terreno o chunks/s.
- Informe detallado y tabla de mediciones: `_custom_mods/SuperChunk-CBC/analysis/AC-03E-COMPACT-NOISE-COORDINATES-OPENCL-20261124.md`.

## Histórico — SuperChunk AC-03D — 2026-11-24 (proyecto descartado 2026-11-25)

- Checkout canónico `_custom_mods/SuperChunk-CBC`, rama `feature/kxcraft-adaptive-compute`, HEAD base `02519acfb37c1d57135a1cdd81be8510c5c578ba`. Se preservaron los cambios locales AC-03C; no hubo commit, push ni instalación.
- Evaluador compacto `CubicSpline` y kernel OpenCL fijo implementados como prototipo aislado. El spline Terralith capturado (103 nodos) coincide bit a bit con la referencia vanilla para coordenadas sintéticas en JVM y OpenCL; no se evaluaron en GPU los 25 AST de coordenadas ni se integró en worldgen.
- `gradlew.bat --project-prop=neo_version=21.1.265 --project-prop=minecraft_version=1.21.1 check --offline --no-daemon`: PASS (36 tareas, 33 ejecutadas/3 actualizadas). Probe AMD APP `gfx1201`, OpenCL 2.0, FP64: cuatro tamaños PASS. `git diff --check`: PASS.
- Siguiente paso: revisión independiente del código/probe y decidir si se autoriza capturar/evaluar funciones de coordenadas/cache antes de integrar. Sin afirmaciones de cobertura GPU Terralith o mejora de rendimiento real.
- Informe: `_custom_mods/SuperChunk-CBC/analysis/AC-03D-COMPACT-SPLINE-OPENCL-20261124.md`.

## Handoff — perfil Prism tras aplicar KxCraft 1.0.16 — 2026-11-24

- Perfil activo `C:\Users\panch\AppData\Roaming\PrismLauncher\instances\KxCraft\.minecraft`: Pre-Launch de la distribución pública finalizó con código 0, actualizó el estado a secuencia 8 y dejó 200 JAR Packwiz con nombres y hashes esperados. Aeronautics Structures ya no está.
- `options.txt` conserva los 262 controles de prueba y SHA-256 `bc9175f874a4d6e23eada148f99287b0a24f413eb940068ed705c915d3b3ebf9`; las demás opciones y preferencias personales de voz se preservaron. Audio y controles aún requieren prueba manual dentro del juego.
- No iniciar Minecraft ni servidor hasta instrucción del propietario. Evidencia del respaldo/preparación del perfil en `distribution-v1/private-update-manager/preparations/1.0.16-structures-removal-voice-controls-20261124/candidate/records/`.
## Histórico — SuperChunk AC-03B — 2026-11-24 (proyecto descartado 2026-11-25)

- Checkout canónico `_custom_mods/SuperChunk-CBC`, rama `feature/kxcraft-adaptive-compute`, HEAD `7f630a7678eb7ccfe834d46747a5332583ed1317`; conserva tres commits locales previos a `origin/feature/kxcraft-adaptive-compute` y ahora tiene cambios locales AC-03/AC-03B sin commit.
- AC-03B agregó captura reproducible (desactivada por defecto) de rechazos de expansión/fallos `clBuildProgram` y prototipo de IR aritmética compacta. La IR está fuera de worldgen/autorización y no recupera cobertura Terralith aún. Guard 500 MB intacto.
- Java 21.0.11: `gradlew check --offline --no-daemon` PASS, 34 tareas; probe sintético OpenCL AMD `gfx1201`, FP64, 31 instrucciones/256 muestras PASS bit a bit; `git diff --check` PASS. No Minecraft, server, chunks, GameTest ni benchmark.
- El JAR instalado sigue SHA `78BDC8D6087BA64FEB4D55560BBD98F2EE4893B352E9DB80C37CABC0FF9BAAE8`; `build/libs` antiguo es `EECDBB8DAD32A03490ED23FED92856B5DDDDCCD589A07F7B0E2637CCC0EA34C8`. Ninguno contiene el código local actual. No se construyó ni instaló un artefacto.
- Informe detallado: `_custom_mods/SuperChunk-CBC/analysis/AC-03B-GPU-COMPILER-EXPANSION-RECOVERY-20261124.md`. Esperar revisión independiente de Sol; no commit, push ni instalación.

## Histórico — SuperChunk AC-03 — 2026-11-24 (proyecto descartado 2026-11-25)

- Rama `feature/kxcraft-adaptive-compute`, HEAD `7f630a7678eb7ccfe834d46747a5332583ed1317`; tres commits locales sobre `origin/feature/kxcraft-adaptive-compute`, sin cambios previos sin commit.
- No existe `latest(5).log`; se revisó `server/logs/latest.log` y la rotación. Hay 14 rechazos preventivos por expansión superior al límite 500 MB, máximo estimado 32.092 MB. El log no acredita que esos 14 fueran fallos de `clBuildProgram`.
- El JAR instalado SHA `78BDC8D6087BA64FEB4D55560BBD98F2EE4893B352E9DB80C37CABC0FF9BAAE8` no coincide con el build local anterior SHA `EECDBB8DAD32A03490ED23FED92856B5DDDDCCD589A07F7B0E2637CCC0EA34C8`; runtime no verifica el HEAD actual.
- Se agregó clasificación de causas de fallo y regresiones de expansión sintética; `gradlew check --offline --no-daemon` pasó (32 tareas) y `git diff --check` pasó. No se implementó segmentación matemática ni se acredita mayor cobertura/paridad GPU.
- POI queda como espera independiente en `SectionStorage`/`PoiManager` durante lectura de chunks. La concurrencia Chunky `auto` actual solo usa heap máximo; no adaptarla cambiando la propiedad después de inicializar.
- Informe y siguiente diseño: `_custom_mods/SuperChunk-CBC/analysis/AC-03-TERRALITH-GPU-COVERAGE-20261124.md`. Pendiente revisión independiente de Sol; no commit, push, instalación ni runtime.

## Handoff vigente — KxCraft 1.0.16 publicado — 2026-11-24

- `latest`: `kxc-1.0.16-final`; release ZIP 270.520.231 bytes, SHA-256 `dd929f7a7cd7d47a2a989ecadee24a66dfee256fad3b19de1bdd2eb36f4cbd6b`. Commit `a027529521d840eac28a8795bb962d4bb0609e1f`; Pages workflow `45466326528`, build/deploy PASS.
- Canal permanente `/pack/KxCraft/`: Packwiz 1.0.16/200, `pack.toml` SHA-256 `a04eba47dc5ce9bd76a9803006adb86f3d6da335d59591d1aabf73954f9d8f15`; manifiesto Updater 1.0.4 secuencia 8 firmado y verificado con clave fijada.
- Servidor apagado durante aplicación del delta. Inventario actual 197 JAR (196 oficiales + Chunky extra); Structures se retiró y quedó respaldado en `server/rollback/kxc-1.0.16-structures-removal-2026-11-24/`, hash `1444fb3a14fca0b05dc04358a9d94bc9f6f3503534bbd45e9150f1f2ee050384`. No se modificaron mundos ni regiones.
- El perfil Prism terminó Pre-Launch con exit 0; Packwiz comprobó 200/200. No iniciar Minecraft ni servidor; las teclas y el aviso ruso no tienen verificación runtime.
- Reporte final: `docs/distribution/KXCRAFT-1.0.16-PUBLICATION-20261124.md`.
## Handoff vigente — KxCraft 1.0.15 Hotfix 1 publicado — 2026-11-24

- Release `kxc-1.0.15-hotfix1` es `latest`; ZIP de 270.511.737 bytes y SHA-256 `c917ce6768a483f605b11f12915952343145d04ac8b05d1455045758c41e983e` verificados mediante descarga HTTPS completa.
- Commit público `21a2f6079d0ac0728a424ee4ea25863131dd97c7`; Pages workflow `45356329994`, `build` y `deploy` PASS. El sitio muestra el hash correcto.
- El ZIP incluye el ajuste cliente `config/cr_aero_structures-client.toml` (`showLoginMessage = false`). Packwiz no actualiza configuraciones; este archivo no se agregó al índice. El TOML de SecurityCraft del servidor local quedó con `disable_thanks_message = true`, con respaldo previo preservado. No se inició Minecraft ni servidor.
- Packwiz conserva `/pack/KxCraft/`, 1.0.15/201 y SHA-256 `acfd5bb2e85b396d4713a53f360f1a945204738f278914895da5b43b96e4157a`; manifiesto firmado secuencia 7 y Updater 1.0.4.
- `Test-KxCraftPrelaunchSerialization.ps1`: 16 aserciones PASS en PowerShell 7 y 5.1. Los payloads `instance.cfg` y Bootstrap coinciden byte por byte con los que se importaron y reabrieron en Prism 11.1.1 y completaron la prueba aislada Bootstrap → Updater → Packwiz 201/201.
- Informe: `docs/distribution/KXCRAFT-1.0.15-HOTFIX1-BOOTSTRAP-PRELAUNCH-20261124.md`.

## Release base — KxCraft 1.0.15 final (supersedida por Hotfix 1) — 2026-11-24

- Release `kxc-1.0.15-final`, `latest` y ZIP de 270.510.346 bytes verificados por HTTPS; SHA-256 `26c6f2c26949b2529c98ca82f4f05ce57320682c78245211dbc6da900bee4e4a`.
- Commit público `1e2e1ae982de43096f91cf44953dd110d1de37d6`; workflow Pages `45338845695`, build y deploy PASS.
- Canal permanente `/pack/KxCraft/`: 1.0.15, 201 mods, Packwiz SHA-256 `acfd5bb2e85b396d4713a53f360f1a945204738f278914895da5b43b96e4157a`. Los 201 metafiles fueron descargados por HTTPS y cotejados con sus hashes. Manifiesto firmado secuencia 7, Updater 1.0.4 y firma RSA válidos.
- Ship Manager se retiró del Packwiz y del servidor; 197 JAR oficiales de servidor y 198 reales, con Chunky conservado. Pruebas previas verificaron retirada automática del JAR administrado y protección del JAR modificado y datos personales.
- La web incorpora navegación SPA más rápida, descripciones actualizadas y tutorial de Litematica identificado como alternativa para Forgematica. La tienda estática pública conserva 329 registros, seis con precio definido. Se verificaron la firma, el ZIP, Pages y la ausencia de canales antiguos.
- El build de Pages necesitó dos ajustes puntuales en su validador: reconocer la versión dentro del span y verificar la nueva SPA sin esperar todas las imágenes. `web/public/` refleja el sitio publicado, pero el generador completo y sus fuentes históricas no están sincronizados con la tienda estática ni el tutorial; revisar antes de regenerar.
- Los apartados anteriores de 2026-11-23 que indican que la tienda o la publicación están pendientes son históricos y quedan reemplazados por este estado.
## Handoff previo — primera corrección QSettings de Pre-Launch (supersedido) — 2026-11-24

- Se reprodujo en PrismLauncher-Cracked 11.1.1 que el ZIP público 1.0.15 pierde las comillas de `-File` y concatena `KxCraft-Bootstrap.ps1-Channel KxCraft` durante importación.
- Corregidos `tools/distribution/Build-KxCraftSelfUpdatingPackages.ps1` (escape QSettings de `\` y `"`) y `tools/distribution/Test-KxCraftPrelaunchSerialization.ps1` (baseline 1.0.15, payload del ZIP y argumentos con ruta que contiene espacios).
- Candidato: `distribution-v1/private-update-manager/preparations/1.0.15-shipmanager-removal-20261124/candidate/prelaunch-correction-20261124/KxCraft.zip`, 270.510.276 bytes, SHA-256 `d6daf6c58019e9e058209cf8e8270ccadfd61b4f1b45762649ded403e07bbb15`; sidecar `KxCraft.zip.sha256`.
- PASS: 7 aserciones en PS7 y Windows PowerShell 5.1; importación real, guardar/cerrar Prism, reabrir y comprobar el valor de interfaz; `CommandLineToArgvW` recibe nueve args correctos con ruta real bajo una carpeta con espacios. No se inició Minecraft; no hubo procesos Java/Javaw.
- Sin commit, push, firma, publicación ni promoción. El ZIP público, Packwiz, secuencia 7, mods, updater, servidor y web no se modificaron. Esperar autorización del propietario antes de publicar. Evidencia: `docs/distribution/KXCRAFT-1.0.15-PRELAUNCH-QSETTINGS-CORRECTION-20261124.md` y el test `candidate/prelaunch-correction-20261124/tests/Verify-ActualPrismConfig.ps1`.

## Handoff vigente — enlace completo y Tienda estática pendiente — 2026-11-23

- Se amplió el campo de importación de la portada a 640 px para que se vea completa la URL terminada en `.zip`. Commit Pages `1ddb2ac8e12f7689f75ab5aea772bfc81d6ef743`; workflow `45285103788` exitoso; HTTPS confirmó CSS SHA-256 `E2CE971337D04425BE965D9EE89D492DAB0CE6A37AD6E73414F67F3A7CBB275D`. Fue el único archivo del commit.
- La Tienda de schematics sigue dependiendo de `localStorage` (`kxcraft-store-price-overrides-v1`). El HTML público `web/public/tienda.html` tiene 329 fichas; la fuente `data/public-schematics.json` tiene 270. Ambas listas carecen de importes publicados (placeholder `A definir`); no existe una lista estática de importes ni se encontró el respaldo de precios en las fuentes del proyecto o carpetas de exportación comunes. La copia de Pages sirve el mismo HTML/JS local.
- El propietario pidió convertirla en tienda estática y eliminar la dependencia de `localStorage`. No inventar importes. Próximo paso: obtener el JSON de precios V21, integrarlo en `data/public-schematics.json`, retirar la lectura/restauración de `localStorage`, regenerar y validar. El propietario autorizó publicar solo el CSS; la Tienda no se modificó ni publicó.
## Handoff vigente — ajuste compacto de portada publicado — 2026-11-23

- Paso 02 quedó con tres instrucciones, en el orden original, combinando pegar el enlace y confirmar/iniciar en el tercer paso. El campo mantiene la URL de `latest`, el botón de copia y su fallback; la versión visible es `1.0.12` y el SHA publicado no cambió.
- Recuperada la proporción 1:1 de las tarjetas, reducidos espacios/padding y limitado el ancho del bloque de importación. Linux y macOS comparten línea base y pueden envolver en pantallas angostas.
- Publicado en commit `9a8494c91c6bf4e7b5be1e95b1aa14899560a708`. Workflow Pages `45277049037`: `build` y `deploy` exitosos. HTTPS devolvió 200 para portada, CSS, JS, Packwiz y release.json; la portada muestra tres pasos, versión 1.0.12 y SHA correcto.
- Prueba `test_kxcraft_import_flow.mjs` PASS con la URL exacta, copia/fallback, tres pasos, versión/SHA y reglas CSS compactas. Parser PowerShell y `git diff --check` PASS. No se hizo inspección visual.
- El commit solo contiene `site/index.html`, `site/assets/site.css` y `.github/scripts/Validate-GitHubPagesPackwizSnapshot.ps1`; `site/pack/` no cambió. Release.json, ZIP, mods, servidor y catálogo permanecen intactos. No iniciar Minecraft.

## Handoff vigente — KxCraft 1.0.12 Hotfix 1 publicada — 2026-11-23

- Tarea completada: Release/tag `kxc-1.0.12-hotfix1`, ZIP de 270.511.618 bytes y SHA-256 `75e9f7d6964baf65183b379b2ef0a11f7c94e298b356afaff693c09a1704dc4d`; URL latest verificada por HTTPS.
- Commit `628a49ca123c6918086eab207769b083f4bc86cb`; Pages workflow `45269888967` terminó correctamente. Página y `release.json` públicos muestran 1.0.12 Hotfix 1, SHA y 201 entradas.
- No modificar perfil/servidor por este hotfix. No iniciar Minecraft. No alterar `/pack/KxCraft/` ni la selección de mods.
- Límite: smoke test real de importación Prism no realizado; el entorno bloqueó ejecutar el launcher con directorio temporal. La URL, el ZIP Prism y los requisitos están validados estáticamente y por documentación oficial. Informe: `docs/distribution/KXCRAFT-1.0.12-HOTFIX1-PUBLICATION-20261123.md`.
- Los handoffs siguientes, fechados antes de esta publicación, son notas históricas del proceso.
## Handoff vigente — CMI 1.0.12: publicación binaria bloqueada por permisos — 2026-11-23

- El propietario autorizó subir solo el JAR CMI 324.986 bytes, SHA-256 `D730EEA48DC354283DE43E3D988A43B5E010D473D3D6D5E8DE7CE83A61457FE0`, a `binaries/mods/1.0.12/create-military-integration-0.1.0-dev.jar` y actualizar el candidato privado después de verificar HTTPS.
- El checkout canónico no tiene `.git`. La conexión GitHub devolvió HTTP 403 `Resource not accessible by integration` al crear el blob; la operación equivalente con `gh api` fue bloqueada por la política de ejecución antes de ejecutarse. `main` permanece en `669c6a32557c086eaf16ad721c44442e002c9a83`; la ruta propuesta da HTTP 404. No se creó blob/commit ni se modificó una ref.
- El candidato 1.0.12 aún usa `file:///`; no se regeneraron hashes ni se lanzó la prueba Packwiz porque falta la URL HTTPS. La distribución pública y `site/`, `latest`, releases, Pages, ZIP, firmas y canal no se tocaron.
- Para reanudar: habilitar escritura de contents para el conector GitHub o la operación CLI autorizada; revalidar HEAD y destino vacío, subir solo el JAR, comprobar hash/tamaño por URL raw fijada al commit completo, y recién entonces editar el candidato y probar Packwiz aislado. Informe: `candidate/CMI-HTTPS-PIN-BLOCKED-20261123.md`.

## Handoff vigente — candidato privado KxCraft 1.0.12 — 2026-11-23

- Preparación aislada: `distribution-v1/private-update-manager/preparations/1.0.12-four-mods-20261123/candidate`. No se promovió a `active-candidate.json`; el canal público, la ruta permanente `/pack/KxCraft/`, `latest`, claves y manifiesto de producción siguen sin cambios.
- Cliente Packwiz: 201/201 (199 base + Numismatics y SecurityCraft; CMI actualizado). Comparación con el candidato activo 1.0.11: 2 altas, 0 retiros, 1 metafile CMI cambiado y 198 metafiles sin cambios byte por byte. Índice y hashes pasan validación estática; cero JAR dentro del árbol cliente. Servidor: baseline local 194, inventario simulado 197 al aplicar delta de 4 (3 altas, 1 reemplazo), sin instalarlo en `server/mods`.
- CMI exacto en candidato cliente/servidor: 324.986 bytes, SHA-256 `D730EEA48DC354283DE43E3D988A43B5E010D473D3D6D5E8DE7CE83A61457FE0`, side BOTH y dependencias requeridas ya presentes. Su metafile Packwiz usa `file:///...` local: candidato no portable/publicable hasta disponer de una URL autorizada e inmutable.
- Numismatics 1.1.0 y SecurityCraft 1.10.2.1 están en ambos lados; Security Breach privado solo en delta servidor, 474.179 bytes, SHA-256 `4D9535FFEDE5092F1005AE87FC4D5C0A62F387FCF1D3C8FCBA13C4D298199C73`; default `enabled=false`, sin configuración nueva. El original upstream permanece preservado en staging.
- FTB Quests sigue omitido a la espera de autorización escrita; su incorporación requeriría FTB Library 2101.1.40, por lo que no se alteró la dependencia existente. No afirmar Security Breach funcional: no hay validación runtime; siguen las limitaciones de `fireShot` autenticado, permiso efectivo de edición de FTB Chunks y ausencia de política de guerra.
- Validación PowerShell: 201 entradas únicas, todos los hashes de metafiles e índice coherentes, inventario cliente 201/servidor 197 único, delta 3 ADD + 1 REPLACE, sin JAR cliente ni artefacto de FTB Quests. HOLD; sin firma RSA, ZIP nuevo, commit/push, despliegue, instalación o arranque de Minecraft/servidor. Detalle y hashes: `candidate/CANDIDATE-STATUS.md` y `candidate/records/final-inventory.json` (SHA `F65A533A6589B2B13088316B58198BE6A922D96DF83615071B9BBC053651B507`).
- Recuperación de contexto del ciclo: se reconstruyeron los límites del checkout, la diferencia entre sitio público y Packwiz, y el estado de canal/candidato leyendo AGENTS, AI_BOOTSTRAP, docs/INDEX y las cuatro memorias. `active-candidate.json` sigue apuntando al 1.0.11 anterior; la preparación 1.0.12 permanece independiente y en HOLD.

## Handoff vigente — canal único KxCraft en revisión — 2026-11-22

- Continuar únicamente desde `distribution-v1/private-update-manager/active-candidate.json`. El candidato 1.0.11/199 está `BLOCKED`; no reemplazar el ZIP actual ni intentar firmar mientras el bundle no tenga una referencia inmutable revisada.
- Ruta permanente: `https://francho2002.github.io/kxcraft/pack/KxCraft/pack.toml`. Los scripts activos y su config apuntan a KxCraft. El Pages validator rechaza rutas alternas y verifica que la firma pinne exactamente ese canal.
- Bloqueo reproducible: el manifiesto RSA remoto aún contiene `managed-3players`; el Updater remoto es anterior. El validador falla cerrado con `Signed Updater manifest must contain exactly the permanent KxCraft channel` y el Bootstrap remoto sale 12 sin crear estado local.
- Pruebas locales: `Test-Publicar-KxCraft.ps1` PASS, 42 aserciones, incluyendo rechazo de la ruta vieja y rollback al mismo `site/pack/KxCraft/`; runtime PASS 16/16 en PS7 y Windows PowerShell 5.1; builder bloqueado PASS, sin ZIP nuevo. `Assert-KxSnapshot`: 199/199 y hashes coherentes.
- Los 66 scripts activos parsean en PS7 y Windows PowerShell 5.1; `Publicar-KxCraft.ps1` ahora tiene BOM UTF-8 para que 5.1 lea bien los guiones tipográficos. La clave DPAPI existe y no se abrió.
- El `KxCraft.zip` existente (270,520,299 bytes, SHA-256 `dc052893e0dab98d145ade26f86d8cbd92a9a534bedae50bf309b32638e546a1`) es anterior. El staging tiene solo `site/pack/KxCraft/`; endpoints remotos viejos siguen HTTP 200 hasta un deploy autorizado.
- El perfil Prism local quedó preparado para `KxCraft` con backup en `%LOCALAPPDATA%\KxCraft\profile-backups\single-channel-af80f4ec3e254faf9ebd2470f68f14fe\`; los 183 registros hash se conservaron. El Bootstrap bloqueará por el manifiesto remoto viejo hasta la publicación corregida. No se inició Minecraft/servidor, no se firmó con la clave de producción, ni hubo commit, push o publicación. Esperar revisión de GPT-6 Sol antes de publicar. Ver `docs/distribution/KXCRAFT-PERMANENT-CHANNEL-STABILIZATION-20261122.md`.

## Handoff vigente — página local sin aviso offline ni badge — 2026-11-21

- `data/public-gameplay-index.template.html` y `web/public/index.html` conservan pasos 1–3 y el botón único `Descargar KxCraft.zip`; ya no muestran `Un nombre offline…` ni el badge de autoactualización.
- Confirmación focalizada: ambas frases ausentes, Lite/Full/migrador ausentes, URL y SHA correctos. No se ejecutó commit, push ni despliegue; la página remota sigue igual.
- Informe: `docs/distribution/PUBLIC-INSTALLER-SOURCE-RECONCILIATION-20261121.md`.

## Handoff vigente — candidato 1.0.10 técnico READY, publicación en HOLD — 2026-11-21

- Candidato privado `1.0.10-20261121T070017Z`: READY técnico, 198 JAR, tres altas (Create Train Lights 1.2.0, Sable Cleanup 0.4.0, Ship Manager 1.1), cero updates/removals. Blur+ y MidnightLib ausentes.
- Ship Manager declara All Rights Reserved; por política de KxCraft, mantener el candidato fuera de publicación hasta resolver permiso/canal o retirar ese mod del candidato. Nada del candidato cambió en esta tarea.
- Informe: `docs/distribution/PACKWIZ-1.0.10-CANDIDATE-STATUS-20261121.md`.

## Handoff vigente — tienda de Schematics para candidato 1.0.10 — 2026-11-21

- `data/public-schematics.json` y `web/public/tienda.html` están sincronizados en 270 schematics, basados en el candidato privado READY 1.0.10 (198 JAR/202 mod IDs del perfil cliente).
- Se agregaron CRX-450 y V4NT0 “Loconautics” con enlaces oficiales de CreateMod, requisitos completos e imágenes originales verificadas por HTTP 200. Ambos son compatibles con el candidato.
- Doppelstockwagen V3 no se añadió porque requiere puertas funcionales de Create Train Utilities/Create Train Doors, ausente de 1.0.10.
- `tools/build_public_site.ps1` verifica la ruta, versión, estado y conteo del candidato antes de derivar equivalencias; Create Train Lights (`ctl`) queda reconocido.
- Build completado y paridad de los 270 IDs confirmada sin inspección visual ni pruebas jugables. No se tocó Packwiz ni server; no hubo commit, push o publicación.
- Informe: `docs/distribution/PUBLIC-SCHEMATICS-1.0.10-CANDIDATE-20261121.md`.

## Handoff histórico — Blur+ excluido del próximo candidato — 2026-11-21

- Blur+ y su dependencia MidnightLib se retiraron del perfil Prism `KxCraft` y se guardaron en `_desechos/blur-midnightlib-removal-20261121/` para recuperación. Sin Minecraft en ejecución.
- Ningún otro JAR del perfil declara dependencia directa de MidnightLib; `PuzzlesLib` no es la misma biblioteca y sigue instalado.
- Los dos archivos ya estaban ausentes de Packwiz fuente, `modpack/mods`, ZIP KxCraft y candidatos 1.0.9. El candidato privado 1.0.10 se generó posteriormente y los conserva excluidos. Sin commit, push o publicación.

## Handoff vigente — presentación de precios y protección en Schematics — 2026-11-21

- Las fichas con precio muestran el importe dentro de la esquina superior derecha de su imagen. La etiqueta `Destacado` se reemplazó por una insignia compacta `Seguro contra destrucción total`.
- Todas las fichas conservan el aviso `Haz clic en la imagen para descargar los planos.`; el renglón `Construcción armada` fue retirado.
- Cambios locales en `web/public/assets/schematics.js` y `web/public/assets/site.css`. Sin inspección visual, prueba automatizada, commit, push o publicación.

## Handoff vigente — orden de destacados por precio — 2026-11-21

- En `web/public/assets/schematics.js`, la vista Destacados ordena los esquemas por valor numérico descendente. Interpreta importes con separadores de miles/decimales con punto o coma; los importes no interpretables van al final y los empates conservan el orden del catálogo.
- Solo cambia la vista Destacados; las demás categorías conservan su orden. Las 80 aeronaves siguen clasificadas en 10 subtipos dentro del catálogo de 268 fichas.
- No se hizo inspección visual, pruebas automatizadas, commit, push ni publicación, conforme a las instrucciones del propietario.

## Handoff vigente — aclaración CBC Neo Warfare — 2026-11-21

- En el catálogo privado raíz `index.html` la ficha de CBC Neo Warfare aclara que Compact Cannon Mount es un bloque incluido en `cbcmodernwarfare` y no un mod aparte.
- La fuente canónica `data/editorial.json` y el bloque editorial embebido se actualizaron en `index.html`. No se modificó el inventario técnico, la selección de mods ni `dist/`; no se ejecutó el builder, evitando regenerar datos técnicos no relacionados.
- JSON fuente y embebido válidos; texto confirmado en ambos. Sin commit/push ni publicación.## Handoff vigente — buscador y logo unificado — 2026-11-21

- Se corrigió la barra de búsqueda de Schematics: el texto accesible que se veía y envolvía líneas se reemplazó por un `aria-label`, y el icono ahora es SVG alineado al campo.
- El emblema generado `assets/kxcraft-mark.png` quedó aplicado en header y footer de Inicio, Mods y Schematics. Las tres páginas públicas y sus plantillas fuente quedaron alineadas.
- Vista local de Schematics revisada: buscador en una línea y logo consistente. Sin publicación, commit ni push.## Handoff vigente — scrollbar y botón volver arriba — 2026-11-21

- En `web/public/assets/site.css` se reactivó la scrollbar vertical de las páginas públicas con grosor delgado, carril oscuro y thumb dorado discreto; se quitaron las reglas que la ocultaban.
- En `data/public-schematics-page.template.html`, `web/public/tienda.html` y `web/public/assets/schematics.js` se añadió un botón flotante compacto para volver arriba. Aparece al desplazarse más de 480 px, tiene etiqueta accesible y respeta `prefers-reduced-motion`. Se quitó el enlace de pie redundante.
- Vista local de `web/public/tienda.html`: scrollbar visible y botón aparece al bajar junto a las tarjetas, sin cubrir su contenido. No se desplegó GitHub Pages ni se hizo commit/push.## Handoff vigente — catálogo schematics y Create Aeronautics Structures — 2026-11-20

- El propietario aclaró que solo deben excluirse esquemas con dependencias funcionales ausentes; los requisitos decorativos faltantes pueden conservarse. En el catálogo anterior de seis retiros, SLP1M era el único que encajaba en la excepción: se restauró con descripción y mantiene un faltante de Create Train Lights (luces decorativas para trenes). Las otras cinco bajas anteriores tenían sistemas funcionales ausentes.
- En la tienda local se retiraron 12 fichas con dependencias funcionales ausentes: Fully Functional Tank, High-Capacity Cargo Truck, BreakingCloud, The Sky Chaser, Train Cannon, F-15 EX, F-22 Raptor, U.S.S. Albatross, Rove House, End Hover Machine, Ronin y Medieval Warehouse. Se conservaron las fichas con faltantes solo decorativos, incluida la carcasa de color del APC. F-15 también depende de Create Bigger Storage y StockBridge, así que Structures no resuelve su incompatibilidad.
- `Create Aeronautics Structures` 1.3 (20,307 bytes) está instalado solamente en `server/mods/structures-1.3.jar`, SHA-256 `64c5d76a6a2d289cd3eb5912dab7e460c149eec40b86a8a7df86b51246e7264f`. El proyecto declara soporte de servidor y aporta estructuras de mundo; no se inició el servidor. No se agregó al cliente ni a Packwiz.
- `data/public-schematics.json` y solo `web/public/tienda.html` quedaron sincronizados: 268 fichas; 11 tienen faltantes decorativos y todas las fichas tienen descripción. BFKG9 conserva el requisito en `requiredMods` y ya no tiene `missingMods` porque Structures está en el servidor.
- Verificación local: 268 IDs fuente y HTML iguales; cero IDs de las 12 bajas; cero descripciones vacías; cero placeholders. No se tocó `index.html`, el catálogo de mods, Packwiz, ZIPs o canales públicos. Sin commit, push, publicación ni arranque. Backup de JSON y tienda: `%TEMP%\kxcraft-schematics-before-fix-20261121-001944`.## Handoff vigente — distribución única, candidata local — 2026-11-19

- El perfil remoto de Packwiz continúa en 1.0.9/195, canal firmado managed-3players, sin cambios. Bootstrap/Updater/Packwiz quedan intactos.
- El único artefacto activo en distribution-v1/packages/ es KxCraft.zip (270,510,458 bytes; SHA-256 a4411fc47e515243fcff7f6f601df401bb7510fb64670069d2252900a8328602); contiene cero JAR de mods y la instancia Prism actualizada.
- El ZIP pasó inspección estructural: Minecraft 1.21.1, NeoForge 21.1.265, canal managed-3players, bootstrap y Packwiz presentes, servers.dat, ocho archivos de config, resourcepack Paxi, cuatro shaderpacks, 44 archivos de semilla FTB, una ruta inicial DH, cero duplicados.
- El gate Pages pasa con un solo canal 1.0.9/195, firma RSA válida, URLs inmutables y enlace único de descarga. El enlace remoto a KxCraft.zip todavía responde 404; la Release remota 1.0.9 conserva sus seis assets históricos Full/Lite/Migrator. No tocar esos assets.
- Publicar-KxCraft.ps1 y su configuración local apuntan ahora a managed-3players; el baseline remoto fue validado contra 1.0.9/195. Se archivó la metadata local previa de 1.0.8. El Bootstrap del paquete ya no instruye a descargar un migrador ni contiene referencias a Lite/Full.
- web/public/index.html y el site candidato tienen un solo botón “Descargar KxCraft” y el texto solicitado. La descarga solo se vuelve funcional después de publicar el nuevo asset; Pages no se desplegó.
- Full/Lite y migrador/canal 1.0.8 están archivados localmente bajo distribution-v1/internal-archive/legacy-package-options-1.0.9-20261119/. distribution-v1/packages/ ya no tiene paquetes antiguos.
- Se archivaron los generadores específicos Lite/Full/Migrator; el constructor actual es tools/distribution/Build-KxCraftSelfUpdatingPackages.ps1 y el actualizador de helper genérico es tools/distribution/Update-KxCraftManagedHelper.ps1.
- No hubo commit, push, Release ni Pages deployment por la restricción de no publicar hasta autorización. No se inició Minecraft/servidor ni se hizo prueba jugable.
- Ver docs/distribution/KXCRAFT-SINGLE-DISTRIBUTION-20261119.md y docs/procedures/BUILD-KXCRAFT-PACKAGE.md.


## Handoff histórico — Gate previo: helper 1.0.8 no se autoactualizaba (resuelto por migrador 1.0.0) — 2026-11-19

- 1.0.9 **NO-GO para publicar**: el candidato privado conserva exactamente 195 mods/entradas (12 altas, cero retiros); la release pública continúa en 1.0.8/183.
- La corrección fuente añade `Assert-KxManagedModsBeforePackwiz` antes del proceso Bootstrap: compara los JAR existentes con los hashes del estado independiente KxCraft y `packwiz.json` antes de que Packwiz pueda reemplazar o retirar alguno. 20 aserciones pasan en PowerShell 5.1/7; helper cleanup y loopback oficial también pasan.
- Los ZIP Full/Lite no se regeneraron y llevan el prelaunch/helper anterior; `Test-KxCraftRemovalCompatibility.ps1` confirma la discrepancia.
- Bloqueo decisivo: el prelaunch publicado 1.0.8 carga el helper desde disco y no implementa self-update. Su validador rechaza archivos del manifiesto fuera de mods, así que 1.0.8 no puede descargar estos scripts desde Packwiz. Para continuar, el propietario debe escoger una transición única de los dos scripts locales en cada perfil o reinstalar el ZIP corregido. No se hizo esa transición.
- No modificar ni publicar 1.0.9 hasta resolver el camino de transición. No iniciar Minecraft/servidor. Perfil, mundo, mapas y preferencias no se tocaron; no hubo commit/push.
- Informe: `docs/distribution/KXCRAFT-1.0.9-PREPUBLICATION-SAFETY-20261119.md`.

## Handoff anterior — Retirada segura y reintentable con Packwiz — 2026-11-19

- Dictamen técnico PASS con el Packwiz oficial fijado: Bootstrap v0.0.3 / Installer v0.5.14. Upstream puede olvidar un archivo retirado tras IOException; KxCraft conserva su registro independiente hash-aware y hace fail-closed antes de iniciar Minecraft, manteniendo el registro para retry.
- El Full local en `distribution-v1/packages/KxCraft-FULL.zip` tiene semilla exacta de 159 JAR y el helper canónico. El Lite local tiene cero mods, sin estado inicial, y el mismo helper. ZIPs: SHA `9d741fbd610a35b19c1b542ed9de43fd1ee8ef832461a8ac5214f2f32a0ab4ba` (Full) y `05b32573b9d0c76583fd63a44382c5d99166d77638b301e751e31ab675a28a1f` (Lite).
- Las suites de eliminación, salto directo Full/Lite y loopback con Packwiz real pasaron tanto en Windows PowerShell 5.1 como PS7. El actual candidato 1.0.9 conserva 195 mods y no retira ninguno; no se publicó. No se inició juego/servidor ni se tocó perfil, servidor, mapas o mundos.
- Fuentes, diagnóstico, límites y procedimientos: `docs/distribution/PACKWIZ-MANAGED-REMOVAL-20261119.md` y `docs/procedures/REMOVE-MOD.md`. El antiguo Test-FullClientPackwizLoopback fijo a conteos 158/160 es obsoleto; no cambiar sus límites para ocultar discrepancias.

## Handoff vigente — Revisión de tecnologías marcadas como faltantes — 2026-11-19

- Fuente: data/public-schematics.json (213 fichas), contrastada con el candidato expandido 1.0.9 en distribution-v1/private-update-manager/1.0.9-preparation-20261119/expanded-candidates/1.0.9-20261119T062302Z/ (195 mods cliente).
- Se limpiaron 24 falsos avisos en 14 fichas: Aeronautics No Horizon estaba instalado como aero_no_horizon; Create Warnautics como cbc_more_content; Create: Lights & Controls estaba presente; Create: The Air War estaba presente y su JAR contiene clases HeattrapBlock, MachinegunBlock, MonitorBlock y CameraBlock; CBC Neo Warfare contiene CompactCannonMountBlock.
- Drive-By-Wire With Sable se normalizó a Drive-By-Sable, fork instalado de Drive-By-Wire cuyo proyecto declara que el original no necesita instalarse. Sable Long Range Warfare corresponde al JAR createarms-1.0.0.jar (modId createarms) ya presente; se quitaron de la lista los duplicados de bloques de esos mods.
- Quedan 37 avisos en 27 nombres únicos que no aparecen en el candidato por nombre/ID. Se conservaron como faltantes los proyectos distintos: Create: Power Grid no es Create: New Age; Create Aeronautics Structures no es Create: Structures; Create: PowerGrid Batteries, Create Train Lights y Create: Extra Gauges no figuran.
- tools/build_public_site.ps1 PASS. El payload incrustado en web/public/tienda.html coincide con las 213 fichas; los 24 avisos corregidos no aparecen en missingMods.
- No publicación, commit ni push. Packwiz remoto permanece en 1.0.8; el candidato 1.0.9 no se modificó.

## Handoff anterior — Tienda con 15 schematics nuevos — 2026-11-19

- Se añadieron 15 URLs nuevas a data/public-schematics.json y se regeneró web/public/tienda.html: 213 fichas en total. Sagittarius TD12 ya estaba; no se duplicó.
- Altas: Mulus TCV-08A, Rabbit II, Emberdove B-05, Waterstrider CRRC-101, T07-Chernobozhets, APC automático, Woodpecker AH-05c, AC-179 HumpbackWhale, Chinese Semi-Truck, T103 half-track, Delictum_07 Puma, los dos Armed Jeep, KITE A37 y Tank SolarT02.
- Las 15 imágenes provienen de las páginas CreateMod correspondientes; todas respondieron HTTP 200 image/webp. IDs internos usan guiones cuando el slug original lleva guion bajo, para cumplir la validación del sitio; createUrl conserva el slug original.
- Requisitos contrastados con el candidato privado expandido 1.0.9 (195 mods cliente). Única dependencia ausente: Create: Colorful Pipes para APC with an automatic cannon and an automatic targeting system. Las demás tecnologías listadas aparecen en el candidato. Metadata de data/public-schematics.json actualizada a ese candidato; remoto sigue 1.0.8.
- tools/build_public_site.ps1 PASS; estructura verificada: 213 URLs únicas, 15 imágenes/alts presentes, 0 registros inválidos, 0 enlaces o imágenes faltantes en el HTML. Sin publicación, commit/push ni cambios a mods, Packwiz, ZIPs, perfiles, servidor o mundo.

## Fuentes añadidas en este ciclo

mulus-tcv-08a-the-military-truck, rabbit-ii-the-sports-car, emberdove-b-05-the-biplane-bomber, waterstrider-crrc-101-the-rigid-inflatable-boat, t07-chernobozhets-the-twin-barrel-tank, apc-with-an-automatic-cannon-and-an-automatic-targeting-system, woodpecker-ah-05c-ah-6-little-birds-tribute, ac-179-humpbackwhale-the-gunship-ac-130-tribute, chinese-semi-truck-civilian-2d-foil-dayun, t103-blackcabrite-sd-kfz-250-half-track-tribute, delictum_07-armored-car-sdkfz234-2-puma-tribute, sledoger_aandb-the-armed-jeep-humvee-tribute, kite-a37-attack-plane-a10-tribute, tank-solart02, sledoger_t-the-armed-jeep-humvee-tribute.

## Handoff anterior — Tienda con 14 schematics nuevos — 2026-11-19

- Se agregaron 14 fichas ausentes a `data/public-schematics.json` y se regeneró `web/public/tienda.html`; la tienda tiene 198 fichas. TU-95 ya estaba y no se duplicó; el enlace F-22 repetido se agregó una sola vez.
- Las 14 fichas usan imágenes destacadas obtenidas de sus páginas exactas de CreateMod. Se clasificaron en Aeronaves, Artillería y defensa, Náutica y Robótica y mechas. Requisitos contrastados con el candidato privado 1.0.9 (189 mods); no se modificó Packwiz.
- Se marcaron las tecnologías o namespaces ausentes: `aero_no_horizon`, `cbc_more_content`, `create_the_air_wars`, `createarms`, `drivebysable`, Sable Long Range Warfare, Create: Lights & Controls y Create: Bigger Storage. The Air War se presenta como namespace de bloques ausentes, no como un mod faltante, porque su página es un índice de schematics.
- PCA Cataphract mantiene la advertencia del autor: el NBT público no incluye patas ni soportes de oruga. `tools/build_public_site.ps1` terminó correctamente con 198 fichas; no se publicó, hizo commit ni push. No se modificaron mods, perfiles, servidor ni mundo.

## Handoff vigente — 1.0.9 privado ampliado — 2026-11-19

- Único candidato actual: `distribution-v1/private-update-manager/1.0.9-preparation-20261119/expanded-candidates/1.0.9-20261119T062302Z/`, estado `READY`, Packwiz local con 195 entradas. El release remoto permanece en 1.0.8. No publicar sin autorización expresa.
- Los perfiles locales tienen 195 JAR cliente y 191 servidor. Se detectaron 12 altas sobre el baseline cliente de 183, sin actualizaciones ni retiros. Los seis nuevos JAR de la ampliación están instalados en ambos perfiles con hash exacto.
- El catálogo privado se reconstruyó desde el perfil activo: 218 IDs/386 observaciones. `index.html` raíz y `dist/modpack-visual-catalog/index.html` son iguales. No se modificó `web/public/`, Packwiz remoto, ZIPs ni mundos; no se inició Minecraft o servidor.
- El builder del catálogo ya acepta `-ClientModsPath` y `-ClientInventoryLabel`; utilizar el perfil Prism `KxCraft` al reconciliar el inventario vigente.
- Ver detalles, hashes y fuentes en `docs/distribution/PACKWIZ-1.0.9-EXPANDED-LOCAL-20261119.md`. El candidato anterior de 189 entradas queda supersedido; las rutas antiguas incompletas deben conservarse como evidencia, no publicarse.

## Actualización local — instalación de seis mods 1.0.9 — 2026-11-19

- Instalados en el perfil Prism activo `KxCraft` y en `server/mods/`: Copyfoxies, Additional Logistics, Loconautics (beta), Let it Walk!, New Furnitures y Aeronautics: Stabilized. Cliente: 189 JAR; servidor: 185 JAR. Los seis SHA-256 coincidieron en ambos destinos (13/13 copias).
- No se inició el juego ni el servidor. El canal remoto continúa en Packwiz 1.0.8; la candidata privada 1.0.9 sigue sin publicar. Estas altas aún no se entregan/administran para otros jugadores desde el canal remoto y no se regeneraron ZIPs.
- No se modificaron `modpack/mods/`, manifiestos activos, web, catálogo, ZIPs ni Git. Informe: `docs/distribution/PACKWIZ-1.0.9-LOCAL-INSTALL-20261119.md`.
# Handoff vigente — Candidato Packwiz 1.0.9 — 2026-11-19

- Candidato READY: `distribution-v1/private-update-manager/1.0.9-preparation-20261119/candidates/1.0.9-20261119T045337Z/`. Úsese como único candidato 1.0.9 válido; estado `CANDIDATE`, no publicado.
- 189/189 mods/metafiles; +6 sobre 1.0.8, sin actualizaciones o retiros. `Test-Publicar-KxCraft.ps1` aprobó 38 aserciones y los seis nuevos JAR pasaron descarga/hash completa. Informe: `docs/distribution/PACKWIZ-1.0.9-CANDIDATE-20261119.md`.
- Las seis altas se instalaron localmente en el perfil Prism `KxCraft` y en `server/mods/` el 19/11; aún no hay validación runtime. El canal remoto sigue 1.0.8, no se publicó. HTML público/privado y ZIPs siguen en estado previo; reconciliar catálogo antes de publicación si se solicita paridad. Ver informe `docs/distribution/PACKWIZ-1.0.9-LOCAL-INSTALL-20261119.md`.
- Las carpetas `1.0.9-20261119T044120Z`, `044802Z`, `044839Z` son intentos supersedidos; no publicar.
# Handoff vigente — Tienda reducida — 2026-11-19

- El 2026-11-19 se retiraron de la tienda Modern Drill Compact Survival Friendly, BR Class 43 Scotrail, Large Airship, Lightweight Mobile Artillery Unit y Car Body. La fuente y el HTML generado quedan en 95 fichas.
- En V22 Osprey Modified, Create Aeronautics: Gyroscope Stabilizers sí está en el candidato 1.0.8 (`gyro`); Create Aeronautics: Stabilized es otra dependencia, ausente (`stabilized`), y permanece marcada como faltante. La ficha CreateMod lista ambas y los materiales usan namespaces `gyro:` y `stabilized:`.
- Build local y verificación de fuente/HTML/JavaScript PASS. No se publicó ni se hizo commit/push.
- La fuente `data/public-schematics.json` sigue alineada al candidato Packwiz 1.0.8 (183 mods) y ahora tiene 95 fichas, tras retirar Dianne el 18/11 y cinco fichas más el 19/11.
- Jumbo Green Airplane v3 y Landkreuzer P-1000 Ratte usan exclusivamente las dos capturas Minecraft entregadas por el propietario; no se incluyeron imágenes generadas. Sus copias están en `data/public-site-assets/` y `web/public/assets/`, con SHA-256 comprobados.
- El 18/11 se registraron los requisitos de Su-25, Lightweight Mobile Artillery Unit y Fuel Tanker 2; se retiró de la tienda la ficha de artillería el 19/11.
- `tools/build_public_site.ps1` PASS; `web/public/tienda.html` contiene 95 fichas. `schematics.js` acepta únicamente las dos rutas locales aprobadas además de las imágenes HTTPS de CreateMod; `node --check` PASS. Sitio local solamente: sin publicación, commit ni push.

## Contexto previo — catálogo privado reconciliado — 2026-11-18

- `index.html` es la página fuente privada; `tools/build_site.ps1` genera `dist/modpack-visual-catalog/index.html`. Actualmente los dos HTML son idénticos: 206 IDs, SHA-256 `B40EF04FAAECBB4A394A170B88FFBC33A6C1092283BEE2CC3ED52B4936C7CC72`.
- Fuente de reconciliación: perfil Prism `KxCraft` con 183 JAR más 179 JAR en `server/mods`; 206 IDs únicos, 362 ubicaciones. El perfil coincide por filenames con Packwiz 1.0.8 (183/183). No hay AeroClaims, Carry On, Better Caves, Better Mineshafts ni YUNG's Bridges en los inventarios actuales.
- Se añadieron siete IDs faltantes (Bits 'n' Tracks, Copycats+ Additions, Placeable Wheels, Pure Glass, Gyroscope Stabilizers, Sophisticated Backpacks y Sophisticated Core). Tres JAR no tienen descriptor de mod (Kotlin for Forge en ambos lados y SuperChunk en servidor); no deben contarse como IDs.
- El sitio público `web/public/` y Packwiz no se modificaron. No hubo publicación ni cambios del servidor/ZIPs.
- Nota de mantenimiento: `tools/catalog_sync.ps1` todavía define `modpack/mods` como origen de lectura; ese directorio es antiguo frente al perfil Prism 1.0.8. No usarlo para regenerar el inventario sin corregir o parametrizar primero el origen cliente. El builder `tools/build_site.ps1` puede regenerar desde el `data/catalog.json` reconciliado.
- Informe: `docs/distribution/PRIVATE-CATALOG-RECONCILIATION-20261118.md`.


## Handoff — instalación local de Sable Cleanup, Ship Manager y Blur+ — 2026-11-21

- Prism `KxCraft` ahora contiene Sable Cleanup 0.4.0, Ship Manager 1.1, Blur+ 6.1.0 y MidnightLib 1.10.0. Ship Manager también está en `server/mods/`; no se inició el servidor. Blur+ y Sable Cleanup solo están en cliente en este ciclo.
- Hashes e informe: `docs/distribution/LOCAL-SABLE-CLEANUP-SHIP-MANAGER-BLUR-20261121.md`.
- Ship Manager no teletransporta automáticamente al entrar según el bytecode auditado; `/ship tp` y `/ship return` son acciones manuales. `/ship teleportmode ops` restringe las acciones a operadores. No se ejecutó el comando.
- Packwiz/manifiestos/distribución no cambiaron. Ship Manager queda HOLD fuera del canal activo por licencia All Rights Reserved; los demás cambios locales aún no se distribuyen automáticamente a jugadores.
- Sin arranque, publicación, commit o push.

## Handoff vigente — KxCraft 1.0.13 Updater 1.0.3 bloqueado — 2026-11-23

- Bundle 1.0.3 ya publicado de forma inmutable en commit `5de516234cb19ae9aa7f214783583e84ba0617f9`, URL raw fijada a ese commit, 9.612 bytes, SHA-256 `d4357fb7462ebd02568d6fe1a623a93a7a25e5cf17ccdff7ec5431b0b4e13cd8`.
- La validación de los 22 enlaces GitHub del inventario y los casos de rechazo pasan en PowerShell 5.1/7. CMI versionado pasa hash y URL. En el flujo aislado Bootstrap verificó/preparó 1.0.3, pero el Updater falla antes de Packwiz con exit 12 en `https://mediafilez.forgecdn.net/files/8281/390/shipmanager-1.1.jar`; no declarar instalado ni activo.
- No publicar secuencia 6 ni Pages hasta resolver y probar este host. El bundle 1.0.3 no se sobrescribe; cualquier cambio requiere una versión nueva. La secuencia pública es 5/Updater 1.0.2, `latest` sigue 1.0.13 y el ZIP/Packwiz no cambiaron.
- Informe y decisión pendiente: `docs/distribution/KXCRAFT-UPDATER-1.0.3-HOTFIX-20261123.md`.

## Handoff vigente — KxCraft 1.0.13 / Updater 1.0.4 publicado — 2026-11-24

- Tarea cerrada: secuencia 6 y Updater 1.0.4 están públicos; Pages workflow `45318992580` terminó con build/deploy exitosos. Commit del bundle `187b90b81aaf31a7c59bac0e54d70e86c0f14276`; commit del manifiesto/firma `f5866c210b9cdafc0703b6b3992993b9a15f194d`.
- Pre-Launch aislado con Bootstrap del ZIP 1.0.13: exit 0, 202/202 mods instalados, 202/202 hashes válidos, estado activo 6/1.0.4; archivos personales de prueba conservados. No se inició Minecraft ni el servidor.
- `latest` continúa 1.0.13; Packwiz `/pack/KxCraft/` sigue 1.0.13/202. Informe: `docs/distribution/KXCRAFT-UPDATER-1.0.4-HOTFIX-PUBLICATION-20261124.md`.


## Histórico — SuperChunk AC-03 / AC-03B audit — 2026-11-24 (proyecto descartado 2026-11-25)

- Sol 6 xHigh revisión: GO limitado para el capturador de densidades rechazadas y el prototipo IR sintético; no GO para cobertura GPU de Terralith, paridad general, rendimiento ni runtime.
- Commit `02519acfb37c1d57135a1cdd81be8510c5c578ba` empujado fast-forward solo a `feature/kxcraft-adaptive-compute`; SHA remoto confirmado. `main` permanece en `7f630a7678eb7ccfe834d46747a5332583ed1317`.
- `gradlew check --offline --no-daemon` y el probe OpenCL FP64 de 9 casos pasaron con Java 21.0.11/Gradle 9.2.0. Build contra NeoForge 21.1.265 bloqueado por la configuración actual de ModDevGradle; el candidato usa el pin 21.1.215.
- Candidato privado: `C:\Users\panch\AppData\Local\Temp\SuperChunk-AC03-Audit-Candidate-20261124\superchunk-0.6.0-ac03-audit.jar`, SHA `682F66A0B86924FFAA2E20865C8884BB38FBC466DA319BFA2B8F5E4F4C555A5B`. No instalado. El JAR del servidor conserva SHA `78BDC8D6087BA64FEB4D55560BBD98F2EE4893B352E9DB80C37CABC0FF9BAAE8`, así que no corresponde al source/candidato de esta revisión.
- Captura real y validación en instancia aislada pendientes de autorización; no iniciar servidor ni modificar `world-normal`. Informe: `_custom_mods/SuperChunk-CBC/analysis/SOL-AC-03-AUDIT-20261124.md`.

## Histórico — SuperChunk AC-03C — 2026-11-24 (proyecto descartado 2026-11-25)

- Checkout canónico `_custom_mods/SuperChunk-CBC`, rama `feature/kxcraft-adaptive-compute`; HEAD sigue en `02519acfb37c1d57135a1cdd81be8510c5c578ba`. Cambios AC-03C locales, sin commit/push; `main` no se tocó.
- Un arranque de preparación fallido por staging incorrecto del datapack fue seguido por una ejecución técnica válida en mundo temporal. El candidato `682F66A0B86924FFAA2E20865C8884BB38FBC466DA319BFA2B8F5E4F4C555A5B`, compilado con pin NeoForge .215, alcanzó `Done` en NeoForge .265; runtime Java 25.0.5. No iniciar otra instancia en este ciclo.
- Se escribieron seis ZIP de captura, con dos AST únicos (Spline y CacheLike). Veinte rechazos adicionales fallaron en el serializador anterior. La fuente de captura quedó mejorada después de ese runtime; esos veinte payloads no se recuperaron ni se volvió a arrancar.
- `compileJava --rerun-tasks --offline` y `check --offline` con JDK 21.0.11 y NeoForge .265 pasan. Replay offline uncached funciona con coordenadas de muestra, pero no hay coordenadas/CPU refs/cache state reales: sin prueba de paridad, cobertura GPU o rendimiento.
- Informe: `_custom_mods/SuperChunk-CBC/analysis/AC-03C-TERRALITH-REAL-WORKLOAD-CAPTURE-20261124.md`. Instancia y capturas están bajo `%TEMP%\KxCraft-AC03C-Capture-20261124`; no son el mundo productivo.

## Histórico — KxCraft 1.0.17 publicado — 2026-11-25 (supersedido por 1.0.18)

- Release `kxc-1.0.17-final`; tag/commit `0e6ab0f5830076e3412e37f036156cb506d36eba`; ZIP 270.520.231 bytes, SHA-256 `dd929f7a7cd7d47a2a989ecadee24a66dfee256fad3b19de1bdd2eb36f4cbd6b`. `latest` y Pages verificados.
- Packwiz `/pack/KxCraft/` 1.0.17/192; Updater 1.0.4 y manifiesto firmado secuencia 9. El aviso privado residual de la portada se retiró en commit `b3116723c9f9e998c6ea997698706188955a8832` y Pages quedó PASS.
- Delta aplicado; servidor activo tras iniciar por `server/run.bat`. Mundo regenerado con seed `-7580083150718628719`; anterior preservado bajo `server/_desechos/world-normal-before-kxc-1.0.17-20261125` con 749 archivos y manifiesto SHA-256. Datapacks y configs conservados, Loconautics usa Sable trains, Prism intacto.
- Informe: `docs/distribution/KXCRAFT-1.0.17-PUBLICATION-20261125.md`.

## Handoff vigente — KxCraft 1.0.18 publicado — 2026-11-26

- Release `kxc-1.0.18-final`; main `f92c87048116cc01b89ca0df4a4d9bdcc4d62de3`; `latest` confirmado en 1.0.18. ZIP 270.521.009 bytes, SHA-256 `63aefb9745a1508e52853d4ef62d8a791dd55bf607aef3fe820c7139b16b080d`.
- Pages workflow 45756648268 PASS. Por HTTPS, Packwiz `/pack/KxCraft/` 1.0.18/198; `pack.toml` SHA-256 `478098a41d8c818fd635462419181983d31abe6bfdfc3f50b6b1edb8546328f7`; manifiesto secuencia 10 y firma RSA válidos; ZIP versionado y `latest/download` tienen el tamaño aprobado y el asset versionado pasó hash completo.
- El sitio público responde 200 en Mods/Schematics; la página conserva 329 registros, el catálogo incluye los mods aprobados y NoTimeOut está ausente de la distribución pública.
- Servidor delta aplicado detenido. 193 JAR: 191 oficiales + Chunky + NoTimeOut extra preservado. Corpse convencional quedó archivado; siete adiciones coinciden con SHA del candidato. Loconautics usa solo trenes Sable; Ragdoll Corpse: 60.0/0.0/true; Sable substeps=2; voicechat UDP=24454 preexistente.
- Backup: `server/_desechos/kxcraft-1.0.18-server-delta-20261126-014802/`. Prism y mundo intactos. No iniciar Minecraft/servidor por esta tarea; no se probó runtime/UDP.
- Informe: `docs/distribution/KXCRAFT-1.0.18-PUBLICATION-20261126.md`.

## Handoff vigente — Repurposed Structures sincronizado — 2026-11-29

- Los 38 structure sets de Repurposed Structures en `server/world-normal/datapacks/KxCraft-Structure-Frequency-20261118.zip` ahora coinciden byte por byte con los JSON del datapack de `modpack/datapacks`.
- Se conservaron las entradas locales de Aeronautics Discovery y AMBUSH, el manifiesto y el resto del contenido. ZIP final SHA-256 `7eda3fc298c64f915f7846bc50cdf1e769bbab311bad63a4c00c3de1ef1aad04`.
- Respaldo previo en `server/rollback/repurposed-structure-frequency-world-copy-before-modpack-sync-20261129.zip`, SHA-256 `404fa7aae46bc91baad0a68b0401339192441199aa6901a2264c11700c558f94`.
- Verificación estática: ZIP íntegro, 38 RS JSON sincronizados, 45 entradas del manifiesto coinciden y 4 overrides locales se preservan. El servidor estaba detenido; no hubo reload, arranque ni validación runtime. Sin otros cambios.

## Handoff vigente — FarmCollisionless y Mutant Monsters — 2026-11-29

## Handoff vigente — KxCraft 1.0.21 privado — 2026-11-30

- More Mob Variants: Renewed se retiró del candidato tras un crash reproducible del servidor dedicado en `RegisterPayloadHandlersEvent` (`NoClassDefFoundError` de `RenderLayerParent`); exclusión autorizada por el propietario. JAR y metafile preservados solo como evidencia.
- Candidato privado: Packwiz 222 mods; servidor 207 JAR oficiales + cuatro extras preservados (211). ZIP 270.539.337 bytes, SHA-256 `ee37632c637f6313e13b9a9be8722cffea09063d33e3d83f2bf55d437042fad7`.
- Test estático PASS (33 aserciones). Dos arranques técnicos aislados alcanzaron `Done`, uno con inventario candidato y otro con overlay diagnóstico de SNF; no hubo clientes ni prueba de autenticación/snapshots UDP. Se observaron errores de integración/datos que siguen sin comparación diferencial.
- Este estado corresponde al staging intermedio anterior a la publicación. La publicación posterior de 1.0.21 incorporó SNF 0.1.0-dev con URL `raw.githubusercontent.com` fijada al commit `0c7c15ad3e95e1fde8df9baab60e56229f4133fa`; la nota de “sin fuente inmutable” ya no describe la distribución pública. Las sesiones completas de transporte siguieron sin validarse entonces.
- No se tocó Prism, servidor principal ni mundo. No queda ningún proceso Java de las pruebas aisladas.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.21-private-implementation-20261129/candidate/reports/KXCRAFT-1.0.21-IMPLEMENTATION-STATUS-20261130.md`.


## Handoff vigente — KxCraft 1.0.23 privado — 2026-12-03

- Candidato basado en 1.0.22: Packwiz 221 mods cliente; servidor 207 JAR oficiales + 5 extras preservados (212). No publicado, no firmado y sin cambios en Prism, servidor principal o mundo.
- Distant Horizons se actualizó en el candidato de 3.3.3 a 3.4.0-1.21.1, client-only, SHA-256 `f7fb18da888cd0cdb7130f7e654a6544ef35f788ccf2279f2cbc280d82596730`. La configuración personal quedó intacta; no se validaron shaders.
- 48 aserciones estáticas PASS. Bootstrap/Packwiz real PASS para subset de seis entradas y ruta con espacios. Servidor aislado Java 25.0.5/NeoForge 21.1.265 alcanzó `Done (127.448s)` y cargó el datapack; `/reload` completó con 14.833 recetas.
- NO-GO funcional: las recetas/conversiones de acero y el helper Warium no se demostraron con un jugador ni con resultados del procesador. Sin cliente, prueba de shaders, prueba de producción siderúrgica o benchmark.
- Errores principales de Analog Audio, Sable placeholder, Lithium/ModernFix, Tracks, Create Deco, S_A_B, Curios y WorldEdit también están en el log aislado 1.0.22. No hay log runtime 1.0.20 comparable; Tree Trimmer no apareció en los logs inspeccionados. Informe: `distribution-v1/private-update-manager/preparations/1.0.23-steel-unification-20261203/candidate/reports/KXCRAFT-1.0.23-RUNTIME-VALIDATION-SUPPLEMENT-20261203.md`.




## Handoff vigente — worldborder de `world-normal` a 6.600 — 2026-11-30
- `level.dat` guarda diámetro 6.600, centro `(0,0)`; antes persistía 59.999.968 (default vanilla), no 80.000.
- Respaldo exacto en `server/rollback/worldborder-before-6600-20261130-210429/level.dat`. Servidor no iniciado; ningún chunk fue eliminado. Informe: `docs/distribution/WORLDBORDER-6600-20261130.md`.
## Handoff vigente — KxCraft 1.0.23 Hotfix 1 — 2026-12-05

- Release `kxc-1.0.23-final` publicada y marcada latest; Pages deploy exitoso; `main` en `1141a05809137252e9845c4305b830ac1072474b`.
- Updater 1.0.4 acepta el canal corregido: pre-launch aislado alcanzó 228/228 mods y salida 0. No se ejecutó Minecraft.
- El canal cliente ya no contiene los cinco config directos; los archivos `server/config` se conservaron con sus hashes previos. No se aplicó delta al servidor.
- Login/sincronización multijugador no comprobados. Referencia: `docs/distribution/KXCRAFT-1.0.23-HOTFIX1-PUBLICATION-20261205.md`.

## Handoff vigente — KxCraft Updater 1.0.5 publicado — 2026-12-06

- Bundle exacto de 24.027 bytes publicado en el commit inmutable `57d4cba0bdd911ceabd93b2b0aaf4a5da26e9c5d`, SHA-256 `a0e3062f6449bdf6159bb08e710ab70c3e30dd1390057989675861bb83149e3e`.
- El manifiesto público del Updater está en secuencia 20; el manifiesto de contenido en secuencia 1 con config/resourcepacks vacíos en r0. Firmas públicas verificadas; Pages actualizado. El canal Packwiz 1.0.23/228 mods no cambió.
- Bootstrap anterior activó 1.0.5 en copia desechable. Dos arranques con Java 21 y `-Xms4G -Xmx6G` alcanzaron el menú; Packwiz verificó 228 mods, el resource pack existente cargó y las preferencias/hash de shaders se conservaron. No se probaron actualizaciones de contenido no vacío.
- No se modificaron Prism activo, KxCraft 1.0.23, servidor ni mundo. Informe: `docs/distribution/KXCRAFT-UPDATER-1.0.5-PUBLICATION-20261206.md`.



## Servidor — limpieza de subniveles Sable — 2026-12-07

- El servidor permanece detenido. De 436 subniveles, quedó activo únicamente el de maticana23 (UUID 65554155-7594-4057-89b2-a2b5aefbbbc0); los otros 435 se archivaron bajo server/_desechos/sable-sublevels-cleanup-20261207/.
- Solo siguen activos el payload de slot 3 y su holder de slot 159. Las referencias operativas a UUID retirados quedaron en cero; se preservaron 14 visitas históricas de Shtreimel al subnivel protegido.
- El respaldo previo comprende 3.659 archivos y pasó verificación SHA-256 sin discrepancias. Merchant Escort II se conserva intacto en su respaldo histórico.
- Informe/evidencia: ../../server/rollback/sable-sublevels-pre-cleanup-20261207-022513/SUBLEVEL-CLEANUP-REPORT.md.

## Servidor — Starfall Crater de Astral Realms desactivado — 2026-12-07

- Con el servidor detenido, se añadió una etiqueta de bioma vacía (`replace=true`, `values=[]`) al datapack ya habilitado de `server/world-normal`, bloqueando la generación futura de Starfall Crater al cargar datapacks.
- Las 123 entradas originales del ZIP conservan su contenido; el archivo ahora tiene 124 entradas. SHA-256 final `9058086967E3825E26D6C40D8FFBD372F8C36862BC7FDF4C3EF5B0FAA807C47D`.
- Respaldo previo intacto: `server/rollback/astralrealms-starfall-crater-disable-20261207-113648/KxCraft-Structure-Frequency-20261118.zip` (hash `04BC37ADED27FA213920CF7DC202AF0893E1F30CE2C9CB703AAF15DDB006B7B3`). No se inició el servidor; el efecto runtime queda pendiente del próximo arranque/recarga. Las estructuras en chunks existentes permanecen.
- Informe: `docs/distribution/ASTRALREALMS-STARFALL-CRATER-DISABLED-20261207.md`.
# Handoff vigente — Updater 1.0.7, secuencia 28 — 2026-12-10

- Publicado y firmado el arreglo para `linkedFileHash`/`hash` en la caché Packwiz de 0.5.14, accesos JSON opcionales bajo StrictMode, `$minecraft`, `onMismatch` y la inicialización de `$packBytes`.
- Secuencia 27 presentó un fallo reproducible de `$packBytes` y quedó supersedida inmediatamente por secuencia 28. Bundle SHA-256 `719f87eab57fea2305abcda2aa80f642b213e1451b845969ab8c800ec61e0f3e`; Pages workflow `48673747905` SUCCESS.
- Suites: 23/23 en PowerShell 5.1 y 7.6.9. En clon temporal del perfil, la actualización Packwiz comprobó los 229 mods y luego dos prelaunch consecutivos pasaron `fast-online` con 0 ejecuciones Packwiz. Minecraft no se inició.
- Prism activo, servidor y mundo permanecieron intactos. Informe: `docs/distribution/KXCRAFT-UPDATER-1.0.7-STRICTMODE-HOTFIX-20261210.md`.

## Handoff anterior — publicación y aplicación del hotfix CMI — 2026-12-10
## Handoff vigente — hotfix privado de animaciones cliente 1.0.24 — 2026-12-11

- Preparados EMF 3.3.16 NeoForge y ETF 7.2.9 NeoForge como `side=client`, Fresh Animations 1.11.2 y Fresh Colonists 3.0 como resourcepacks globales de Paxi.
- Packwiz candidato: 230 mods/232 entradas; `pack.toml` SHA-256 `884831ffcab1331fec149f687d826e94154ad3a36efb2ee994abc10bbd7bca7a`. Content draft seq. 5 / config r4, con dos payloads `install-if-missing`.
- No se cambió el canal activo. Manifiestos privados sin firma; las URL de payload requieren un commit inmutable. El checkout no contiene `.git`; no se hizo commit, firma ni despliegue. Prism, servidor y mundo intactos; no se ejecutó Minecraft.
- Evidencia y archivos: `distribution-v1/private-update-manager/preparations/1.0.24-client-animations-hotfix-20261211/REPORT.md`.
## Handoff vigente — Updater 1.0.8 publicado — 2026-12-11

- El preflight de Updater 1.0.7 rechazaba metafiles Paxi en `config/paxi/resourcepacks/`. Updater 1.0.8 implementa soporte general con validación, hash, actualización y retiro transaccionales.
- Secuencia firmada 32; ZIP 63.663 bytes, SHA-256 `a231e8d9689f098f7b03cbb746a9278c2197c47d5ed3d392a714f2d96c841c3d`; manifiesto SHA-256 `6981f3d81a51f1939bbb0a39a461530230f05be5b2884942e9d0a555b555d717`. Pages workflow `48728165378` SUCCESS y HTTPS confirmado.
- Regresiones: 8/8 Paxi y 23/23 existentes en PS5.1/PS7; dos prelaunch desechables y arranque hasta el menú. La segunda pasada usó `fast-online`, sin Packwiz ni descargas duplicadas. Paxi enumeró ambos packs en la recarga de recursos; no hubo inspección visual dentro de un mundo.
- El pack público permanece en 1.0.24/230 mods; contenido seq4/config r3 sin cambios. No se tocaron Prism activo, servidor, mundo ni `options.txt`.
- Informe y rutas de evidencia: `docs/distribution/KXCRAFT-UPDATER-1.0.8-PAXI-METAFILES-PUBLICATION-20261211.md` y `distribution-v1/private-update-manager/preparations/1.0.8-paxi-packwiz-metafiles-private-20261211/candidate/reports/`.

## Handoff vigente — localización MineColonies, primera etapa — 2026-12-11

- Leer `docs/research/minecolonies-sign-localization/REPORT.md`. Inspección estática completa de 14.774 planos/37 packs. `inventory/` contiene todas las líneas, componentes y textos únicos. `poc/` y `MineColonies-Sign-POC.zip` contienen el overlay de Create Colony Logistics Freight Depot 1–5.
- Herramientas: `tools/minecolonies/BlueprintNbtInspector.java` y `tools/minecolonies/Build-MineColoniesBlueprintOverlay.ps1`. El build POC fue repetible, idempotente a nivel NBT y preservó metadatos/archivos no objetivo.
- Pendiente: prueba de render/overflow y colocación/mejora en cliente-servidor aislados completos. Minecraft visible pertenece al Prism habitual, conectado a un servidor de terceros; no se tocó. No completar masivamente ni instalar hasta esta prueba.
- No se modificaron JAR, modpack, Prism, servidor, mundo, firmas, publicación ni Git.


## Handoff vigente — eliminación de subniveles Sable de FranchoBro — 2026-12-14

- Con el servidor detenido se retiraron los subniveles persistidos 5ed14d61-4263-4e89-a3ca-1115118bdf8e, 7ffeca5a-12e4-42f9-b774-62497f00fa97 y 082bd2bc-1028-4bbc-92bd-e4c3743f798b del almacenamiento y de sus referencias Sable.
- 529091d1-82b9-4547-a952-a7bf41aa68d9 no tenía un registro independiente; era una referencia embebida en los datos eliminados. Se limpiaron las entradas de ocupación, creador, ubicación, vida y movimiento. La estructura de maticana23 permanece íntegra.
- No se creó respaldo, no se inició el servidor y no se modificaron regiones/chunks normales. El fallo de restricción de Simulated no se corrigió a nivel de código ni se confirmó su causa raíz.
