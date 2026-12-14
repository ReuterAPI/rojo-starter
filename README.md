# rojo-starter

A bare Rojo project. Clone, `rojo serve`, connect from Studio, press Play.

## What's in it

```
src/
  server/    scripts that run on the server
  client/    LocalScripts that run on the player
  shared/    modules both sides require (Config, types, constants)
```

```bash
foreman install
rojo serve
# then in Studio: Rojo plugin -> Connect
```

You get a baseplate, a spawn, spawn lighting off, and the project tree wired up. Nothing else.

## Build a place file

```bash
rojo build default.project.json --output place.rbxlx
```

CI runs the same command on every push and uploads the result, so there's always a `.rbxlx` on the latest run for people who don't have Rojo installed.

## Folders

| Folder | Runs on | Rule |
|---|---|---|
| `src/server` | server | only place that touches DataStores, currency, or anything a player could lie about |
| `src/client` | each player | presentation and input only, treat every value here as attacker-controlled |
| `src/shared` | both | modules with no side effects. If it needs a RemoteEvent it doesn't belong here |

If a value affects gameplay it lives on the server and the client gets a copy.

## CI

Every push runs Selene, StyLua and `rojo build`, and uploads the place file as an artifact.

## Conventions

- one module, one job
- `--!strict` everywhere
- `task.wait()`, no `wait()`
- no `_G`, no shared mutable tables across services
- RemoteEvents named `rf_<verb>_<noun>` and rate limited

MIT.
