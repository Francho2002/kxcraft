## 2026-12-27 — hotfix cliente de JEI 19.44.0.405

- Packwiz 1.0.26 cambia JEI 19.64.0.455 por 19.44.0.405. EMI y los demás mods permanecen sin cambios.
- Updater 1.0.11 secuencia firmada 49; Packwiz conserva 228 mods/233 entradas. El JAR de JEI está marcado client-only.
- No se probó Minecraft en runtime. Prism, servidor y mundo quedaron intactos.
- Informe: `docs/distribution/KXCRAFT-1.0.26-JEI-19.44.0.405-HOTFIX-20261227.md`.

## 2026-12-17 — hotfix 1.0.25 publicado — retiro de Gadgets & Gizmos

- Se retiró Gadgets & Gizmos de Packwiz cliente y del servidor; el JAR quedó archivado y verificado por SHA-256. Loconautics permanece fuera.
- FTB Chunks vuelve a escala 1.5 para minimapa y 0.75 para texto, mediante merge selectivo firmado.
- Packwiz 225/230, Updater seq39, contenido seq7/r6. Pages workflow `49976978641` SUCCESS y hashes HTTPS coincidentes.
- Informe: `docs/distribution/KXCRAFT-1.0.25-GADGETS-GIZMOS-FTB-SCALES-HOTFIX-20261217.md`.

## 2026-12-16 — hotfix 1.0.25 publicado — retiro de Loconautics

- Loconautics se retiró de Packwiz cliente y del servidor. Packwiz queda en 226 mods/231 entradas; manifiesto Updater 1.0.11 firmado en secuencia 38.
- JAR y configuración del servidor quedaron archivados por hash; mundo intacto y servidor detenido. Pages workflow `49960885618` SUCCESS.
- Informe: `docs/distribution/KXCRAFT-1.0.25-LOCONAUTICS-REMOVAL-HOTFIX-20261216.md`.

## Histórico — candidato privado 1.0.25 — retirada de Loconautics

Estado previo a la autorización de publicación; quedó reemplazado por el hotfix final documentado en `docs/distribution/KXCRAFT-1.0.25-LOCONAUTICS-REMOVAL-HOTFIX-20261216.md`.

## 2026-12-16 — Configuración FTB Chunks y Updater 1.0.11

- Publicados Updater 1.0.11 secuencia 37 y manifiesto de contenido secuencia 6/config r5; Packwiz 1.0.25/227 sin cambios.
- El minimapa y el texto quedan con sus valores predeterminados; se oculta el bioma y se muestra FPS. El merge de SNBT conserva el resto y respeta personalizaciones distintas de las escalas antiguas forzadas.
- Informe: `docs/distribution/KXCRAFT-1.0.25-FTBCHUNKS-CONFIG-HOTFIX-20261216.md`.

# 2026-12-16 — Limpieza de subniveles Sable

- Retiradas cuatro entidades activas pertenecientes a FranchoBro y sus referencias operativas. Solo permanece el subnivel protegido de maticana23; ver `docs/distribution/KXCRAFT-SABLE-ENTITIES-CLEANUP-20261216.md`.
- Servidor detenido. Sin respaldo ni arranque posterior. Payload e índice de maticana23 verificados byte por byte; la carga queda pendiente del próximo inicio.
# 2026-12-14 — KxCraft 1.0.25 publicado

- Release `kxc-1.0.25-final` promovido a estable/latest; ZIP y hash verificados por descarga.
- Packwiz 1.0.25 (227 mods/232 entradas), Updater 1.0.9 manifiesto secuencia 36 y contenido secuencia 5 publicados con firmas verificadas. GitHub Pages desplegó el commit `50a215e7dbca95168559e1eb8bb211d10683715c` (workflow `49415152313` SUCCESS).
- Sin arranque de Minecraft/servidor ni pruebas jugables; Prism y mundo intactos. Informe: `docs/distribution/KXCRAFT-1.0.25-PUBLICATION-20261214.md`.

# Histórico — candidato privado KxCraft 1.0.25 preparado — 2026-12-14

- Packwiz privado reducido de 231 a 227 mods; se retiraron Going Ballistic, Enhanced Shells, Sable Long Range Warfare y CBC Advanced Technologies.
- Se preparó Updater 1.0.9 para respetar la desactivación manual de shaders y contenido selectivo para Forgematica `Ctrl+N`.
- El delta autorizado se aplicó con el servidor detenido: cuatro JAR se movieron por hash a `server/_desechos`; quedan 216 JAR en `server/mods/`. No hubo inicio del servidor ni cambios al mundo/configuración. No hay publicación, firma ni pruebas de Minecraft.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.25-shader-forgematica-cbc-removals-private-20261214/candidate/REPORT.md`.

# 2026-12-13 — Revisión de crashes anteriores

- Se omitió el crash report más reciente por instrucción. Los tres reportes previos revisados del 12/12 repiten el fallo de restricción Sable/Simulated; los reportes del 09/12 y 11/12 muestran agotamiento del heap con `-Xmx8G`. El arranque del 13/12 llegó a `Done`; `user_jvm_args.txt` sigue en 8 GB. Ver `docs/memory/HANDOFF.md`.

# 2026-12-12 — Causa inmediata de crash Sable/Simulated identificada

- Los crash reports repetidos apuntan al `simulated:swivel_bearing` de la parcela (0,6), UUID `8a3dadb6-a855-431b-9c15-588243452091`. Su NBT conserva un `SubLevelID` no registrado (`c6f54861-3323-4ed4-af23-70a5fc39b791`) y una placa en plot (0,12), cuyo registro no coincide con ese ID. Sable rechaza la restricción al restaurarla. El origen del ID inválido no está establecido. Tras retirar las cuatro parcelas, el servidor arrancó hasta `Done`; falta validar la aproximación a esa zona. Detalle en `docs/memory/HANDOFF.md`.

# 2026-12-12 — Limpieza de subniveles Sable

- Se archivaron cuatro subniveles de FranchoBro y se limpiaron sus referencias; el subnivel de maticana23 y sus datos se conservaron íntegros. Servidor detenido, sin cambios en terreno o chunks. Ver `server/rollback/sable-sublevels-pre-cleanup-20261212-232527/SUBLEVEL-CLEANUP-REPORT.md`.

# 2026-12-11 — Spectator Camera Fix 0.1.1 preparado en server/mods

- Se sustituyó el JAR 0.1.0 en la carpeta activa por 0.1.1 y se guardó el anterior fuera de `mods/` con hash verificado.
- El servidor no se reinició; la carga del fix y la prueba de cámara siguen pendientes del próximo arranque/sesión autorizada.
- Informe: `docs/distribution/KXCRAFT-SPECTATOR-CAMERA-FIX-0.1.1-SERVER-STAGED-20261211.md`.

# 2026-12-11 — Spectator Camera Fix 0.1.1 corregido y candidato privado

- El transformador de `DismountCameraPacket` ahora reconoce el `RETURN` directo después de `PacketSet.sendTo` en el bytecode original de Railways 0.2.1 y redirige la rama no conductora al retorno común.
- Build y sintaxis del CoreMod PASS. Una carga aislada registró las tres transformaciones y exportó `ServerPlayer` con métodos vanilla y accessors renombrados. Sin prueba jugable ni publicación/instalación.
- Informe: `docs/distribution/KXCRAFT-SPECTATOR-CAMERA-FIX-0.1.1-CANDIDATE-20261211.md`.

# 2026-12-11 — Spectator Camera Fix 0.1.0 preparado para el siguiente reinicio

- Se añadió un CoreMod privado que renombra los accessors de cámara de Railways, redirige las dos llamadas de conductor y evita que el paquete de desmontaje restablezca cámaras remotas no conductoras.
- Se copió el JAR al servidor en ejecución sin reiniciarlo. La copia quedó verificada por SHA-256; prueba runtime pendiente.
- Informe: `docs/distribution/KXCRAFT-SPECTATOR-CAMERA-FIX-0.1.0-STAGED-20261211.md`.

## 2026-12-11 — lobby restaurado

- Se restauró el JAR original de KxCraft Lobby Void, el registro `lobby` de WorldSwitcher y su hook de modo Aventura desde respaldos verificados.
- La dimensión existente y los datos del mundo se conservaron. El servidor quedó detenido; falta observar la carga y el ingreso en el próximo arranque.
- Estado desactivado anterior preservado. Informe: `docs/distribution/KXCRAFT-LOBBY-RESTORED-20261211.md`.

## 2026-12-11 — LobbyLoginRouter y mundo lobby desactivados temporalmente

- Se reconstruyó el mod privado `kxcraft-lobby-void` sin `LobbyLoginRouter` y se conservó el mundo creativo.
- Se retiró la entrada lobby de WorldSwitcher y su hook, conservando los datos guardados para una posible restauración.
- Build y regresión 9/9 PASS. Servidor detenido; cambios listos para el próximo arranque.
- Informe: `docs/distribution/KXCRAFT-TEMPORARY-LOBBY-DISABLE-20261211.md`.

## 2026-12-11 — localización MineColonies para 35 estilos publicada

- Se publicó el ZIP Fase03 por URL raw inmutable; Packwiz sigue 1.0.24/231 mods/236 entradas y Updater 1.0.8 quedó en secuencia 35. Pages workflow `48852181923` SUCCESS.
- Se integraron traducciones de 34 estilos con carteles y se preservaron 117 claves anteriores. Los 14.682 archivos de overlays quedaron en `server/blueprints` con hashes verificados; Corrupted no tiene carteles informativos.
- Prelaunch Bootstrap→Updater→Packwiz PASS en copia temporal; segunda pasada rápida: 4 GET/0 Packwiz. El servidor permaneció activo y Structurize aplicará los blueprints en el próximo arranque. No se migraron carteles antiguos ni se inició Minecraft.
- Informe: `docs/distribution/KXCRAFT-1.0.24-MINECOLONIES-35-STYLES-HOTFIX-PUBLICATION-20261211.md`.

## 2026-12-11 — hotfix Paxi Fase03 publicado en secuencia 34

- Se corrigió el path raw del payload MineColonies Localization Fase03 para cumplir el contrato publicado de Updater 1.0.8; el ZIP y su SHA-256 no cambiaron.
- Packwiz mantiene 231 mods/236 entradas; el diff del índice es únicamente el SHA del metafile. Se actualizó y firmó el manifiesto, y el gate Pages/workflow `48827798566` pasó.
- Regresiones Paxi 8/8 en PS5.1/PS7 y prelaunch integrado Bootstrap→Updater→Packwiz PASS en copia desechable. La primera sincronización de un perfil atrasado duró 89,5 s; el segundo prelaunch tardó 3,7 s y no ejecutó Packwiz.
- No se modificaron Updater, mods, Prism activo, servidor ni mundo. Informe: `docs/distribution/KXCRAFT-1.0.24-PAXI-RESOURCEPACK-PATH-HOTFIX-20261211.md`.

## 2026-12-11 — MineColonies sign localization Fase 02

- Se amplió el POC a Fortress builder1/builder2, con traducción por contexto y claves estables por cartel/línea.
- Se añadieron verificación NBT independiente, versionado del overlay derivado del JAR, hashes de salida y freshness gate obligatorio en el generador; se probó con una fixture de futuro plano.
- Se corrigió el generador CCL para locales independientes, versión hash-based y verificación NBT independiente. El paquete POC privado ahora combina Fortress y Freight Depot.
- Sin cambios a JAR, Prism, servidor, mundo, Packwiz, GitHub ni distribución. La revisión visual/constructiva sigue pendiente.
- Informe: docs/research/minecolonies-sign-localization/REPORT.md.

## 2026-12-11 — KxCraft 1.0.24 hotfix cliente Fresh Animations publicado

- Packwiz subió de 228 a 230 mods y de 230 a 234 entradas; Updater 1.0.7 firmó secuencia 31. Se añadieron EMF/ETF y metafiles para Fresh Animations/Fresh Colonists con descargas desde los CDNs oficiales.
- Fresh Animations y Fresh Colonists no se rehostean. El manifiesto de contenido sigue seq4/config r3; no se reconstruyó la Release ZIP.
- Commit `8aa7c6b037f8e3099837345cf63b86dac612bb44`, Pages `48717206058` SUCCESS, firma/HTTPS/hashes verificados. Sin prueba runtime ni cambios a Prism, servidor o mundo.
- Informe: `docs/distribution/KXCRAFT-1.0.24-CLIENT-ANIMATIONS-HOTFIX-PUBLICATION-20261211.md`.
## 2026-12-11 — Publicación Updater 1.0.7 Hotfix 3 y contenido secuencia 4

- Se publicó Updater seq30 y contenido seq4/config r3/resourcepacks r1, incluyendo migración de `servers.dat`, los ajustes nuevos de FTB Chunks/alertas, Slate y traducciones. Packwiz 1.0.24/228 permanece igual.
- Bundle 61.776 B, SHA-256 `1c2f7c97075204341070687e919ac1fe4af30f6641de7df44bc106d990715adc`; firma y descargas HTTPS verificadas. Manifiestos: Updater `02e2cb8923dd71c7bfdaed434fa812503801fc44dde77960aeba4908c81d3b1d`, contenido `41ac1a7eab30a9e296b3cf531348cf69c964bec3ddaa9362ce029b79e57fb666`.
- Commits: bytes inmutables `d41f193beb76f7cc7526c4d00c188310d3fe1d00`, activación `685db08b5d37e59bb51cbecf176e0cf5224f4d4d`. Pages workflow `48707793958` SUCCESS.
- Sin pre-launch real o Minecraft; no se modificaron Prism activo, servidor ni mundo. El cambio en perfiles existentes ocurrirá en su siguiente pre-launch; runtime aún no se ha observado.
- Informe: `docs/distribution/KXCRAFT-UPDATER-1.0.7-HOTFIX3-PUBLICATION-20261211.md`.

## 2026-12-10 — Corrección del ZIP privado 1.0.24: FTB Chunks y controles NCR

- El seed de FTB Chunks del ZIP se sincronizó byte por byte con la configuración actual del perfil (biome en el orden del minimapa, font_scale=0.75d y demás preferencias). El SHA-256 del payload se actualizó en el manifest.json interno. El helper aplicó 48 archivos en la primera corrida y fue ALREADY_APPLIED con 0 en la segunda; Prism solo se leyó.
- Identificados los dos iconos del chat en NCR 2.9.1 y desactivados por sus ajustes exactos: showEncryptionButton=false (candado) y showServerSafety=false (tilde). El borrador añade merges selectivos y mantiene preferencias no relacionadas.
- ZIP privado 510.666.045 bytes, SHA-256 576ff507032d3bd8d136143d315a79abe2e3dde08b940a90ba026335e04f5467. No se publicó ni se firmó; Prism, Packwiz público, servidor y mundo quedaron intactos. No se inició Minecraft.
- Informe: distribution-v1/private-update-manager/preparations/1.0.24-ncr-slate-ui-private-20261210/candidate/REPORT.md.
## 2026-12-10 — Retiro de CMI 0.1.0-dev; Packwiz secuencia 29

- Se retiró CMI del canal Packwiz KxCraft 1.0.24 (229→228 mods) y del servidor detenido; el JAR se archivó con SHA-256 verificado. Mundo y configuración CMI intactos.
- Se publicó el índice actualizado y el manifiesto firmado Updater 1.0.7 secuencia 29. Hashes y firma RSA comprobados por HTTPS; Pages workflow `48677631521` SUCCESS.
- No se modificaron Updater, shaders, Create: Radars ni otros mods. El servidor no se inició; el arranque sin CMI queda pendiente de validación.
- Informe: `docs/distribution/KXCRAFT-CMI-0.1.0-DEV-REMOVAL-20261210.md`.

## 2026-12-10 — Updater 1.0.7 StrictMode hotfix, secuencia 28

- Corregido el contrato mixto de Packwiz 0.5.14 (`linkedFileHash` para metafiles; `hash` para archivos directos), accesos opcionales JSON y la inicialización de `$packBytes`/`$minecraft`; `onMismatch` ausente mantiene `abort`.
- Secuencia 28 firmada y publicada: bundle 57.211 bytes, SHA-256 `719f87eab57fea2305abcda2aa80f642b213e1451b845969ab8c800ec61e0f3e`; Pages workflow `48673747905` SUCCESS.
- 23/23 regresiones en PS5.1 y PS7.6.9; clon temporal completó Packwiz y dos prelaunch rápidos consecutivos sin Packwiz. No se inició Minecraft ni se modificó Prism activo, servidor o mundo.
- Informe: `docs/distribution/KXCRAFT-UPDATER-1.0.7-STRICTMODE-HOTFIX-20261210.md`.

## 2026-12-10 — Hotfix CMI publicado y aplicado para Create: Radars

- Se publicó el JAR corregido en ruta HTTPS inmutable y se actualizó Packwiz KxCraft 1.0.24. El manifiesto firmado del Updater avanzó a secuencia 26; índice SHA-256 `d16db857899a8e90b7d83b846b9b4f80546f7527a599e1e50b481b3a638787c4`.
- Se reemplazó el JAR en el servidor detenido. Original respaldado, 219 JAR presentes; no se inició el servidor y el runtime queda pendiente.
- Informe: `docs/distribution/KXCRAFT-CMI-RADARS-RANGE-HOTFIX-20261210.md`.

## Preparación privada inicial del hotfix CMI — supersedida — 2026-12-10

- Desde el JAR CMI instalado en KxCraft se modificó únicamente el `versionRange` de `META-INF/neoforge.mods.toml`, de `[0.4.9.4-1.21.1]` a `[5.1.3-1.21.1]`.
- El original quedó preservado; la verificación confirma que todas las demás entradas del JAR conservan sus bytes. SHA-256 original `d730eea48dc354283de43e3d988a43b5e010d473d3d6d5e8de7ce83a61457fe0`; candidato `433a42d15260fffae1e42832b3f44ceb1174870543a285a579f0dd643c9ea244`.
- En ese corte, el candidato aún no estaba instalado ni publicado. Ese estado quedó supersedido por la publicación y aplicación descritas arriba; no hubo recompilación ni prueba de arranque.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.24-cmi-radars-range-hotfix-20261210/CMI-RADARS-RANGE-HOTFIX.md`.

## 2026-12-10 — Delta de servidor KxCraft 1.0.24 aplicado

- Con el servidor detenido, se actualizó Create: Radars 0.4.9.4→5.1.3, se agregó Warium: Better Missiles 1.1.0 y se aplicó la configuración experimental Loconautics del candidato.
- Inventario de JAR: 218→219. El JAR reemplazado y el TOML anterior quedaron respaldados en `server/_desechos/KxCraft-1.0.24-server-delta-20261210/`; hashes finales verificados.
- Servidor dejado detenido; no se modificaron Prism, el mundo ni datos de jugadores. Runtime pendiente.
- Informe: `docs/distribution/KXCRAFT-1.0.24-SERVER-DELTA-APPLIED-20261210.md`.

## 2026-12-10 — Updater 1.0.7 Hotfix 1

- Corregido `$packBytes` sin inicializar en la ruta real de actualización bajo `StrictMode`; el bundle cambia exclusivamente esa asignación.
- Publicada y verificada la secuencia firmada 25, bundle SHA-256 `11b94cbb6bcae819175a4bc5029fad2db9c6dbfd3ab47322cb6143c6239f5543`; Pages workflow `48655755252` SUCCESS.
- Reproducido el fallo de 1.0.7 y validada la actualización real en copias desechables, incluido Bootstrap anterior, endpoints públicos y Packwiz; 20/20 regresiones en PS5.1 y PS7. Sin cambios al Packwiz del modpack, shaders, Prism activo ni servidor.
- Informe: `docs/distribution/KXCRAFT-UPDATER-1.0.7-HOTFIX1-20261210.md`.

## 2026-12-10 — Publicación coordinada Updater 1.0.7 / Packwiz 1.0.24

- Publicado el bundle inmutable de Updater 1.0.7 (54.995 bytes, SHA-256 `e009f75c6bfe910ade3ec269619d12ddb07b9494d86f1f4cb5cfd9e0811b570c`) y promocionado el manifiesto firmado a la secuencia 24.
- Packwiz 1.0.24 conserva 229 mods y suma el shader oficial MakeUp Ultra Fast 9.6; 231 entradas, índice SHA-256 `f6c2fd9693bd151f6d2bea5551fbcc6569d9e7c4a927eaf6eb29acc53ff6e46f`. Los bytes descargados del shader coinciden con el SHA-256 fijado.
- Manifiesto de contenido secuencia 3/config r2 publicado y verificado: merge SNBT limitado a `font_scale=0.75d` de FTB Chunks, junto con las 11 operaciones de configuración previas.
- Pages workflow `48651271597` completó build y deploy. Las firmas RSA y los hashes públicos se verificaron. No se ejecutó Minecraft por autorización del usuario de omitir las pruebas pendientes.
- Informe: `docs/distribution/KXCRAFT-UPDATER-1.0.7-PUBLICATION-20261210.md`.
## 2026-12-10 — KxCraft 1.0.24 publicado

- Se publicó el ZIP candidato exacto como `kxc-1.0.24-final` y `latest`: 510.664.955 bytes, SHA-256 `aa124b24a4c7e23bbd4bf7af94913e94a63371ab89a894f30325f37fbb0d56ce`.
- Packwiz 1.0.24/229, DH 3.4.1, Updater 1.0.6 secuencia 23 y manifiesto firmado de contenido secuencia 2/config r1 quedaron disponibles por HTTPS; Pages workflow `48617431163` SUCCESS.
- No se inició Minecraft o servidor. El delta del servidor sigue pendiente; Prism activo, servidor y mundo no se tocaron.
- Informe: `docs/distribution/KXCRAFT-1.0.24-PUBLICATION-20261210.md`.
## 2026-12-10 — rectificación de entrega efectiva de KxCraft 1.0.24

- Confirmado por HTTPS que el ZIP liviano 1.0.24 sigue usando el Packwiz permanente público, todavía en 1.0.23 con DH 3.4.0; el índice privado con DH 3.4.1 no se descarga antes de publicar. La alerta de DH depende aparte de recibir `enableAutoUpdater=false`: el manifiesto público sigue vacío.
- Preparado y documentado el borrador privado seq2/config r1 con 11 operaciones obligatorias, incluyendo DH, Vista Hub/FFmpeg y las alertas aprobadas. No se firmó ni publicó; no se tocó Prism, servidor o mundo.
- Rectificación técnica: bytecode de DH 3.4.0 y 3.4.1 ambos honra `enableAutoUpdater=false`; el aviso pese al ZIP indica que el TOML efectivo no coincide con los bytes del candidato o que la importación no fue limpia. Runtime queda sin comprobar.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-DH341-SLATE-JADE-ALERTS-20261210.md`.

## 2026-12-10 — Candidato privado 1.0.24: DH 3.4.1, Slate clásico y avisos

- Actualizado Packwiz privado de Distant Horizons 3.4.0 a 3.4.1-1.21.1. El ZIP candidato pone `enableAutoUpdater=false` en config directa y semilla; javap del JAR exacto confirma que no consulta versiones ni crea el diálogo cuando está desactivado.
- Slate Chat pasa a `COMPACT` como opción disponible más cercana al estilo clásico; conserva historial de 200 líneas y Slate Core `VANILLA`. Jade queda incluido directamente y en semilla, anclado a la izquierda. Se agrega `showLoginMessage=false` de Create Aeronautics: Structures y se conserva `hideWarningToast=true` de NoChatReports.
- ZIP privado 510.664.955 bytes, SHA-256 `aa124b24a4c7e23bbd4bf7af94913e94a63371ab89a894f30325f37fbb0d56ce`; 132 entradas únicas, 3 cambios, 2 altas y 0 retiros frente a la revisión inmediata previa. Runtime no probado.
- El manifiesto público de contenido sigue intacto en secuencia 1/r0; se amplió solo el plan privado de merges. No se cambió Prism, servidor, mundo, GitHub, firma ni publicación.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-DH341-SLATE-JADE-ALERTS-20261210.md`.

## 2026-12-10 — Candidato 1.0.24: Ctrl+H y revisión de configuración del Updater

- Se restauró Ctrl+H para Sable Ragdolls en el ZIP candidato y se mantuvieron Iris sin asignar y Sable Cleanup en F9. Solo options.txt cambió entre ZIPs; las otras 129 entradas coinciden por SHA-256.
- Se documentó que Updater 1.0.6 ya admite distribución selectiva firmada para config/defaultconfigs, mientras options.txt existente se conserva y solo recibe valor si falta. No se publicó contenido ni se tocó una instalación activa.
- ZIP: 512.047.947 bytes; SHA-256 
f98e7c3e86d59f4b9509360baf7ea54181d8aa88689f05d8eab9641e8bcaadfa
. Informe: 
distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KEYBINDINGS-CTRL-H-UPDATER-CONFIG-STATUS-20261210.md
.


## 2026-12-10 — Updater 1.0.6 publicado en secuencia 22

- Publicado el bundle exacto de 51.540 bytes y el manifiesto RSA firmado. GitHub Pages finalizó correctamente; fuentes Bootstrap/Updater/ManagedFiles sincronizadas.
- Prism desechable migró desde el ZIP público exacto 1.0.23 con Bootstrap anterior y sin caché previa; se instalaron 228 mods y Minecraft llegó al menú.
- Cinco Pre-Launch estables de producción: 4 GET, 2.361 bytes, cero Packwiz; mediana 2.543 ms y máximo/P95 3.534 ms. Dos corridas excedieron 3 s; se registra el límite sin iniciar una nueva optimización.
- Sol revisó la publicación por HTTPS y emitió GO de distribución; no pidió revertirla. La variación de tiempo queda como observación, no como garantía de <3 s.
- Se mantuvieron intactos Packwiz 1.0.23/228, la release latest del modpack, KxCraft 1.0.24, Prism activo, el servidor y el mundo.
- Informe: `docs/distribution/KXCRAFT-UPDATER-1.0.6-PUBLICATION-20261210.md`.

## 2026-12-10 — Updater 1.0.6 validado como candidato privado

- Se corrigió la migración desde instalaciones sin caché de contenido previa y se probó la restauración de un JAR ausente por HTTPS. Prism desechable llegó al menú.
- Cinco Pre-Launch estables: mediana 2.400 ms, cuatro GET y cero Packwiz. Fallback offline medido aparte: 99 ms de red + 2.136 ms de verificación local.
- ZIP candidato: 51.540 bytes, SHA-256 `4979f12b3c60d0f5b2124137fe4f773857cda6ee9bf4db5c385bae1d31bfcf8e`. Sol dio GO técnico; no publicado ni firmado con producción.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.6-prelaunch-performance-private-20261209/candidate/reports/UPDATER-1.0.6-FINAL-VALIDATION-20261210.md`.
## 2026-12-09 — validación integrada de Updater 1.0.6: NO-GO

- Cinco recorridos Bootstrap→Updater desde PowerShell dieron cuatro GET, cero Packwiz y mediana de 2.760,4 ms. Las regresiones siguen 46/46 en PS5.1/PS7.
- La migración Prism desde el Bootstrap previo se bloqueó por ausencia de caché autenticada de contenido. Packwiz integrado no se ejecutó por rechazo de HTTP; Packwiz directo con HTTPS devolvió 0 pero dejó ausente un JAR. Sol dictaminó NO-GO.
- Se conserva intacto el ZIP. Fallback offline lanzó Java en una prueba ya migrada, pero el recorrido externo tardó 9.343 ms y no verificó visualmente el menú. No hubo firma de producción, publicación, cambios activos, commit ni push.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.6-prelaunch-performance-private-20261209/candidate/reports/UPDATER-1.0.6-INTEGRATED-VALIDATION-20261209.md`.

## Registro de preparación — Updater 1.0.6 — 2026-12-09

- Se simplificó el camino sin cambios: dos GET para el contenido firmado, cero ejecución de Packwiz y cero hashes repetidos de los 228 JAR en el camino rápido. Se compartió el presupuesto de red rutinario de 5 segundos entre Bootstrap y Updater, se preparó fallback offline con verificación completa y la opción `options.txt` se limita a install-if-missing.
- Se corrigieron dos falsos fallbacks TLS descubiertos por revisión independiente; la clasificación permanente de errores de autenticación domina excepciones transitorias envolventes. También pasaron las suites de contenido firmado TOML/JSON/resourcepack en PS5.1 y PS7.
- ZIP privado: 50.640 bytes, SHA-256 `5a54e19d2a9df041f731aaf497f7e227eee13d2a5bdd4c8b7b5c4f575dc9761f`. 46/46 regresiones en PS5.1 y PS7; Sol dio GO técnico para conservar el candidato.
- No se ejecutó el Pre-Launch completo ni Prism/Minecraft con una secuencia 22 firmada; no está acreditado el objetivo de <3 s para el flujo integral. Sin firma de producción, publicación, modpack público, Prism activo, servidor, mundo, commit o push.
- Informe y datos: `distribution-v1/private-update-manager/preparations/1.0.6-prelaunch-performance-private-20261209/candidate/reports/UPDATER-1.0.6-CANDIDATE-RESULTS-20261209.md`.

## 2026-12-09 — Updater 1.0.5 Hotfix 1 publicado

- Bundle de 26.342 bytes publicado en URL inmutable, hash exacto verificado; manifiesto RSA de producción promovido a secuencia 21 y Pages workflow SUCCESS.
- Sol dio PASS post-publicación. Packwiz 1.0.23/228 y GitHub Release latest del modpack (kxc-1.0.23-final) permanecen sin cambios.
- Pruebas 23/23 en PowerShell 5.1 y 7; el fixture integrado activó el updater hijo y verificó 228 JAR; Prism desechable llegó al menú.
- No se modificaron el modpack, Prism activo, servidor ni mundo. Distribución de cachés LOD de Distant Horizons cancelada; no iniciar 1.0.6 sin instrucciones independientes.
- Informe: docs/distribution/KXCRAFT-UPDATER-1.0.5-HOTFIX1-PUBLICATION-20261209.md.

## 2026-12-09 — candidato privado Updater 1.0.5 Hotfix 1

- Preparado bundle privado desde el ZIP publicado exacto; retry HTTP acotado, logging de fase/URL/intento/causa y rechazo conservado para errores permanentes. 23 pruebas PASS en PowerShell 5.1 y 7.
- Sol dio GO técnico para publicar una vez firmada la secuencia 21 y verificadas sus descargas HTTPS. La prueba integrada Bootstrap→Updater hijo pasó; no se firmó, publicó ni modificó el updater público, Packwiz, Prism activo, servidor o mundo. El tiempo normal de inicio no quedó aislado.
- Cancelada la distribución de cachés DH en Updater 1.0.6. Los objetivos de 1.0.6 quedan limitados a heredar el hotfix, install-if-missing de options.txt sin sobrescribir, reducir solicitudes y evaluar más tarde fallback offline autenticado.
- Informe: distribution-v1/private-update-manager/preparations/1.0.5-hotfix1-transient-http-20261209/candidate/reports/UPDATER-1.0.5-HOTFIX1-VALIDATION-20261209.md.

## 2026-12-08 — Sable Long Range audit, Create: Radars 5.1.3 y schematics

- Sable Long Range no estaba en el Packwiz/servidor actual; los dos schematics dependientes se quitaron del catálogo local (270→268).
- Packwiz privado 1.0.24 reemplaza Create: Radars 0.4.9.4 por 5.1.3, conservando 229 entradas. El rango opcional de Better Missiles queda satisfecho. Server delta staged; sin runtime ni despliegue.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-SABLE-LONG-RANGE-CREATE-RADARS-20261208.md`.

## 2026-12-07 — Warium: Better Missiles agregado al candidato privado 1.0.24

- Añadido Warium: Better Missiles 1.1.0-NEOFORGE al Packwiz privado; 228 → 229 entradas, índice SHA-256 `04166ea6fdfadce09e5ab4f3b1ce0cf144ef97231bcacc003ced74df3c7e5ab8`.
- Sus dependencias obligatorias coinciden con Minecraft 1.21.1, NeoForge 21.1.265, WariumCE 1.0.4 y GeckoLib 4.9.3. El mod de servidor queda staged, sin aplicar.
- La dependencia opcional de Create: Radars pide `create_radar [5.1.1,)`; la versión instalada del candidato es 0.4.9.4. Integración no verificada. Sin pruebas runtime ni publicación.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-WARIUM-BETTER-MISSILES-20261207.md`.
## 2026-12-07 — alineación del ZIP privado 1.0.24 con Prism Candidate

- Restaurado en el ZIP el paquete Paxi personalizado desde el perfil KxCraft. Los seis archivos de caché DH van directamente en el ZIP para instalaciones nuevas y quedaron fuera del helper/migrador; un fixture confirmó que el helper no modifica una caché existente.
- Slate Core queda por defecto en estilo/layout Vanilla; Iris reload está sin asignar en el ZIP, mientras la lectura actual del perfil Candidate muestra R (Prism no se modificó). Loconautics COMMON lleva sus cinco opciones experimentales activadas en el candidato cliente, y su config equivalente de servidor quedó preparada fuera del servidor activo.
- ZIP: 512.047.696 bytes, SHA-256 2d12139720d8081355dcef3b2f6b97b5556cc95ea3a1f0e90e1d2b1399f6cc8f. Check estático y fixture aislado PASS; runtime NOT TESTED. No se tocaron Prism, servidor, mundo ni distribución pública.
- Informe: distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-RESOURCEPACK-CONFIG-AUDIT-20261207.md.

## 2026-12-07 — atajo de Iris y config predeterminada de Aero en 1.0.24

- `KxCraft/.minecraft/options.txt`: `key_iris.keybind.reload` queda en `key.keyboard.unknown`; WariumCE conserva `R`. El archivo no pertenece al índice Packwiz ni al contenido del Updater, así que solo afecta perfiles nuevos importados desde el ZIP.
- Se conserva la config de Aero Camera Sync 1.4.0: aunque los valores funcionales son defaults, `configSchemaVersion=5` evita que la regeneración con versión 0 provoque un aviso de reinicio en un arranque posterior. `ragdoll_corpse-common.toml` también se conserva por su efecto en mundos individuales/integrados; multiplayer depende del servidor.
- ZIP privado: 264.918.455 bytes, SHA-256 `fd1e45a9eada1df1f08ee7becb4a0b514695bef16115a3437c7963814f53986b`. Verificación estática PASS; runtime NOT TESTED. Sin cambios a Prism, servidor, updater, Packwiz público o publicación.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-RESOURCEPACK-CONFIG-AUDIT-20261207.md`.

## 2026-12-07 — corrección del guardado inicial de teclas de YARL

- El propietario confirmó que una importación limpia seguía cargando Iris en R pese al F9 del ZIP y que un cambio manual posterior sí persistía. El bytecode de YARL muestra un guardado de `options.txt` durante su primer setup, antes de la recarga final de mappings de NeoForge; después guarda su flag de inicialización como false.
- El ZIP privado ahora incluye `config/yarl-client.toml` con `loadResources=false`. Un fixture ejecutó el JAR real de YARL con dobles y verificó que true llama a `Options.save()` y false no. El ZIP no contiene packs en el directorio propio de YARL; los paquetes Paxi y de recursos existentes se preservaron.
- ZIP: 130 entradas, de las cuales las 129 anteriores conservan sus hashes. SHA-256 `f74cd0a35cb4af9e5e3418ac147a60f93f7fa3e6909a6b82e9f7cf6280bb589c`; 512.047.951 bytes. Una importación y reinicio reales siguen pendientes. No se modificó Prism, servidor, mundo, Packwiz público ni se publicó.
- Informe y fixture: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/IRIS-YARL-FIRST-START-20261207.md`.

## 2026-12-07 — auditoría del historial de Slate Chat

- En Slate Chat 1.1.0, `config/slate/chat.json` del perfil y del ZIP tiene `restoreHistory=true` y `historySize=200`. El JAR confirma que `restoreHistory=false` salta la restauración al conectar y que `historySize=0` hace que Slate no guarde ni restaure líneas de historial local.
- Existe el archivo local `config/slate/chat/history-mc.kabbix.com.jsonl`; no se inspeccionaron sus mensajes ni se lo eliminó. Cambiar esos campos no borra automáticamente el archivo existente.
- No se modificó la configuración de Slate ni el ZIP; queda a decisión del propietario. Se documentó la opción en el informe del candidato.

## 2026-12-07 — Iris F9 conciliado con Prism Candidate

- El propietario asignó “Recargar shaders” a F9 en Prism Candidate. La lectura de solo lectura confirma que `options.txt` del perfil y del ZIP candidato contienen `key_iris.keybind.reload:key.keyboard.f9`; no se copió el resto de las preferencias del perfil.
- El perfil contiene 389 líneas de opciones y el ZIP 275. F9 no aparece en otro mapping del perfil. No se verificó persistencia tras un reinicio de Minecraft.
- El ZIP sigue en 512.047.696 bytes, SHA-256 `13d06b58f34b3194f0956668b3b1d1651204c43e7d4d45e79c418b591c44b853`; no necesitó cambios adicionales. No se escribió Prism ni se publicó/firmó/commiteó el candidato.

## 2026-12-07 — Iris shader reload asignado a F9 en el ZIP privado

- El propietario confirmó que el ZIP anterior aún dejaba Iris recargando shaders con R pese a llevar `key.keyboard.unknown`. Para evitar que el juego vuelva a restaurar R, el ZIP actual asigna `key_iris.keybind.reload` a F9; la lectura estática del perfil Candidate encontró 0 asignaciones F9 entre 282 mappings.
- Comparación de 129 entradas: únicamente cambió `KxCraft/.minecraft/options.txt`. F9 aún requiere validación en Minecraft; la causa exacta de que el valor sin asignar volviera a R no se ha demostrado.
- ZIP privado: 512.047.696 bytes, SHA-256 `13d06b58f34b3194f0956668b3b1d1651204c43e7d4d45e79c418b591c44b853`. El ZIP previo de 512.047.693 bytes y SHA-256 `48f0cb1db7b90a6207abb5bbdcc8d56317f5bda50ec100aac424fc91018e2cdf` se conserva como respaldo.
- Sin cambios a Prism, servidor, mundo, Packwiz público, firma, publicación, commit o push. Informe vigente: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-RESOURCEPACK-CONFIG-AUDIT-20261207.md`.

## 2026-12-07 — se descarta VanillaTweaks/Flores y se auditan las configs de 1.0.24

- Retirado solo `KxCraft-Texturas-Paxi-VanillaTweaks-Flores.zip` del ZIP privado a pedido del propietario; los otros dos resource packs siguen separados. ZIP: 264.918.458 bytes, SHA-256 `705c8b13fe47488c68908ed8c37a8598591d7aa71f375fb4580ffddfbd1d858f`.
- Auditoría estática de las 25 configuraciones: 19 recomendadas para conservar, cinco candidatos de bajo valor y una configuración JEI de orden de tipos opcional. No se eliminaron configuraciones.
- Sin prueba runtime, publicación, firma, commit/push ni cambios a Prism, servidor o mundo. Informe: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-RESOURCEPACK-CONFIG-AUDIT-20261207.md`.

## 2026-12-07 — consolidación privada de KxCraft 1.0.24

- Agrupado el ZIP de importación con configuración Slate, diseño de menú personal y defaults ya preparados para perfiles nuevos; no se reconstruyó ni alteró su contenido.
- Preparado índice Packwiz privado 1.0.24 con No Chat Reports 2.9.1 en cliente, manteniendo URL de versión fijada y hash SHA-512. Packwiz público permanece 1.0.23/228.
- Validación estática de artefactos PASS; runtime NOT TESTED. No se publicó, firmó ni aplicó; perfiles existentes aún no reciben configuración porque el manifiesto público de contenido continúa vacío.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-CANDIDATE-CONSOLIDATION-20261207.md`.

## 2026-12-07 — reversión de Distant Horizons y traducción Warium para 1.0.24

- El índice Packwiz privado vuelve a Distant Horizons 3.3.3 y el ZIP agrega su config con comprobación de actualización desactivada.
- El paquete español añade nueve mensajes de muerte de WariumCE en `es_ar`/`es_es`, preservando placeholders. Se mantienen las configuraciones restantes y los tres resource packs.
- ZIP privado: 270.605.574 bytes, SHA-256 `5f8d231ad86bcfb68b7cda52a5e424bc298b56d0a861a82be2c83ed4151cfa1b`. Validación estática PASS; runtime NOT TESTED; no publicado.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-DH-WARIUM-UPDATE-20261207.md`.

## 2026-12-06 — publicación de KxCraft Updater 1.0.5

- Publicado el bundle aprobado de 24.027 bytes (SHA-256 `a0e3062f6449bdf6159bb08e710ab70c3e30dd1390057989675861bb83149e3e`) por URL raw fijada al commit `57d4cba0bdd911ceabd93b2b0aaf4a5da26e9c5d`; manifiesto firmado promovido a secuencia 20.
- Se publicó el manifiesto inicial de contenido firmado, secuencia 1, config/resourcepacks vacíos r0. Pages y firmas públicas verificadas; el canal permanente de Packwiz quedó intacto.
- En perfil desechable, Bootstrap anterior actualizó 1.0.4→1.0.5 y dos arranques con Java 21, `-Xms4G -Xmx6G`, alcanzaron el menú. Hashes de preferencias personales coinciden. No se validaron payloads de configuración/recursos no vacíos.
- Informe: `docs/distribution/KXCRAFT-UPDATER-1.0.5-PUBLICATION-20261206.md`.

## 2026-12-06 — resolución prepublicación de Updater 1.0.5 (histórica, supersedida)

- Ensayos A/B/C desechables agotaron heap con 4 GiB antes del menú; A reproduce el fallo con Updater 1.0.4. A tuvo además pre-launch bloqueado por el metafile NoChatReports sin SHA-256; no atribuir causalidad al Updater ni a un mod.
- Firmador corregido para ejecutar solo el helper autorizado fijado por SHA y desde la instantánea verificada; PS5.1 9/9 con RSA efímera. Recuperación seq21→bytes exactos de Updater 1.0.4 y rechazo de replay seq20 PASS limitado.
- ZIP candidato intacto: 24.027 bytes, SHA-256 `a0e3062f6449bdf6159bb08e710ab70c3e30dd1390057989675861bb83149e3e`. No se usó clave producción, no hubo firma, commit, push, publicación ni cambios a Packwiz, Prism, servidor o mundo.
- Informe: `distribution-v1/private-update-manager/preparations/KxCraft-Updater-1.0.5-selective-content-private-20261206/candidate/reports/UPDATER-1.0.5-FINAL-RESOLUTION-20261206.md`; procedimiento: `UPDATER-1.0.5-PRODUCTION-PROCEDURE-20261206.md`.

## 2026-12-06 — validación final histórica de Updater 1.0.5 (supersedida)

- HTTPS/TLS y redirecciones verificados; content manifest/sig siguen 404. Request log de contenido separado recuperado y documentado.
- PS5.1 7/7, escenarios acumulativos y pre-launch staging PASS. Intento Minecraft desechable NO-GO: no llegó al menú; segundo lanzamiento e interpretación visual no probados.
- Staging local cerrado; producción no firmada, no publicada ni modificada. Informe: distribution-v1/private-update-manager/preparations/KxCraft-Updater-1.0.5-selective-content-private-20261206/candidate/reports/UPDATER-1.0.5-FINAL-VALIDATION-20261206.md.
## 2026-12-06 — Updater 1.0.5 preparado como candidato privado

- Se añadió un bundle separado compatible con el contrato de Bootstrap 1.0.4, con `replace`, `merge`, `install-if-missing` y `remove`, cache autenticada anti-replay, rollback y poda conservadora de backups que preserva transacciones y rechaza junctions anidados.
- Suite 6/6 PASS en Windows PowerShell 5.1 y PowerShell 7. El flujo Bootstrap 1.0.4 → 1.0.5 con Packwiz real en fixture desechable probó TOML, JSON, ZIP de resource pack, actualización repetida, HTTP 503, respuesta de socket cortada, conexión rechazada, recuperación y preservación de preferencias. PS5.1 se ejecutó con `-ExecutionPolicy Bypass` solo por proceso; scopes persistentes iguales.
- Revisión independiente: GO para revisión privada y NO-GO de producción; TLS/GitHub real y Minecraft permanecen pendientes.
- Prueba local usa HTTP loopback y RSA efímera; TLS/GitHub, Minecraft y pruebas visuales permanecen pendientes. No se firmó con clave de producción ni se publicó; Packwiz, ZIP, Prism, servidor, mundo y sitio siguen intactos.
- Informe: `distribution-v1/private-update-manager/preparations/KxCraft-Updater-1.0.5-selective-content-private-20261206/candidate/reports/UPDATER-1.0.5-SELECTIVE-CONTENT.md`.

---
## 2026-12-05 — Emotecraft usa P en el candidato privado

- Se asignó `P` a la rueda de Emotecraft y `N` a la pantalla de Interacciones sociales para conservar ambos accesos sin colisión. ZIP: 270.593.098 bytes, SHA-256 `18FC0A5CD965CD8413304BD9E19C892C7911CF5A824F7395A11E9C879239E8CD`; solo cambió `options.txt`. Sin prueba visual/runtime.
- El aviso de chat no verificado se rastreó a los ajustes offline del servidor. No se tocó el servidor. Ocultarlo requiere un mod cliente; No Chat Reports quedó pendiente de decisión por su efecto en firmas/reportabilidad.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/EMOTECRAFT-CHAT-WARNING-20261205.md`.

## 2026-12-05 — modo de desarrollo de Slate desactivado en el candidato

- En el ZIP privado se cambió `devMode=true` y `devGrid=true` a `false`; `setupDone`, las preferencias Slate y el diseño de home se conservaron. La comparación del ZIP muestra un único archivo modificado: `config/slate/core.json`.
- ZIP: 270.593.101 bytes, SHA-256 `26D224F5DFE2B3AE5E8987F94F38803EAAA2E600C1EB05E65D3FDB0A164980DE`. No se inició Minecraft ni se modificaron perfiles existentes, updater, Packwiz publicado, servidor o mundo.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/SLATE-DEVELOPMENT-MODE-FIX-20261205.md`.

## 2026-12-05 — limpieza de configuraciones huérfanas del candidato privado

- Se archivaron 14 configuraciones de mods que ya no están en los inventarios activos y se quitó del ZIP solo `config/create_submarine-client.toml`. Los respaldos y hashes permiten revertir la limpieza.
- El ZIP quedó en 270.593.102 bytes (SHA-256 `51E8BCEF1C9E5040D9E94BA39710CD207D125F961DCDC6B46ACF95995DEFBB5B`); las preferencias Slate, el diseño de home, JEI y traducciones siguen intactos. No se modificó el updater, Packwiz, Prism, los JAR, el mundo ni el servidor en ejecución.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/ORPHAN-CONFIG-CLEANUP-20261205.md`.
- La distribución Packwiz publicada excluye Portable Hole; se detectó una referencia obsoleta en la carpeta local `packwiz-client/`, que debe reconciliarse antes de reutilizarla.

## 2026-12-05 — traducción privada de Festive Skies y Slate

- Preparado un paquete Paxi de idioma español con 2.195 cadenas traducidas; `en_us`, `es_ar` y `es_es` muestran las traducciones sin cambiar el idioma general del juego.
- El ZIP de candidato para nuevos clientes incluye el paquete. La entrega a perfiles existentes queda pendiente de una decisión sobre actualización de configuraciones; updater, Packwiz publicado, Prism, servidor y mundo no cambiaron.

## 2026-12-05 — KxCraft 1.0.23 publicado y delta del servidor aplicado

- Se corrigieron hashes/metadatos de release, aceptación del archivo `duplicates.json`, y metafiles del canal Packwiz cliente. El validador del publicador obtuvo 78/78; el candidato 55/55.
- Se firmó el manifiesto RSA secuencia 18 y se publicó KxCraft 1.0.23 como `latest`. Packwiz registra 228 mods cliente; ZIP `KxCraft.zip`: 270.539.337 bytes, SHA-256 `ee37632c637f6313e13b9a9be8722cffea09063d33e3d83f2bf55d437042fad7`. Pages workflow 47520762705 terminó `success`.
- El delta se aplicó con el servidor detenido: 16 entradas verificadas y tres retiros respaldados. Los datapacks de acero/uranio y balance Born in Chaos quedaron instalados y habilitados en `world-normal`; se respaldó el `level.dat` anterior y se conservaron los 30 packs preexistentes.
- Conteo final: 216 JAR administrados y 217 físicos al preservar Lobby Void como extra manual. El servidor no se inició; las pruebas funcionales siguen pendientes y no se declaran superadas. No se modificaron regiones, jugadores ni Prism. Informes: `docs/distribution/KXCRAFT-1.0.23-PUBLICATION-20261205.md` y `docs/distribution/KXCRAFT-1.0.23-SERVER-DELTA-APPLIED-20261205.md`.

> Este corte describía el estado anterior a la autorización y publicación posterior. El estado vigente está en la entrada de publicación y en el informe final.

## 2026-12-05 — candidato privado 1.0.23: compatibilidad estática de Raw Uranium

- WariumCE 1.0.4 y Project: Explosive 0.7.2-beta comparten ahora un tag de entrada para sus dos Raw Uranium en el candidato: se adaptaron la compresión Warium y las dos recetas Project de smelting/blasting; los consumidores custom de máquinas Warium ya usaban el tag.
- Se preservaron minerales, drops, worldgen, objetos, materiales procesados y la rectificación siderúrgica. No hubo runtime ni cambios al mundo principal.
- Pasaron 32 verificaciones específicas y 50 del candidato en modo que omite explícitamente la comparación del servidor. El delta está privado y no aplicado; baseline 210 frente a 211 JAR locales pendiente de reconciliar.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.23-steel-unification-20261203/candidate/reports/KXCRAFT-1.0.23-RAW-URANIUM-COMPATIBILITY-20261205.md`.

## 2026-12-05 — feedback administrativo de cambios de modo

- Se antepuso `sendCommandFeedback false` a los hooks de lobby, creativo y mundo normal sin quitar ni cambiar sus comandos gamemode.
- JSON validado; no se inició el servidor. El gamerule también silencia broadcasts de éxito de otros comandos administrativos en esos grupos. Confirmar en el siguiente arranque.
- Informe y respaldo: `docs/distribution/GAMEMODE-FEEDBACK-SILENCED-20261205.md` y `server/rollback/gamemode-feedback-silence-20261205/`.

## 2026-12-04 — restauración de mundos lobby y creativo

- Restaurados `lobby` y `creativo` como mundos vacíos independientes con sus propios grupos de inventario; las dimensiones vanilla conservan su grupo normal compartido.
- El servidor usa aventura en lobby, creativo en `creativo`, supervivencia en `default`, y el addon enruta los nuevos logins al lobby. La ruta de login aún requiere prueba con un jugador real.
- No se crearon portales ni se modificó Prism o la distribución. Informe: `docs/distribution/LOBBY-CREATIVO-RESTORE-20261204.md`.

## 2026-12-03 — candidato privado KxCraft 1.0.23: auditoría de acero

- Se preparó Packwiz privado 1.0.23 (221 mods) y delta servidor (212 JAR objetivo); no se modificó el inventario del servidor principal ni el sitio oficial. No se añadieron mods de tripulantes/cañones; Manned Cannons y AMBUSH siguen fuera.
- Se confirmó por bytecode que WariumCE 1.0.4 enumera los recursos de assembly por pack, así que las sobreescrituras de igual ruta no bastan. Helper propio amplía la corrección a las dos recetas de steelplate/steel_wire; JUnit 4/4, validador candidato 44/44 PASS.
- El candidato queda privado y NO-GO de publicación hasta validar runtime; no se ejecutaron Minecraft ni servidor, no hubo commit/push ni firma.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.23-steel-unification-20261203/candidate/reports/KXCRAFT-1.0.23-STEEL-UNIFICATION-AUDIT.md`.
## 2026-12-03 — catálogo público local ordenado y con iconos completos

- Regeneradas las 100 fichas públicas desde JAR coincidentes cliente/servidor; Create, TFMG, MineColonies y Flight Control quedaron destacados primero y se ordenaron los filtros por categoría.
- Se ocultaron Camera Mod y Create cobblestone por solicitud; Camerapture queda visible. La fuente local aún contiene esos dos JAR, documentado como discrepancia. Se completaron los iconos faltantes.
- Cambios locales sin despliegue, Packwiz, Prism ni servidor. Informe: `docs/distribution/KXCRAFT-PUBLIC-CATALOG-RECONCILIATION-20261203.md`.

## 2026-12-03 — catálogo privado alineado y página duplicada eliminada

- Se regeneró el inventario técnico del catálogo con el Packwiz publicado 1.0.22 Hotfix 3 y los 210 JAR vigentes del servidor: 246 modIds y 430 observaciones de presencia.
- Se conservó `index.html` raíz como única página y se retiró su copia HTML bajo `dist/`; el generador y las validaciones ahora preservan ese esquema.
- No se tocó la página pública, Packwiz, Prism, servidor ni mundo. Informe: `docs/distribution/PRIVATE-CATALOG-RECONCILIATION-20261203.md`.

## 2026-12-02 — referencia de Discovery retirada del datapack mundial

- Se eliminó del ZIP de frecuencias el structure set aeronauticsdiscovery:balloon_loot, ya inválido tras retirar Discovery; se conservó el resto del datapack y se guardó el original en rollback.
- No se borraron subniveles Sable ni datos del mundo. No se inició el servidor; la corrección estática necesita confirmación en el próximo arranque.
- Informe y hashes: docs/distribution/KXCRAFT-DISCOVERY-STRUCTURESET-CLEANUP-20261202.md.
## 2026-12-02 — KxCraft 1.0.22 Hotfix 3 publicado

- Se quitaron AMBUSH 1.1.9 y Create Aeronautics: Discovery 2.3.0 del Packwiz cliente; Manned Cannons se mantuvo fuera desde Hotfix 2. La secuencia firmada avanzó a 17 y el canal quedó en 220 mods.
- Discovery se retiró del `server/mods` detenido y se respaldó con SHA-256 verificado. Inventario final: 210 JAR (205 oficiales + 5 extras); no se modificaron mundo/datos ni se inició el servidor.
- Release `kxc-1.0.22` renombrada Hotfix 3 y mantenida como latest; ZIP sin cambios. Pages workflow 47015603423 SUCCESS; RSA, índice, hashes y HTTPS PASS. Pruebas de juego y arranque no ejecutadas.
- Informe: `docs/distribution/KXCRAFT-1.0.22-HOTFIX3-PUBLICATION-20261202.md`.

## 2026-11-30 — Worldborder de `world-normal` ajustado a 6.600

- Se estableció `BorderSize=6600.0` con el centro `(0,0)` conservado; en Minecraft eso equivale a 3.300 bloques de radio. El `level.dat` anterior persistía el default 59.999.968.
- Se respaldó y editó offline el `level.dat`; se preservaron las listas y prioridad de datapacks. El servidor no se inició y no se borraron chunks.
- Informe y hashes: `docs/distribution/WORLDBORDER-6600-20261130.md`.

## 2026-11-30 — Addon de dispersión CIWS retirado tras reporte de fallos de máquinas

- Se retiró `kxcraft-warium-ciws-tuning-0.1.0-dev.jar` de `server/mods` con el servidor detenido; el inventario volvió a 213 JAR. El artefacto se archivó con SHA-256 verificado y Warium CE original quedó intacto.
- El propietario reportó que las máquinas dejaron de funcionar tras incorporar el addon. No se reprodujo ni aisló la causa, y el servidor no se inició para validar el retiro.
- Informe: `docs/distribution/WARIUM-CIWS-SPREAD-TUNING-20261130.md`.

## 2026-11-30 — Perfil aéreo más pasivo y distancias 18/12

- Se redujo la simulación del servidor de 18 a 12 chunks manteniendo la vista en 18. AMBUSH quedó limitado a 2 encuentros naturales por jugador y 1 global; Hostile Skies recibió oportunidades menos frecuentes y Sable usa seguimiento/visibilidad de 384 bloques.
- El datapack activo limita adquisición y persecución de naves AMBUSH y conserva el resto de sus frecuencias y entradas. Respaldo y hashes: `docs/distribution/KXCRAFT-AERIAL-PASSIVITY-20261130.md`.
- Servidor detenido, sin prueba runtime; no se tocaron Prism, inventario ni regiones.

- Seguimiento: el valor final de `view-distance` es 18; `simulation-distance` permanece en 12. Respaldo y hash actualizado en `docs/distribution/KXCRAFT-AERIAL-PASSIVITY-20261130.md`.

## 2026-11-30 — Dispersión de disparo del CIWS de Warium aumentada

- Se compiló e instaló en el servidor un addon privado server-only que cambia de 2.0F a 4.0F la dispersión de la única llamada de disparo CIWS auditada en Warium CE 1.0.4. El JAR original permanece intacto.
- El build y la revisión estática pasan; el servidor quedó detenido y el mixin todavía no fue comprobado en runtime. No se cambió el cliente ni Packwiz.
- SHA-256 del addon: `2FA720F2DF3498715B589D602C7123EACE5C1C1629F7A4D1D3A25522EC84EC6D`. Informe: `docs/distribution/WARIUM-CIWS-SPREAD-TUNING-20261130.md`.

## 2026-11-30 — KxCraft 1.0.22 publicado y delta aplicado

- Publicación en `kxc-1.0.22-final`/`latest`; Pages PASS, Packwiz 224/224 y manifiesto RSA secuencia 14. ZIP: 270.539.337 bytes, SHA-256 `ee37632c637f6313e13b9a9be8722cffea09063d33e3d83f2bf55d437042fad7`.
- Aplicado al servidor detenido el delta exacto: retirar Backpack Side GUI; añadir Astral Realms e Ill-Tempered. 213 JAR finales y respaldo `server/_desechos/KxCraft-1.0.22-before-delta-20261130-044641/` verificados. No se inició el servidor ni se tocaron Prism/mundo/jugadores.
- Se documentó que las pruebas funcionales adicionales de cliente, shaders, multijugador y mecánicas se omitieron por autorización del propietario.
- Informe: `docs/distribution/KXCRAFT-1.0.22-PUBLICATION-20261130.md`.
## 2026-11-29 — FarmCollisionless y aparición de Mutant Monsters

- Se añadieron FarmCollisionless 1.21.1-1.1.2 y su dependencia requerida Jsonate 1.0.1 a `server/mods`; el inventario pasó de 200 a 202 JAR. Los hashes instalados coinciden con los JAR preparados localmente.
- Los pesos de aparición de mutant Enderman, Zombie, Skeleton y Creeper cambiaron de 0.05 a 0.06. No se inició el servidor; ambos cambios quedan pendientes de validación en el próximo arranque.
- Informe: `docs/distribution/FARMCOLLISIONLESS-MUTANT-SPAWN-ADJUSTMENT-20261129.md`.

## 2026-11-29 — AMBUSH: encuentros naturales más escasos

- Se redujo solo `maxNaturalActiveShipsGlobal` de 12 a 4 en AMBUSH. El tope por jugador permanece en 8; datapack, probabilidades, flotas y atributos no cambiaron. El servidor permanece detenido; el ajuste se carga en el próximo inicio.
- Respaldo, hashes y validación estática: `docs/distribution/KXCRAFT-AMBUSH-SPAWN-SCARCITY-20261129.md`.

## 2026-11-29 — Sable: restaurar substeps predeterminados

- Se devolvió server/config/sable-server.toml a sub_level_substeps_per_tick=2 después del ensayo temporal a 1. El servidor estaba detenido; el valor se aplicará en el próximo arranque. No se modificó ninguna otra opción de Sable.

## 2026-11-27 — KxCraft 1.0.19 publicado y delta aplicado

- Se completó la publicación: Release `kxc-1.0.19-final` y `latest`, ZIP 270.520.607 bytes con SHA-256 `3482297e0af08cab700abfa0ff9374f7712eb5e804e5de88f715675cc95392a0` verificado por HTTPS.
- Pages muestra versión/hash correctos; workflow 45949818155 PASS. Packwiz 1.0.19/204 y manifiesto RSA secuencia 11 siguen publicados en el canal único.
- Delta aplicado con backup verificado al servidor detenido: cuatro JAR añadidos, cero retirados; Prism y mundo intactos. No se inició el servidor.
- Informe: `docs/distribution/KXCRAFT-1.0.19-PUBLICATION-20261127.md`.

## 2026-11-27 - Datapack de correcciones CBC/Warium instalado

- Se instaló en server/world-normal/datapacks un datapack con 11 overrides: 22 claves de Going Ballistic con serialización corregida y ocho recetas CBC/Warium con formato/serializer compatibles con los datos observados.
- SHA-256: 89E2337F67273EC9C9B4428C39FF976AF4267769706AE8D4821819E5417218ED. JAR originales intactos.
- Validación estática de los 11 JSON PASS. El servidor permaneció activo, sin reload ni reinicio; la activación y comprobación runtime quedan pendientes.

## 2026-11-26 — DirectAuth: desactivar restauración automática y aumentar timeout

- Ambos configs de DirectAuth quedaron en `sessionGracePeriod=0` y `loginTimeout=120`; originales respaldados byte por byte en `server/rollback/directauth-autologin-off-timeout-120-20261126-170740/`.
- La consulta de solo lectura de `directauth.db` encontró 3 cuentas y ninguna con Modo Online (`isPremium=true`); la base no se modificó. La restauración de sesión de 600 segundos era la ruta automática configurada.
- El proceso del servidor seguía activo y no se reinició. RCON está deshabilitado; falta ejecutar `directauth reload` en consola o `/directauth reload` como operador para aplicar el JSON a la memoria del proceso. Las sesiones de gracia ya creadas pueden persistir hasta su expiración.

## 2026-11-26 — KxCraft 1.0.18 publicado y delta aplicado

- Se publicó `kxc-1.0.18-final`, ZIP liviano de 270.521.009 bytes con SHA-256 `63aefb9745a1508e52853d4ef62d8a791dd55bf607aef3fe820c7139b16b080d`; `latest`, Pages y Packwiz 1.0.18/198 verificados por HTTPS.
- Updater 1.0.4 se mantiene; manifiesto firmado secuencia 10 verificado. Pages workflow 45756648268 terminó PASS. El sitio público incluye las fichas nuevas y mantiene 329 schematics. NoTimeOut no se distribuye.
- Con el servidor apagado, se aplicaron siete altas, se archivó Corpse convencional y se ajustaron Loconautics/Ragdoll Corpse; resultado 193 JAR incluyendo Chunky y NoTimeOut extra. Backup exacto bajo `server/_desechos/kxcraft-1.0.18-server-delta-20261126-014802/`.
- No se tocó Prism ni el mundo; no se inició el servidor ni se hizo validación runtime.
- Informe: `docs/distribution/KXCRAFT-1.0.18-PUBLICATION-20261126.md`.

## 2026-11-25 — KxCraft 1.0.18 candidato privado

- Desde la base candidata 1.0.17 se stagedaron siete JAR nuevos y se retiró Corpse convencional; inventario 198 cliente y 191 oficiales + Chunky = 192 servidor. SVC se reintrodujo en ambos lados; Ragdoll Corpse y Patch se configuraron en candidate seed/delta.
- Catálogos técnico/público y Schematics se actualizaron en staging; 329 schematics conservados. Validación estática de 198 entradas, hashes, conteos, delta y referencias de inventario PASS.
- Sin runtime, aplicación a Prism/servidor, ZIP 1.0.18, firma, publicación, commit ni push.
- Informe: distribution-v1/private-update-manager/preparations/1.0.18-mod-restoration-20261125/candidate/reports/KXCRAFT-1.0.18-CANDIDATE-STATUS-20261125.md.
## 2026-11-25 — KxCraft 1.0.17 candidato: retiro de Create Deep Seas

- Se retiró `create_submarine-3.3.0.jar` del Packwiz y del delta candidato del servidor, actualizando el inventario de 193 a 192 mods cliente y de 186 a 185 JAR oficiales (+ Chunky: 186 reales).
- El JAR registraba también `create_abyss` y `create_high_seas`; esos IDs empaquetados quedan fuera. Se conservaron los schematics y sus requisitos, marcando Deep Seas/High Seas como mods faltantes. Loconautics permanece en el catálogo público.
- Validación estática focalizada 32/32 PASS. No se tocó Prism, el servidor activo ni el mundo; no se firmó ni publicó.

## 2026-11-25 — KxCraft 1.0.17: actualización final de Compatibility y catálogos

- Se agregó Create Aeronautics: Compatibility 1.1.3 al Packwiz candidato y al delta de servidor; su comportamiento original de integraciones automáticas se conserva. Corpse permanece incluido y Simple Voice Chat continúa excluido.
- Loconautics 0.1.3 BETA permanece, con `enableCreateTrains=false` y `enableSableTrains=true` solo en la configuración del candidato; Sable conserva `sub_level_substeps_per_tick=2`.
- Se actualizaron las fuentes/generadores y los HTML locales del catálogo técnico, Mods público candidato y Schematics. Schematics conserva sus 329 fichas y deja de señalar Loconautics como mod faltante.
- Inventario candidato: 193 cliente y 186 oficiales/187 reales de servidor con Chunky. Verificador focalizado 28/28; sintaxis de generadores 6/6 y builds locales PASS. Packwiz CLI no instalado; no runtime, instalación, firma ni publicación.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.17-mod-removals-corpse-hold-20261125/candidate/reports/KXCRAFT-1.0.17-FINAL-UPDATE-20261125.md`.

## 2026-11-25 — Candidato 1.0.17 conciliado con Loconautics y Magnum Torch

- Loconautics 0.1.3 BETA se restauró en Packwiz y el catálogo interno; Magnum Torch 21.1.1 se retiró de servidor y distribución con backups verificados. Perfil Prism intacto para que la retirada futura ocurra por actualización automática.
- Candidate: 192 mods cliente, 186 JAR finales de servidor (185 oficiales + Chunky); siete retiros restantes y Corpse están staged. SVC sigue excluido.
- Magnum fue excluido del catálogo interno, conservando la evidencia del JAR aún presente en Prism. Schematics recalculados: 18 registros fuente/17 fichas públicas afectados; ninguno depende de Magnum.
- Verificador estático 13/13, sintaxis Node y build de catálogo PASS. No se ejecutó Packwiz ni runtime; no se firmó ni publicó.
- Estado completo: `distribution-v1/private-update-manager/preparations/1.0.17-mod-removals-corpse-hold-20261125/candidate/reports/KXCRAFT-1.0.17-CANDIDATE-STATUS.md`.
## 2026-11-25 — KxCraft 1.0.17 candidato inicial para revisión (supersedido el mismo día)

- Se completó el staging de las ocho bajas y Corpse 1.21.1-1.1.22 mediante el CDN oficial de Modrinth; Simple Voice Chat también queda retirado del catálogo candidato. Packwiz cliente: 192; delta server previsto: 186 JAR, con Chunky preservado. El servidor activo sigue en 193.
- Se actualizaron las fichas candidatas de Corpse y los schematics afectados (28 registros fuente), conservando requisitos originales. El ZIP Prism se reutilizó byte por byte del wrapper 1.0.16: 270.520.231 bytes, SHA-256 `dd929f7a7cd7d47a2a989ecadee24a66dfee256fad3b19de1bdd2eb36f4cbd6b`.
- Verificación estática 16/16 PASS. Packwiz CLI no está instalado; no hubo instalación completa, prueba runtime, firma, commit, push ni publicación. El candidato permanece privado para revisión.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.17-mod-removals-corpse-hold-20261125/candidate/reports/KXCRAFT-1.0.17-CANDIDATE-STATUS.md`.

## 2026-11-25 — KxCraft 1.0.17: primera pasada de staging (supersedida el mismo día)

- Se prepararon inicialmente las ocho bajas y la ficha de Corpse. El staging parcial fue reemplazado por el candidato completo privado detallado en la entrada superior de esta fecha.
- La decisión vigente incorpora Corpse desde el CDN de Modrinth; no usar este registro inicial como estado del candidato.

## 2026-11-25 — Inventario del servidor conciliado; tareas SuperChunk archivadas

- Se cotejó el registro privado de publicación KxCraft 1.0.16 (197 JAR) con el inventario previo de 195 y el actual de 193. Los cuatro JAR ausentes, sus IDs y hashes están documentados; no hubo altas ni sustituciones y no se restauró nada.
- La comprobación estática de 701 dependencias obligatorias aplicables al servidor no encontró IDs faltantes. No se inició Minecraft ni el servidor; el arranque aún requiere validación operativa.
- SuperChunk queda marcado como proyecto descartado y sus pendientes de desarrollo AC-03 pasan a históricos. CAMERA-02C permanece archivado; CMI original permanece activo.
- Informe: `docs/distribution/KXCRAFT-INVENTORY-RECONCILIATION-20261125.md`.

## 2026-11-25 — Retiro server-side de Distant Horizons y archivo de CAMERA-02C

- Con el servidor detenido, movidos a rollback DH 3.3.3 y el addon de cámara 0.1.1-dev; SHA-256 y 193 JAR activos verificados. Chunky, Lithium, Railways, CBC y CMI original siguen presentes; SuperChunk ausente.
- La configuración y 18 archivos de datos DH permanecen intactos. El cliente conserva DH y Packwiz `side=client`; ningún mod del servidor lo requiere obligatoriamente.
- CAMERA-02C queda privado/no instalado. Se documentó la cadena confirmada Railways accessor → punto de expresión incorporado por el overwrite de SuperChunk → handler CBC sin guard; el handler corregido sigue sin referencias, así que el crash no se declara solucionado.
- Manifiestos completos de inventario anterior reconstruido (195) y final (193) con hashes en el respaldo; el informe publicado de 1.0.16 había registrado 197, diferencia previa todavía pendiente de conciliación.
- Detalle: `docs/distribution/KXCRAFT-DH-SERVER-REMOVAL-CAMERA02C-CLOSE-20261125.md`.

## 2026-11-25 — Investigación CBC Camera Null y retiro de SuperChunk del servidor

- Retirado `server/mods/superchunk-0.6.0.jar` tras copia y verificación SHA-256; Chunky y Lithium se conservaron. Sin cambios al mundo, cliente, Packwiz, CMI ni JARs de terceros.
- Investigado el crash CBC: el addon 0.1.1 estaba instalado y cargado, pero el crash demuestra que el getter efectivo devolvió null. Los targets Mixin transformados no están exportados, por lo que la causa definitiva sigue abierta; no se inició el servidor ni se desarrolló 0.1.2.

## 2026-11-24 — SuperChunk AC-03G: 19 dispatches y captura CPU/cache preparada

- Añadida variante fused de CompactSpline con lectura/escritura directa del resultado compartido, manteniendo baseline de 51 dispatches y cadena fused de 19.
- Corregido el presupuesto agregado de scratch spline y la validación de buffers OpenCL individuales/totales.
- Preparada captura opt-in de fallback CPU y eventos FlatCache/Cache2D. `check`, regresiones y probe FP64 offline pasaron; sin ejecución Minecraft/worldgen.
- Informe: `_custom_mods/SuperChunk-CBC/analysis/AC-03G-TERRALITH-FUSED-SPLINES-CPU-REFERENCES-20261124.md`.

## 2026-11-24 — FTB Chunks: quitar protección y conservar carga

- Activado `disable_protection: true` en la configuración predeterminada y el override de `world-normal`; claims existentes preservados para los forceloads.
- `force_load_mode: "default"` y límite 25 conservados. El modo offline sigue sujeto al permiso de FTB Ranks; el servidor no se inició.
- Respaldo: `server/rollback/ftb-chunk-protection-disabled-20261124-185743/`.
## 2026-11-24 — SuperChunk AC-03F

- Se añadió evaluación experimental OpenCL del AST Terralith completo (60 expresiones, 51 dispatches) con resultados intermedios en VRAM, canonicalización exacta y probes de paridad uncached.
- Se corrigió el binding del probe de coordenadas (`selectedCount` argumento 24; salida diagnóstica argumento 25) y se añadió prueba de recálculo tras mutar entradas. `gradlew check`, regresiones y probes AMD FP64 PASS; sin integración a worldgen ni afirmaciones de chunks/s.
- Informe: `_custom_mods/SuperChunk-CBC/analysis/AC-03F-COMPACT-FULL-TERRALITH-AST-OPENCL-20261124.md`.

## 2026-11-24 — DirectAuth timeout de autenticación a 90 segundos

- Se cambió `loginTimeout` de 60 a 90 segundos en la configuración del mundo activo y en `server/defaultconfigs/DirectAuth-config.json`.
- Los archivos originales se respaldaron y se comprobó que no cambiaron otros campos. El ajuste aplica al próximo inicio del servidor; no se inició cliente ni servidor.
## 2026-11-24 — SuperChunk AC-03E

- Se añadió un intérprete experimental OpenCL de 14 coordenadas de ruido capturadas y su encadenamiento en GPU con el evaluador spline; el modo es uncached diagnóstico y no está integrado a worldgen. Probe FP64 y `gradlew check --offline` PASS; sin claim de chunks/s o paridad del terreno.
- Informe: `_custom_mods/SuperChunk-CBC/analysis/AC-03E-COMPACT-NOISE-COORDINATES-OPENCL-20261124.md`.

## 2026-11-24 — KxCraft 1.0.16 publicado

- Release `kxc-1.0.16-final` promovida a `latest`; ZIP 270.520.231 bytes, SHA-256 `dd929f7a7cd7d47a2a989ecadee24a66dfee256fad3b19de1bdd2eb36f4cbd6b`. Commit `a027529521d840eac28a8795bb962d4bb0609e1f`; Pages workflow `45466326528` con build/deploy PASS.
- Packwiz 1.0.16/200 y manifiesto firmado secuencia 8 verificados por HTTPS. Pre-Launch local terminó exit 0 y dejó el perfil Prism en 200/200.
- Se retiró solo `cr_aero_structures.jar` del servidor detenido; copia de respaldo preservada y Chunky mantenido. No se inició Minecraft ni servidor; controles y mensaje ruso sin verificación runtime.
- Informe: `docs/distribution/KXCRAFT-1.0.16-PUBLICATION-20261124.md`.
## 2026-11-24 — SuperChunk AC-03D

- Se añadió un evaluador compacto JVM/OpenCL para el grafo spline Terralith capturado, más regresiones y probe offline con entradas sintéticas. `gradlew check` y probe pasaron; no hay integración worldgen ni medición de mejora de rendimiento real. Se corrigió además la reproducción de `MulNode` y los rótulos de hashes de AC-03C.
- Informe: `_custom_mods/SuperChunk-CBC/analysis/AC-03D-COMPACT-SPLINE-OPENCL-20261124.md`.

## 2026-11-24 — Controles candidatos 1.0.16 preparados en el perfil Prism local

- Se aplicaron solo los 262 keybinds de la preparación privada al `options.txt` del perfil activo; el resto de las preferencias y la configuración personal de voz se preservaron. Se registró un respaldo previo.
- Sin instalación de mods, inicio de Minecraft/servidor ni cambios de publicación.

## 2026-11-24 — SuperChunk AC-03B

- Se añadió captura local opcional de ASTs rechazados y prototipo de IR aritmética FP64 con paridad sintética JVM/OpenCL. No habilita la ruta en producción ni demuestra aceleración Terralith. Revisión Sol pendiente; sin commit/push/instalación.
- Detalles: `_custom_mods/SuperChunk-CBC/analysis/AC-03B-GPU-COMPILER-EXPANSION-RECOVERY-20261124.md`.

## 2026-11-24 — SuperChunk AC-03C

- Captura técnica desechable con Terralith: seis paquetes, dos AST únicos; evidencia de arranque del candidato .215 bajo NeoForge .265. Compilación forzada de fuentes contra .265 y suite `check` offline pasan con Java 21.0.11.
- Se añadió harness de replay y límites mejorados del serializador. El replay uncached carece de referencias CPU/cache reales; no se declara paridad, cobertura GPU o ganancia de rendimiento. Sin commit/push/instalación.
- Informe: `_custom_mods/SuperChunk-CBC/analysis/AC-03C-TERRALITH-REAL-WORKLOAD-CAPTURE-20261124.md`.

## 2026-11-24 — KxCraft 1.0.16 candidato privado

- Candidato preparado desde 1.0.15 Hotfix 1; se retiró únicamente Create Aeronautics Structures del inventario futuro y se respaldó el JAR del delta. Servidor real no modificado.
- Simple Voice Chat mantiene su versión; perfil nuevo fija volumen 3.0, idioma es_ar con 228/228 claves, perfil de 262 controles revisado y render/simulación 13/13. El servidor ya estaba en view/simulation 13/13.
- Se incorporan al mismo candidato las mejoras SPA discretas, textos de las tres tarjetas y nota tutorial de schematics; no se reabrieron esas áreas durante la revisión de teclas.
- Revisión de teclado: PTT V exclusiva, Create Arms usa F6 exclusiva para disparo e Insert para cambio de arma por sondeo GLFW sin modificadores; Ctrl+clic se descartó. Ponder/W, Social Interactions P, Alt+Q/E y Q/E vanilla se conservaron; Tom pasa a Ctrl+P. Se mantienen los solapamientos contextuales (43→24 grupos repetidos, sin reducirlos solo por el contador). Informes UTF-8 idénticos entre PowerShell 7 y 5.1.
- Packwiz 200 cliente/196 oficial servidor, Chunky preservado como JAR 197 real; manifiesto candidato secuencia 8. ZIP actualizado: 270.520.231 bytes, SHA-256 `dd929f7a7cd7d47a2a989ecadee24a66dfee256fad3b19de1bdd2eb36f4cbd6b`. Validaciones estáticas y de empaquetado PASS. Atajos requieren verificación manual; no firmado ni publicado, sin Minecraft/servidor iniciado.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.16-structures-removal-voice-controls-20261124/candidate/reports/KXCRAFT-1.0.16-CANDIDATE-STATUS.md`.

## Publicado — KxCraft 1.0.15 Hotfix 1 — 2026-11-24

- Release `kxc-1.0.15-hotfix1` pasa a `latest`. ZIP de 270.511.737 bytes, SHA-256 `c917ce6768a483f605b11f12915952343145d04ac8b05d1455045758c41e983e`; descarga HTTPS íntegra verificada.
- Commit `21a2f6079d0ac0728a424ee4ea25863131dd97c7`; workflow Pages `45356329994`, build y deploy PASS. La portada y `release.json` muestran el hash publicado.
- Se corrigieron Pre-Launch/QSettings y el canal Bootstrap. Se agregó al ZIP la config cliente `showLoginMessage = false`; el config local del servidor fija `disable_thanks_message = true` y cuenta con respaldo. Packwiz, Updater 1.0.4, secuencia 7 y los 201 mods no cambiaron.
- Test regresivo 16/16 en PowerShell 7 y 5.1. No se inició Minecraft ni el servidor. Informe: `docs/distribution/KXCRAFT-1.0.15-HOTFIX1-BOOTSTRAP-PRELAUNCH-20261124.md`.

## Publicado — KxCraft 1.0.15 — 2026-11-24

- Release `kxc-1.0.15-final`, `latest` y ZIP de 270.510.346 bytes verificados por HTTPS; SHA-256 `26c6f2c26949b2529c98ca82f4f05ce57320682c78245211dbc6da900bee4e4a`.
- Commit público `1e2e1ae982de43096f91cf44953dd110d1de37d6`; workflow Pages `45338845695`, build y deploy PASS.
- Canal permanente `/pack/KxCraft/`: 1.0.15, 201 mods, Packwiz SHA-256 `acfd5bb2e85b396d4713a53f360f1a945204738f278914895da5b43b96e4157a`. Los 201 metafiles fueron descargados por HTTPS y cotejados con sus hashes. Manifiesto firmado secuencia 7, Updater 1.0.4 y firma RSA válidos.
- Ship Manager se retiró del Packwiz y del servidor; 197 JAR oficiales de servidor y 198 reales, con Chunky conservado. Pruebas previas verificaron retirada automática del JAR administrado y protección del JAR modificado y datos personales.
- La web incorpora navegación SPA más rápida, descripciones actualizadas y tutorial de Litematica identificado como alternativa para Forgematica. La tienda estática pública conserva 329 registros, seis con precio definido. Se verificaron la firma, el ZIP, Pages y la ausencia de canales antiguos.
- El build de Pages necesitó dos ajustes puntuales en su validador: reconocer la versión dentro del span y verificar la nueva SPA sin esperar todas las imágenes. `web/public/` refleja el sitio publicado, pero el generador completo y sus fuentes históricas no están sincronizados con la tienda estática ni el tutorial; revisar antes de regenerar.
- Los apartados anteriores de 2026-11-23 que indican que la tienda o la publicación están pendientes son históricos y quedan reemplazados por este estado.
## 2026-11-24 — KxCraft 1.0.15 Hotfix 1 candidato privado

- El Bootstrap fuente ahora valida exclusivamente el canal `KxCraft` y su URL Packwiz permanente; el constructor compara Bootstrap, `instance.cfg` y manifiesto firmado antes de aceptar el ZIP.
- Se preparó un ZIP con la corrección QSettings más Bootstrap actualizado. Prism 11.1.1 conservó los argumentos tras importar, guardar, cerrar y reabrir; el Bootstrap real terminó exit 0 y Packwiz verificó 201/201 SHA-256.
- Candidato no publicado: 270.511.469 bytes, SHA-256 `c1c1d1ba13e73df93acc81e347d982d011df601b114ad177ecd011e11d3e7628`. No hubo commit, push ni promoción de `latest`.

## 2026-11-24 — Candidato correctivo de Pre-Launch 1.0.15

- Corregida la serialización de `PreLaunchCommand` en el constructor para escapar barras invertidas y comillas según QSettings de Prism.
- Añadida regresión que coteja ZIP 1.0.15, hashes de payloads, ruta con espacios y argumentos separados; pasó en PowerShell 7 y 5.1.
- PrismLauncher-Cracked 11.1.1 importó el candidato; tras guardar, cerrar y reabrir conserva `-File`, la ruta, `-Channel` y `KxCraft`. Candidato privado con SHA-256 `d6daf6c58019e9e058209cf8e8270ccadfd61b4f1b45762649ded403e07bbb15`. No publicado ni firmado; no se inició Minecraft.

## 2026-11-23 — Ajuste compacto de portada publicado

- Paso 02 se redujo a tres instrucciones; se compactaron las tarjetas y el área de importación, se alinearon los enlaces Linux/macOS y la versión visible quedó en `1.0.12`.
- Verificación enfocada y Pages PASS; commit `9a8494c91c6bf4e7b5be1e95b1aa14899560a708`, workflow `45277049037`. La página y el CSS se actualizaron; los artefactos de distribución no cambiaron.

## 2026-11-23 — KxCraft 1.0.12 Hotfix 1 publicada

- Publicados ZIP `KxCraft.zip` y página de importación URL en el mismo ciclo. Prelaunch corregido a `KxCraft-Bootstrap.ps1 -Channel KxCraft`.
- Release/tag `kxc-1.0.12-hotfix1`; ZIP 270.511.618 bytes, SHA-256 `75e9f7d6964baf65183b379b2ef0a11f7c94e298b356afaff693c09a1704dc4d`.
- Commit Pages `628a49ca123c6918086eab207769b083f4bc86cb`; workflow `45269888967` exitoso; Packwiz permanece 1.0.12/201.
- Validaciones estáticas y HTTPS PASS. No se ejecutó importación Prism real por bloqueo de lanzamiento aislado; no hubo cambios de perfil, mods o servidor. Informe: `docs/distribution/KXCRAFT-1.0.12-HOTFIX1-PUBLICATION-20261123.md`.
## 2026-11-23 — CMI 1.0.12: bloqueo al publicar fuente HTTPS

- Se revalidó el JAR aprobado y se confirmó que la ruta versionada nueva no existe. El conector GitHub devolvió 403 por permisos de integración; la escritura con CLI fue bloqueada por política antes de ejecutarse.
- No se creó commit, no se modificó el candidato y no se lanzó Packwiz. El candidato sigue HOLD con `file:///`; se añadió informe de continuidad privado.

## 2026-11-23 — Candidato privado KxCraft 1.0.12

- Preparado el candidato privado con Numismatics 1.1.0 y SecurityCraft 1.10.2.1 en cliente/servidor; CMI actualizado al binario aprobado en ambos lados; variante privada Security Breach solo en el delta de servidor y apagada por defecto.
- Packwiz queda 201/201 y el inventario simulado del servidor queda 197 (194 base + tres altas y un reemplazo). Validación estática de índices, hashes y unicidad PASS.
- Candidato HOLD por el URI local del binario CMI, ausencia de permiso escrito para distribuir FTB Quests y falta de validación runtime de Security Breach. No se modificaron perfiles, servidor, selección pública, firmas, ZIP, commit, push ni despliegue.

## 2026-11-22 — Ruta permanente KxCraft y publicación fail-closed

- Fijadas las fuentes activas y la configuración del publicador a la única ruta `site/pack/KxCraft/`; los canales retirados salen del flujo activo y sus herramientas se conservan archivadas con hashes.
- El gate ahora rechaza el manifiesto RSA remoto antiguo, los canales alternativos y cambios de la URL oficial. El rollback fixture valida la misma carpeta KxCraft con secuencia monotónica y firma RSA sintética.
- Se cubrió el rechazo de rutas retiradas en el publicador; se corrigió la codificación UTF-8 de `Publicar-KxCraft.ps1` para PowerShell 5.1. Parser de 66 scripts PASS en PS7/5.1.
- El perfil Prism local se pasó al Bootstrap del canal permanente con copia de seguridad; sus 183 registros de archivos administrados conservaron los mismos hashes. El inicio permanecerá bloqueado hasta publicar el manifiesto firmado corregido.
- El candidato 1.0.11/199 pasa integridad, pero el ZIP y la publicación permanecen bloqueados hasta revisar/publicar un bundle Updater inmutable y firmar con la clave legítima. Sin commit/push/publicación.

## 2026-11-21 — Blur+ y MidnightLib excluidos del próximo candidato

- Retirados del perfil Prism local y preservados en `_desechos/`; verificados como ausentes de Packwiz y los candidatos 1.0.9 existentes. El siguiente candidato aún no se generó.

## 2026-11-21 — Precio y protección en tarjetas de Schematics

- El precio pasó a la esquina superior de la imagen; la insignia se reemplazó por `Seguro contra destrucción total` en tamaño compacto.
- Se quitó `Construcción armada` y se muestra la instrucción habitual para abrir los planos desde la imagen.
- Cambio local sin inspección visual, prueba automatizada ni publicación.

## 2026-11-21 — Orden de schematics destacados por precio

- Los esquemas de la vista Destacados ahora aparecen por precio numérico descendente. Los valores que no se puedan interpretar quedan al final; el resto de categorías conserva el orden previo.
- Cambio local sin pruebas automatizadas, inspección visual ni publicación.

## 2026-11-21 — Aclaración de Compact Cannon Mount

- La ficha interna de CBC Neo Warfare explica que Compact Cannon Mount es un bloque incluido en el mismo mod, no una dependencia independiente. Actualizadas la fuente editorial y la página raíz local; sin commit/publicación.
## 2026-11-21 — Buscador y emblema de KxCraft

- Se arregló el layout del buscador de Schematics con un SVG alineado y etiqueta accesible.
- Se unificó el logo generado en header/footer de las tres páginas públicas y sus plantillas fuente. Cambios locales, no publicados.
## 2026-11-21 — Scrollbar compacta y volver arriba

- Se restauró la scrollbar vertical estilizada en las páginas públicas.
- La tienda recibió un botón flotante accesible para volver arriba, visible tras desplazarse; el template y el HTML generado quedaron sincronizados. No se publicó.
## 2026-11-20 — Revisión local de schematics y Structures

- Se restauró la ficha SLP1M (el faltante Create Train Lights es iluminación decorativa), se conservaron otras fichas con bloques solo decorativos ausentes y se retiraron 12 fichas que requieren sistemas funcionales no instalados.
- La tienda fuente y su HTML generado quedaron en 268 fichas, con descripciones en todas; BFKG9 ya no marca Create Aeronautics Structures como faltante.
- Create Aeronautics Structures 1.3 se instaló en el servidor local, sin incorporarlo al cliente/Packwiz y sin iniciar el servidor. No hubo publicación ni commit.
## 2026-11-19 — Distribución única KxCraft preparada localmente

- La generación activa quedó unificada en KxCraft.zip, sin mods JAR; se conserva Packwiz 1.0.9/195 y el updater firmado.
- Se archivaron localmente Full, Lite, migrador y snapshot 1.0.8; no se modificaron Releases históricas.
- La página local muestra un solo enlace KxCraft, y el gate valida un solo canal. El URL del asset aún responde 404; no hubo commit, push ni despliegue.
- El ZIP final quedó en 270,510,458 bytes, SHA-256 `a4411fc47e515243fcff7f6f601df401bb7510fb64670069d2252900a8328602`; cero JAR en mods, configs/recursos/servers.dat idénticos al Lite base y sin referencias heredadas a Lite/Full/migrador dentro del paquete.
- El script publicador y su baseline local se alinearon a `managed-3players` 1.0.9/195; el chequeo remoto de 195 mods/entradas pasó. Se sanitizó el mensaje de error del Bootstrap y el metadato del seed sin tocar los datos de mapa.
## 2026-11-19 — Publicación oficial de KxCraft 1.0.9

- Publicados el Updater 1.0.0, el manifiesto RSA firmado y el canal administrado managed-3players con 195 mods.
- Publicados KxCraft Full, Lite y Migrator 1.0.0 en Release 1.0.9; Pages desplegó correctamente. El canal histórico 1.0.8/183 permanece intacto.
- Prueba remota con Bootstrap/Packwiz y Windows PowerShell 5.1: instalación inicial 195/195 verificada por SHA-256; segunda ejecución sin descargas.
- Informe: docs/distribution/KXCRAFT-1.0.9-PUBLICATION-20261119.md. El respaldo cifrado offline de la clave DPAPI sigue pendiente.
## 2026-11-19 — Bootstrap autoactualizable y migrador 1.0.9 (candidato privado)

- Implementados Bootstrap con manifiesto firmado, Updater versionado, migrador idempotente desde 1.0.8 y candidatos Full/Lite para el canal separado 1.0.9/195.
- Corregidos errores reales del migrador WinPS 5.1 (carga ZIP, condición `Test-Path`, rutas de backup vacías y rollback de config bloqueada); runtime test ampliado con fallos de firma/descarga, no-cero del Updater, atomicidad y recuperación.
- Pruebas sintéticas: 33/33 runtime y 936/936 paquetes PASS tanto en Windows PowerShell 5.1 como en PowerShell 7; parser de ocho scripts PASS en ambos.
- No hubo publicación, commit, push ni cambio a perfiles reales. Gate pendiente: URL raw del Updater debe fijarse al commit completo real antes de firmar y publicar. Informe: `docs/distribution/KXCRAFT-SELF-UPDATER-1.0.9-20261119.md`.

## 2026-11-19 — Gate de publicación 1.0.9 y validación pre-Packwiz

- Se reemplazó la cuarentena previa de JAR discordantes por un preflight hash-aware que valida estado KxCraft/Packwiz antes de invocar el instalador y preserva cambios personales.
- Pruebas de 20 aserciones pasan en PowerShell 5.1/7; el loopback del Packwiz oficial v0.5.14 sigue pasando.
- 1.0.9 no se publicó: el cliente 1.0.8 no incluye autoactualización del prelaunch/helper, y los ZIP actuales no coinciden con la nueva fuente. Se registró como bloqueo hasta una transición única.

## 2026-11-19 — Revisión de falsos avisos en Tienda

- Se contrastaron las tecnologías marcadas como faltantes contra el candidato privado expandido 1.0.9 y se corrigieron 24 falsos avisos en 14 fichas.
- Se alinearon alias/forks presentes y bloques pertenecientes a mods instalados. Se conservaron 37 avisos en 27 nombres no presentes en el candidato.
- Build público local PASS; sin publicación ni cambios a Packwiz, mods o perfiles.
## 2026-11-19 — Tienda: 15 schematics nuevos

- Se agregaron 15 fichas con imágenes y requisitos de sus páginas CreateMod; Sagittarius TD12 ya existía y no se duplicó.
- Se alineó el chequeo de tecnologías al candidato privado expandido 1.0.9 (195 mods); APC automático es la única ficha nueva con Create: Colorful Pipes ausente.
- Build y disponibilidad HTTP de imágenes: PASS. Solo cambios locales; el sitio no se publicó.
## 2026-11-18 — Reconciliación del catálogo privado con Packwiz 1.0.8

- Se actualizó la fuente técnica a 183 JAR del perfil Prism y 179 del servidor, con 206 IDs únicos y 362 observaciones de archivo. El perfil coincide por nombre con los 183 metafiles Packwiz.
- Se agregaron siete IDs presentes que faltaban en el catálogo y se retiraron tres registros YUNG que ya no están en cliente ni servidor. AeroClaims y Carry On permanecen ausentes.
- `tools/build_site.ps1` PASS. `index.html` y `dist/modpack-visual-catalog/index.html` son idénticos (SHA-256 `B40EF04FAAECBB4A394A170B88FFBC33A6C1092283BEE2CC3ED52B4936C7CC72`). La web pública y la distribución no cambiaron.
- Informe: `docs/distribution/PRIVATE-CATALOG-RECONCILIATION-20261118.md`.
## 2026-11-18 — Packwiz 1.0.8 y actualización de páginas públicas

- Publicado Packwiz 1.0.8 con 183 mods/entradas; AeroClaims retirado y seis altas: Create Tracks, Steel Armor Blocks, Create: Simulated Additions, Pretty in Pink, Sophisticated Storage y Create Compact Transmission. Release commit b3d216330f3492e2771245ca17766a290147845b.
- Publicadas las páginas actuales del sitio (portada, catálogo de Mods y Schematics) y corregido el allowlist de Pages a nueve archivos exactos. Site commit 303c66f1c87c88009547a9fb2c17c74fc298d9ed; validador commit 66b5e282f5ac19e1201866c592dcce40c06a99be; workflow 44435821605 SUCCESS.
- Catálogo interno sincronizado en 202 IDs técnicos. Catálogo público: 105 tarjetas/7 categorías; excluye AeroClaims, Carry On y el mod server-only Create Tracks.
- Los nueve archivos públicos devolvieron HTTP 200 y hashes remotos coincidentes. Se documentó que la última conexión fallida ocurrió antes de publicar 1.0.8; queda pendiente comprobarla en el siguiente inicio del cliente. No se reinició cliente ni servidor.
- Los scripts locales de test público permanecen desactualizados y fallan con expectativas de 94 tarjetas y schematics.html; no se usaron como prueba de publicación. Informe: docs/distribution/PACKWIZ-1.0.8-PUBLIC-SITE-20261118.md.
## 2026-11-18 — Editor de precios en JavaScript e imágenes de Tienda

- Se reemplazó la interpretación errónea con PowerShell por un editor inline JavaScript, limitado a la vista local `?editar-precios=1`. Los precios no se guardan en la fuente: permanecen en `localStorage` y se exportan como JSON para su aplicación final.
- Se retiró la herramienta PowerShell antes de que se usara para cambiar precios. Los valores base siguen iguales y el editor no se activa en GitHub Pages.
- Se obtuvieron las 21 imágenes destacadas de las páginas CreateMod exactas que faltaban y se completaron sus `imageUrl`. Se regeneró `web/public/tienda.html`.
- Build local PASS; no se ejecutaron pruebas automatizadas ni se publicó, hizo commit o push. Packwiz, ZIPs, perfiles, mods, servidor y mundo intactos.

## 2026-11-18 — Tienda local de schematics actualizada

- `data/public-schematics.json` quedó en 101 fichas: se agregaron 21 URLs únicas; dos duplicados de entrada se evitaron y cinco fichas se retiraron a pedido. Se normalizaron las tecnologías, la ficha Corvus Z13 y las explicaciones de Blue/White Stuff.
- Las 21 imágenes pendientes al cierre anterior se completaron después usando las vistas destacadas de las fichas exactas. Las imágenes de modelos parecidos nunca se utilizaron como reemplazo.
## 2026-11-18 — Packwiz 1.0.7 publicada y catálogo privado corregido

- Publicado el snapshot Packwiz 1.0.7 con 178 mods/entradas y seis altas; Pages run `44256416944` success, commit `abfc8843a69fe4ce0ed2a759c74d6d2b706f83e9`. Las seis fuentes nuevas se descargaron completas y coincidieron en SHA-256; validador 178/178 y pruebas del administrador 36/36 PASS.
- Se copiaron los seis JAR exactos al perfil Prism y al servidor local. Aeronautics Claims quedó configurado para FTB Teams/Chunks en el serverconfig del mundo actual y en defaults. No se inició el servidor ni Minecraft; el arranque runtime queda sin verificar.
- Se retiró Carry On del catálogo interno y se regeneraron sus HTML; el catálogo tiene 197 IDs/329 observaciones de JAR/224 fichas. No se alteró `web/public/` ni se reconstruyeron ZIP Full/Lite.
- Informe: `docs/distribution/PACKWIZ-1.0.7-PUBLICATION-20261118.md`.
# Cambios significativos de KxCraft

## 2026-11-21 — Retiro de aviso offline y estado autoactualizable

- La portada local conserva la lista 1–3 y la descarga única; se quitaron el texto “Un nombre offline…” y el badge `ModPack autoactualizable`.
- La plantilla y el HTML generado coinciden. No se publicó.

## 2026-11-21 — Estado del candidato privado Packwiz 1.0.10

- Confirmado READY técnico con 198 JAR y tres altas: Create Train Lights, Sable Cleanup y Ship Manager. Sin updates ni retiros.
- La publicación sigue en HOLD por licencia `All Rights Reserved` de Ship Manager. No se publicó ni modificó el candidato.

## 2026-11-21 — Instalador local alineado a distribución única

- La página local ahora ofrece un solo `KxCraft.zip` y conserva los pasos 1–3, estado de versión y SHA. Se quitaron las opciones obsoletas Lite, Full y migrador.
- La plantilla y HTML pasaron comprobaciones de contenido y el asset público respondió HTTP 200. Sin commit, push ni despliegue.

## 2026-11-21 — Tienda de Schematics alineada a 1.0.10

- Se agregaron CRX-450 y V4NT0 Loconautics, con imágenes de CreateMod y dependencias presentes en el candidato privado.
- Doppelstockwagen V3 se excluyó por requerir puertas funcionales de Create Train Utilities, ausente del candidato.
- El builder reconcilia Schematics contra los 198 JAR del candidato READY 1.0.10; la tienda fuente y el HTML generado coinciden en 270 fichas. Sin publicación.

## 2026-11-19 — Imágenes para los 198 schematics de la tienda

- Se completaron las 89 imágenes que faltaban en `data/public-schematics.json` con imágenes destacadas o fotogramas de vista 360° tomados de las fichas exactas de CreateMod; se añadió texto alternativo.
- `tools/build_public_site.ps1` generó `web/public/tienda.html` con 198 fichas y todas las imágenes. Se conservaron las dos capturas locales existentes. El cambio queda local, sin publicación, commit ni push.

## 2026-11-19 — Candidato privado Packwiz 1.0.9 ampliado

- Se agregaron seis mods oficiales a los perfiles locales de cliente y servidor, incluido el proyecto correcto Create: The Air War indicado por Modrinth. El candidato contiene 195 mods y pasó el validador local; Packwiz remoto sigue en 1.0.8.
- El catálogo privado se reconcilió contra el perfil Prism activo (218 IDs/386 observaciones); la página raíz y la salida dist son idénticas. Se parametrizó el origen de inventario cliente en `tools/catalog_sync.ps1` y se agregó la ficha de The Air War.
- No se publicó, no hubo commit/push, no se modificó el sitio público ni los ZIPs. Minecraft y el servidor no se iniciaron. Informe: `docs/distribution/PACKWIZ-1.0.9-EXPANDED-LOCAL-20261119.md`.

## 2026-11-19 — Tienda: 14 schematics agregados

- Se añadieron 14 URLs únicas de CreateMod a la fuente editorial y a la tienda pública local, con imagen destacada extraída de cada ficha y categorías de aeronaves, defensa, náutica y mechas. TU-95 ya existía y el F-22 repetido no se duplicó.
- Requisitos comparados con el candidato privado 1.0.9 (189 mods). Se señalaron namespaces de bloques ausentes sin describir The Air War como un mod faltante. PCA Cataphract aclara que el NBT público no contiene patas ni soportes de oruga.
- `tools/build_public_site.ps1` generó correctamente 198 fichas. No hubo publicación, commit ni push.

## 2026-11-19 — Retiro de fichas y precisión de dependencias V22

- Se retiraron cinco schematics por solicitud del propietario: Modern Drill Compact Survival Friendly, BR Class 43 Scotrail, Large Airship, Lightweight Mobile Artillery Unit y Car Body. La tienda local quedó en 95 fichas.
- Se confirmó que Gyroscope Stabilizers (`gyro`) y Aeronautics: Stabilized (`stabilized`) son dependencias separadas. El candidato 1.0.8 trae `gyro` pero no `stabilized`; el V22 continúa indicando solamente la segunda como ausente.
- `tools/build_public_site.ps1`, comparación de catálogo fuente/generado y `node --check` PASS. Sin despliegue, commit ni push.

## 2026-11-18 — Correcciones locales de imágenes y requisitos de Tienda

- Se reemplazaron las vistas de plano de Jumbo Green Airplane v3 y Landkreuzer P-1000 Ratte por las capturas originales suministradas por el propietario, con hashes iguales a los archivos adjuntos.
- Se completaron las tecnologías requeridas del Su-25, Lightweight Mobile Artillery Unit y Fuel Tanker 2, comparadas con el inventario publicado 1.0.8 (183 mods). La ficha de artillería identifica Drive-By-Wire, Linear Bearings, Rolled Homogeneous y Framed Blocks como ausentes.
- Se retiró la ficha Dianne, A Luxury Yatch. Tienda quedó en 100 tarjetas.
- El validador del frontend permite esas dos rutas locales exactas y mantiene el filtro HTTPS de imágenes CreateMod. `tools/build_public_site.ps1` y `node --check` PASS. Sin despliegue, commit ni push.

## 2026-11-18 — Packwiz 1.0.6 y Copycats+ Additions

- Publicado Packwiz 1.0.6 con 172 mods/entradas (ocho altas, ningún retiro adicional). Incluye Create: Pure Glass, Sophisticated Backpacks/Core, Bits 'n' Tracks CE, Gyroscope Stabilizers, Placeable Wheels, Copycats+ Additions y su dependencia Kotlin for Forge.
- Copycats+ Additions 1.5.1 es compatible con el Copycats+ 3.0.9 instalado según su rango de dependencia `[3.0.4,3.0.12)`. SHA-256 exacto verificado en el perfil, el servidor y la descarga CurseForge.
- Commit de manifiestos `2392148a649e2bcfea40126bc046314c6f593342`; Pages run `44245791559` success; `release.json` PUBLISHED. El HTML público no cambió; Full/Lite no se reconstruyeron y los clientes existentes actualizan mediante Packwiz.
- Informe: `docs/distribution/PACKWIZ-1.0.6-COPYCATS-PLUS-ADDITIONS-20261118.md`.

## 2026-11-18 — Retiro de Paraglider y Packwiz 1.0.5

- Paraglider 21.1.5 se quitó del perfil local y del servidor; las copias y configs se conservaron bajo _desechos. Gliders 1.1.8 permanece.
- Publicado Packwiz 1.0.5 con 164 mods/entradas y solo esa retirada. Commit a68f6a2823e5b2b9b25911e5d0ba37e91f4dae2d; Pages run 44235521043 success.
- Catálogo interno 192 IDs y público local 99 fichas. No se desplegó el HTML.

## 2026-11-18 — Portada pública con Mods y Schematics en páginas aparte

- `index.html` muestra primero “Juega ahora” y los pasos de instalación, seguidos por tres columnas visuales de “Un mundo de posibilidades”. El h2 `play-title` se eliminó. El catálogo está en `mods.html`; `schematics.html` sigue independiente.
- La navegación principal abre con “Instalación” en Inicio y Schematics, mientras que Mods invierte el orden y prioriza el catálogo. El CTA principal ahora dice “Explorar mods”.
- El builder genera las tres páginas y nueve archivos públicos allowlisted. El build dejó 100 tarjetas en Mods y el CTA del ZIP deshabilitado.
- Solo local; no se ejecutaron suites ni inspección visual de navegador. Sin commit/push/publicación, sin cambios en Packwiz, ZIPs, cliente o servidor.

## 2026-11-18 — Reanálisis de catálogo y ampliación local del sitio

- Catálogo interno reconciliado con los JAR actuales: pasó de 178 a 193 mod IDs. El inventario contiene 325 observaciones de archivos entre `modpack/mods/` y `server/mods/`; 147 IDs tienen evidencia de lado verificada, 46 siguen sin verificación y SuperChunk es un JAR sin descriptor. Se regeneraron la fuente técnica, `index.html` y el visual catalog dist.
- El catálogo público local pasó de 94 a 100 fichas; incorpora seis mods solicitados con iconos oficiales disponibles. CBC tiene nombre corto y sus cinco fichas públicas relacionadas llevan prefijo `CBC:`. El badge “Paquete autoactualizable” se estilizó con un check.
- Carry On y Simple Voice Chat se mantienen fuera del catálogo público. La comparación anterior de 92 exclusiones queda marcada como histórica. Gates de Pages ahora comparan los mod IDs con el `catalogModCount` del catálogo generado, en vez de fijarse al viejo 178.
- Solo local: no se publicó GitHub Pages, no se hizo commit/push y no se modificó Packwiz, los ZIP, el cliente, el servidor o el mundo. No se inició Minecraft.

## 2026-11-17 — Simplificación del catálogo interno y página pública

- Página pública local: se retiró la portada introductoria y la etiqueta de instalación cliente/servidor; sigue con 94 fichas y siete categorías. Se añadieron capturas oficiales de CBC Enhanced Shells y Create High Seas; Cardan Shafts conserva el fallback por galería vacía.
- Se reutilizaron dos JPG del proyecto detrás de los paneles de instalación, con blur y máscara diagonal; allowlist pública ampliada a siete archivos. El ZIP sigue deshabilitado.
- La página interna ahora se genera desde un template de catálogo exclusivo de mods, sin secciones de instalación, datapacks, FAQ, mundo o hero.
- Builders privados y públicos completados. Sin suites de test ni inspección visual de navegador en este ciclo. Sin publicación, commit, push ni cambios en Packwiz/ZIPs/juego/servidor.
- Lista exacta de 92 registros técnicos sin ficha: `docs/distribution/PUBLIC-MOD-EXCLUSIONS-AND-UI-20261117.md`.

## 2026-11-17 — Retirada de “Construí tu mundo” y paridad exacta del instalador

- Se quitó por completo la sección de experiencia del home y la navegación asociada. El sitio oficial vuelve a enfocarse en mods, cómo jugar y la página independiente de Schematics.
- La sección “Cómo jugar” ahora reutiliza exactamente el fragmento HTML y las reglas de presentación del instalador en dist/modpack-visual-catalog. Se agregó regresión PowerShell/Node para comparar el HTML y validar reglas CSS clave del diseño interno.
- El builder ya no exige ni copia los tres JPEG de experiencia; web/public/ vuelve a su allowlist de cinco archivos. Los derivados privados siguen fuera del sitio y los PNG originales permanecen intactos.
- Build, test PowerShell y regresión Node: PASS. 94 mods, siete categorías. Solo cambios locales; no se publicó, no se modificó dist/, Packwiz, ZIPs, juego ni servidor.
## 2026-11-17 — Sitio local: instalación, experiencia, iconos, videos y Magnum Torch

- Se reemplazó el esquema de tres tarjetas de instalación por los dos paneles de la vista visual, manteniendo la descarga de Prism y el ZIP bloqueado. Se añadió una sección editorial de ingeniería/automatización/trenes, aeronaves, artillería/misiles y espacio.
- Se añadieron 31 iconos confirmados contra metadata oficial de Modrinth y cuatro videos enlazados; tres en español y uno en inglés con nota explícita. El badge ahora dice “Con video”; el embed se carga al abrir el detalle y se limpia al cerrarlo.
- Magnum Torch se excluyó del catálogo público local por indicación del propietario. La discrepancia del JAR en perfil, carpetas locales y Packwiz 1.0.4 quedó documentada sin modificar la distribución.
- El catálogo quedó en 94 fichas, siete categorías; `web/public/` tiene ocho archivos. Pruebas locales estáticas PASS. No hubo publicación ni cambios en Packwiz, `dist/`, ZIP, juego o servidor.

## 2026-11-17 — Schematics como página separada y filtro público both-side

- Se sacó la colección Schematics del home y se generó `web/public/schematics.html` con CSS/JS compartidos y tarjetas de enlaces seguros. El conjunto de fichas aún está vacío hasta que existan URLs e imágenes verificables.
- Se actualizó el catálogo local a 95 mods/7 categorías desde el perfil cliente y servidor actuales; cada ficha exige evidencia de lado both-side y JAR/hash coincidente en ambos. Se eliminaron de la selección publicable los mods client-only, server-only, optimizaciones, bibliotecas, parches internos y datapacks.
- Pasaron generación, build, test PowerShell estático y regresión Node. No se tocó el sitio remoto, Packwiz, ZIPs, `dist/`, Minecraft o servidor. Sin commit/push.

## 2026-11-17 — 15 emotes secundarios y rueda de favoritos Emotecraft

- Se amplió la selección local de ocho a 23 emotes CC0; los 15 nuevos están fijados al commit de origen y sus hashes constan en `modpack/EMOTES-SOURCE-MANIFEST.json`.
- Se añadieron los 23 al perfil Prism local y a los ZIP completo/Lite. La configuración de Emotecraft marca los 23 como favoritos en tres páginas (8 + 8 + 7), tanto en el perfil como en los valores iniciales de los paquetes.
- Integridad comprobada: configuración del perfil y fuente SHA-256 `9D22A5BD79A1D174AD8ED9266F6D76AFD3F272206933B59176FE71A47636A2E4`; ZIP Lite `ACEA8F156ADD932882E3F5CAF2296E4DFBE79584CDCC60267484AD4155C302F3`; ZIP completo `4A797D25BCCD08CA36F88D98054126ECC82A3F81362FCED1B0F266C782C94B69`. Se preservó byte por byte el contenido que ya tenían los ZIP antes de agregar los emotes.
- No se inició Minecraft, ni se tocaron Packwiz, GitHub, la web pública o el servidor. Informe: `docs/distribution/EMOTECRAFT-SECONDARY-EMOTES-20261117.md`.

## 2026-11-17 — Emotecraft y sección local de Schematics

- Se seleccionaron ocho emotes seguros para uso general desde una colección CC0 y se fijaron a un commit; los JSON y su manifiesto de hashes quedaron en la fuente local del modpack, sin copiarlos al perfil activo ni a los ZIP/Packwiz.
- Se añadió la sección Schematics a la fuente del sitio oficial y datos editoriales separados. Las fichas admiten imagen y enlace HTTPS en nueva pestaña. La lista permanece vacía hasta que el propietario entregue los enlaces.
- Se regeneró `web/public/` localmente; no se actualizó GitHub Pages ni hubo commit/push. Informe: `docs/distribution/EMOTES-SCHEMATICS-LOCAL-20261117.md`.

## 2026-11-17 — Longer Days agregado localmente

- Se añadió el datapack oficial Longer Days 1.0.0 al mundo `world-normal` y a `modpack/datapacks/`; ambos archivos coinciden con SHA-512 publicado por Modrinth. Cambia el día a 15 minutos con noche vanilla.
- No se inició el servidor; falta observar su carga en el próximo arranque. No se modificó HTML, GitHub, Packwiz o ZIPs; no hubo commit ni publicación.

## 2026-11-17 — CBC Camera Null Fix 0.1.1 y Packwiz 1.0.4

- Publicado el JAR aprobado (SHA-256 `586DEE4E8D26D8C91BFCDC9BBAF9FEA8C0A3D2A0E0831538A99F7F34258A2D40`) en commit binario `e761ef483640d2df5f44ee1b54b2478cf3437cfb`; Packwiz 1.0.4 quedó PUBLISHED en commit `bc3fabf43b4e330110745076b13a89a0ec72af37`, con 165 entradas. Los clientes existentes consultan el manifiesto estable.
- Se actualizó localmente el ZIP completo para incluir el addon, preservando los archivos previos; el ZIP Lite permanece sin JAR y se actualiza por Packwiz. Ambos hashes y rutas están en `docs/distribution/CBC-CAMERA-NULL-FIX-1.0.4-PUBLICATION-20261117.md`.
- Se preparó localmente la ficha del sitio (115 fichas). Su publicación quedó bloqueada por 403 de permisos del conector GitHub; Pages aún sirve 114 fichas. No se habilitaron descargas.

## 2026-11-17 — semilla inicial Distant Horizons y Jade arriba a la izquierda

- Se creó un snapshot SQLite coherente de la caché DH de la sesión registrada con `mc.kabbix.com`; `integrity_check=ok`, SHA-256 `9306108007d9b5107ece7e0065857841f3f250ad6153a6717b7779560e62eb49`. El log acredita la ruta `6e0hov97iecve@minecraft@@overworld`; la diferencia con `ir72528hfo692@minecraft@@overworld` sigue abierta y no se renombró ninguna clave.
- Jade 15.10.6 quedó en la esquina superior izquierda en el perfil del propietario y como default seed-only; solo se modificaron coordenadas/anclajes, preservando otras preferencias. El sembrador sigue copy-if-absent.
- Los ZIP completo y Lite se regeneraron. 44 registros/archivos FTB son idénticos al corte anterior; cada ZIP añade una sola SQLite y mantiene caches fuera de Packwiz. ZIPs, hashes, pruebas y limitaciones: `docs/distribution/DH-JADE-INITIAL-SEED-20261117.md`.
- Pruebas de seed: 30/30 en PS 7 y Windows PowerShell 5.1 para cada ZIP; prueba del builder Packwiz PASS. No se inició juego/servidor ni se publicó.

## 2026-11-17 — actualización oficial de Packwiz, sitio y ZIPs locales

- Publicado Packwiz 1.0.3 con 164 entradas; MarkData Fix administrado por el canal e instalado en el perfil/servidor. I'm Fast se instaló únicamente en server/mods.
- Publicado el sitio con 114 fichas y siete categorías; Pages run success. No se publicó ZIP ni se cambió mc.kabbix.com.
- Generados ZIP completo y Lite con 44 archivos FTB seed-only y tres configs; los caches permanecen fuera de Packwiz. Se excluyó DH por clave de mundo no confirmada y snapshot SQLite no consistente.
- Sitio/JS PASS; builder Packwiz PASS; prueba de seed ZIP en Windows PowerShell 5.1 PASS, 22 aserciones; hashes remotos verificados. No se inició Minecraft, Prism ni servidor.
- Informe: `docs/distribution/OFFICIAL-PACK-UPDATE-20261117.md`.


## 2026-11-16 — entorno local preparado para prueba manual de MarkData

- Se copió `world-normal` al runtime aislado y se preparó el servidor local en `127.0.0.1:25574`; el candidato exacto se añadió a esa carpeta de mods. El original y `server/mods/` no se tocaron.
- Se creó una instancia Prism separada con 163 JAR cliente verificados más el candidato, configuración copiada, sin mundos/cachés y con Packwiz prelaunch vacío. `servers.dat` apunta solo al servidor local.
- El servidor de prueba alcanzó `Done` y CustomNPCs cargó. No se ejecutó vuelo ni generación automática; se espera la prueba manual del propietario. Informe: `docs/distribution/CUSTOMNPCS-MARKDATA-LOCAL-TEST-20261116.md`.

## 2026-11-16 — candidato focalizado para la carrera MarkData de CustomNPCs

- Preparado un addon independiente que añade únicamente `ACC_SYNCHRONIZED` a `MarkData.get` tras validar el bytecode de CustomNPCs 1.21.1.20241226. No se cambió SuperChunk, el JAR original, servidor ni mundo.
- `clean build --offline` pasó con 203 aserciones. La integración runtime aislada confirmó el Mixin aplicado y `MarkData.get` como `public static synchronized`; CustomNPCs cargó y el servidor temporal cerró guardando el mundo de prueba. Candidato SHA-256 `788B72EEC12A7C9EFA48D56FE38456F4708F0DAF8942ECCA0456E65F1AF7C2DF`; sigue sin instalar. No se reprodujo la generación del Vex/template. Informe: `docs/distribution/CUSTOMNPCS-MARKDATA-FIX-20261116.md`.

## 2026-11-16 — un solo directorio activo para la web pública

- Se consolidó el sitio en `web/public/`: el builder genera ahí mismo el HTML final y el directorio solo contiene HTML, CSS y JavaScript.
- La plantilla, configuración de compilación y catálogo se movieron a entradas privadas bajo `data/`; se actualizó generador, builder, validadores, instrucciones y memoria.
- La copia `dist/public-site-preview/` se archivó intacta en `_desechos/`; ya no se genera ni se mantiene como sitio duplicado.
- Se aclaró que `dist/index.html` era el catálogo visual completo del modpack. Se ordenó bajo `dist/modpack-visual-catalog/`; no es el sitio oficial de GitHub Pages ni se archivó.
- El builder dejó de crear CNAME; `mc.kabbix.com` permanece sin cambios y la URL activa sigue siendo GitHub Pages. Sin commit, push o despliegue.

## 2026-11-16 — fuentes personalizadas y staging archivados

- Se agruparon seis proyectos fuente propios en `_custom_mods/`, preservando los repositorios Git y todos los cambios locales.
- El staging histórico de distribución (1.394 archivos, aproximadamente 1,37 GiB), el instalador anterior y `1. Leeme.txt` se movieron bajo `_desechos/`; se conservaron reversiblemente.
- `packwiz-client/` quedó en la raíz por ser la fuente activa. Servidor, mundos, perfil, ZIP Lite y canal publicado no se modificaron. Informe: `docs/distribution/CHECKOUT-HOUSEKEEPING-20261116.md`.

## 2026-11-16 — catálogo local incluye seis mods actuales

- Fuente y vista previa actualizadas de 107 a 112 fichas: seis altas, Carry On retirado, mismas siete categorías.
- El generador ahora valida contra un inventario v2 derivado de Packwiz 1.0.2 y cotejado con 165 JAR físicos del perfil (163 cliente + 2 server-only); el inventario v1 histórico se conservó.
- Validaciones PowerShell y Node PASS. No hubo commit/push/despliegue; la web remota sigue con 107 hasta publicar el HTML actualizado. Informe: `docs/distribution/PUBLIC-CATALOG-UPDATE-20261116.md`.

## 2026-11-16 — Packwiz 1.0.2 agrega seis mods

- Se agregaron seis mods 1.21.1/NeoForge al perfil cliente fuente y a `server/mods`; los SHA-256 de los JAR exactos se verificaron en ambos destinos y en staging.
- Se publicó el snapshot Packwiz 1.0.2 con 163 mods y seis nuevas entradas. La comparación contra 1.0.1 confirma seis altas, ninguna baja y ningún cambio en las 157 entradas compartidas. Commit `c684e1e3075437b85465a2e581332488e9a4defc`; GitHub Pages Action `43807408423` success.
- No se inició Minecraft ni el servidor. El servidor necesita arrancar para cargar los nuevos mods; Prism recibe la actualización en su siguiente prelaunch. Informe: `docs/distribution/ADD-MODS-20261116.md`.

## 2026-11-16 — Packwiz 1.0.1 retira Carry On

- Publicado snapshot 1.0.1 en `Francho2002/kxcraft`, commit `542ce28d5a7f2a5ca80bafa3ea79cb832ee92e3e`; Pages deployment successful. El canal quedó en 157 mods, Carry On fuera del índice, hashes remotos del manifiesto comprobados.
- Carry On 2.2.6 se retiró del origen cliente y servidor, archivando ambos JAR originales con SHA-256 conservado. La instalación Prism personal se dejó intacta para que el dueño validara la siguiente actualización, y luego confirmó que Packwiz funcionó y lo retiró. El agente no inició Minecraft.
- Se corrigió localmente el resultado de `Invoke-KxPublicationSequence` para que objetos de verificación no contaminen su valor de retorno. La suite del publicador pasó con 34 aserciones, incluida la retirada del JAR gestionado en fixture y la conservación de config personal.
- Último `stop`: mundos guardados; SuperChunk C2ME figura en errores de lectura cancelada de escaneos Distant Horizons posteriores al guardado. No se atribuye una causa única. Ver `docs/distribution/REMOVE-CARRYON-UPDATE-20261116.md`.

## 2026-11-16 — servidor de lista y escala GUI 3

- El ZIP Lite y `modpack/client-defaults/servers.dat` se actualizaron desde el archivo que el propietario generó en su perfil tras agregar KxCraft. La entrada es `KxCraft` → `mc.kabbix.com`, 66 bytes, SHA-256 `d1bb4fc009f4b1543028b81913c07171a7c86d483e79290f2528197baddf7309`.
- El default `guiScale` cambió de 2 a 3; el perfil ya tenía 3. Ambos generadores lo validan.
- Distant Horizons aumentó de 256 a 384 chunks (radio 6144 bloques), y el seed inicial actualiza su SHA-256. Es una distancia de render, no una precarga completa; la caché LOD de otra clave de mundo continúa excluida.
- ZIP nuevo: 74.648.385 bytes, SHA-256 `bd37189b597854cd00aeb90c930f9c9ebe1f51546b701937e6084633c4084b4b`; el anterior se preservó. El servidor no se modificó y Minecraft no se inició.

## 2026-11-15 — suprimir avisos AnalogLib, Avionics y CustomNPCs en Lite

- El diagnóstico del perfil activo encontró `announceUpdates=true`, `EnableUpdateChecker=true` y ausencia de `.analoglib/bin/ffmpeg.exe`/`yt-dlp.exe`. Se corrigieron los defaults del paquete y el generador Lite: avisos de Avionics/CustomNPCs desactivados y ejecutables locales incluidos; el aviso de login permanece intacto.
- Nuevo `KxCraft-Lite.zip`: 74.648.476 bytes, SHA-256 `fc2e48c5fde9870d60f456a5aa936b9044f74f468317a68a7a30355f1bf67aa5`; 53 entradas, cero JAR de mods. ZIP anterior preservado.
- El constructor pasó con Windows PowerShell 5.1 y validó contenido y hashes. Tras confirmar el cierre del cliente, se corrigieron esos dos valores en el perfil activo y se copiaron los ejecutables; se guardaron los configs originales en `_desechos/client-quiet-notices-20261115/`. No se inició Minecraft para comprobar runtime; servidor activo sin cambios.

## 2026-11-15 — corregir avisos iniciales del KxCraft Lite

- El valor incorrecto `onboardAccessibility:true` se reemplazó por `false` en los defaults fuente. Inspección del bytecode de Minecraft 1.21.1 confirmó que el valor true agrega la pantalla inicial de accesibilidad/narrador.
- El constructor ahora incluye el TOML cliente de Cosmonautics/Sable, que marca `hasShownWorldBorderWarning=true` y faltaba en el ZIP Lite anterior.
- Se generó `C:\Users\panch\OneDrive\Desktop\KxCraft-Lite.zip`, 12.414.970 bytes, SHA-256 `e6afb29b28899773eec4c2edf70c127f0f173295bb438dca4fb347eb75ff4569`. Inspección del ZIP: 49 entradas, 0 mod JAR, valores de aviso/idioma/FOV correctos. ZIP anterior preservado; fuente completa sin cambios.
- Scripts de construcción parseados con Windows PowerShell 5.1. No se inició Minecraft, Prism ni servidor; no se publicó, hizo commit o push.
- Informe: `docs/distribution/LITE-SUPPRESS-COSMONAUTICS-AND-ACCESSIBILITY-20261115.md`.

## 2026-11-15 — KxCraft Lite final con instalación limpia verificada

- Generado `C:\Users\panch\OneDrive\Desktop\KxCraft-Lite.zip` (12.411.717 bytes, SHA-256 `57ae3c64a929ebc9ce954f9e4eae04941234983099b9b13d23f097f370281feb`) a partir del ZIP privado más reciente verificado. No incluye los 158 JAR de mods; mantiene Packwiz, configs, shaders, resourcepack Paxi, servidores y los 20 tiles FTB sembrables.
- El prelaunch ahora resuelve Java 21 desde `INST_JAVA`, `instance.cfg` o el runtime administrado de Prism cuando la instancia portable no tiene `JavaPath`; conserva `Start-Process -Wait -PassThru` y las validaciones fail-closed. La regresión PS 5.1 cubre el fallback nuevo y ausencia de runtime.
- Instalación real en una instancia temporal limpia mediante el manifiesto público: 158/158 JAR descargados por HTTPS y comparados con la fuente (nombre, tamaño, SHA-256); segunda pasada 0 descargas; borrado y corrupción reparados con una descarga; configuración personal y tile FTB preservados. Suites: seis tests de cuarentena y 184 de Packwiz PASS.
- Se conservó el ZIP Lite anterior como `KxCraft-Lite-before-Java21-fallback.zip`. No hubo importación GUI de Prism, inicio de Minecraft/servidor, publicación, commit ni push. Se actualizó el informe y memoria; Distant Horizons LOD sigue excluido por clave de mundo incompatible.
- Informe: `docs/distribution/KXCRAFT-LITE-INITIAL-INSTALL-20261115.md`.

## 2026-11-15 — defaults iniciales sin avisos y preferencias del cliente

- Se actualizó el perfil Prism activo con español `es_ar`, FOV `1.0`, aviso de accesibilidad ya visto, narrator apagado y warning de multijugador omitido, preservando las demás preferencias.
- Configuración inicial del ZIP: AnalogLib no muestra la pantalla de FFmpeg/yt-dlp; Vista no muestra la bienvenida de FFmpeg y deja su backend Wave Gate desactivado; Camera Sync usa el esquema vigente 5. ZIP privado verificado: `KxCraft-Private-3Players-AutoUpdate-NoPopups-20261115.zip`, SHA-256 `3b2700d67fd301fc2156d0f6fc771ab90019660bedef58cc4e0bcd03719fb7ab`.
- El error de conexión quedó atribuido a Simple Voice Chat instalado solo en servidor, que hace que Analog Audio registre cuatro claves ausentes en cliente. No se modificó el servidor activo; falta retirar SVC del servidor y reiniciar para mantener voice chat fuera del paquete.
- Sin inicio de Minecraft/servidor ni publicación. Informe: `docs/distribution/PRIVATE-FIRST-RUN-QUIET-DEFAULTS-20261115.md`.

## 2026-11-15 — retirar Simple Voice Chat del servidor

- A petición del propietario, se apartó `voicechat-neoforge-1.21.1-2.6.22.jar` del directorio activo `server/mods` a `_desechos/voicechat-removed-20261115/`. Se verificó el SHA-256 del archivo archivado; no se modificó la copia del perfil ni el modpack.
- El proceso servidor ya no estaba ejecutándose; `latest.log` confirma guardado de todas las dimensiones antes de atascarse en el evento de cierre de PuzzlesLib. Se dejó apagado y no se inició. La corrección de los registros Analog Audio requiere verificación runtime posterior.

## 2026-11-15 — fallback `INST_JAVA` del prelaunch

- El prelaunch privado valida que `INST_JAVA` sea `java.exe` o `javaw.exe`; ante la carpeta Prism que aparecía en el error, usa el `JavaPath` guardado por la instancia y conserva el bloqueo fail-closed si no encuentra un ejecutable válido.
- Se actualizó la instancia activa y se preparó un ZIP privado corregido para los otros dos jugadores: 158/158 JAR intactos, SHA-256 `17c4258d6df87d986aaa9a4d2fd306792c47c301a74c8f7a6f2398b102b76e65`.
- El prelaunch PS 5.1 validó el canal publicado con salida 0 y 158 mods existentes; la regresión completa pasó 184/184. No se inició Minecraft/servidor ni hubo publicación/commit/push.
- Informe: `docs/distribution/PRELAUNCH-INSTJAVA-FALLBACK-20261115.md`.

## 2026-11-15 — ZIP privado con caché FTB y configuraciones iniciales

- Añadida siembra privada, de una sola vez y fuera de Packwiz, de 20 archivos de mapa FTB Chunks más las configuraciones cliente de Distant Horizons, FTB Chunks y FTB Library. El helper valida SHA-256 y copia solo a destinos ausentes.
- No se incluyó la SQLite cliente LOD de Distant Horizons porque su level key pertenece a otro seed; se documentó el bloqueo y se mantuvo la configuración IP_ONLY para `mc.kabbix.com`.
- ZIP final privado para los otros dos jugadores: 753,045,451 bytes, SHA-256 `de4b1365f531427759418ac9b25ad6a68ae7ea891186020c74e602e4c4a971c2`; 158/158 JAR exactos, 20 FTB assets y tres configs. 20 pruebas del sembrador y 184 pruebas de Packwiz pasaron; no hubo publicación ni instalación.
- Informe: `docs/distribution/PRIVATE-INITIAL-MAP-CONFIG-SEED-20261115.md`.

# 2026-11-15 — Corrección crítica del prelaunch PowerShell 5.1

- Se eliminó la lectura de `$LASTEXITCODE` que fallaba con `javaw.exe` bajo StrictMode. Los prelaunch ahora capturan `Process.ExitCode` con `Start-Process` y siguen fail-closed ante errores de ejecución o salida no-cero.
- Se actualizó el script de la instancia Prism existente sin cambiar sus 158 JAR y se regeneró el ZIP privado para los otros dos jugadores. El manifiesto público validó los 158 mods ya sembrados sin payloads en una ejecución real de Windows PowerShell 5.1; prueba negativa propagó el exit 2 y bloqueó correctamente.
- ZIP corregido: 751.345.553 bytes, SHA-256 `84c8b56cd3489cba13c30792718eb30eac8e010c388d3bff35de27c1c8293904`. No se publicó ni se hizo commit/push.
- Informe: `docs/distribution/PRELAUNCH-LASTEXITCODE-FIX-20261115.md`.

# 2026-11-15 — Administrador permanente de actualizaciones Packwiz

- Implementado `tools/distribution/Publicar-KxCraft.ps1` para Windows PowerShell 5.1 con menú interactivo, detección de altas/actualizaciones/bajas/sin cambios, preparación privada, confirmación explícita, secuencia de assets → verificación SHA-256 → manifiestos → Pages → verificación remota y rollback del snapshot ante falla.
- El validador de GitHub Pages pasó a recuentos dinámicos derivados de index/metafiles; conserva los controles de integridad, URLs, runtime, árbol Pages y gate.
- Añadida suite aislada, ampliada a 30 aserciones en Windows PowerShell 5.1, y guía de uso. Perfil actual cotejado como 158 cliente + dos server-only excluidos, sin diferencias contra canal 1.0.0.
- No se creó candidato, commit, push ni publicación; tampoco se inició Minecraft/Prism/servidor ni se cambió ZIP o contenido público.

## 2026-11-15 — Copycats+ y canal Packwiz cerrados

- Comparado Copycats+ 3.0.9 oficial con el JAR exacto del perfil; se confirmó que la diferencia funcional local corrige el selector Sable del Catwalk. Se publicó el JAR exacto de KxCraft con aviso y referencia upstream en commit `d878793f83283257c038e54d7b0a1bac0bf2e37d`; el SHA remoto coincidió.
- Publicado el snapshot Packwiz de 158 mods en `0b50dd4478009386707ef5e9d839abb4bc826b77`; `release.json` remoto es `PUBLISHED`, el workflow Pages terminó success y los hashes remotos pack/index coinciden.
- Generado ZIP privado final con los 158 JAR, bootstrap y Packwiz Installer v0.5.14 fijados. SHA-256 `98838b9117f67a38d07823b42d4c2b55307e95787566966a4d0190990c7f408d` (751.344.282 bytes). No se subió el ZIP ni se activó el CTA.
- Validaciones: 184 pruebas del prelaunch/update contra canal publicado, loopback 158/158 con 0 payloads en segunda pasada, 48 políticas de fuentes y verificación independiente de los 158 hashes del ZIP. No se inició Prism/Minecraft/servidor.
- Informe: `docs/distribution/DISTRIBUTION-V1-COPYCATS-FINAL-20261115.md`.

## 2026-11-15 — cierre técnico del canal privado de actualizaciones

- Se generó y verificó un snapshot privado de 158 JAR: 154 con URL HTTPS directa fijada (16 GitHub raw, 123 Modrinth CDN, 15 CurseForge CDN), cuatro conservados en el ZIP con `preserve=true` por falta de fuente exacta. No se rehostearon JAR de terceros.
- El candidato ZIP conserva los 158 JAR; se actualizó únicamente el README interno para corregir el conteo antiguo 16/142. SHA-256 actual `16f126ed1ad237de46c0540c3a3b725b7a6168a453b9554819527d271942bae7`.
- Regresiones PASS: 182 de actualización incremental, 1.256 de fuente/índice/metafiles con dos descargas CDN reales verificadas y 48 de política de URLs. El gate sigue `CANDIDATE_NOT_PUBLISHED`; no se distribuye porque no existe manifest remoto ni fuente exacta para cuatro archivos.
- Informe: `docs/distribution/PRIVATE-3PLAYERS-AUTOUPDATE-CLOSURE-20261115.md`.

## 2026-11-15 — ZIP privado completo preparado con actualizador Packwiz

- Se añadió un candidato privado que mantiene los 158 JAR originales del ZIP inicial y configura actualización de prelaunch con el bootstrap oficial. Solo 16 assets publicados tienen fuentes remotas; 142 quedan preservados desde el ZIP hasta autorizar y publicar sus assets. El gate permanece fail-closed y no hay manifiesto Pages publicado.
- Suite incremental: 182 aserciones PASS; PowerShell 5.1 parse/hash PASS; comparación de ZIP confirmó 170 entradas iniciales conservadas, con solo `instance.cfg` modificado y cinco archivos del updater agregados. No se abrió Prism/Minecraft ni se publicó.
- Reporte: `docs/distribution/PRIVATE-3PLAYERS-AUTOUPDATE-CANDIDATE-20261115.md`.


## 2026-11-14 — instancia privada completa de Prism para tres jugadores

- Se generó `KxCraft-Private-3Players.zip` fuera del árbol público, con los 158 JAR originales verificados, Minecraft 1.21.1/NeoForge 21.1.265, configuración aprobada, shaders/texturas elegidos y un `servers.dat` limitado a KxCraft.
- Se quitó el prelaunch Packwiz solo en esta copia privada. El instalador público, sus manifiestos y el gate HOLD permanecen intactos.
- Verificación de 170 entradas y SHA-256 de todos los JAR y recursos: PASS. No se inició Prism/Minecraft ni se publicó el ZIP.

## 2026-11-14 — instalación completa de prueba con Packwiz

- Se añadió `tools/distribution/Test-FullClientPackwizLoopback.ps1`: instalación temporal 158/158 JAR desde el perfil, SHA/tamaños exactos, 0 payloads al repetir sin cambios y archivo personal preservado.
- La verificación del índice pasó 1.541 checks y la política prelaunch 18. En público solo están disponibles 16/158; los metafiles siguen con commit placeholder y el ZIP está fail-closed.
- No se modificaron los manifiestos activos ni se publicó nada.


## 2026-11-14 — preparación privada del segundo lote de binarios

- Se cotejaron 87 JAR del grupo histórico `REQUIRES_COMPLIANCE` contra el perfil cliente y se preparó un candidato de 28 JAR con materiales de cumplimiento; 49 siguen pendientes y 10 se bloquearon por condiciones de assets/licencias demostradas.
- El verificador pasó 749 checks. El índice Packwiz 158/170 y el primer lote publicado no cambiaron. El manifiesto candidato mantiene la publicación y activación de Packwiz deshabilitadas; no hubo commit, push ni publicación.
- Informe reproducible: `distribution-v1/second-binary-batch-review-20261114/SECOND-BATCH-REPORT.md`.

## 2026-11-14 — publicación del primer lote de binarios

- Se publicaron en `Francho2002/kxcraft` los 16 JAR aprobados y 32 materiales de cumplimiento, commit `1b179e32391fbdb0a615fcdfb003368216493777`; solo 48 rutas nuevas, sin cambios a sitio/workflow.
- Verificación remota PASS: 79 aserciones, 16/16 JAR y 32/32 materiales con tamaño/SHA-256 exactos en URLs raw inmutables; el JAR retenido devolvió 404; GitHub Pages siguió en HTTP 200.
- Packwiz oficial instaló un JAR real y rechazó el hash erróneo sin perder el archivo válido ni el archivo personal. Packwiz general y ZIP continúan HOLD; 142 JAR excluidos y CMI HOLD.

## 2026-11-14 — preparación privada del primer lote de JAR

- Se seleccionaron 16 JAR históricos `READY` y se cotejaron por filename, tamaño y SHA-256 con el perfil cliente y `modpack/mods/`; el lote privado suma 19.827.630 bytes. Los 142 archivos restantes quedan excluidos y listados por estado.
- Se prepararon 32 materiales de cumplimiento exactos (18 licencias/avisos, diez fuentes oficiales, una fuente JAR adicional, avisos y dos manifiestos), 23.275.472 bytes. Se añadieron scripts para generar/verificar el lote y para una prueba futura post-publicación con JAR y fuentes reales a SHA inmutable, Packwiz, hash erróneo y rutas Pages. La prueba remota no se ejecutó: requiere autorización explícita y commit del lote.
- El índice Packwiz y la allowlist no cambiaron; no hubo commit/push/upload ni alteraciones de sitio, CMI, Minecraft, servidor o mundos.

## 2026-11-14 — integración técnica GitHub + Packwiz

- Se añadió una prueba automatizada con el bootstrap oficial de Packwiz y un asset propio servido por raw GitHub en commits inmutables. 18 assertions cubren descarga/hashes, repetición, actualización incremental, hash erróneo, respuesta truncada y preservación de archivos.
- Se alineó la política de URLs de ambos prelaunches con `Francho2002/kxcraft/<SHA-40>/binaries/mods/` y se actualizó el ZIP privado de Prism por el defecto comprobado. El ZIP sigue sin publicar y el gate Packwiz permanece HOLD.
- No hubo cambio de la web pública, repositorio remoto, DNS, servidor o mundos; no se realizó commit ni push.

## 2026-11-14 — publicación de mejora visual para las tarjetas de mods

- Se corrigió en CSS la jerarquía de las tarjetas: nombre arriba, categoría debajo, wrapping para títulos largos y mejor espaciado/alineación.
- Se redujo el peso visual de «Destacado» y se amplió el breakpoint de una columna móvil a 480 px. No cambian los 107 mods, las siete categorías, sus descripciones ni las interacciones.
- Preview regenerada; pruebas funcionales y HTTP locales aprobadas. Commit `ee1abce59265bc0a33d555039b1cb35bf5e3b7c1` modifica únicamente el CSS público y Pages desplegó con éxito en workflow `43647126221`. HTTP remoto y SHA-256 coinciden con el commit. No se hizo inspección visual automatizada; `mc.kabbix.com` y Packwiz no se modificaron.

## 2026-11-14 — publicación de la web informativa en GitHub Pages

- Se publicó únicamente el sitio bajo `Francho2002/kxcraft`, commit `312d214facca337c7aeacc8280eba8349ca7bb00`; cuatro archivos, sin CNAME, modpack o recursos retenidos.
- GitHub Pages quedó habilitado con GitHub Actions y HTTPS. Workflow `43643122490` PASS. URL: `https://francho2002.github.io/kxcraft/`.
- HTTP y hashes de HTML/CSS/JS coinciden con los blobs del commit; catálogo 107 fichas/siete categorías y botón ZIP deshabilitado. Las rutas Packwiz/mods/ZIP no están publicadas.
- La inspección visual automatizada continúa pendiente por el bloqueo de la herramienta. `mc.kabbix.com` y sus registros DNS no se modificaron; Packwiz permanece HOLD.

## 2026-11-14 — cierre técnico previo a publicación de la web informativa

- Se normalizaron los nombres visibles de Hot's Aerostuff, Vista e Iris; se agregó una regresión editorial para preservar esos títulos.
- La vista previa pasó validaciones funcionales y HTTP local; 72 iconos tienen endpoints HTTP 2xx. La inspección visual quedó pendiente por el bloqueo explícito del navegador integrado.
- Se preparó un árbol limpio de cinco archivos para Pages. Por instrucción del propietario se creó `Francho2002/kxcraft` como repo público vacío (sin refs ni commit); no se hizo push ni despliegue porque falta aceptación visual y `mc.kabbix.com` ya sirve otro sitio por HTTP. Packwiz continúa HOLD.

## 2026-11-14 — nueva web pública de mods y guía

- Se creó `web/public/` como fuente separada para una página simple de mods jugables y tres pasos para instalar/jugar. El catálogo técnico del `index.html` raíz permanece intacto.
- Se generó una vista previa con 107 mods y siete categorías; búsqueda, filtros, detalle e imágenes con fallback. Sable se excluyó por ser biblioteca de física.
- El ZIP permanece deshabilitado hasta autorización; el workflow Pages del staging genera y despliega solo cuatro archivos web, sin cambiar el gate Packwiz.
- Los 189 archivos del `site/` de staging previo se preservaron fuera del árbol candidato. No se realizó publicación, commit, push ni instalación.

## 2026-11-14 — cierre de staging con repositorio unificado

- Se confirmó el baseline Packwiz actual: 158 metafiles/170 entradas y dos exclusiones cliente confirmadas por el propietario, preservando ambos JAR del servidor.
- Se completó la validación local del candidato unificado. El workflow sube `site/` solamente; el gate revisa commit/URLs raw, hashes, allowlist, ZIP, rutas y límites de tamaño antes de Pages.
- Se corrigió una expresión con paréntesis faltante en el gate; 19 scripts PowerShell parsean. Pipeline: 24 aserciones; Packwiz: 1.541 checks; prelaunch: 8 aserciones, todas PASS.
- El gate sigue BLOCKED intencionalmente: sin repositorio/commit real, sin JAR aprobados, sin allowlist y con URLs placeholder. El candidato privado tiene recursos retenidos, por lo que no debe trasladarse tal cual a un repo público.
- No se inicializó Git, no se creó remoto, commit, push ni deploy. ZIP Prism, catálogo, servidor, mundos y JAR originales permanecen sin cambios.
- Informe: `docs/distribution/DISTRIBUTION-V1-UNIFIED-REPOSITORY-20261114.md`.

## 2026-11-14 — pipeline privado de publicación GitHub

- Se documentó la diferencia de SHA del CMI del perfil frente al build/servidor y se calificó la evidencia de las dos exclusiones `server_only`, sin modificar JAR ni Packwiz.
- Se preparó configuración de targets bajo `Francho2002`, con slugs aún sin decidir, allowlist vacía y publicación deshabilitada.
- Se añadieron scripts para stage aprobado de binarios, verificación SHA remota anclada a commit y generación de un snapshot Packwiz privado posterior al recibo. El verificador compara el stage con la allowlist; el snapshot rechaza traversal y reparse points, y copia solo archivos referenciados por el índice. La prueba aislada con bytes sintéticos pasó 21 aserciones, incluida la limpieza real de archivos administrados.
- No hubo HTTP, Git, repo, commit/push, publicación, ni ejecución de Minecraft/Prism/servidor. El ZIP, sitio y manifiestos actuales quedaron intactos.
- Informe: `docs/distribution/DISTRIBUTION-V1-GITHUB-PUBLISHING-20261114.md`.

## 2026-11-14 — reconciliación Distribution V1 con el perfil cliente actual

- Se fijó `data/distribution-client-inventory-v1.json` como baseline de 160 JAR del perfil. `modpack/mods` tiene 160, 157 pares exactos; las seis diferencias se documentan. Dos JAR con metadata `server_only` se excluyen provisionalmente; el conjunto Packwiz cliente queda en 158.
- Se generaron 158 metafiles desde los hashes del perfil y 170 entradas de índice. El baseline viejo de 149 se retiró de la ruta técnica activa; Voice Chat no se reintrodujo. Se materializó `distribution-v1/packwiz-hold-current/` sin JAR de terceros, aún privado y marcado HOLD.
- Se incorporó a HOLD el resourcepack Paxi real (con derechos/procedencia pendientes) y sus dos ajustes vacíos; cuatro shaders pasaron comparación hash perfil/modpack. Se excluyen DH config personal y 21 cachés de mapa.
- Se corrigió la propagación del resultado de los verificadores PowerShell. Prism ZIP conservado, sitio y CTA sin cambios. El candidato Pages continúa privado; gate de publicación BLOCKED, sin llamadas remotas.
- El catálogo de datapacks 15 no coincide con la carpeta del modpack (18) ni la del mundo (12); se documentó sin cambiar mundo o datapacks.
- No se inició Minecraft/Prism/servidor; no se modificaron JAR/perfil, no se inicializó Git ni se publicó. Informe: `docs/distribution/DISTRIBUTION-V1-RECONCILIATION-20261114.md`.

## 2026-11-13 — Simple Voice Chat retirado del modpack y perfil

- Se apartó `voicechat-neoforge-1.21.1-2.6.22.jar` y `config/voicechat/` del perfil y del árbol `modpack/` a `_desechos`, preservando copias y SHA-256.
- Se añadió una exclusión exacta con hash e IDs al constructor Packwiz; el índice borrador ya no contiene el metafile. La regresión del constructor se actualizó para cubrir exclusiones del propietario.
- Railways y Analog Audio declaran la integración como opcional. No se modificó la instalación del servidor, no se inició Minecraft y no se publicó nada.

## 2026-11-13 — servers.dat en el candidato de distribución

- El `servers.dat` de perfil se integra byte por byte en `modpack/servers.dat`, el Packwiz HOLD y la instancia Prism privada. Conserva la única entrada `Servidor de Minecraft` → `mc.kabbix.com` y queda con `preserve=true`.
- Se actualizan los constructores/verificadores para aceptar NBT raw o gzip, comprobar una entrada y asegurar que la instancia Prism inicial trae el archivo protegido por Packwiz. ZIP candidato: `_desechos/KxCraft-public-release-staging-20261116/distribution-v1/KxCraft-Prism-Instance-CANDIDATE.zip`, SHA-256 `c77a7e38277d2f43e4f06b81d5fb0c0d4351aa44b7e115c4806d0d11a873691e`.
- Packwiz HOLD pasó 2.148 verificaciones. La verificación global de distribución sigue bloqueada por un desajuste previo de catálogo Pages/dist; el candidato no se publicó. Continúan pendientes 22 JAR en el borrador activo y los gates de redistribución.

## 2026-11-13 — cachés de mapa, shaders y limpieza de jugador

- Se archivaron los archivos del UUID del propietario sin borrar la cuenta DirectAuth; el siguiente ingreso usará el spawn global `(0,67,32)` (pendiente de verificación en juego).
- Se restauró el worldborder predeterminado y se quitó de `level.dat` la referencia al datapack temporal; ZIP y archivos originales del nivel quedaron en `_desechos`.
- DirectAuth usa español (`language=es`). MakeUp UltraFast 9.6 quedó como shader por defecto, con otros tres packs incluidos y no seleccionados.
- El modpack/Packwiz incorpora 20 archivos FTB Chunks y una snapshot íntegra de Distant Horizons para el mundo actual, sin waypoints. Cobertura parcial; no incluye chunks no explorados.
- No se inició juego/servidor. El Packwiz sigue como borrador no distribuible por 22 registros pendientes.

## 2026-11-13 — Séptimo reset de survival

- Se archivó el guardado anterior en `_desechos` (136 archivos, 118.253.891 bytes) con manifiesto SHA-256.
- Se creó otro `world-normal` desde carpeta limpia, preservando datapacks, serverconfig y cuenta; la semilla quedó aleatoria.
- Todas las dimensiones se guardaron antes del cierre forzado por el cuelgue de PuzzlesLib. El servidor nuevo llegó a `Done` a las 19:41:45 y sigue activo en 25565.
- El mundo tiene cinco bases DH nuevas, cero datos FTB y cero playerdata; no se tocó el cliente. El spawn queda pendiente de una conexión real.

## Historial — 2026-11-13 — Sexto reset de survival

- Se archivó el guardado anterior sin borrarlo: 116 archivos, 73.205.383 bytes, con manifiesto SHA-256.
- El mundo nuevo se generó limpio con la semilla configurada vacía; se conservaron datapacks, serverconfig y cuenta DirectAuth.
- Tras confirmar guardado completo, se forzó el cierre detenido en PuzzlesLib. El servidor nuevo llegó a `Done` a las 19:28:42 y sigue activo en el puerto 25565.
- El mundo nuevo tiene cinco bases DH nuevas, cero datos FTB y cero playerdata. No se modificó el cliente; falta probar spawn al conectarse.

## Historial — 2026-11-13 — Quinto reset de survival

- Guardado anterior archivado sin borrar: 154 archivos, 230.808.317 bytes, con manifiesto SHA-256.
- Se generó un `world-normal` limpio, conservando datapacks, serverconfig y DirectAuth; semilla aleatoria.
- Tras confirmar que todas las dimensiones estaban guardadas, se forzó el proceso detenido en PuzzlesLib. El mundo nuevo llegó a `Done` a las 19:22:17 y el servidor sigue activo en TCP 25565.
- DH creó cinco bases nuevas; el mundo no tiene datos FTB ni playerdata. No se tocó el cliente; el spawn aún no se verificó.

## Historial — 2026-11-13 — Cuarto reset de survival

- Se archivó `world-normal` intacto (126 archivos, 69.869.504 bytes) con manifiesto SHA-256; el nuevo guardado se creó desde carpeta limpia.
- Se conservaron datapacks, configuración del mundo y base DirectAuth; `level-seed=` continúa vacío.
- El servidor guardó todas las dimensiones antes de atascarse otra vez en PuzzlesLib; se forzó el cierre tras confirmar el guardado. El servidor nuevo llegó a `Done` a las 19:06:05 y quedó activo en 25565.
- FTB no tiene datos en el mundo nuevo; DH generó sus cinco bases nuevas. No se tocó la caché local del cliente. El spawn aún no se ha comprobado con un jugador.

## Historial — 2026-11-13 — Tercer reset de survival

- Se archivó intacto el guardado anterior (155 archivos; 181.517.636 bytes) con manifiesto SHA-256 y se preparó un `world-normal` limpio.
- Se mantuvieron los 13 datapacks, 7 archivos de `serverconfig` y la base de cuentas DirectAuth; la semilla del servidor permanece vacía.
- El servidor llegó a `Done` a las 18:51:00 y quedó activo en el puerto 25565. El mundo tiene cinco bases DH nuevas y no contiene datos FTB.
- El spawn de jugador aún no se ha verificado tras este reset. La caché local del cliente no se modificó.

## Historial — 2026-11-13 — Regeneración y limpieza de mapas completadas

- Se archivó el guardado de prueba (119 archivos, 102.604.784 bytes), se limpió la caché DH del perfil y se vació el mapa FTB; waypoints también archivados para dejar el FTB activo completamente vacío.
- Se conservaron los 13 datapacks y la configuración del servidor; no se copió el archivo de posiciones DirectAuth ni playerdata antigua.
- Se inició server/run.bat; el log llegó a Done a las 18:18:49 y el servidor sigue activo en TCP 25565.
- DH creó bases nuevas para el mundo nuevo. El cliente no se conectó después del reset, así que el spawn efectivo aún requiere prueba de jugador.
## 2026-11-13 — Guardado survival archivado y reinicio preparado

- Se movió íntegro server/world-normal a server/_desechos/world-normal-failed-20261113-173045/; no se eliminó.
- Se preparó un directorio nuevo conservando los 13 datapacks y 8 serverconfig mediante verificación SHA-256. El guardado nuevo aún no existe: no se inició el servidor.
- La semilla sigue vacía, la cuenta/configuración de DirectAuth se conservaron y los playerdata/progreso anteriores siguen en el archivo.
- Servidor apagado; no se tocaron mods, instalaciones cliente, otros mundos ni datapacks.
## Historial — Corrección provisional de spawn del guardado luego archivado — 13 de noviembre de 2026

Se confirmó que el spawn compartido quedó en `(0,-64,0)` y el playerdata en `Y=-69`, mientras `(0,0)` es océano. Con el servidor apagado se actualizó el spawn global a una superficie ya generada en `(703,64,-674)`, se movió el playerdata del propietario allí y se restauró el modo supervivencia registrado en el log. Los archivos originales y sus hashes están preservados en `server/_desechos/spawn-origin-fix-20261113195023/`. NBT validado byte a byte fuera de los campos intencionales. El arranque posterior registró el ingreso en la posición nueva y una muerte en lava; por pedido del propietario se archivó después el guardado completo en server/_desechos/world-normal-failed-20261113-173045/.



## 2026-11-12 — Crash servidor en ChunkMap / cámara de Neo Warfare

- Crash report 21:10:30: CBC Neo Warfare camera mixin dereferenció getCamera() nulo desde ChunkMap.getPlayers. SuperChunk/C2ME también parchean el camino de chunks, interacción aún no acreditada.
- All chunks y dimensiones quedaron guardados; PuzzlesLib volvió a atascar el cierre y se forzó el PID 39336 autorizado. Servidor apagado, puerto 25565 cerrado.
- El tick de 287 ms reportado por blast watchdog fue una advertencia de espera en lectura SectionStorage/POI, no la excepción que causó el crash.
## 2026-11-12 — Corrección de recarga del pack de texturas

- El log del cliente identificó que Iris no compilaba particle.vsh: fog_distance no tenía una sobrecarga coincidente. El pack Paxi incluía assets/minecraft/shaders/include/fog.glsl heredado del recurso anterior.
- Se retiró ese único override GLSL, se preservó el original en _desechos y se mantuvo el resto de VanillaTweaks y las flores. El ZIP final tiene 3.297 entradas y SHA-256 3987B294791F117E78DF882E8E075292BB5C4CF35FFA3C1FDB342D2B0935E17F.
- Se archivó una carpeta vacía antigua dentro de resourcepacks que Minecraft detectaba como entrada inválida. El cliente no se inició después del arreglo; falta comprobar visualmente que la recarga termina sin fallback.

## 2026-11-12 — Survival nuevo, limpieza total de mapas cliente y Paxi/Vanilla Tweaks

- Se corrigió una regeneración que había dejado la copia antigua anidada; ambas copias anteriores quedaron preservadas en `_desechos`. `server/world-normal` ahora tiene semilla aleatoria `-5284364001648502480` y datapacks anteriores habilitados.
- El servidor llegó a `Done` pero crasheó por `create:vertical_gearbox` sin registrar durante el rebuild de creative tabs; dimensiones guardadas, proceso detenido, servidor apagado.
- Cachés FTB Chunks (incluidos 22 waypoints) y DH archivadas; sin Xaero instalado/datos.
- Paxi volvió al perfil cliente/modpack. El pack final combina los 3.087 recursos anteriores con VanillaTweaks r800946 y flores; 3.298 entradas, hash `63281E987DF671308F3766392BF70F755D3F077909720007746429BCD7BFF818`. Se archivaron los duplicados y quedó una única fuente Paxi activa en perfil y modpack.
- Se instalaron cuatro shaders livianos en el perfil, sin activar ninguno. Iris permanece apagado por defecto.
- Sin pruebas visuales de cliente; no se modificaron otros mundos ni se hizo commit/push.

## 2026-11-12 — Survival regenerado nuevamente y cachés de mapa archivadas

- Guardado anterior archivado íntegro en server/_desechos/survival-before-regeneration-20261112-161631/; 576 SHA-256 coinciden. Se copiaron 565 archivos no-terreno al save nuevo y la comparación pre-arranque no mostró diferencias.
- world-normal se creó con semilla aleatoria 5300339977504900316, borde 1000×1000, y alcanzó Done.
- No hay JAR ni datos de mapas de Xaero en el perfil real; el minimapa identificado es FTB Chunks. Se archivó la caché de FTB Chunks en server/_desechos/ftbchunks-client-map-cache-before-clear-20261112-164738 (967 archivos: 906 mosaicos ZIP, 22 índices .regions y 39 archivos de metadatos; 46.665.274 bytes), con manifiesto SHA-256 y cero discrepancias. La caché activa quedó vacía. Se conservaron intactos los 22 JSON de waypoints; no se tocaron claims ni datos del servidor.
- Se confirmó cierre atascado tras el guardado por la secuencia de unload PuzzlesLib; se cerró el Java exacto. Servidor reiniciado después y permanece activo. No se hizo validación visual ni se cambiaron otros mundos.
## 2026-11-12 — Segunda regeneración aleatoria y limpieza total de mapas DH

- Se archivó el survival actual en `server/_desechos/survival-before-regeneration-20261112-1542/world-normal/` (545 archivos, 469.541.809 bytes) y se creó otra vez `world-normal` con `level-seed=` vacío. NBT seed nuevo: `-8142982725445200588`.
- Se conservaron 499 archivos de datos persistentes con coincidencia SHA-256. El borde temporal sigue en 1000 bloques de ancho, centro `(0,0)`, y fue verificado por consola.
- Se movieron 32 archivos antiguos de Distant Horizons del perfil cliente (268.308.480 bytes) a `_desechos`, con manifiesto de hashes. Xaero ya no tenía archivos activos en el perfil.
- El servidor generó 18 bases DH nuevas tras iniciar y llegó a `Done` a las 15:48. No se abrió el cliente ni se inspeccionó el terreno visualmente.
## 2026-11-12 — Survival aleatorio, retiro de datapacks y limpieza de mapas

- El save previo se archivó íntegro en `server/_desechos/survival-world-before-random-reset-20261112-151418/world-normal/`; el nuevo `world-normal` se creó con `level-seed=` vacío y NBT seed `2851499025769898519`.
- Se quitaron `Structory_v1.3.7.zip` y `Dungeons and Taverns v4.4.4.zip` (namespace `nova_structures`) de la copia activa del mundo y de `modpack/datapacks`. Se conservaron ambos archivos originales y sus hashes en `_desechos`.
- Se apartaron cachés antiguos de Distant Horizons y Xaero. El servidor recreó bases DH para el mundo nuevo; el perfil cliente ya no tiene el archivo Xaero anterior.
- Se aplicó y consultó el worldborder: centro `(0,0)`, ancho 1000 bloques. SHA-256 del datapack temporal: `E8C1F6E266A896F60CAE08CB182897EB18F85ABFEF89FCEF2E3E0CAB59F12C7D`.
- El servidor está activo tras alcanzar `Done`; no se inició el cliente ni se inspeccionó visualmente el terreno. No se modificaron otros mods de estructuras, web ni catálogo.
## 2026-11-12 — Survival regenerado con la semilla corregida

- Archivado el save anterior completo en `server/_desechos/survival-overworld-before-seed--7505866384170142580-20261112/world-normal/` (757 archivos, 1.054.321.946 bytes antes del manifiesto). `server.properties` ahora fija `level-seed=-7505866384170142580` y `level-name=world-normal`.
- Se generó el Overworld nuevo: `server.properties` y `Data.WorldGenSettings.seed` del NBT confirman la semilla; el servidor arrancó desde `run.bat`, creó `level.dat` y regiones, y llegó a `Done` a las 14:21. El servidor permanece activo; no se inició el cliente.
- Se conservaron los 14 datapacks y los datos de Nether, End, WorldSwitcher y jugadores. Los 538 archivos preservados fuera del terreno nuevo coinciden por ruta, tamaño y SHA-256. `DataPacks.Enabled` del nuevo `level.dat` incluye vanilla y los 14 file packs; no se hizo validación visual del terreno.
- Los LOD anteriores de Distant Horizons del servidor permanecen en el archivo del mundo viejo (21 archivos, 382.066.688 bytes). El caché cliente se apartó del perfil activo hacia `server/_desechos/distant-horizons-map-before-seed-reset-20261112/client-cache/` (24 archivos, 940.818.432 bytes); el borrado físico fue bloqueado por el entorno. Distant Horizons creó archivos de base de datos para el mundo nuevo y no se importaron los LOD viejos.
- El manifiesto del archivo registra el alcance y las verificaciones: `server/_desechos/survival-overworld-before-seed--7505866384170142580-20261112/RESET-MANIFEST.json`.

## 2026-11-12 — Instalación local de Lootr

- Instalado Lootr 1.21.1-1.11.38.127 (NeoForge, lado cliente y servidor) en server/mods, modpack/mods y el perfil NeoForge local. SHA-256 idéntico en las tres copias: 5C74DE4709D1C13B25880FDD241A89D5D9F331346D20EDC76F80CCD4D99DC66C.
- La versión y el archivo se verificaron en la ficha oficial de CurseForge. No se modificó su JAR ni su configuración.
- No se incorporó al índice público Packwiz debido a su licencia Custom License y no se probó en runtime. Servidor y cliente permanecieron cerrados.

## 2026-11-12 — Archivo del survival y ampliación de estructuras

- Se archivó la carpeta anterior world-normal bajo server/_desechos. La inspección no encontró level.dat ni regiones del Overworld; se restauraron los datos no-terreno (incluidas dimensiones, datos de jugador y mundo) desde el respaldo y se conservaron 14 ZIP de datapacks en la carpeta activa. El Overworld aún no se generó.
- Instalados Repurposed Structures, MNS, Cataclysm con Curios/Lionfish API y WITS en los árboles locales correspondientes; añadidos cinco datapacks de compatibilidad Repurposed Structures/YUNG. Hashes en docs/STRUCTURE-CAPABILITIES-2026-11-12.md.
- Se documentaron los generadores de estructuras activos y sus límites; Apocalyptic Fortress y Create Fly: Connected no se instalaron por incompatibilidad de versión/loader. Lootr quedó en evaluación.
- No se inició Minecraft/servidor, no se actualizó el sitio, catálogo ni Packwiz, y no se publicó nada. El estado de datapacks queda pendiente de validación runtime.

## 2026-11-11 — YUNG's Better Dungeons retirado del servidor

- Retirados del servidor el JAR `betterdungeons` 5.1.4 y su TOML de configuración; ambos se conservaron en `server/_desechos/removed-YungsBetterDungeons-20261111-224354/` con hashes verificados.
- No se modificaron cliente ni modpack. No se purgaron estructuras ya generadas ni avances guardados. Servidor apagado tras el cambio.

## 2026-11-11 — Generador vacío para toda la dimensión lobby

- Bytecode de WorldSwitcher 1.5.2 confirmó que sus mundos dinámicos heredan el generador del Overworld; vaciar bloques dentro del borde dejaba terreno normal en chunks lejanos.
- Creado y compilado el addon server-side `kxcraft-lobby-void` para usar un generador plano realmente vacío solo en `worldswitcher:lobby`. Instalado en `server/mods`; no requiere mod en el cliente.
- Archivados 26 archivos de la dimensión generada previamente bajo `server/_desechos/lobby-before-whole-void-20261111-205708/`, con hashes. El datapack ahora coloca solamente una bedrock, ticket del chunk y borde 50×50.
- Gradle offline y regresión JVM 8/8 pasaron. El servidor arrancó hasta `Done`, cargó el addon, confirmó bedrock y aire en spawn y en chunks nuevos lejanos fuera del borde a Y=-60/64/300. Todas las dimensiones se guardaron, Java terminó y el puerto quedó cerrado. No hubo prueba posterior con cliente.

## 2026-11-11 — Corrección de semilla y spawn del survival

- Se descartó el intento de regeneración que reutilizó la semilla anterior; el árbol completo quedó preservado bajo _desechos/survival-misma-semilla-antes-nueva-20261111/world-normal/.
- El Overworld se regeneró con la semilla aleatoria 7988122081752406563, comprobada con /seed; Terralith 2.5.8 y Terratonic 3.0.18 siguieron habilitados. Nether, End, datapacks y las demás dimensiones se conservaron.
- El spawn quedó en -413 65 -592, sobre césped verificado. FranchoBro se ubicó en -412.5 65 -591.5; se guardaron copias de ambos archivos playerdata antes del ajuste.
- El servidor guardó todas las dimensiones y terminó normalmente; server-ip volvió a vacío. No se probó una conexión de cliente.


## 2026-11-11 — Preparación inicial FTB y lobby (histórico)

- Desactivada la barra FTB Library en el cliente local y `modpack/config`.
- Tras guardarse las dimensiones, cerrado el proceso residual del servidor. Mundo completo archivado y Overworld preparado para regeneración con su semilla; 432 archivos compartidos conservados y comprobados por SHA-256. No se inició el servidor.
- Preparado Server Hub de DrummerJacob para futura importación y descargado CustomPerm a staging. Detectado que el registro WorldSwitcher ya faltaba y que DirectAuth fuerza el Overworld; el lobby permanece pendiente de integración y prueba.

## 2026-11-11 — Create: Aquatic Ambitions y Create: Framed

- Instalados en `modpack/mods`, el perfil cliente NeoForge y `server/mods`: Aquatic Ambitions 2.0.4 y Create: Framed 1.8.2. SHA-256, respectivamente: `d50180fd30dc7f034ea4ad5185d18cfa652457be1d8e7a45f0b491d0e6642d44` y `a1f0434f5485de5ba5683320ebca7b71841488421a5249641ae357dbeeb35283`.
- Añadidas dos fichas editoriales y técnicas con fuentes/versiones exactas; el catálogo quedó en 178 modId y 219 fichas fuente. Rehechos `index.html` y `dist/` con once entradas más manifiesto; no se publicó ni se actualizó el snapshot Packwiz HOLD.
- `catalog_sync.ps1 -ModsOnly` permite el sync de mods sin tocar datapacks por la discrepancia preexistente de `terratonic-3.0.18.zip`. No se inició cliente/servidor ni se realizaron pruebas runtime.

## 2026-11-05 — TT-02 Terralith 2.5.8 + Tellus 0.8.3

- Ampliado el addon con el catálogo exacto de 95 biomas extraído del datapack local; 94 tienen ruta candidata y `terralith:gravel_beach` permanece bloqueado por ausencia de señal costera segura.
- Añadidos adaptadores limitados para superficie, cuevas, océano profundo cálido y río cálido; filtro selectivo de features de skylands/volcán que alterarían la geografía Tellus. No se reemplaza `EarthBiomeSource` ni `EarthChunkGenerator`.
- Manifiesto actualizado con tags de namespaces incluidos, features exactas por paso y matriz estática por bioma. La paridad de vegetación/superficie y la aplicación runtime permanecen pendientes.
- Compilación offline Java 21 y empaquetado pasaron; no se ejecutaron tests ni runtime. ZIP de revisión/fuente/diff en `outputs` de la sesión; sin commit, push, instalación o release.

## 2026-11-05 — TT-01 Tellus + Terralith

- Añadido el módulo independiente `kxcraft-tellus-terralith/` con proveedor ServiceLoader de Tellus 0.8.3. Primer catálogo opt-in: `terralith:steppe` bajo condiciones visual-cover 30 + Köppen BSk y variación espacial determinista de baja frecuencia.
- Verificados por SHA-256 Tellus 0.8.3 y el datapack Terralith 2.5.8. Agregadas regresiones JVM offline, descriptor de servicio y matriz estática de vegetación/superficie.
- `clean build --offline` con Java 21 y 81 aserciones pasó. No hubo runtime, instalación, commit, push ni release. El classloader NeoForge y la paridad visual siguen pendientes.

## 2026-11-05

- **Memoria documental:** creados AGENTS/bootstrap, índice, estado, handoff, problemas, procedimientos, arquitectura de distribución y decisiones. La recuperación se verificó desde un PowerShell nuevo sin perfil.
- **Ciclo editorial 02 aceptado:** limpiadas 35 descripciones ampliadas de mods, ajustadas cinco breves y traducidas cuatro descripciones de datapacks. Conservadas las correspondencias y multimedia. Los textos quedan congelados.
- **Sitio estático:** regenerado dist/; la fuente index.html incluye los JSON públicos para carga local y el manifiesto registra SHA-256.
- **Distribución cliente:** documentado Packwiz directo con HTTPS/SHA-256 y sin APIs de marketplace en runtime. El borrador sigue sin publicarse y el ZIP de Prism con example.invalid sigue siendo no final.
## 2026-11-05 — Auditoría de redistribución (corte 07:34:37Z)

- Auditoría inicial de redistribución: 149 JAR verificados por hash; su clasificación 2/102/34/11 fue sustituida por el cierre de cumplimiento posterior.
- Registrados 22 JAR sin metafile activo, 10 candidatos preparados aparte y 27 grupos de titulares. El índice Packwiz tiene 131 entradas totales: 127 metafiles de mods y cuatro archivos de configuración/servidor. Los diez candidatos aún tienen publicationGate NOT CLEARED.
- Explicitada la diferencia entre preparados, cleared por auditoría y publicados: cero assets publicados; Releases y Pages continúan sin publicar.
- Evidencia JSON inicial SHA-256: e2256add89dbddbe4fda402eba7997ec3a794d9f4c41fd93af5e4664aad41f08.

## 2026-11-05 — Cierre de cumplimiento de redistribución

- Clasificación actual: 16 READY, 87 REQUIRES_COMPLIANCE, 34 REQUIRES_PERMISSION y 12 BLOCKED sobre 149 JAR. Se prepararon 14 archivos para READY; Moonlight se movió a BLOCKED por una prohibición adicional en el JAR.
- Se guardaron diez fuentes oficiales de versiones exactas con hashes y licencias; se prepararon 16 metafiles Packwiz privados con URL placeholders. No se modificó el índice activo.
- Se prepararon 27 solicitudes agrupadas para 34 JAR y 11 borradores de excepción; nada fue enviado. El addon propio quedó BLOCKED hasta autorización firmada.
- Reporte: COMPLIANCE-CLOSURE-149.md. Auditoría actualizada SHA-256: 1d3a7f63d443c72ea2088a398230c509239505437e9fdf6b60a819adada6570d. Validación: d3f4570f108c66234b60b607beb1e1a254d07f9d8e17c39850f42227d36bd353.
- Solo cambiaron documentos privados de staging y docs/memory/. No hubo publicación, commit, push, alteración de JAR ni inicio del juego o servidor.

## 2026-11-05 — Decisión de distribución GitHub Pages + Packwiz

- Aprobada la Decisión 0006: GitHub Pages para web y manifiestos, repositorio GitHub independiente de binarios con URLs raw fijadas a commit, Packwiz y ZIP Prism liviano.
- Reemplazadas como destino vigente las propuestas de GitHub Releases y self-hosted Docker/Caddy; sus informes históricos se conservan.
- El inventario continúa en HOLD y no se publica; la preparación técnica no altera la clasificación de redistribución.
- Preparados en privado el árbol Pages, 149 metafiles Packwiz HOLD, plantilla vacía de binarios y ZIP Prism estructural. Se añadió un gate fail-closed con autorización expresa y comprobación de bytes remotos. El ZIP tiene SHA-256 `7673c623cdf45bddb564713701edda53bd496a0e478c00e325ca9770be8a8fb1`; no hubo publicación ni prueba jugable.

## 2026-11-13 — Inclusión del servers.dat del perfil en Packwiz

- Copiado byte por byte el `servers.dat` del perfil propietario a `modpack/servers.dat` y al borrador `packwiz-client/servers.dat`. Contiene una entrada guardada, `Servidor de Minecraft` → `mc.kabbix.com`; SHA-256 `a5d0d41badd05f10cdff6bd1a53d1eb3e549fdbaf99dbf788e69bf678c4f8191`.
- El índice Packwiz lo registra con `preserve=true`. El pre-launch conserva su campo override vacío, por lo que no renombra ni agrega una segunda entrada.
- `ServersDatManager` ahora valida NBT raw y gzip y preserva el formato al actualizar archivos existentes. Pasaron 48 aserciones Java, la regresión del generador y el verificador del draft.
- No se generó/publicó una release ni se regeneró el ZIP Prism anterior. El borrador sigue `INCOMPLETE_DRAFT_NOT_DISTRIBUTABLE` por 22 registros unresolved, las condiciones de redistribución y la ausencia de ZIP/endpoint públicos.




## Retiro del lobby — 12 de noviembre de 2026
- Se archivaron los JAR instalados de dimworldborder, kxcraft-lobby-void y el DirectAuth previo; el DirectAuth nuevo fue compilado desde la fuente local y elimina la desconexión/teletransporte a worldswitcher:lobby.
- Se quitó el alias /lobby de CustomPerm. WorldSwitcher y /ws para los otros destinos se conservaron.
- Se archivaron los mapas candidatos, el datapack del mundo de prueba y la configuración del borde. No se halló un guardado de lobby activo en world-normal.
- El servidor permaneció apagado; no se ejecutó Minecraft. SHA-256 del DirectAuth instalado: 3B66073914B16D7651C3E68EC24ADEA04A3585284A365EE0DAE378B1EC35BD1C.

## 2026-11-12 — Candidato DirectAuth para restaurar posición al autenticar
- Se confirmó en `latest.log` que la conexión quedaba en el spawn compartido `(0.5,-57.0,0.5)` porque la versión instalada movía al jugador con WorldSwitcher y la fuente modificada ya no guardaba/restauraba su ubicación tras autenticarse.
- La fuente ahora guarda la posición antes del cambio de grupo y la restaura al auto-login, `/login` o `/register`; el login usa respawn vanilla como fallback si no hay ubicación guardada.
- `jar --offline` y la inspección de bytecode pasaron; JAR instalado en el servidor con SHA-256 `14409D3FF782B950275835EE63DBAD70860E0631AEC97D28FD683D5811A673CB`. El anterior fue archivado con manifiesto verificado. No se inició Minecraft ni el servidor; prueba runtime pendiente.

## 2026-11-16 — Candidato DirectAuth para conservar la ubicación durante login
- La posición guardada se restaura inmediatamente tras cambiar el grupo de WorldSwitcher. La autenticación ya no causa un teletransporte en `/login`, `/register` o auto-login.
- Compilación offline correcta; SHA-256 del candidato `0E562A534EF3F5EDF6094311F779B1C10E467437594B8063413CFE11B76E92BF`.
- Se instaló el JAR corregido tras confirmar que el servidor estaba detenido; el JAR anterior se archivó con su SHA-256. El servidor permanece apagado; no hubo prueba runtime ni cambios a mundo o datos de jugador.

## 2026-11-17 — candidato CBC Camera Null Fix
- Se añadió un addon privado que protege solo el callback de cámara de CBC ante getCamera() == null; conserva objetos de cámara no nulos y falla si cambia el bytecode esperado.
- Compilación/regresiones offline Java 21: 29 aserciones PASS; SHA-256 del candidato 666AF23047B9A8ADBE5D1B7BA5A9A724AB563FFF927AED352AE2BD8485F251A0. No instalado ni distribuido.

## 2026-11-17 — corregir fase de aplicación CBC Camera Null Fix
- El primer arranque falló porque `preApply` corre antes de la pasada `INJECT_APPLY` que genera el callback MixinExtras de CBC; el identificador del callback sí era correcto.
- Se movieron el parche y la validación fail-closed a `postApply`; `preApply` conserva la comprobación del target. Cámaras válidas mantienen identidad; las lecturas nulas usan el jugador.
- `clean build --offline`: BUILD SUCCESSFUL, 31 aserciones. Nuevo SHA-256 `E2FCAB383936DD1EBAC2FA33ECD29BED4AC492DE062B58CB0AF00E530F7196B7` (9,023 bytes).
- Instalado localmente en `KxCraft-FINAL` y `server/mods`; las copias fallidas anteriores se preservaron como evidencia. Sin inicio de juego/servidor, sin Packwiz, distribución, mundo, commit o push. La prueba manual de carga aún está pendiente.

## 2026-11-17 — sustituir hook CBC tardío por getter estándar
- El candidato `postApply` también falló. Se comprobó en MixinExtras 0.5.0 que `@ModifyExpressionValue` deriva de `MixinExtrasLateInjectionInfo` y aplaza su callback a `LateInjectionApplicatorExtension.postApply`; la prioridad no puede exponerlo dentro del plugin hook.
- Se retiraron ambos candidatos fallidos a `evidence/` y se reemplazó el parcheo de `ChunkMap` por un `@Inject(require=1)` estándar en el retorno de `ServerPlayer.getCamera()`, prioridad 2000 después del accessor raw de Railways. El fallback solo cambia null a jugador.
- Build offline PASS, 30 aserciones; nuevo JAR 0.1.1-dev, SHA-256 `586DEE4E8D26D8C91BFCDC9BBAF9FEA8C0A3D2A0E0831538A99F7F34258A2D40`. Instalado en cliente Prism `KxCraft-FINAL` y servidor local, mismo SHA.
- No se iniciaron cliente ni servidor; prueba manual de carga pendiente. Packwiz, distribución, mundo y JAR originales no cambiaron.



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


## 2026-11-19 — Candidato privado Packwiz 1.0.9
- Preparadas seis altas oficiales con hash exacto y dependencia validada estáticamente; candidato 189/189 en estado CANDIDATE, sin cambios a perfil activo, servidor, HTML publicado, ZIP o canal remoto.
- El validador Pages admite dos imágenes propias que ya forman parte de `web/public/assets/`; la fixture del publicador se alineó con esa allowlist. `Test-Publicar-KxCraft.ps1`: 38 aserciones PASS.
- Informe: `docs/distribution/PACKWIZ-1.0.9-CANDIDATE-20261119.md`.

## 2026-11-19 — Instalación local del candidato 1.0.9

- Se copiaron los seis JAR candidatos verificados al perfil Prism KxCraft y a server/mods/; total final 189 cliente y 185 servidor. Sin arranque, publicación, commit ni push. El canal remoto sigue en 1.0.8.
- Informe: docs/distribution/PACKWIZ-1.0.9-LOCAL-INSTALL-20261119.md.
## 2026-11-19 — eliminación automática de mods administrados
- Se amplió `KxCraft-ManagedFiles.ps1`: detecta paths no regulares/reparse points, diagnostica errores de hash/borrado y solo escribe el registro después de terminar las retiradas; fallo significa bloquear el prelaunch y reintentar con el estado previo.
- Se añadió la semilla segura de estado para ZIP Full, un actualizador del helper dentro de Lite y pruebas para versiones saltadas, altas, cambios, bajas, mod personal, archivo bloqueado/retry y ZIP Full/Lite.
- Packwiz v0.5.14 real en loopback mostró su borrado con IOException y pérdida de su registro interno; el registro separado de KxCraft cubre la brecha.
- ZIPs locales Full/Lite verificados y actualizados; 1.0.9 permanece privado, sin modificaciones, commit/push ni publicación. Informe: `docs/distribution/PACKWIZ-MANAGED-REMOVAL-20261119.md`.


## 2026-11-21 — Instalación local de Sable Cleanup, Ship Manager y Blur+

- En Prism KxCraft se instalaron Sable Cleanup 0.4.0, Ship Manager 1.1, Blur+ 6.1.0 y MidnightLib 1.10.0; Ship Manager quedó además en el servidor local.
- Se inspeccionó el bytecode de Ship Manager: retorno a nave manual y modo `/ship teleportmode ops`; no se halló teletransporte automático al login. No se probó en juego.
- Ship Manager no se agregó a Packwiz por el gate de licencia All Rights Reserved; no se tocaron manifiestos, HTML, ZIP, publicación ni historial Git.
- Informe de hashes: `docs/distribution/LOCAL-SABLE-CLEANUP-SHIP-MANAGER-BLUR-20261121.md`.

## 2026-11-23 — Bundle inmutable Updater 1.0.3 publicado; promoción detenida

- Se publicó commit `5de516234cb19ae9aa7f214783583e84ba0617f9` con el bundle 1.0.3 y sus herramientas de validación/firma. Se corrigió la aceptación de rutas GitHub con subcarpeta SemVer opcional; 22 enlaces y pruebas negativas pasan en PS 5.1/7.
- La prueba completa detectó el host preexistente `mediafilez.forgecdn.net`, fuera del allowlist actual, y se detuvo antes de Packwiz. No se activó secuencia 6 ni se tocó Pages, `latest`, ZIP, Packwiz o mods. Detalles en el informe enlazado desde `docs/INDEX.md`.

## 2026-11-24 — SuperChunk AC-03 diagnóstico de expansión OpenCL

- Añadidas categorías distintas para rechazos preventivos por expansión, builds OpenCL sin programa, backend no disponible e invalidación de cache; nuevas pruebas JVM sintéticas del estimador y las categorías.
- `gradlew check --offline --no-daemon` PASS. No se modificó el límite de 500 MB ni se implementó/validó segmentación GPU. El JAR instalado no coincide con el build/source actual; sin commit ni push.
- Informe: `_custom_mods/SuperChunk-CBC/analysis/AC-03-TERRALITH-GPU-COVERAGE-20261124.md`.

## 2026-11-24 — KxCraft 1.0.13 Updater 1.0.4 publicado

- Añadida la regla HTTPS estricta para el host exacto `mediafilez.forgecdn.net`. Los 202 metafiles pasaron validación en PowerShell 5.1 y 7; 22 entradas inseguras se rechazaron.
- Bundle inmutable Updater 1.0.4 publicado en commit `187b90b81aaf31a7c59bac0e54d70e86c0f14276`. La prueba de Bootstrap/Packwiz terminó con exit 0, 202 JAR y hashes correctos, y preservación de datos temporales.
- Manifiesto firmado secuencia 6 publicado en commit `f5866c210b9cdafc0703b6b3992993b9a15f194d`; Pages workflow `45318992580` build/deploy PASS. Se conservan latest 1.0.13 y Packwiz 1.0.13/202. Detalle en el informe 1.0.4 del índice.


## 2026-11-24 — SuperChunk AC-03/AC-03B revisión Sol

- Push fast-forward a `feature/kxcraft-adaptive-compute` del commit `02519acfb37c1d57135a1cdd81be8510c5c578ba`; `main` no se modificó. Prototipo IR aritmético acotado, capturador opt-in de funciones rechazadas y regresiones JVM añadidas.
- `gradlew check --offline` y probe OpenCL sintético FP64 pasaron. No se declara cobertura ni rendimiento de Terralith; captura runtime, NeoForge 21.1.265 y paridad continúan pendientes. Candidato no instalado.

## 2026-11-25 — KxCraft 1.0.17 publicado y mundo regenerado

- Release `kxc-1.0.17-final`, Packwiz 192/192 y manifiesto firmado secuencia 9 publicados; descarga `latest` verificada por SHA-256. Pages desplegado; se eliminó el aviso interno que se había filtrado a la portada.
- Aplicado el delta aprobado al servidor, conservados 20 datapacks y configuración de Loconautics para trenes Sable. El mundo anterior quedó preservado y se generó `world-normal` con la misma seed `-7580083150718628719`; `level.dat` verificado. Prism no se tocó.
- Informe: `docs/distribution/KXCRAFT-1.0.17-PUBLICATION-20261125.md`.
## 2026-11-26 — DirectAuth: desactivar restauración automática de sesión y aumentar timeout

- `sessionGracePeriod` se fijó en 0 y `loginTimeout` en 120 tanto en el config efectivo de `world-normal` como en `defaultconfigs`; originales respaldados byte por byte en `server/rollback/directauth-autologin-off-timeout-120-20261126-170740/`.
- Inspección read-only de `directauth.db`: 3 cuentas y ninguna marcada `isPremium=true`; no se modificaron cuentas ni contraseñas. La gracia automática de sesión era el mecanismo de autoingreso configurado.
- El servidor continuó activo sin reinicio. El cambio requiere `/directauth reload` en consola o desde el juego como operador; RCON está deshabilitado. Las sesiones de gracia ya almacenadas podrían persistir hasta expirar.


## 2026-11-27 — KxCraft 1.0.20 candidato privado ampliado

- Preparado en staging Packwiz 210/210 y delta de servidor 197 oficiales + Chunky; siete altas cliente/dependencia, tres altas servidor, y RadioFM retirado con respaldo SHA verificado. Style & Threads/Patchouli excluidos.
- Actualizados los catálogos privados candidatos y `web/public/mods.html`; Pages, Packwiz publicado, Prism, servidor activo y mundo no cambiaron.
- 32 aserciones estáticas y sintaxis de cinco JS PASS. El manifiesto candidato secuencia 12 quedó preparado sin firma de producción. Sin Packwiz CLI/Python, por lo que no hubo instalación ni parseo TOML independiente; sin runtime, firma ni publicación. ZIP liviano 1.0.19 se preservó byte a byte.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.20-expanded-content-20261127/candidate/reports/KXCRAFT-1.0.20-STATIC-CANDIDATE-20261127.md`.
## 2026-11-27 — KxCraft 1.0.20 publicado

- Publicada la Release `kxc-1.0.20-final`, promovida a `latest`; commit de Pages/Packwiz `a6be472a469923cb1ed93469e8e97d6c7c21daa8`. Pages workflow `45967536953` terminó SUCCESS.
- Packwiz actualizado a 210 mods con manifiesto RSA secuencia 12. Se conservó el ZIP liviano de 1.0.19 con sus bytes y SHA-256; GitHub confirma el digest y `latest/download` redirige al tag 1.0.20.
- Se regeneraron la fuente de catálogo pública y `mods.html` desde el inventario candidato de 1.0.20; 111 fichas. Se aplicaron tres altas al servidor detenido con hashes verificados; RadioFM ya estaba ausente. No se creó respaldo por instrucción del propietario.
- No se tocó Prism ni el mundo; el servidor permanece detenido y no hubo pruebas jugables. Ver `docs/distribution/KXCRAFT-1.0.20-PUBLICATION-20261127.md`.


## 2026-11-28 — Encuentros aéreos más escasos

- Aplicados topes y oportunidades menos frecuentes para las naves naturales de AMBUSH; menor frecuencia, un raid simultáneo y enfriamientos mayores para Hostile Skies; cooldown mayor para flyovers de Aeronautics Discovery.
- El datapack ya habilitado reduce la frecuencia de la estructura `balloon_loot` en chunks nuevos y contiene los overrides de AMBUSH. Se preservó el contenido de todas las demás entradas.
- Se respaldaron los archivos antes de editarlos. El servidor permaneció detenido; no hubo pruebas de runtime.
- Informe: `docs/distribution/KXCRAFT-AERIAL-ENCOUNTER-TUNING-20261128.md`.

## 2026-11-28 — Prueba de menor carga física de Sable

- En `server/config/sable-server.toml`, `sub_level_substeps_per_tick` pasa de 2 a 1 para el próximo arranque; respaldo SHA-256 verificado. No se tocaron cliente, distribución ni mundo.
- Sin runtime ni medición todavía. El informe explica el efecto esperado y los límites: `docs/distribution/SABLE-SUBSTEPS-TEST-20261128.md`.
## 2026-11-29 — Repurposed Structures sincronizado en el mundo del servidor

- Se reemplazaron en la copia de `world-normal` los 38 JSON de structure sets de Repurposed Structures con los valores del datapack del modpack.
- Se conservaron las entradas locales de Aeronautics Discovery y AMBUSH; se creó respaldo de la ZIP previa con SHA-256 verificado.
- Manifiesto 45/45 consistente, 0 discrepancias. Servidor detenido; no hubo inicio ni validación runtime.

## 2026-11-29 — Tope global AMBUSH reducido a dos

- `maxNaturalActiveShipsGlobal` pasó de 4 a 2; tope por jugador permanece en 8. No se modificaron el datapack ni las formaciones existentes.
- El servidor siguió activo y no se reinició; la recarga en caliente no fue verificada. Ver `docs/distribution/KXCRAFT-AMBUSH-SPAWN-SCARCITY-20261129.md`.


## 2026-11-30 — Candidato privado KxCraft 1.0.21

- Se retiró More Mob Variants del candidato cliente/servidor tras un crash dedicado reproducible y con autorización del propietario; sin cambios en el servidor activo.
- Inventario final: Packwiz 222 mods; servidor 207 oficiales + cuatro extras preservados. El ZIP liviano y la secuencia 13 permanecen privados; secuencia 13 está sin firmar.
- La validación estática pasó 33 aserciones. Dos arranques aislados llegaron a `Done`, pero persisten errores de runtime no clasificados y SNF aún no tiene fuente Packwiz inmutable ni validación de sesiones UDP.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.21-private-implementation-20261129/candidate/reports/KXCRAFT-1.0.21-IMPLEMENTATION-STATUS-20261130.md`.
## 2026-11-30 — KxCraft 1.0.21 publicado y delta aplicado

Release `kxc-1.0.21-final` promovida a `latest`; Packwiz 223/223 con secuencia firmada 13 y Pages PASS. Con el servidor detenido se aplicaron cuatro bajas archivadas y 14 altas, dejando 212 JAR con hashes conciliados. El servidor principal quedó detenido. La sesión SNF con cliente sigue sin validación. Informe: `docs/distribution/KXCRAFT-1.0.21-PUBLICATION-20261130.md`.

## 2026-11-30 — SNF: reducir ruido de diagnóstico al siguiente arranque

Añadido exclusivamente `-Dsable_network_fix.diagnostics.enabled=false` a `server/user_jvm_args.txt`, consumido por `server/run.bat`. Se preservan memoria, GC, SNF keep-alive, mods y mundo. Servidor detenido; falta verificar el próximo runtime. Informe: `docs/distribution/SNF-DIAGNOSTICS-QUIET-START-20261130.md`.

## 2026-11-30 — Brutal Bosses reducido a 5% por cofre

`globalBossSpawnChance` pasó de 30 a 5 por cofre de tesoro elegible. Se conservaron distancia y dificultad. El servidor no se reinició; el nuevo valor queda pendiente del próximo arranque. Respaldo e informe: `docs/distribution/BRUTAL-BOSSES-SPAWN-SCARCITY-20261130.md`.
## 2026-11-30 — KxCraft 1.0.22 candidato privado

- Se preparó un candidato privado derivado de 1.0.21: DH 3.3.3 reemplaza Better Distant Horizons solo en cliente; se añaden Astral Realms 1.4.1 e Ill-Tempered 1.0.0 a cliente/servidor; Backpack Side GUI sale de ambos inventarios.
- Los otros JAR mantienen sus hashes. NoTimeOut y More Mob Variants siguen fuera; Packet Fixer y SNF quedan sin cambios.
- Gate estático e inicio técnico aislado del servidor PASS. No se validaron visualmente los shaders ni las mecánicas nuevas. ZIP wrapper sin cambios; secuencia 14 permanece sin firmar. No se publicó ni se aplicó delta.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.22-astral-dh-restoration-20261130/candidate/reports/KXCRAFT-1.0.22-CANDIDATE-STATUS-20261130.md`.

## 2026-11-30 — Brutal Bosses: aparición muy escasa

## 2026-11-30 — Distancias del servidor aumentadas

- `view-distance` y `simulation-distance` cambiaron de 12 a 18 en `server/server.properties`. El servidor estaba apagado y no se inició; el ajuste queda para el siguiente arranque.
- Ver `docs/distribution/SERVER-DISTANCES-20261130.md`.
## 2026-11-30 — Perfil aéreo más pasivo y distancias 18/12

- Se redujo la simulación del servidor de 18 a 12 chunks manteniendo la vista en 18. AMBUSH quedó limitado a 2 encuentros naturales por jugador y 1 global; Hostile Skies recibió oportunidades menos frecuentes y Sable usa seguimiento/visibilidad de 384 bloques.
- El datapack activo limita adquisición y persecución de naves AMBUSH y conserva el resto de sus frecuencias y entradas. Respaldo y hashes: `docs/distribution/KXCRAFT-AERIAL-PASSIVITY-20261130.md`.
- Servidor detenido, sin prueba runtime; no se tocaron Prism, inventario ni regiones.

## 2026-11-30 — Worldborder de `world-normal` ajustado a 6.600

- Se estableció `BorderSize=6600.0` con el centro `(0,0)` conservado; en Minecraft eso equivale a 3.300 bloques de radio. El `level.dat` anterior persistía el default 59.999.968.
- Se respaldó y editó offline el `level.dat`; se preservaron las listas y prioridad de datapacks. El servidor no se inició y no se borraron chunks.
- Informe y hashes: `docs/distribution/WORLDBORDER-6600-20261130.md`.

## 2026-11-30 — KxCraft 1.0.22-hotfix publicado y aplicado

- Packwiz pasó a 223 mods cliente y manifiesto RSA secuencia 15; Packet Fixer 3.3.1 se retiró del canal.
- Con el servidor detenido se retiró y respaldó Packet Fixer, y se restauró NoTimeOut 1.0.1 server-local. SNF quedó sin cambios; inventario final: 213 JAR.
- Release `kxc-1.0.22-hotfix` quedó en `latest` y Pages terminó SUCCESS. Las pruebas funcionales se omitieron por autorización y no se declaran superadas; el servidor sigue apagado.
- Informe: `docs/distribution/KXCRAFT-1.0.22-HOTFIX-PUBLICATION-20261130.md`.

## 2026-12-01 — Ragdolls de mobs de Sable bloqueados

- Se añadió la blacklist SavedData de Sable Ragdolls 0.8.1 a Overworld, Nether, End y Astral Realms para los namespaces instalados. El ajuste anterior de Ragdoll Reactions no desactivaba el generador de Sable.
- Los ragdolls de jugadores y datos existentes se preservan. Se validaron los archivos NBT/gzip; falta observar la carga durante el siguiente arranque. Informe y SHA-256: `docs/distribution/SABLE-MOB-RAGDOLLS-DISABLED-20261201.md`.

## 2026-12-02 — KxCraft 1.0.22 Hotfix 2 publicado

- Create: Manned Cannons 2.0 salió del índice Packwiz permanente; 223 → 222 mods. Manifiesto RSA secuencia 16, firma verificada y commit `fd4ce05a4a6e9171a439862b9fb40259f97b4fdf`.
- Release `kxc-1.0.22` quedó en `latest`; Pages workflow `47009867441` terminó SUCCESS. El ZIP de importación mantuvo sus bytes y SHA-256.
- Manned Cannons y AMBUSH ya estaban archivados del servidor. No se modificó ni inició el servidor; no hubo cambios en Prism o el mundo. No se ejecutaron pruebas funcionales.
- Informe: `docs/distribution/KXCRAFT-1.0.22-HOTFIX2-PUBLICATION-20261202.md`.

## 2026-12-03 — KxCraft 1.0.23 privado: Distant Horizons y validación

- Se actualizó el candidato privado a Distant Horizons 3.4.0-1.21.1, con el JAR fijado por SHA-256; 221 mods cliente y 212 JAR de servidor permanecen conciliados.
- Packwiz smoke test, 48 aserciones estáticas y arranque/recarga de servidor aislado pasaron. El candidato queda NO-GO hasta probar recetas de acero y helper Warium en runtime, shaders/cliente y comportamiento funcional.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.23-steel-unification-20261203/candidate/reports/KXCRAFT-1.0.23-RUNTIME-VALIDATION-SUPPLEMENT-20261203.md`.

## 2026-12-04 — KxCraft 1.0.23: cierre runtime de la unificación siderúrgica

- El runtime aislado mostró que `createbigcannons:mixing/alloy_steel` y `wariumce:machine/blast_furnace_052_steel_ingot` siguen activas; las recetas efectivas de montaje Warium todavía aceptan tres lingotes. El helper solo normaliza su lista personalizada, no el RecipeManager usado por las máquinas.
- El mismo resumen de las recetas/tag seleccionados persistió tras `/reload` y reinicio. Las conversiones 1:1 están registradas, pero su ejecución, la cadena TFMG, las máquinas reales, fluidos/derivados, JEI y shaders no se probaron. Dictamen NO-GO.
- Se preparó diagnóstico temporal fuera de Packwiz; el runtime aislado fue detenido y el servidor principal no se modificó. Portable Hole quedó retirado del candidato (220 mods cliente, 211 JAR servidor objetivo), delta PENDING.
- Ragdoll Reactions permite desactivar su trigger de caída; no se cambió configuración. Sable Ragdolls core no ofrece un toggle específico por caída para mobs.
- Informes: `distribution-v1/private-update-manager/preparations/1.0.23-steel-unification-20261203/candidate/reports/KXCRAFT-1.0.23-STEEL-RUNTIME-CLOSURE-20261204.md` y `PORTABLE-HOLE-REMOVAL-20261204.md`.

## 2026-12-04 — Candidato 1.0.23: rectificación siderúrgica

- El filtro del runtime privado elimina solo las recetas CBC/Warium que producían acero común directamente; se conservaron las tres identidades de lingote, consumidores históricos y conversiones optativas 1:1.
- Startup, `/reload`, reinicio aislado, 2 pruebas unitarias y 51 aserciones estáticas pasan. Sigue NO-GO: máquinas reales, sincronización cliente y prueba con copia actual del mundo pendientes. No se aplicó ni publicó.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.23-steel-unification-20261203/candidate/reports/KXCRAFT-1.0.23-STEEL-RECTIFICATION-20261204.md`.

## 2026-12-04 — Desactivado el trigger de caída de Ragdoll Reactions

- Se cambió únicamente `[triggers.fall].enabled` a `false` en `server/config/ragdoll_reactions-server.toml`.
- No se reinició Minecraft; la carga efectiva del ajuste queda pendiente. Los demás triggers y los ragdolls propios de Sable permanecen fuera del cambio.

## 2026-12-05 — KxCraft 1.0.23: validación runtime parcial y etiquetas corregidas

- En una copia consistente y desechable, el servidor Java 25.0.5 / NeoForge 21.1.265 llegó a `Done`; el filtro retiró las dos recetas primarias prohibidas en startup, `/reload` y reinicio. Los tags de los tres aceros se probaron tras la corrección; el raw-uranium compartido se confirmó tras reload, no tras reinicio.
- Packwiz real sincronizó 220/220 JAR sin drift; los validadores terminaron 52/52 y 32/32. Se corrigieron hashes/metadata privada, el validador de tags y la separación del extra Lobby Void: 211 JAR objetivo administrados más el extra manual separado (212 físicos al aplicar).
- Máquinas, crafting, cliente/JEI/shaders, persistencia y mapeo automático del datapack a `world-normal/datapacks` siguen NOT TESTED. Candidato privado NO-GO; mundo principal, Prism, publicación, firma, commit y push sin cambios.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.23-steel-unification-20261203/candidate/reports/KXCRAFT-1.0.23-RUNTIME-VALIDATION-20261205.md`.


## 2026-12-05 — KxCraft 1.0.23 Hotfix 1 publicado

- Retirados del canal Packwiz cliente cinco config directos que Updater 1.0.4 rechazaba; el inventario de 228 mods y las copias de servidor permanecen sin cambio.
- Pre-launch con ZIP/Bootstrap anterior PASS, secuencia firmada 19, 228/228 hashes comprobados. Sin prueba de Minecraft/login.
- Release `kxc-1.0.23-final` latest; Pages deploy PASS. Servidor y mundo no modificados.

## 2026-12-05 — ZIP privado 1.0.23 alineado con Slate y JEI

- Se añadieron al ZIP privado las cinco configuraciones Slate del perfil candidato del propietario, incluido `setupDone=true`, y se restauró el orden JEI usando el perfil `KxCraft` como referencia para los 123 elementos comunes.
- El ZIP mantiene la traducción española Paxi. Solo se añadieron siete archivos y se actualizó el archivo JEI legado; no se modificaron Prism, updater, Packwiz publicado, servidor o mundo.
- SHA-256 del ZIP candidato: `EF84D841CA1717BB0DE726D3E74B1894CCAC7CB9A18FE0F7CDDF62282AF643D5`. Validaciones estáticas PASS; vista de Slate y JEI NOT TESTED. Informe: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/SLATE-JEI-PROFILE-ALIGNMENT-20261205.md`.

## 2026-12-05 — Diseño de home de Slate añadido al ZIP privado

- Se añadió el `minecraft.title.json` del perfil candidato a `config/slate/layouts/` del ZIP de importación. JSON válido y hash idéntico al origen; no se incluyeron assets externos ni se modificó Prism.
- ZIP privado actualizado: 270.593.328 bytes, SHA-256 `346CD6E59533E4E3FB66E0DC4FDFA5BC86DDFDEEDCAAAB92D87CCA92F5D1247E`. La verificación visual en Minecraft queda pendiente; no hubo publicación, updater, Packwiz, servidor, mundo, commit ni push.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/SLATE-HOME-SCREEN-DESIGN-20261205.md`.
## 2026-12-05 — Spark en servidor y No Chat Reports en candidato cliente

- Añadido Spark 1.10.124-neoforge únicamente a `server/mods/`, con hashes oficiales verificados y servidor detenido.
- Añadido No Chat Reports 2.9.1 solo al Packwiz cliente privado (228 → 229) y su configuración `hideWarningToast=true` al ZIP candidato. Su efecto sobre firmas/reportabilidad quedó documentado.
- No se modificaron el Packwiz publicado, updater, Prism, mundo ni sitio oficial; sin prueba runtime, publicación, firma, commit ni push.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/SPARK-SERVER-NCR-CLIENT-CANDIDATE-20261205.md`.

## 2026-12-05 — corrección del mapa de teclas del ZIP candidato

- Reconciliadas las teclas con el perfil Prism leído: Emotecraft P; menú de Simple Voice Chat V; toggle `disable_voice_chat` y PTT sin asignar; Social Interactions permanece en N.
- El perfil Prism no se modificó y conserva B/N; se documentó que no coincide con el ZIP candidato.
- ZIP privado: 270.593.524 bytes, SHA-256 `0E369A2A0F56D0BEF95D399E4BCA74AAC2FA160BDFA34F13F930155C6EBAEE04`. No hubo prueba runtime ni publicación.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/EMOTECRAFT-VOICECHAT-KEYMAP-RECONCILIATION-20261205.md`.

## 2026-12-06 — aviso de Emotecraft alineado a B en ZIP privado

- A pedido del propietario, se cambió solo `key_key.emotecraft.fastchoose` de P a B dentro del ZIP candidato, porque B es la tecla que abre la rueda en su prueba. Se preservó el ZIP anterior con su hash.
- El ZIP asigna `disable_voice_chat` y PTT a sin asignar; N queda para Social Interactions y V para el menú de voice chat. No se confirmó por qué N todavía activa voice chat en la prueba reportada; el ZIP no contiene ese binding. B también está asignada a Sophisticated Backpacks.
- SHA-256 nuevo: `BFA2D9B0679AFCEE17F0E1E16544D70CDB76BCBCF7F94066BC73E7B80A77B625`. Solo cambió la entrada `options.txt`; no se modificó Prism ni se inició Minecraft.
- Informe actualizado: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/EMOTECRAFT-VOICECHAT-KEYMAP-RECONCILIATION-20261205.md`.


## 2026-12-06 — rectificación del aviso de Emotecraft

- Se detectó que `hideWarning` afecta al aviso “No Server”, no al indicador de tecla N solicitado. Se restauró el ZIP anterior a ese cambio; la rueda de Emotecraft sigue asignada a B.
- El ZIP vigente es 270.593.523 bytes, SHA-256 `BFA2D9B0679AFCEE17F0E1E16544D70CDB76BCBCF7F94066BC73E7B80A77B625`. Se encontró `Downloads/KxCraft.zip` con fecha 2026-11-23, hash `1E0CA1A7211ACBBA494FE225C6834A16CD86DCBA4ADBC898C6A95C6D873D01DB`, sin las asignaciones explícitas; no se confirmó que ese haya sido el archivo probado.
- La alerta N queda sin causa identificada. No se inició Minecraft ni se modificó Prism.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/EMOTECRAFT-VOICECHAT-KEYMAP-RECONCILIATION-20261205.md`.

## 2026-12-06 — confirmado que la alerta N persiste con el ZIP candidato

- El propietario aclaró que probó el ZIP candidato, no la copia antigua de Downloads. Se eliminó esa copia de la explicación causal.
- El ZIP candidato mantiene `fastchoose=B`, igual que el default de Emotecraft 2.4.12; el aviso N reportado no coincide con ese binding y su origen continúa sin identificar.
- No se inició Minecraft ni se modificó Prism. Informe actualizado: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/EMOTECRAFT-VOICECHAT-KEYMAP-RECONCILIATION-20261205.md`.

## 2026-12-06 — diseño Slate actualizado desde Prism Candidato

- Se copió al ZIP privado el archivo `minecraft.title.json` del perfil Prism `Candidato` (2.827 bytes; SHA-256 `484AB1EDA3679645FD72A4079C36822195C3859FD13AFDB201347A7D766B2342`). No se usó el perfil `KxCraft` y no se modificó Prism.
- Solo cambió `KxCraft/.minecraft/config/slate/layouts/minecraft.title.json`; el ZIP conserva 122 entradas. Bytes idénticos al origen y JSON válido; sin prueba visual.
- ZIP SHA-256 `EFB7DAC0B1D3977CDA18BA2EF0C983963CD77137650983F4444EF33278C6C53F`. Se guardó respaldo y no se publicó.

## 2026-12-06 — toast de Interacciones sociales en el ZIP privado

- Se identificó el aviso como el tutorial vanilla controlado por `joinedFirstServer`; el perfil existente ya lo había marcado como visto, mientras el ZIP no incluía la opción para perfiles nuevos.
- En el ZIP candidato, `joinedFirstServer` ahora es `true` y Social Interactions se reasignó de N a P para evitar la colisión observada con `disable_voice_chat=N` en el perfil leído. Solo cambió `options.txt`; se guardó un ZIP de respaldo.
- No se tocó Prism, no se inició Minecraft y no se publicó. Verificación estática de las 122 entradas PASS; importación limpia y apertura visual NOT TESTED.
- ZIP SHA-256: `F459ACB25B912C60F606199C31FB67BC37DD58CDAD32BADFE83A79A496A7A058`. Informe: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/EMOTECRAFT-CHAT-WARNING-20261205.md`.

## 2026-12-06 — copiar `hideWarning` de Emotecraft al ZIP candidato

- El perfil Prism probado tenía `config/emotecraft.json: hideWarning=true`, mientras el ZIP llevaba `false`; los demás campos de ese JSON coinciden. El ZIP ahora fija `true` para perfiles nuevos.
- El `options.txt` del perfil asigna `disable_voice_chat=N`; el ZIP lo deja sin asignar. Se conservó el mapa de teclas del candidato.
- ZIP: 270.593.523 bytes, SHA-256 `F8E7A6FB1B8CF6A1C22DE7A9BF6BF0C135F5AE174891B8B812054C3BCCA42A1A`. Solo cambió el JSON de Emotecraft entre las 122 entradas. No se modificó Prism ni se inició Minecraft; falta verificar una importación nueva.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/EMOTECRAFT-VOICECHAT-KEYMAP-RECONCILIATION-20261205.md`.
## 2026-12-07 — KxCraft 1.0.24: defaults de Simple Voice Chat y resource packs (corte anterior a la retirada)

- El ZIP privado ahora siembra Simple Voice Chat con activación VOICE, asistente completado, volumen de reproducción 3.0, ganancia de micrófono 0.0 y dispositivos del sistema predeterminados; se evitó copiar el ID específico del micrófono del perfil de referencia.
- Se documentaron las 25 configuraciones y los tres resource packs. No hay colisiones de rutas entre sus archivos; no se fusionaron porque difieren la instalación y activación actual.
- ZIP: 270.607.319 bytes, SHA-256 `7019b347e2b096522885e0a4f7d4c9fb66babe34576172a6e30b527efb33f21c`. Solo cambió la entrada de configuración SVC dentro del ZIP; runtime sigue pendiente. No se publicó ni modificó Prism, updater, servidor o mundo.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-VOICECHAT-RESOURCEPACK-REVIEW-20261207.md`.


## 2026-12-07 — Limpieza de subniveles Sable

- Se archivaron 435 de 436 subniveles en server/_desechos/sable-sublevels-cleanup-20261207/; se preservó byte por byte la estructura de maticana23.
- Se limpiaron referencias persistentes y ocupación, conservando 14 visitas históricas de Shtreimel al subnivel protegido. El servidor permaneció detenido.
- Informe: server/rollback/sable-sublevels-pre-cleanup-20261207-022513/SUBLEVEL-CLEANUP-REPORT.md.



## 2026-12-07 — corregida la identidad Slate y restaurado Distant Horizons 3.4.0

- El JSON Slate del ZIP candidato ahora entrega `mc.kabbix.com` como dirección y nombre; se preservó el texto visual y no se alteraron cachés existentes. Un comparador de hashes confirmó que solo cambió esa entrada dentro del ZIP.
- El Packwiz privado restaura Distant Horizons 3.4.0-1.21.1, con versión Modrinth fijada, SHA-512 oficial y 229/229 metafiles e índice verificados.
- ZIP privado: 512.047.693 bytes, SHA-256 `48f0cb1db7b90a6207abb5bbdcc8d56317f5bda50ec100aac424fc91018e2cdf`. No hubo prueba de Minecraft ni publicación, firma, commit/push, cambios en Prism, servidor o mundo.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-RESOURCEPACK-CONFIG-AUDIT-20261207.md`.

## 2026-12-07 — desactivado el historial local de Slate en el ZIP candidato

- El ZIP privado 1.0.24 ahora incluye `restoreHistory=false` y `historySize=0` en `config/slate/chat.json`; con ello Slate no restaura mensajes anteriores ni guarda nuevos en el historial local. El JSONL antiguo se conserva y no se inspeccionó.
- El diferencial confirmó que solo cambió esa entrada entre 129 archivos; Iris F9 quedó intacto. ZIP: 512.047.699 bytes, SHA-256 `15cc7813de6f113d15bb489d94eb6b03086d35ad3ada2387da5aeba58a8c1821`.
- No se modificó Prism ni el servidor, ni se probó Minecraft. La config del ZIP aplica a importaciones nuevas; el manifiesto firmado de contenido permanece vacío y el candidato no se publicó.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-RESOURCEPACK-CONFIG-AUDIT-20261207.md`.

## 2026-12-07 — retiro privado de YARL

- A pedido del propietario se retiró YARL del índice y los metafiles Packwiz privados de 1.0.24. Se auditaron los metadatos de los 229 mods del candidato y no se identificaron dependencias declaradas; la carpeta propia de YARL no contiene paquetes en el ZIP candidato ni en el perfil KxCraft. Paxi y sus recursos se conservan.
- El índice privado contiene 228 entradas y su SHA-256 es `cb206f597ac9059a3157217347ea9b59c5e1c29e67d174af3519304437481f5`. El ZIP no cambió, SHA-256 `f74cd0a35cb4af9e5e3418ac147a60f93f7fa3e6909a6b82e9f7cf6280bb589c`.
- El ZIP sigue usando el canal público 1.0.23, que aún incluye YARL; una importación antes de publicar 1.0.24 lo descargará. Se conserva temporalmente el TOML de YARL desactivado en el ZIP para evitar que sobrescriba las teclas durante esas pruebas. No se modificó Prism, servidor ni distribución pública.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/YARL-REMOVAL-20261207.md`.

## 2026-12-07 — teclas de ragdoll, Iris y Sable Cleanup

- La causa inmediata de que H no activara el ragdoll en el candidato era `key.keyboard.h:CONTROL` (Ctrl+H) en `options.txt`; se restauró H simple, como en el perfil KxCraft. No se estableció quién introdujo el modificador.
- En el ZIP privado, Iris reload quedó sin asignar y F9 ahora abre la lista de Sable Cleanup (`key_key.sablecleanup.open_list`). Solo cambió `KxCraft/.minecraft/options.txt`; los otros 129 payloads del ZIP conservaron su SHA-256 descomprimido.
- ZIP: 512.047.945 bytes, SHA-256 `a65aef70cda42d10b61836dd90be4df0df3b11a2d0ca832a9fdffc92473458f0`. Verificación estática PASS; prueba de Minecraft de estas teclas pendiente. No se modificó Prism, el servidor, el mundo ni la distribución pública.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KEYBINDINGS-RAGDOLL-IRIS-SABLE-CLEANUP-20261207.md`.
## 2026-12-07 — Starfall Crater desactivado en world-normal

- Se añadió un override vacío de la etiqueta de bioma de Astral Realms Starfall Crater al datapack de frecuencia ya habilitado. Se validaron las 123 entradas previas contra respaldo; no se tocaron chunks ni otras estructuras.
- El servidor estaba detenido y quedó detenido. La aplicación runtime se confirmará al próximo arranque/recarga. Informe: `docs/distribution/ASTRALREALMS-STARFALL-CRATER-DISABLED-20261207.md`.
# 2026-12-10 — configuración inicial FTB Chunks y Slate en el candidato 1.0.24

- El ZIP privado ahora aumenta únicamente el texto de coordenadas de FTB Chunks (`font_scale=0.75d`, escala del mapa `1.5d`) y reactiva el historial de Slate Chat (200 líneas, restauración habilitada).
- La inspección del JAR exacto de Tom's Simple Storage 2.4.2 confirma que “Terminal Size: Auto” no tiene opción global; es un estado guardado por terminal. No se agregó una clave ficticia.
- El manifiesto público de contenido del Updater 1.0.6 sigue vacío para config y resourcepacks. Los tres resource packs del ZIP de importación no están en ese manifiesto; ningún perfil existente recibió cambios.
- ZIP privado: 510.664.675 bytes, SHA-256 `0823e4bf7d58fd2a09add4383e2379439abc48d3e4a36cb1cafa1c2baa99bf6b`. Verificación estática: 130 entradas únicas; tres cambiaron respecto del respaldo exacto y 127 conservaron sus hashes. Sin runtime ni publicación.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/CONFIG-FTBCHUNKS-SLATE-TOMS-STORAGE-20261210.md`.

# 2026-12-10 — plan privado para el manifiesto de contenido de KxCraft 1.0.24

- Se definieron entradas futuras para Slate Chat y los tres paquetes de recursos del candidato, con hashes y políticas conservadoras de `merge`/`install-if-missing`.
- FTB Chunks SNBT queda en HOLD porque Updater 1.0.6 no admite merge SNBT; Tom's Simple Storage no tiene una opción global “Auto”. No se modificó el manifiesto publicado, su firma ni los payloads. La próxima secuencia propuesta es 2, todavía sin autorización de implementación/publicación.
- Plan: `docs/distribution/KXCRAFT-1.0.24-CONTENT-MANIFEST-PLAN-20261210.md`.

# 2026-12-10 — FTB Chunks y server list del candidato 1.0.24

- El ZIP privado ahora trae el archivo FTB Chunks en `config/` directo y en el seed: minimapa `1.75d`, texto `1.0d`, biome oculto y removido de la lista mostrada. Se actualizó el SHA del manifiesto interno y el borrador de `font_scale`.
- El nombre visible de la entrada de `servers.dat` cambió a `mc.kabbix.com`, conservando la misma dirección de conexión. ZIP: 510.670.189 bytes; SHA-256 `a7ceee0ce4a7a5577f4246ce69f87c7caf3e71e9117dc34c7a567e41b47e9015`.
- La migración de perfiles existentes está bloqueada: Updater 1.0.7 no cambia `servers.dat`, y Packwiz lo preserva. El merge SNBT actual tampoco admite los campos del tamaño del mapa ni `info_order`. No distribuir a usuarios existentes hasta preparar la migración del Updater.
- Informe: `docs/distribution/KXCRAFT-1.0.24-FTB-SERVERLIST-CANDIDATE-20261210.md`.

## 2026-12-10 — propuesta privada para ocultar UI de No Chat Reports y horas de Slate

- Preparado un manifiesto de contenido secuencia 4/config r3/resourcepacks r1 en estado DRAFT. Oculta los dos botones de NCR (`showNCRButton`/`showReloadButton`), apaga marcas de hora de Slate e incluye el menú Slate y dos paquetes de traducción ES con `install-if-missing`.
- No Chat Reports sigue habilitado y se conserva el modo de firma PROMPT. El ZIP privado se actualizó; las URL raw del manifiesto aún esperan un SHA de commit inmutable. No se firmó ni publicó; el ZIP distribuido y Prism, servidor y mundo no se tocaron.
- Informe: `distribution-v1/private-update-manager/preparations/1.0.24-ncr-slate-ui-private-20261210/candidate/REPORT.md`.

## 2026-12-11 — hotfix privado de animaciones cliente 1.0.24

- Candidato Packwiz preparado con EMF 3.3.16 y ETF 7.2.9 para NeoForge 1.21.1; manifiesto de contenido propuesto agrega Fresh Animations 1.11.2 y Fresh Colonists 3.0 en el cargador Paxi.
- No publicado ni firmado. Distribución activa, Prism, servidor y mundo sin cambios. Informe: `distribution-v1/private-update-manager/preparations/1.0.24-client-animations-hotfix-20261211/REPORT.md`.
## 2026-12-11 — hotfix publicado de Slate Crafting y localización MineColonies

- Publicada la secuencia Updater 33 para KxCraft 1.0.24/231 mods: Slate Crafting 1.1.0 client-only y resource pack Paxi con traducciones de dos estilos.
- Instalados y verificados los overlays Fortress y Create Colony Logistics en `server/blueprints` mientras el servidor permaneció activo. Se cargan en el próximo arranque; no se modificaron mundo ni colonias.
- Informe: `docs/distribution/KXCRAFT-1.0.24-SLATE-MINECOLONIES-BLUEPRINT-HOTFIX-20261211.md`.

## 2026-12-11 — Updater 1.0.8, metafiles Paxi

- Se publicó Updater 1.0.8 con soporte genérico para metafiles de resource packs Paxi. Corrige el rechazo de `config/paxi/resourcepacks/*.pw.toml` de Updater 1.0.7.
- Secuencia 32, firma RSA válida, bundle inmutable verificado; Pages workflow `48728165378` SUCCESS. Packwiz 1.0.24/230 mods permanece igual.
- Pruebas: regresiones Paxi 8/8 y suite existente 23/23 en PowerShell 5.1 y 7; dos prelaunch en Prism desechable, con el segundo sin Packwiz ni descargas repetidas; Minecraft llegó al menú.
- Informe: `docs/distribution/KXCRAFT-UPDATER-1.0.8-PAXI-METAFILES-PUBLICATION-20261211.md`.

## 2026-12-11 — MineColonies: localización de carteles, primera etapa

- Inventariados los planos de MineColonies, Stylecolonies y Create Colony Logistics; añadidos escáner/verificador NBT y generador de overlay completo con el mismo pack ID.
- POC de cinco niveles de Freight Depot con texto traducible por resource pack; solo se cambiaron los dos textos de señalización por plano y se verificó que el resto de NBT/archivos se conserva.
- No hubo runtime visual/constructivo, migración de mundo, modificación de JAR ni publicación. La traducción masiva queda en pausa hasta una prueba aislada completa. Informe: `docs/research/minecolonies-sign-localization/REPORT.md`.


## 2026-12-14 — limpieza puntual de subniveles Sable

- Eliminados tres subniveles persistidos de FranchoBro y sus referencias Sable; una UUID anidada del cuarto identificador se retiró junto con los datos que la contenían.
- Se mantuvo la estructura de maticana23 y su ocupación. No se creó respaldo ni se inició el servidor; no se modificaron chunks normales.
