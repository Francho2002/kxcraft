# KxCraft 1.0.25 — retiro de Loconautics en cliente y servidor — 2026-12-16

## Resultado

Create: Loconautics (`loconautics`, 0.1.3 BETA) quedó retirado del canal cliente Packwiz y del inventario activo del servidor.

- Packwiz conserva la versión 1.0.25 y ahora contiene 226 mods/231 entradas. SHA-256: `pack.toml` `8b710d56e42aba2e810b359670ce17b9526badb51f2ca802c2563b2b34b97435`; `index.toml` `28e8ec51602ee7e50b351fb3591202ca9e82f341189717da96a0634a376611db`.
- El metafile `mods/loconautics-0.1.3BETA.jar.pw.toml` se retiró del índice y del sitio. La URL pública devuelve HTTP 404; el índice publicado no contiene `loconautics`.
- El manifiesto firmado de Updater 1.0.11 avanzó a secuencia 38 y fija el nuevo hash de `pack.toml`. RSA y hashes HTTPS de `pack.toml`, `index.toml` y manifiestos fueron verificados.
- GitHub Pages desplegó el commit `8f98f7735f53eebfcb9788b8d26eacf5d1ba84a6`; workflow `49960885618` terminó `SUCCESS`.

## Servidor

El servidor estaba detenido y no había procesos Java activos. Se movió el JAR exacto `server/mods/loconautics-0.1.3BETA.jar` a `server/_desechos/KxCraft-1.0.25-Loconautics-removal-20261216/mods/`, junto con las configuraciones de Loconautics y un manifiesto SHA-256.

- JAR archivado: 4.614.886 bytes, SHA-256 `2cd0b33189b2ebdb3551b59aa8fb5cfef6b4b89d238b99b0185cf45bec05e5de`.
- Inventario activo del servidor: 215 JAR; cero JAR de Loconautics.
- No se modificaron mundos ni datos guardados de Loconautics. El servidor no se inició.

Los clientes sincronizarán la retirada de su JAR administrado al próximo prelaunch del canal KxCraft. No se publicó un ZIP nuevo: el canal firmado permanente entrega Packwiz y el ZIP de importación liviano existente sigue apuntando a ese canal.
