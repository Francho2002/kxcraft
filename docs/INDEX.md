# Índice documental de KxCraft

## Estado operativo reciente
- [KxCraft 1.0.26 — JEI 19.44.0.405, hotfix cliente (2026-12-27)](distribution/KXCRAFT-1.0.26-JEI-19.44.0.405-HOTFIX-20261227.md) — Packwiz 228 mods/233 entradas, Updater 1.0.11 secuencia firmada 49. El JAR es client-only. Runtime de Minecraft pendiente.

- [KxCraft 1.0.25 — retiro de Gadgets & Gizmos y restauración de escalas FTB (2026-12-17)](distribution/KXCRAFT-1.0.25-GADGETS-GIZMOS-FTB-SCALES-HOTFIX-20261217.md) — Packwiz 225/230, Updater seq39, contenido seq7/r6; Pages SUCCESS y hashes HTTPS coincidentes. Loconautics continúa fuera.
- [KxCraft 1.0.25 — retiro de Loconautics en cliente y servidor (2026-12-16)](distribution/KXCRAFT-1.0.25-LOCONAUTICS-REMOVAL-HOTFIX-20261216.md) — Packwiz 226 mods/231 entradas, manifiesto firmado secuencia 38, Pages SUCCESS; JAR archivado con hash y mundo intacto.
- [KxCraft 1.0.25 — configuración FTB Chunks y Updater 1.0.11 (2026-12-16)](distribution/KXCRAFT-1.0.25-FTBCHUNKS-CONFIG-HOTFIX-20261216.md) — secuencias 37/6, Packwiz 1.0.25/227; firmas, hashes y Pages SUCCESS.
- Registro histórico del candidato privado de retirada de Loconautics: supersedido por el informe final de hotfix enlazado arriba.

- [KxCraft 1.0.25 — publicación (2026-12-14)](distribution/KXCRAFT-1.0.25-PUBLICATION-20261214.md) — Release `latest`, Packwiz 227 mods/232 entradas, Updater 1.0.9 secuencia 36 y contenido secuencia 5; firmas, hashes y Pages verificados. Runtime no probado.
- [KxCraft 1.0.25 — delta del servidor aplicado (2026-12-14)](distribution/KXCRAFT-1.0.25-SERVER-DELTA-APPLIED-20261214.md) — cuatro JAR movidos por hash a `server/_desechos`; servidor permanece detenido; mundo y configuración intactos.
- [KxCraft 1.0.25 — preparación del candidato (2026-12-14)](../distribution-v1/private-update-manager/preparations/1.0.25-shader-forgematica-cbc-removals-private-20261214/candidate/REPORT.md) — registro de preparación anterior a la firma y publicación; el estado final está en el informe de publicación.
- [Spectator Camera Fix 0.1.1 — instalado para el próximo arranque](distribution/KXCRAFT-SPECTATOR-CAMERA-FIX-0.1.1-SERVER-STAGED-20261211.md) — SHA verificado, 0.1.0 respaldado fuera de `mods/`; servidor sin reiniciar.
- [Lobby restaurado — 2026-12-11](distribution/KXCRAFT-LOBBY-RESTORED-20261211.md) — JAR original, registro WorldSwitcher y hook de modo aventura restaurados desde respaldos verificados; servidor detenido.
- [Retiro temporal de LobbyLoginRouter y desactivación del lobby — 2026-12-11](distribution/KXCRAFT-TEMPORARY-LOBBY-DISABLE-20261211.md) — JAR del servidor, registro WorldSwitcher, respaldo reversible y validación.

## Orden recomendado

Para toda tarea, comenzar por:

1. ../AGENTS.md — reglas operativas.
2. ../AI_BOOTSTRAP.md — reconstrucción y cierre de contexto.
3. memory/CURRENT_STATE.md, HANDOFF.md y KNOWN_ISSUES.md.
4. El procedimiento o decisión pertinente que sigue.
5. Los informes existentes relevantes como evidencia detallada.

## Memoria persistente

- memory/CURRENT_STATE.md — fotografía comprobada del sitio, catálogo, modpack y distribución.
- memory/HANDOFF.md — checkpoint para la próxima sesión.
- memory/KNOWN_ISSUES.md — bloqueos y límites confirmados.
- memory/CHANGELOG.md — cambios significativos del proyecto y de esta memoria.

## Informe vigente
- [KxCraft 1.0.24 — localización MineColonies de 35 estilos (2026-12-11)](distribution/KXCRAFT-1.0.24-MINECOLONIES-35-STYLES-HOTFIX-PUBLICATION-20261211.md) — ZIP Fase03, Packwiz/Updater secuencia 35, blueprints preparados en servidor y prelaunch real PASS.
- [KxCraft 1.0.24 — hotfix de ruta Paxi Fase03 (2026-12-11, antecedente)](distribution/KXCRAFT-1.0.24-PAXI-RESOURCEPACK-PATH-HOTFIX-20261211.md) — secuencia 34; la activación posterior de localización está en el informe vigente de secuencia 35.
- [KxCraft 1.0.24 — Slate Crafting y overlays de MineColonies publicados (2026-12-11)](distribution/KXCRAFT-1.0.24-SLATE-MINECOLONIES-BLUEPRINT-HOTFIX-20261211.md) — Updater seq33, 231 mods; overlays Fortress y Create Colony Logistics instalados en server/blueprints con hashes verificados. Structurize los cargará al próximo arranque.
- [MineColonies — localización de carteles, inventario y POC Fase 02 (2026-12-11)](research/minecolonies-sign-localization/REPORT.md) — Fortress builder1/builder2 y Freight Depot; NBT independiente y freshness gate PASS; prueba visual/constructiva pendiente.
- [Updater 1.0.8 — soporte genérico para metafiles Paxi, regresiones y publicación (2026-12-11)](distribution/KXCRAFT-UPDATER-1.0.8-PAXI-METAFILES-PUBLICATION-20261211.md) — secuencia firmada 32; el prelaunch exacto se reprodujo con 1.0.7, pasó con 1.0.8 y el cliente desechable llegó al menú.
- [Updater 1.0.7 Hotfix 3 — publicación de `servers.dat`, configuraciones y Slate (2026-12-11)](distribution/KXCRAFT-UPDATER-1.0.7-HOTFIX3-PUBLICATION-20261211.md) — secuencias firmadas 30/4 activas; manifiesto de contenido incluye FTB Chunks, alertas, Slate y traducciones.
- [FTB Chunks, iconos de No Chat Reports, Slate y traducciones ES — candidato privado (2026-12-10)](../distribution-v1/private-update-manager/preparations/1.0.24-ncr-slate-ui-private-20261210/candidate/REPORT.md) — seed sincronizado y los dos iconos NCR desactivados en el ZIP/manifiesto draft; no se publicó.
- [KxCraft 1.0.24 — FTB Chunks y server list (2026-12-10)](distribution/KXCRAFT-1.0.24-FTB-SERVERLIST-CANDIDATE-20261210.md) — registro del ZIP de importación; para perfiles ya instalados, la migración se publicó posteriormente en Updater seq30.
- [Retiro de CMI 0.1.0-dev de Packwiz y servidor (2026-12-10)](distribution/KXCRAFT-CMI-0.1.0-DEV-REMOVAL-20261210.md) — 228 mods, manifiesto firmado secuencia 29; Pages verificado. JAR del servidor archivado con el mundo intacto; servidor dejado detenido.
- [Updater 1.0.7 — hotfix StrictMode/Packwiz, secuencia 28 (2026-12-10)](distribution/KXCRAFT-UPDATER-1.0.7-STRICTMODE-HOTFIX-20261210.md) — informe histórico anterior a secuencia 29; corrige `linkedFileHash`/`hash`, opcionales JSON y `$packBytes`; 23/23 suites PS5.1/PS7.
- [CMI — hotfix histórico del rango de Create: Radars (2026-12-10)](distribution/KXCRAFT-CMI-RADARS-RANGE-HOTFIX-20261210.md) — JAR parcheado y aplicado antes de que CMI fuera retirado; consultar el informe de retiro para el estado vigente.
- [KxCraft 1.0.24 — delta del servidor aplicado (2026-12-10)](distribution/KXCRAFT-1.0.24-SERVER-DELTA-APPLIED-20261210.md) — Create: Radars 5.1.3, Warium: Better Missiles y configuración Loconautics aplicados con respaldo; servidor dejado detenido.
- [Updater 1.0.7 Hotfix 1 — publicación y regresión real (2026-12-10)](distribution/KXCRAFT-UPDATER-1.0.7-HOTFIX1-20261210.md) — registro histórico de secuencias 25/26; supersedido por las secuencias 28 y 29.
- [Publicación coordinada KxCraft 1.0.24 / Updater 1.0.7 (2026-12-10)](distribution/KXCRAFT-UPDATER-1.0.7-PUBLICATION-20261210.md) — secuencias 24/3, MakeUp Ultra Fast 9.6, firmas y Pages verificados; pruebas runtime omitidas con autorización.
- [Updater 1.0.7 — informe previo del candidato, supersedido (2026-12-10)](../distribution-v1/private-update-manager/preparations/1.0.7-config-shader-snbt-private-20261210/candidate/reports/KXCRAFT-UPDATER-1.0.7-PRIVATE-CANDIDATE-20261210.md) — evidencia de preparación antes de la promoción.
- [KxCraft 1.0.24 — publicación de la release ZIP (2026-12-10)](distribution/KXCRAFT-1.0.24-PUBLICATION-20261210.md) — registro del ZIP existente; el estado vigente de Packwiz y Updater está en el informe coordinado anterior.

- [KxCraft Updater 1.0.6 — publicación y validación (2026-12-10)](distribution/KXCRAFT-UPDATER-1.0.6-PUBLICATION-20261210.md)
- [KxCraft 1.0.24 — Sable Long Range, schematics y Create: Radars 5.1.3 (2026-12-08)](../distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-SABLE-LONG-RANGE-CREATE-RADARS-20261208.md)
- [Ragdoll, Iris y Sable Cleanup — teclas del ZIP privado 1.0.24 (2026-12-07)](../distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KEYBINDINGS-RAGDOLL-IRIS-SABLE-CLEANUP-20261207.md)
- [Ctrl+H y estado de configuración del Updater (2026-12-10)](../distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KEYBINDINGS-CTRL-H-UPDATER-CONFIG-STATUS-20261210.md) — ZIP candidato actualizado; Updater 1.0.6 ya admite contenido selectivo firmado, pero options.txt existente se preserva.
- [Configuración FTB Chunks, Slate Chat y Tom's Simple Storage (2026-12-10)](../distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/CONFIG-FTBCHUNKS-SLATE-TOMS-STORAGE-20261210.md) — texto de coordenadas un poco mayor, recuperación del historial, estado vacío del manifiesto del Updater y límite de configuración de terminales.
- [DH 3.4.1, Slate clásico, Jade y avisos del candidato 1.0.24 (2026-12-10)](../distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-DH341-SLATE-JADE-ALERTS-20261210.md) — decisiones del candidato; las 11 operaciones se conservaron en contenido seq3/r2, sin validación runtime.
- [Manifiesto de contenido para KxCraft 1.0.24 (2026-12-10)](distribution/KXCRAFT-1.0.24-CONTENT-MANIFEST-PLAN-20261210.md) — plan inicial seq2/r1; la secuencia pública vigente es seq3/r2 e incluye el merge SNBT de FTB Chunks.
- [Interacciones sociales, Emotecraft y Simple Voice Chat (2026-12-06)](../distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/EMOTECRAFT-CHAT-WARNING-20261205.md)
- [Spark solo servidor y No Chat Reports solo en candidato cliente (2026-12-05)](../distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/SPARK-SERVER-NCR-CLIENT-CANDIDATE-20261205.md)

## Configuración operativa del servidor
- [Astral Realms — Starfall Crater desactivado (2026-12-07)](distribution/ASTRALREALMS-STARFALL-CRATER-DISABLED-20261207.md) — etiqueta de bioma vacía en el datapack ya habilitado; generación futura bloqueada al cargarlo, estructuras ya generadas intactas.
- [Limpieza de entidades Sable ajenas a maticana23 (2026-12-16)](distribution/KXCRAFT-SABLE-ENTITIES-CLEANUP-20261216.md) — cuatro subniveles de FranchoBro retirados; Maticana preservada; servidor detenido, sin respaldo.
- [Limpieza de subniveles Sable (2026-12-07)](../server/rollback/sable-sublevels-pre-cleanup-20261207-022513/SUBLEVEL-CLEANUP-REPORT.md) — se archivaron 435; el único subnivel activo es el protegido de maticana23. Servidor detenido.
- [Aviso de cambio de modo silenciado (2026-12-05)](distribution/GAMEMODE-FEEDBACK-SILENCED-20261205.md) — se conserva la aplicación de los tres modos; validación JSON PASS, falta verificar en runtime.
- [Restauración de lobby y creativo (2026-12-04)](distribution/LOBBY-CREATIVO-RESTORE-20261204.md) — informe de creación y arranque de ambos mundos vacíos; grupos de inventario separados y modos por mundo. Para el estado de hooks y proceso vigente, ver el informe de feedback del 2026-12-05.
- [Discovery retirado — referencia de structure set corregida (2026-12-02)](distribution/KXCRAFT-DISCOVERY-STRUCTURESET-CLEANUP-20261202.md) — se retiró la referencia obsoleta del datapack; mundo y subniveles Sable intactos; falta validar el próximo arranque.
- [Sable Ragdolls — ragdolls de mobs bloqueados (2026-12-01)](distribution/SABLE-MOB-RAGDOLLS-DISABLED-20261201.md) — blacklist persistente en las cuatro dimensiones existentes; los ragdolls de jugadores siguen habilitados; pendiente de confirmar la carga en el próximo arranque.
- [Worldborder de `world-normal` a 6.600 (2026-11-30)](distribution/WORLDBORDER-6600-20261130.md) — diámetro 6.600, centro conservado; nivel actualizado offline y servidor detenido.
- [Perfil aéreo más pasivo y distancias 18/12 (2026-11-30)](distribution/KXCRAFT-AERIAL-PASSIVITY-20261130.md) — topes AMBUSH, frecuencia Hostile Skies y seguimiento/renderizado Sable ajustados; servidor detenido, pendiente del próximo arranque.
- [Warium CE — ajuste de dispersión CIWS retirado (2026-11-30)](distribution/WARIUM-CIWS-SPREAD-TUNING-20261130.md) — se retiró tras el reporte del propietario sobre máquinas; causa no aislada.
- [Distancias de visión y simulación del servidor (2026-11-30)](distribution/SERVER-DISTANCES-20261130.md) — registro histórico 18/18, supersedido por el perfil actual 18/12.
- [Brutal Bosses — aparición muy escasa (2026-11-30)](distribution/BRUTAL-BOSSES-SPAWN-SCARCITY-20261130.md) — probabilidad por cofre elegible 30→5%; el cambio espera el próximo arranque.
- [SNF — diagnósticos silenciosos en el próximo arranque (2026-11-30)](distribution/SNF-DIAGNOSTICS-QUIET-START-20261130.md) — flag añadido a `user_jvm_args.txt` (fuente que consume `run.bat`); keep-alive UDP preservado; no se inició el servidor.

- [FarmCollisionless y aparición de Mutant Monsters (2026-11-29)](distribution/FARMCOLLISIONLESS-MUTANT-SPAWN-ADJUSTMENT-20261129.md) — altas de FarmCollisionless/Jsonate y aumento leve de pesos de aparición; sin validación runtime.
- [AMBUSH — límite global de apariciones naturales (2026-11-29)](distribution/KXCRAFT-AMBUSH-SPAWN-SCARCITY-20261129.md) — historial del tope blando global, ahora reducido a dos registros.
- [Encuentros aéreos y barco desaparecido (2026-11-28)](distribution/KXCRAFT-AERIAL-ENCOUNTER-TUNING-20261128.md) — ajustes previos de AMBUSH, Hostile Skies y Aeronautics Discovery.

- [KxCraft 1.0.21 — estado del candidato privado (2026-11-30)](../distribution-v1/private-update-manager/preparations/1.0.21-private-implementation-20261129/candidate/reports/KXCRAFT-1.0.21-IMPLEMENTATION-STATUS-20261130.md) — informe intermedio previo a publicación: More Mob Variants fue excluido; el NO-GO y “SNF sin fuente inmutable” describen ese staging, no el release final. La publicación final 1.0.21 incorporó SNF con URL raw fijada al commit `0c7c15ad3e95e1fde8df9baab60e56229f4133fa`; no acredita pruebas UDP de cliente.

## Distribución vigente
- Updater 1.0.7: manifiesto firmado vigente en secuencia 29; Packwiz 1.0.24/228, índice SHA-256 `d06971e5b0d7d02ab9a54165832d35479d6de019f48b1495119afc4b2382c766`; CMI está retirado del canal. Firma RSA y Pages verificados; ver el informe de retiro de CMI.
- [Updater 1.0.6 — publicación y validación (2026-12-10)](distribution/KXCRAFT-UPDATER-1.0.6-PUBLICATION-20261210.md) — secuencia firmada 22, bundle inmutable y Pages PASS; migración real desde el ZIP público 1.0.23, 228 mods verificados y llegada al menú. al momento del despliegue del Updater, luego supersedido por KxCraft 1.0.24.
- [Updater 1.0.6 — validación final integrada (2026-12-10)](../distribution-v1/private-update-manager/preparations/1.0.6-prelaunch-performance-private-20261209/candidate/reports/UPDATER-1.0.6-FINAL-VALIDATION-20261210.md) — ZIP privado 51.540 B; migración, reparación HTTPS, modo offline y métricas finalizados; Sol dio GO técnico.
- [Updater 1.0.5 Hotfix 1 — publicación (2026-12-09)](distribution/KXCRAFT-UPDATER-1.0.5-HOTFIX1-PUBLICATION-20261209.md) — secuencia 21 firmada, bundle inmutable fijado a commit, HTTPS/hash y Pages PASS; Packwiz 1.0.23/228 y Release latest del modpack sin cambios.
- [Updater 1.0.5 Hotfix 1 — pruebas del candidato](../distribution-v1/private-update-manager/preparations/1.0.5-hotfix1-transient-http-20261209/candidate/reports/UPDATER-1.0.5-HOTFIX1-VALIDATION-20261209.md) — 23/23 pruebas en PS 5.1 y 7; activación y Prism desechables PASS.
- [KxCraft Updater 1.0.5 — publicación y validación (2026-12-06)](distribution/KXCRAFT-UPDATER-1.0.5-PUBLICATION-20261206.md) — secuencia 20, bundle exacto fijado a commit inmutable, manifiesto de contenido vacío en secuencia 1; dos arranques desechables PASS, payloads no vacíos NOT TESTED.
- [Candidato privado 1.0.24 — Simple Voice Chat y resource packs (corte anterior, 2026-12-07)](../distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-VOICECHAT-RESOURCEPACK-REVIEW-20261207.md) — conserva el desglose original de configuraciones y resource packs antes de retirar VanillaTweaks/Flores; consultar la auditoría posterior para el ZIP vigente.
- [Candidato privado — alineación de Slate y JEI (2026-12-05)](../distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/SLATE-JEI-PROFILE-ALIGNMENT-20261205.md) — ZIP actualizado con el perfil Slate del candidato probado, orden JEI basado en KxCraft y traducciones Paxi; solo para nuevos perfiles, sin prueba visual.
- [Candidato privado — diseño de pantalla principal Slate (2026-12-05)](../distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/SLATE-HOME-SCREEN-DESIGN-20261205.md) — `minecraft.title.json` validado e incluido solo en el ZIP privado; no se tocó Prism ni se hizo prueba visual.
- [Candidato privado — primera iteración de traducciones, supersedida (2026-12-05)](../distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/FESTIVESKIES-SLATE-SPANISH-LOCALIZATION-20261205.md) — historial de la traducción Paxi antes de agregar la configuración de Slate y la alineación JEI.
- [KxCraft 1.0.23 — publicación (2026-12-05)](distribution/KXCRAFT-1.0.23-PUBLICATION-20261205.md) — Release `kxc-1.0.23` en `latest`; Packwiz 1.0.23/228, manifiesto RSA secuencia 18 y ZIP verificado. Pruebas funcionales omitidas por autorización.
- [KxCraft 1.0.23 — delta aplicado al servidor (2026-12-05)](distribution/KXCRAFT-1.0.23-SERVER-DELTA-APPLIED-20261205.md) — 16 entradas verificadas, tres retiros respaldados, datapacks instalados/habilitados en world-normal, Lobby Void preservado; servidor no iniciado después.
- [KxCraft 1.0.22 Hotfix 3 — retirada de AMBUSH y Aeronautics Discovery (2026-12-02)](distribution/KXCRAFT-1.0.22-HOTFIX3-PUBLICATION-20261202.md) — Release `kxc-1.0.22` en `latest`; Pages workflow 47015603423 SUCCESS, Packwiz 1.0.22/220, secuencia RSA 17 y delta Discovery aplicado al servidor detenido con backup verificado. No hubo arranque funcional.

- [KxCraft 1.0.22 Hotfix 2 — retirada de Manned Cannons (2026-12-02)](distribution/KXCRAFT-1.0.22-HOTFIX2-PUBLICATION-20261202.md) — Release `kxc-1.0.22` en `latest`; Pages workflow 47009867441 SUCCESS, Packwiz 1.0.22/222 y secuencia RSA 16. El JAR ya estaba archivado del servidor; no se inició ni se aplicó delta en esta publicación.

- [KxCraft 1.0.22 Hotfix — publicación y aplicación del delta (histórico, 2026-11-30)](distribution/KXCRAFT-1.0.22-HOTFIX-PUBLICATION-20261130.md) — Release anterior a Hotfix 2; Packwiz 1.0.22/223 y secuencia RSA 15. Packet Fixer salió; NoTimeOut volvió al servidor. Pruebas funcionales omitidas por autorización expresa.

- [KxCraft 1.0.22 — publicación original (2026-11-30)](distribution/KXCRAFT-1.0.22-PUBLICATION-20261130.md) — publicación inicial supersedida por el hotfix; conserva los detalles del ZIP y del delta original.

- [KxCraft 1.0.21 — publicación histórica (2026-11-30)](distribution/KXCRAFT-1.0.21-PUBLICATION-20261130.md) — release supersedida por 1.0.22; se conserva el detalle de esa entrega.

- [KxCraft 1.0.20 — publicación y aplicación del delta (2026-11-27)](distribution/KXCRAFT-1.0.20-PUBLICATION-20261127.md) — Release `kxc-1.0.20-final` en `latest`; Pages PASS, Packwiz 1.0.20/210 y manifiesto firmado secuencia 12. Tres altas del delta aplicadas con el servidor detenido; RadioFM ya estaba ausente y no se creó respaldo por instrucción del propietario.
- [KxCraft 1.0.19 — publicación de Packwiz/Pages y aplicación del delta (2026-11-27)](distribution/KXCRAFT-1.0.19-PUBLICATION-20261127.md) — Release `kxc-1.0.19-final` en `latest`; ZIP y Pages verificados, Packwiz 1.0.19/204, secuencia firmada 11 y delta de cuatro JAR aplicado con backup.

- [KxCraft 1.0.18 — publicación oficial y aplicación del delta (2026-11-26)](distribution/KXCRAFT-1.0.18-PUBLICATION-20261126.md) — Release `kxc-1.0.18-final` en `latest`, ZIP/Pages/Packwiz 198 y secuencia firmada 10 verificados; delta aplicado al servidor detenido con backup.
- [KxCraft 1.0.17 — publicación oficial y regeneración del mundo (2026-11-25)](distribution/KXCRAFT-1.0.17-PUBLICATION-20261125.md) — release y ZIP verificados, Packwiz 192/192, manifiesto firmado secuencia 9, Pages PASS y mundo regenerado con la seed anterior.
- [Conciliación del inventario de servidor KxCraft 1.0.16 (2026-11-25)](distribution/KXCRAFT-INVENTORY-RECONCILIATION-20261125.md) — diferencia exacta entre 197/195/193 JAR, hashes y auditoría estática de dependencias.

- [KxCraft 1.0.16 — publicación final (2026-11-24)](distribution/KXCRAFT-1.0.16-PUBLICATION-20261124.md) — release `kxc-1.0.16-final` en `latest`, commit `a027529521d840eac28a8795bb962d4bb0609e1f`, Pages PASS, Packwiz 200/200 y manifiesto firmado secuencia 8.
- [KxCraft 1.0.15 Hotfix 1 — Bootstrap, Pre-Launch y configuraciones (publicado, 2026-11-24)](distribution/KXCRAFT-1.0.15-HOTFIX1-BOOTSTRAP-PRELAUNCH-20261124.md) — ZIP `latest` verificado; commit `21a2f6079d0ac0728a424ee4ea25863131dd97c7`, Pages PASS, Packwiz 1.0.15/201 y secuencia firmada 7 sin cambios.
- [Primera corrección QSettings de Pre-Launch (candidato supersedido, 2026-11-24)](distribution/KXCRAFT-1.0.15-PRELAUNCH-QSETTINGS-CORRECTION-20261124.md) — histórico del ZIP intermedio que aún contenía el Bootstrap de canal antiguo.
- [Updater 1.0.5 — resolución prepublicación histórica (supersedida, 2026-12-06)](../distribution-v1/private-update-manager/preparations/KxCraft-Updater-1.0.5-selective-content-private-20261206/candidate/reports/UPDATER-1.0.5-FINAL-RESOLUTION-20261206.md) — corte anterior a la autorización final; no representa el estado publicado.
- [Updater 1.0.5 — procedimiento escalonado de publicación (ejecutado, 2026-12-06)](../distribution-v1/private-update-manager/preparations/KxCraft-Updater-1.0.5-selective-content-private-20261206/candidate/reports/UPDATER-1.0.5-PRODUCTION-PROCEDURE-20261206.md) — secuencia 20 publicada; manifiesto de contenido secuencia 1 vacío; transición y arranques desechables verificados.
- [Updater 1.0.5 — validación previa histórica (supersedida)](../distribution-v1/private-update-manager/preparations/KxCraft-Updater-1.0.5-selective-content-private-20261206/candidate/reports/UPDATER-1.0.5-FINAL-VALIDATION-20261206.md) — archivo preservado como etapa anterior; consultar el cierre final para el estado vigente.
- [KxCraft 1.0.13 — Updater 1.0.4 y secuencia 6 publicados (2026-11-24)](distribution/KXCRAFT-UPDATER-1.0.4-HOTFIX-PUBLICATION-20261124.md) — corrección estricta de `mediafilez.forgecdn.net`, prueba aislada 202/202, firma RSA y workflow Pages verificados.
- [KxCraft 1.0.13 — Updater 1.0.3 hotfix bloqueado antes de Packwiz (2026-11-23)](distribution/KXCRAFT-UPDATER-1.0.3-HOTFIX-20261123.md) — bundle inmutable publicado y GitHub URL policy validada; la instalación completa se detiene en el host existente `mediafilez.forgecdn.net`; secuencia pública 5 intacta.
- [KxCraft 1.0.12 Hotfix 1 — publicación (2026-11-23)](distribution/KXCRAFT-1.0.12-HOTFIX1-PUBLICATION-20261123.md) — ZIP, latest y página de importación URL publicados; canal `KxCraft` 1.0.12/201 sin cambios.
- [Distribución única KxCraft — corte histórico (2026-11-19)](distribution/KXCRAFT-SINGLE-DISTRIBUTION-20261119.md) — estado del artefacto 1.0.9 en esa fecha; no usar sus rutas antiguas como configuración vigente.
- [Publicación KxCraft 1.0.9](distribution/KXCRAFT-1.0.9-PUBLICATION-20261119.md) — historial del Release remoto anterior, con sus assets intactos.
- [Respaldo de la clave de firma](distribution/UPDATER-SIGNING-KEY-BACKUP.md) — estado DPAPI y procedimiento offline pendiente.
- Estado de publicación original 1.0.24: el ZIP de 510.664.955 bytes conserva SHA-256 `aa124b24a4c7e23bbd4bf7af94913e94a63371ab89a894f30325f37fbb0d56ce`. Ese informe registra Packwiz 229/Updater seq23 al momento de la publicación; posteriormente se aplicó el delta del servidor y se retiró CMI mediante Packwiz seq29. Para el estado vigente, consultar el informe de retiro de CMI.

## Schematics

- [Tienda sincronizada con el candidato privado 1.0.10 (2026-11-21)](distribution/PUBLIC-SCHEMATICS-1.0.10-CANDIDATE-20261121.md) — se añadieron CRX-450 y V4NT0 Loconautics; Doppelstockwagen V3 se excluyó por requerir Create Train Utilities.

## Sitio

- [Catálogo público local reconciliado con la selección actual (2026-12-03)](distribution/KXCRAFT-PUBLIC-CATALOG-RECONCILIATION-20261203.md) — 100 fichas, categorías reordenadas, iconos completos; Camera Mod y Create cobblestone se ocultaron a pedido, aunque el inventario y log local aún los registran.
- [Reconciliación local de la página de instalación (2026-11-21)](distribution/PUBLIC-INSTALLER-SOURCE-RECONCILIATION-20261121.md) — se retiraron Lite, Full y migrador de la plantilla local para alinearla con la distribución única publicada.

## Candidato privado
- [Updater 1.0.6 — bloqueo integrado histórico (2026-12-09)](../distribution-v1/private-update-manager/preparations/1.0.6-prelaunch-performance-private-20261209/candidate/reports/UPDATER-1.0.6-INTEGRATED-VALIDATION-20261209.md) — NO-GO previo, supersedido por la validación final del 2026-12-10.
- [KxCraft 1.0.24 — retiro privado de YARL (2026-12-07)](../distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/YARL-REMOVAL-20261207.md) — registro previo a la publicación; YARL está retirado del canal público 1.0.24.
- [KxCraft 1.0.24 — Iris y guardado inicial de YARL (2026-12-07)](../distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/IRIS-YARL-FIRST-START-20261207.md) — diagnóstico, corrección y fixture JVM con el JAR real; arranque limpio del ZIP corregido pendiente.
- [KxCraft 1.0.24 — Slate, DH, Iris F9 e historial de chat (2026-12-07)](../distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-RESOURCEPACK-CONFIG-AUDIT-20261207.md) — identidad Slate y DH 3.4.0 confirmados por el propietario; F9 y desactivación del historial local sembrados en el ZIP privado.
- [KxCraft 1.0.24 — auditoría anterior a los ajustes de Prism Candidate (2026-12-07)](../distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-RESOURCEPACK-CONFIG-AUDIT-20261207.md) — corte anterior a restaurar el pack Paxi y sembrar seis archivos DH; ver el addendum más reciente en el mismo informe.
- [KxCraft 1.0.24 — DH 3.3.3 y mensajes Warium en español (corte histórico, 2026-12-07)](../distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-DH-WARIUM-UPDATE-20261207.md) — rollback de DH supersedido por la corrección posterior a 3.4.0 indicada arriba; conserva la traducción de nueve claves de muerte Warium. Sin runtime ni publicación.
- [KxCraft 1.0.24 — consolidación privada (2026-12-07)](../distribution-v1/private-update-manager/preparations/1.0.24-slate-noreports-private-20261207/candidate/reports/KXCRAFT-1.0.24-CANDIDATE-CONSOLIDATION-20261207.md) — corte de preparación anterior al release; consultar el informe de publicación y el estado vigente para el canal actual.
- [Emotecraft y aviso de chat no verificado (2026-12-05)](../distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/EMOTECRAFT-CHAT-WARNING-20261205.md) — rueda de Emotecraft en P, Social Interactions preservado en N; aviso explicado por modo offline y No Chat Reports pendiente por su efecto en firmas/reportabilidad.
- [Slate — modo de desarrollo desactivado en el ZIP candidato (2026-12-05)](../distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/SLATE-DEVELOPMENT-MODE-FIX-20261205.md) — `devMode=false`, `devGrid=false`; conserva setup de Slate, JEI, traducciones y diseño personalizado; validación estática, sin arranque de Minecraft.
- [Limpieza de configuraciones huérfanas del candidato privado (2026-12-05)](../distribution-v1/private-update-manager/preparations/1.0.23-localization-private-20261205/candidate/reports/ORPHAN-CONFIG-CLEANUP-20261205.md) — 14 archivos archivados con hashes y reversión; el ZIP perdió solo la configuración cliente de Create: Submarine y preserva Slate, JEI y traducciones. Documenta la referencia obsoleta de Portable Hole en `packwiz-client/` local.
- [KxCraft 1.0.23 — validación runtime parcial (2026-12-05)](../distribution-v1/private-update-manager/preparations/1.0.23-steel-unification-20261203/candidate/reports/KXCRAFT-1.0.23-RUNTIME-VALIDATION-20261205.md) — arranque/reload/reinicio aislados y filtros de acero PASS; tag de uranio probado tras reload; Packwiz sin drift; máquinas, cliente/JEI, persistencia y ruta automática del datapack pendientes, NO-GO.
- [KxCraft 1.0.23 — compatibilidad estática de Raw Uranium (2026-12-05)](../distribution-v1/private-update-manager/preparations/1.0.23-steel-unification-20261203/candidate/reports/KXCRAFT-1.0.23-RAW-URANIUM-COMPATIBILITY-20261205.md) — informe estático anterior al runtime; conserva el análisis de IDs, recetas, worldgen y drops. El estado actual de pruebas está en el informe runtime consolidado arriba.
- [KxCraft 1.0.23 — rectificación de la unificación siderúrgica (2026-12-04)](../distribution-v1/private-update-manager/preparations/1.0.23-steel-unification-20261203/candidate/reports/KXCRAFT-1.0.23-STEEL-RECTIFICATION-20261204.md) — filtro runtime efectivo en startup/reload/reinicio; dos rutas primarias retiradas; validación funcional de máquinas y mundo existente pendiente, NO-GO.
- [KxCraft 1.0.23 — cierre runtime inicial de acero (histórico, 2026-12-04)](../distribution-v1/private-update-manager/preparations/1.0.23-steel-unification-20261203/candidate/reports/KXCRAFT-1.0.23-STEEL-RUNTIME-CLOSURE-20261204.md) — conserva la evidencia del defecto antes de la rectificación; supersedido como estado actual.
- [KxCraft 1.0.23 — retiro de Portable Hole (2026-12-04)](../distribution-v1/private-update-manager/preparations/1.0.23-steel-unification-20261203/candidate/reports/PORTABLE-HOLE-REMOVAL-20261204.md) — retiro privado de Packwiz y del delta; 220 mods cliente, 211 JAR objetivo servidor, validador 54/54; no aplicado al servidor.
- [KxCraft 1.0.23 — validación del candidato y Distant Horizons 3.4.0 (2026-12-03)](../distribution-v1/private-update-manager/preparations/1.0.23-steel-unification-20261203/candidate/reports/KXCRAFT-1.0.23-RUNTIME-VALIDATION-SUPPLEMENT-20261203.md) — 221 mods cliente, 212 JAR servidor; 48 aserciones estáticas, smoke test Packwiz y arranque técnico aislado PASS; unificación de acero y shaders aún no validados, dictamen NO-GO.
- [KxCraft 1.0.22 — snapshot del candidato publicado (2026-11-30)](../distribution-v1/private-update-manager/preparations/1.0.22-astral-dh-restoration-20261130/candidate/reports/KXCRAFT-1.0.22-CANDIDATE-STATUS-20261130.md) — instantánea del candidato; publicación final en `distribution/KXCRAFT-1.0.22-PUBLICATION-20261130.md`.
- [Informe estático previo a publicación de KxCraft 1.0.20](../distribution-v1/private-update-manager/preparations/1.0.20-expanded-content-20261127/candidate/reports/KXCRAFT-1.0.20-STATIC-CANDIDATE-20261127.md) — 210 mods cliente, 197 JAR oficiales + Chunky; siete altas y RadioFM retirado; 32 aserciones estáticas PASS. Sin pruebas runtime.


- [KxCraft 1.0.19 — candidato privado (2026-11-27)](../distribution-v1/private-update-manager/preparations/1.0.19-additions-20261127/candidate/reports/KXCRAFT-1.0.19-STATIC-CANDIDATE-20261127.md) — 204 mods cliente, 195 JAR oficiales de servidor + Chunky; seis altas aprobadas, dependencias exactas revisadas, 329 schematics preservados; manifiesto candidato seq. 11 sin firmar, validación estática PASS, sin publicación ni runtime.
- [KxCraft 1.0.18 — candidato privado (2026-11-25)](../distribution-v1/private-update-manager/preparations/1.0.18-mod-restoration-20261125/candidate/reports/KXCRAFT-1.0.18-CANDIDATE-STATUS-20261125.md) — 198 mods cliente, 191 JAR oficiales + Chunky; SVC y Sable Ragdoll Corpse reintroducidos; seis altas netas y Corpse convencional sustituido; 329 schematics preservados; estático PASS, sin runtime/publicación.

- [KxCraft 1.0.17 — actualización final del candidato (2026-11-25)](../distribution-v1/private-update-manager/preparations/1.0.17-mod-removals-corpse-hold-20261125/candidate/reports/KXCRAFT-1.0.17-FINAL-UPDATE-20261125.md) — 193 mods cliente, 186 JAR oficiales + Chunky; Corpse y Create Aeronautics: Compatibility incluidos; Loconautics configurado solo en el candidato; 27 verificaciones estáticas; sin runtime ni publicación.
- [Estado detallado del candidato 1.0.17](../distribution-v1/private-update-manager/preparations/1.0.17-mod-removals-corpse-hold-20261125/candidate/reports/KXCRAFT-1.0.17-CANDIDATE-STATUS.md).
- [Auditoría de Compatibility](../distribution-v1/private-update-manager/preparations/1.0.17-mod-removals-corpse-hold-20261125/candidate/reports/CREATE-AERONAUTICS-COMPATIBILITY-AUDIT.md), [coexistencia de Loconautics](../distribution-v1/private-update-manager/preparations/1.0.17-mod-removals-corpse-hold-20261125/candidate/reports/LOCONAUTICS-COEXISTENCE-AUDIT.md) y [rendimiento físico de Sable](../distribution-v1/private-update-manager/preparations/1.0.17-mod-removals-corpse-hold-20261125/candidate/reports/SABLE-PHYSICS-PERFORMANCE.md).
- [Bloqueo al fijar CMI por HTTPS (2026-11-23)](../distribution-v1/private-update-manager/preparations/1.0.12-four-mods-20261123/candidate/CMI-HTTPS-PIN-BLOCKED-20261123.md) — registro histórico; resuelto al publicar el binario inmutable en `8059b7e8c502a64c8e106cc054913b6b222e9c43`.
- [Estado de KxCraft 1.0.12 — 2026-11-23](../distribution-v1/private-update-manager/preparations/1.0.12-four-mods-20261123/candidate/CANDIDATE-STATUS.md) — publicación Hotfix 1 completada; FTB Quests sigue excluido y Security Breach no tiene validación runtime.
- [Inventario completo 1.0.12](../distribution-v1/private-update-manager/preparations/1.0.12-four-mods-20261123/candidate/records/final-inventory.json) — lista y hashes de cliente y servidor simulado.
- [Estado de Packwiz 1.0.10 (2026-11-21)](distribution/PACKWIZ-1.0.10-CANDIDATE-STATUS-20261121.md) — READY técnico con 198 archivos, pero publicación en HOLD por la licencia de Ship Manager.
## Procedimientos

- procedures/ADD-MOD.md — incorporar un mod sin confundir instalación local con redistribución.
- procedures/UPDATE-MOD.md — actualizar un binario con versión/hash y lados acreditados.
- procedures/REMOVE-MOD.md — retiro controlado, dependencias y conservación recuperable.
- procedures/UPDATE-SITE.md — actualizar y generar directamente el único directorio activo `web/public/`.
- procedures/BUILD-KXCRAFT-PACKAGE.md — generar y verificar el único `KxCraft.zip`, y ordenar una publicación posterior sin mezclar staging privado.
- procedures/PREPARE-PUBLICATION.md — archivo histórico; no ejecutar sus instrucciones antiguas.

## Proyectos fuente personalizados

- [README de `_custom_mods/`](../_custom_mods/README.md) — ubicación y estado de los proyectos fuente propios.
- [SuperChunk AC-03 — cobertura GPU Terralith (2026-11-24)](../_custom_mods/SuperChunk-CBC/analysis/AC-03-TERRALITH-GPU-COVERAGE-20261124.md) — análisis de expansión OpenCL, comprobación del JAR instalado, diseño de segmentación y Chunky adaptativo; sin validación runtime ni aumento de cobertura acreditado.
- [SuperChunk AC-03B — recuperación de expansión GPU (2026-11-24)](../_custom_mods/SuperChunk-CBC/analysis/AC-03B-GPU-COMPILER-EXPANSION-RECOVERY-20261124.md) — capturador opcional de AST rechazados y prototipo IR JVM/OpenCL; verificación sintética PASS, sin cobertura Terralith ni instalación.
- [SuperChunk AC-03C — captura real de workload Terralith (2026-11-24)](../_custom_mods/SuperChunk-CBC/analysis/AC-03C-TERRALITH-REAL-WORKLOAD-CAPTURE-20261124.md) — seis bundles, dos AST únicos; candidato .215 alcanzó `Done` en NeoForge .265; harness replay offline disponible, sin referencias CPU/cache y sin evidencia de aceleración de densidad.
- [SuperChunk AC-03D — evaluador compacto de splines OpenCL (2026-11-24)](../_custom_mods/SuperChunk-CBC/analysis/AC-03D-COMPACT-SPLINE-OPENCL-20261124.md) — grafo spline Terralith de 103 nodos con paridad bit a bit para entradas sintéticas en JVM/OpenCL; aún no integra coordenadas AST ni worldgen.
- [SuperChunk AC-03E — evaluador compacto OpenCL de coordenadas de ruido (2026-11-24)](../_custom_mods/SuperChunk-CBC/analysis/AC-03E-COMPACT-NOISE-COORDINATES-OPENCL-20261124.md) — 14 coordenadas de la captura Terralith y spline encadenados en FP64 con paridad uncached en lotes sintéticos; prototipo híbrido, sin integración worldgen ni evidencia de chunks/s.
- [SuperChunk AC-03F — evaluación integral del AST Terralith en OpenCL (2026-11-24)](../_custom_mods/SuperChunk-CBC/analysis/AC-03F-COMPACT-FULL-TERRALITH-AST-OPENCL-20261124.md) — 60 expresiones canonicalizadas, 51 despachos, AST completo comparado bit a bit en modo uncached y probe corregido; no está integrado a worldgen ni acredita chunks/s.
- [SuperChunk AC-03G — splines fusionadas y referencias CPU/cache (2026-11-24)](../_custom_mods/SuperChunk-CBC/analysis/AC-03G-TERRALITH-FUSED-SPLINES-CPU-REFERENCES-20261124.md) — la cadena diagnóstica baja de 51 a 19 dispatches; probe FP64 residente/end-to-end y capturador CPU/cache opcional, aún sin integración worldgen ni paridad de terreno.
- [Ordenamiento del checkout (2026-11-16)](distribution/CHECKOUT-HOUSEKEEPING-20261116.md) — movimientos a `_custom_mods/` y `_desechos/`.

## Distribución
- [Catálogo privado conciliado con KxCraft 1.0.22 Hotfix 3 (2026-12-03)](distribution/PRIVATE-CATALOG-RECONCILIATION-20261203.md) — 220 mods cliente, 210 JAR servidor y una sola página HTML canónica en la raíz.
- [Sistema autoactualizable 1.0.9 — historial de implementación (2026-11-19)](distribution/KXCRAFT-SELF-UPDATER-1.0.9-20261119.md) — Bootstrap firmado y Updater versionado; sus referencias al migrador y Full/Lite son históricas.
- [Verificación de seguridad previa a publicación 1.0.9 (2026-11-19)](distribution/KXCRAFT-1.0.9-PREPUBLICATION-SAFETY-20261119.md) — preflight de identidad de JAR antes de Packwiz PASS; autoupdate del helper desde 1.0.8 bloqueado; sin publicación.
- [Retirada segura de mods administrados con Packwiz (2026-11-19)](distribution/PACKWIZ-MANAGED-REMOVAL-20261119.md) — análisis de Packwiz v0.5.14, estado hash-aware independiente, fallos de borrado fail-closed/reintentables y compatibilidad Full/Lite; pruebas PS 5.1/7. No se retiró ningún mod de 1.0.9 ni se publicó.
- [Candidato privado Packwiz 1.0.9 ampliado (2026-11-19)](distribution/PACKWIZ-1.0.9-EXPANDED-LOCAL-20261119.md) — 12 altas sobre 1.0.8, perfil Prism cliente de 195 JAR y servidor de 191; candidato privado validado, sin publicación.
- [Instalación local Packwiz 1.0.9 (2026-11-19)](distribution/PACKWIZ-1.0.9-LOCAL-INSTALL-20261119.md) — seis mods instalados en cliente y servidor local; el canal remoto sigue en 1.0.8, sin publicación.

- [Candidato Packwiz 1.0.9 (2026-11-19)](distribution/PACKWIZ-1.0.9-CANDIDATE-20261119.md) — seis altas verificadas; 189/189 metafiles y fuentes; privado, sin instalación ni publicación.

- [Catálogo privado reconciliado con Packwiz 1.0.8 — 2026-11-18](distribution/PRIVATE-CATALOG-RECONCILIATION-20261118.md) — 206 IDs y 362 ubicaciones de JAR de los inventarios Prism/servidor; siete altas y tres registros obsoletos retirados; HTML raíz y dist idénticos.
- [Packwiz 1.0.8 y catálogo publicado (2026-11-18)](distribution/PACKWIZ-1.0.8-PUBLIC-SITE-20261118.md) — AeroClaims retirado, seis mods añadidos, catálogos interno/público sincronizados y Pages desplegado.
- [Packwiz 1.0.7 publicada y FTB configurado (2026-11-18)](distribution/PACKWIZ-1.0.7-PUBLICATION-20261118.md) — seis altas, 178 entradas, verificación remota, configuración AeroClaims para FTB y corrección del catálogo privado.
- [Packwiz 1.0.6 y Copycats+ Additions (2026-11-18)](distribution/PACKWIZ-1.0.6-COPYCATS-PLUS-ADDITIONS-20261118.md) — ocho altas publicadas, incluida la compatibilidad con Copycats+ 3.0.9; el HTML permanece intacto.
- [Retiro de Paraglider y Packwiz 1.0.5 (2026-11-18)](distribution/REMOVE-PARAGLIDER-UPDATE-20261118.md) — Gliders se conserva; canal remoto actualizado y catálogo solo local.
- [Sitio público: portada, catálogo y Schematics separados (2026-11-18)](distribution/PUBLIC-SITE-PAGES-20261118.md) — `index.html` muestra la guía y tres tarjetas visuales; `mods.html` y `schematics.html` son páginas independientes. Build local, sin publicación.
- [Catálogo público e interno simplificados (2026-11-17)](distribution/PUBLIC-MOD-EXCLUSIONS-AND-UI-20261117.md) — se quitó la intro y la etiqueta de lado de instalación; dos capturas oficiales añadidas y lista exacta de 92 registros técnicos sin ficha pública. Catálogo interno limitado a mods; cambios locales, sin publicar.
- [Web pública: instalación y media local (2026-11-17)](distribution/PUBLIC-SITE-MEDIA-AND-INSTALL-20261117.md) — informe histórico de videos, iconos y paneles; la sección de experiencia descrita allí se retiró en el ciclo posterior.
- [Web local: retirada de “Construí tu mundo” y paridad visual inicial del instalador (2026-11-17)](distribution/PUBLIC-SITE-INSTALL-MATCH-20261117.md) — informe histórico, luego reemplazado por la simplificación de la página interna; el sitio ahora tiene siete archivos y no se publicó.
- [Sitio local: videos, iconos, panel de instalación y exclusión de Magnum Torch (2026-11-17)](distribution/PUBLIC-SITE-MEDIA-AND-INSTALL-20261117.md) — 94 fichas both-side, instalación en dos paneles, sección de experiencia; Magnum se oculta siguiendo la indicación del propietario y su discrepancia con Packwiz 1.0.4 queda abierta. Sin publicación.
- [Sitio local: Schematics independiente y catálogo only both-side (2026-11-17)](distribution/PUBLIC-SITE-BOTH-SIDE-SCHEMATICS-20261117.md) — Schematics en página separada; catálogo local actualizado con 95 mods que cumplen presencia cliente/servidor y evidencia both-side; sin publicación.
- [Emotecraft: 15 gestos secundarios, 23 favoritos en la rueda y ZIPs locales actualizados (2026-11-17)](distribution/EMOTECRAFT-SECONDARY-EMOTES-20261117.md) — selección CC0 fijada a commit, 23 gestos en tres páginas favoritas, perfil Prism y ZIP completo/Lite actualizados localmente; Packwiz/GitHub/servidor sin cambios.
- [Selección inicial de Emotecraft y sección Schematics (2026-11-17)](distribution/EMOTES-SCHEMATICS-LOCAL-20261117.md) — antecedente de la selección inicial de ocho emotes CC0 y de la sección web local; la ampliación a 23 y los ZIP actuales están en el informe nuevo.
- [Publicación CBC Camera Null Fix 0.1.1 y Packwiz 1.0.4 (2026-11-17)](distribution/CBC-CAMERA-NULL-FIX-1.0.4-PUBLICATION-20261117.md) — canal Packwiz publicado; ZIPs locales actualizados; catálogo preparado pero Pages bloqueado por permiso 403 del conector.
- [Semilla inicial Distant Horizons y posición Jade (2026-11-17)](distribution/DH-JADE-INITIAL-SEED-20261117.md) — claves runtime/derivada, SQLite consistente, Jade arriba a la izquierda, política copy-if-absent y hashes finales de los ZIP completo/Lite.
- [Actualización oficial del modpack (2026-11-17)](distribution/OFFICIAL-PACK-UPDATE-20261117.md) — estado al corte anterior de Packwiz 1.0.3, MarkData Fix e I'm Fast; el estado más reciente de los ZIP y DH está en el addendum de semilla DH/Jade.

- [distribution/CUSTOMNPCS-MARKDATA-FIX-20261116.md](distribution/CUSTOMNPCS-MARKDATA-FIX-20261116.md) — diagnóstico de la CME, alcance del addon, evidencia ASM/JVM y de aplicación Mixin runtime aislada, hash del candidato y límites pendientes; no instalado.
- [distribution/CUSTOMNPCS-MARKDATA-LOCAL-TEST-20261116.md](distribution/CUSTOMNPCS-MARKDATA-LOCAL-TEST-20261116.md) — estado de las copias locales autorizadas y pasos pendientes para la prueba manual de vuelo/generación.
- distribution/DIRECTAUTH-LAST-LOCATION-20261116.md — causa y corrección compilada para dejar al jugador en su última ubicación durante y después de autenticarse; el candidato queda pendiente de aplicar porque el servidor está activo.
- distribution/PUBLIC-CATALOG-UPDATE-20261116.md — fuente web local con 112 fichas, seis mods añadidos, Carry On retirado, inventario cliente v2 y validaciones; pendiente despliegue.
- ../tools/capture_public_gameplay_inventory.ps1 — crea el inventario v2 del catálogo desde Packwiz 1.0.2 y exige coincidencia exacta con el perfil cliente.
- distribution/ADD-MODS-20261116.md — seis mods añadidos al perfil fuente, servidor y canal Packwiz 1.0.2; conteo reconciliado y estado sin prueba runtime.
- distribution/REMOVE-CARRYON-UPDATE-20261116.md — Packwiz 1.0.1 publicado con Carry On retirado, estado del perfil personal y evidencia del último stop/SuperChunk.
- distribution/LITE-SERVERS-GUISCALE-DH-20261116.md — servidor `mc.kabbix.com` en el ZIP, GUI scale 3 y estado/alcance de Distant Horizons.
- distribution/LITE-QUIET-CHAT-NOTICES-20261115.md — corrección de avisos AnalogLib, Create Avionics y CustomNPCs en Lite; registra qué falta aplicar al perfil abierto.
- distribution/KXCRAFT-LITE-INITIAL-INSTALL-20261115.md — ZIP Lite privado, primera instalación de 158/158 desde cero, hash final y límites de runtime.
- distribution/LITE-SUPPRESS-COSMONAUTICS-AND-ACCESSIBILITY-20261115.md — ajustes para suprimir el aviso Cosmonautics y el onboarding de accesibilidad/narrador en instalaciones nuevas.
- ../tools/distribution/Build-KxCraftSelfUpdatingPackages.ps1 — generador único de `KxCraft.zip`, sin JAR de mods, con Bootstrap firmado y Packwiz.
- ../tools/distribution/Update-KxCraftManagedHelper.ps1 — reemplazo atómico y verificado del helper dentro de `KxCraft.zip`.
- ../tools/distribution/Test-PrivateSeedPowerShell51.ps1 y Test-KxCraftCorruptModQuarantine.ps1 — pruebas PS 5.1 de proceso/Java y reparación segura de JAR corruptos.
- ../tools/distribution/Test-Private3PlayerPackwizUpdates.ps1 — regresión de actualizaciones Packwiz y preservación de archivos personales.
- distribution/UPDATE-MANAGER.md — menú PowerShell 5.1 para revisar, preparar y publicar cambios Packwiz con fuentes/hash y rollback.

- distribution/DISTRIBUTION-V1-COPYCATS-FINAL-20261115.md — cierre vigente: Copycats+ exacto publicado, canal Packwiz 158/158 PUBLISHED y ZIP privado final verificado.
- distribution/PRELAUNCH-LASTEXITCODE-FIX-20261115.md — corrección del prelaunch para Windows PowerShell 5.1, ejecución efectiva verificada y hash del ZIP privado corregido.
- distribution/PRELAUNCH-INSTJAVA-FALLBACK-20261115.md — corrección del prelaunch cuando Prism proporciona una carpeta en `INST_JAVA`; incluye verificación PowerShell 5.1 y ZIP actualizado.
- distribution/PRIVATE-INITIAL-MAP-CONFIG-SEED-20261115.md — informe histórico del ZIP con 20 tiles FTB y tres configs; la exclusión DH fue supersedida parcialmente por el registro de sesión runtime y el snapshot seed-only del 2026-11-17.
- distribution/PRIVATE-FIRST-RUN-QUIET-DEFAULTS-20261115.md — opciones en español/Quake Pro, avisos iniciales de AnalogLib/Vista/Aeronautics Camera Sync y diagnóstico del registry de Analog Audio.
- distribution/PRIVATE-3PLAYERS-AUTOUPDATE-CLOSURE-20261115.md — informe histórico supersedido: describe el candidato 154/158 anterior a la resolución de Copycats y la publicación del snapshot.
- ../tools/distribution/prepare_private_update_sources.ps1; ../tools/distribution/Test-PackwizDirectOfficialSources.ps1 — herramientas del candidato histórico 154/158; no usarlas para regenerar el canal vigente.
- ../tools/distribution/Test-PrivateUpdateSourcePolicy.ps1 — regresiones de URL inmutable y fail-closed para GitHub raw, Modrinth CDN y CurseForge CDN.


- distribution/PRIVATE-3PLAYERS-INSTANCE-20261114.md — ZIP privado completo de Prism para tres jugadores; no publicado.
- ../tools/distribution/Test-FullClientPackwizLoopback.ps1 — prueba temporal de instalación de los 158 JAR del perfil con Packwiz bootstrap, hashes, repetición incremental y conservación de archivos personales.
- distribution/ARCHITECTURE.md — arquitectura vigente de un repositorio `Francho2002/kxcraft`, Pages solo desde `site/`, binarios raw desde `binaries/mods/`, Packwiz y Prism.
- ../distribution-v1/second-binary-batch-review-20261114/SECOND-BATCH-REPORT.md — candidato privado del segundo lote: 28 READY, 49 PENDING y 10 BLOCKED de las 87 filas revisadas; no autoriza publicación.
- distribution/DISTRIBUTION-V1-UNIFIED-REPOSITORY-20261114.md — implementación, exclusiones confirmadas, workflow, gate y validaciones del repositorio unificado; informe vigente.
- distribution/DISTRIBUTION-V1-FIRST-BINARY-BATCH-20261114.md — lote privado de 16 JAR autorizados condicionalmente por licencia, cotejados con el perfil actual; pendiente aprobación explícita de publicación.
- distribution/DISTRIBUTION-V1-RECONCILIATION-20261114.md — baseline actual 160/160, diferencias, 158 metafiles, recursos y gates; evidencia de inventario, con notas supersedidas identificadas.
- distribution/DISTRIBUTION-V1-GITHUB-PUBLISHING-20261114.md — discrepancia de SHA de CMI, revisión anterior de lados y pipeline privado; conservar como evidencia histórica.
- distribution/DISTRIBUTION-V1-CLOSURE-20261114.md — cierre técnico previo a la reconciliación; conservar como evidencia histórica.
- distribution/DISTRIBUTION-V1-IMPLEMENTATION-REPORT.md — artefactos, hashes, verificaciones y bloqueos del candidato privado actual.
- distribution/PUBLIC-SITE-PUBLICATION-STATUS-20261114.md — publicación completada en GitHub Pages, verificación HTTP y límites pendientes de inspección visual.
- ../tools/distribution/reconcile_packwiz_client.ps1 y verify_reconciled_packwiz.ps1 — regeneración/verificación desde el baseline actual del perfil.
- ../_desechos/legacy-distribution-docs-20261116/DISTRIBUTION-INSTALLER.md — diseño anterior del updater, archivado.
- ../_desechos/legacy-distribution-docs-20261116/DISTRIBUTION-CANDIDATE-STATUS.md — estado viejo del staging, archivado.
- ../_desechos/legacy-distribution-docs-20261116/DISTRIBUTION-READINESS.md — auditoría histórica por archivo/licencia.
- ../_desechos/legacy-distribution-docs-20261116/DISTRIBUTION-SOURCES-22.md — investigación histórica de 22 JAR pendientes.
- ../CONFIG-SYNC-REPORT.md — allowlist de configuración y preferencias.

- [distribution/PACKWIZ-1.0.7-CREATE-ADDONS-CANDIDATE-20261118.md](distribution/PACKWIZ-1.0.7-CREATE-ADDONS-CANDIDATE-20261118.md) — revisión histórica de la candidata previa a configurar FTB y publicar.
- [distribution/MODPACK-SETTINGS-WORLDGEN-20261118.md](distribution/MODPACK-SETTINGS-WORLDGEN-20261118.md) — cambios locales de worldgen, borde, JEI, Distant Horizons y auditorías abiertas; no publicado.

## Decisiones

- decisions/0001-site-source-and-catalog-map.md — fuente y correspondencias del catálogo técnico histórico.
- decisions/0008-public-site-playable-mods.md — fuente simplificada para la web pública y su despliegue independiente del paquete.
- decisions/0009-single-public-site-directory.md — `web/public/` es el sitio oficial; el catálogo privado tiene una sola página canónica en la raíz y usa `dist/modpack-visual-catalog/` solo para assets/datos auxiliares.
- decisions/0002-client-pack-scope.md — archivos que puede administrar el instalador.
- decisions/0003-direct-downloads-and-integrity.md — URLs directas y SHA-256; sin API keys en cliente.
- decisions/0004-offline-launcher.md — PrismLauncher-Cracked y cuentas offline.
- decisions/0005-private-publication.md — límites entre checkout privado, staging y publicación.
- decisions/0006-kxcraft-distribution-v1-github-pages-raw-packwiz.md — decisión histórica de dos repositorios; supersedida por la decisión 0007.
- decisions/0007-kxcraft-distribution-v1-unified-repository.md — decisión vigente: un repositorio con Pages limitado a `site/` y binarios en `binaries/mods/`.

## Informes existentes en la raíz

- WEB-MAINTENANCE.md — comandos y reglas de mantenimiento web/catalogación.
- MUNDOS.md — registro de mundos del servidor; no implica que estén cargados o disponibles ahora.
- STRUCTURE-CAPABILITIES-2026-11-12.md — inventario actual de mods/datapacks de estructuras y compatibilidad preparada para el próximo survival.
- [_desechos/housekeeping-20261116/1. Leeme.txt](../_desechos/housekeeping-20261116/1.%20Leeme.txt) — instrucciones del instalador antiguo, archivadas; no usarlas para el canal actual.
- Los cuatro informes `DISTRIBUTION-*.md` obsoletos quedaron en `../_desechos/legacy-distribution-docs-20261116/`; `CONFIG-SYNC-REPORT.md` permanece en la raíz porque sigue siendo evidencia del allowlist.

## Lectura de evidencia

Los informes de distribución y mundos contienen observaciones de fechas diferentes. Para el estado vigente, usar CURRENT_STATE.md y volver a verificar el artefacto indicado. El catálogo técnico no prueba compatibilidad de runtime; presencia de datapack no prueba activación; un asset instalado no implica permiso de redistribución.

## Informe de crash CBC — 17 de noviembre de 2026
- [Diagnóstico y candidato privado para ServerPlayer.getCamera() nulo](../_custom_mods/kxcraft-cbc-camera-null-fix/docs/CAMERA-NULL-FIX-REPORT-20261117.md) — reemplaza el parcheo frágil del callback CBC por un `@Inject` estándar fail-closed en `ServerPlayer.getCamera()`; 30 aserciones offline. Candidato local instalado para prueba manual; runtime aún pendiente.



- [Instalación local Sable Cleanup, Ship Manager y Blur+ (2026-11-21)](distribution/LOCAL-SABLE-CLEANUP-SHIP-MANAGER-BLUR-20261121.md) — hashes, lados, teletransporte, y HOLD de distribución de Ship Manager por licencia.






## Publicación del canal Packwiz

- [KxCraft 1.0.23 Hotfix 1 — publicación (2026-12-05)](distribution/KXCRAFT-1.0.23-HOTFIX1-PUBLICATION-20261205.md) — retiro de cinco configs del canal cliente, pre-launch 1.0.4 y hashes de publicación.

