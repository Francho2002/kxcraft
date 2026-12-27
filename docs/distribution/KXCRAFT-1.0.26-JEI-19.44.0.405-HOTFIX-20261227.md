# KxCraft 1.0.26 — hotfix cliente de JEI 19.44.0.405

Fecha de publicación 2026-12-27

## Cambio publicado

Packwiz reemplaza JEI 19.64.0.455 por JEI 19.44.0.405. La entrada sigue marcada `side = "client"`. No se cambió EMI, Aeronautics/Simulated, el conteo de mods ni el ZIP de importación. La versión del pack permanece 1.0.26 y el manifiesto de Updater 1.0.11 avanzó de la secuencia 48 a la 49.

El JAR proviene de la versión oficial de Modrinth `TwopcqFb` para NeoForge 1.21.1. El enlace de CurseForge que identifica la misma versión es [JEI 19.44.0.405](https://www.curseforge.com/minecraft/mc-mods/jei/files/8732390). Packwiz usa el CDN oficial de Modrinth con URL fijada a la versión.

## Diagnóstico y alcance

El log de cliente compartido muestra que `simulated.mixins.json:silence_jei.ItemStackListFactoryMixin` de Simulated 1.3.1 no encuentra su objetivo durante el procesamiento de recetas con JEI 19.64.0.455. El cambio de JEI es una medida para continuar la prueba de Aeronautics 1.3.1. No confirma por sí mismo que el crash quede resuelto.

El [issue de JEI #4458](https://github.com/mezz/JustEnoughItems/issues/4458) y el [changelog de Create Aeronautics](https://modrinth.com/mod/create-aeronautics/changelog) documentan la integración JEI afectada y su corrección en la línea posterior de Simulated. La combinación de KxCraft 1.0.26 con JEI 19.44.0.405 todavía requiere validación de inicio en el cliente.

## Integridad publicada

| Archivo | Longitud | SHA-256 |
| --- | ---: | --- |
| JEI 19.44.0.405 JAR | 1.699.520 bytes | `b2fb92ef7804733ed5156268cafe2bd9743ab1269c1e8189163be2a2f669b225` |
| Nuevo metafile Packwiz | 302 bytes | `247d37afe293bbc2186bc18580aee478136cfe67b7172234a5d35b25e6236de6` |
| `index.toml` | 37.213 bytes | `d49ff26bb70c42c2d26f86554006ade086f0f01da1e9142ae7d6300d09b12884` |
| `pack.toml` | 265 bytes | `cd6564718598c6ee9b2b087a4d5be256a952476519479cf67febdc5d8e228e70` |
| `release.json` | 1.242 bytes | `69ca0928c472f5b29177e6d0bdcc38c5ec7a1aaff09e4295976434659b1385f0` |
| Updater `manifest.json`, secuencia 49 | 1.076 bytes | `b7590c57abbf0e9fc09c55387b7a59e1f8fe6f59511c0e80bc701099ce57a28d` |
| Updater `manifest.sig` | 513 bytes | `19453dc59d0155e5875279f7e98c2cf699c71a1e006e5d788b123c099ddbbeda` |

Verificaciones estáticas del firmador de producción PASS. El firmador comprobó la firma RSA, el bundle de Updater 1.0.11, el pin de `pack.toml`, el hash del índice, 233 entradas y 228 metafiles de mods.

## Validación pendiente

No se inició Minecraft ni se ejecutó un prelaunch en Prism. No se tocó Prism, el servidor, su mundo, ni los JAR instalados allí. El resultado funcional queda pendiente de un arranque de cliente y de comprobar si desaparece el error de Mixin.

El cambio publicado administra JEI en los clientes mediante Packwiz. No publica un nuevo ZIP de importación ni modifica el código del Updater.