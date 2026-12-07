# rojo-starter

[![ci](https://github.com/ReuterAPI/rojo-starter/actions/workflows/ci.yml/badge.svg)](https://github.com/ReuterAPI/rojo-starter/actions/workflows/ci.yml)

A Rojo project you can clone and ship from in five minutes. No framework, no magic.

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
# then in Studio: Rojo plugin → Connect
```

Press Play. You get a baseplate, a spawn, working spawn lighting and a wired project
tree. That's deliberate: a starter should be the boring part, done.

## Build a place from the repo

```bash
rojo build default.project.json --output place.rbxlx
```

That's what CI does on every push and what you hand to a teammate who doesn't have Rojo.

## Why the folders are shaped this way

| Folder | Runs on | Rule |
|---|---|---|
| `src/server` | server | the only place that may touch DataStores, currency, or anything a player could lie about |
| `src/client` | each player | presentation and input only; assume every value here is attacker-controlled |
| `src/shared` | both | modules with no side effects. If it needs a RemoteEvent, it doesn't belong here |

The three-way split exists so that "can the client fake this?" has a boring answer.
If a value affects gameplay, it lives on the server and the client receives a copy.

## CI

Every push: Selene, StyLua, then `rojo build` with the place uploaded as an artifact.
A PR that doesn't lint doesn't merge.

## Conventions

- one module, one job
- `--!strict` everywhere
- no `wait()`, use `task.wait()`
- no `_G`, no shared mutable tables across services
- RemoteEvents named `rf_<verb>_<noun>` and rate-limited

## Licence

MIT.
