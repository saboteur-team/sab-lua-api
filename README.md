# sab-lua-api

Lua API definition for the game The Saboteur: all 899 functions the PC version registers for its scripts, with parameters,
return values, descriptions and examples. With it, an editor completes and explains the calls while you write a script.

## Setup (Visual Studio Code)

1. Install the extension **Lua** by sumneko.
2. Add this folder to the settings of your script folder (`.vscode/settings.json`):

```json
{
    "Lua.runtime.version": "Lua 5.1",
    "Lua.workspace.library": ["C:/path/to/sab-lua-api/library"]
}
```

## Guides

- [Callbacks](docs/callbacks.md): how the game calls your functions
- [Events](docs/events.md): everything `Util.CreateEvent` can wait for
- [Examples](docs/examples.md)

## Libraries

| Library | Functions | What it is for |
|---|---|---|
| [`Actor`](library/actor.lua) | 111 | Controls people (NPCs and the player): modules, animations, attraction points, vehicles, disguises and AI options. |
| [`AttractionPt`](library/attractionpt.lua) | 25 | Attraction points are places people can use: chairs, doors, levers, ladders, valves. |
| [`Checkpoint`](library/checkpoint.lua) | 24 | Nazi checkpoints with paper checks. The first parameter is always the number Checkpoint.New returns. |
| [`Cin`](library/cin.lua) | 32 | Cinematics, conversations, subtitles and movies. |
| [`Combat`](library/combat.lua) | 65 | The combat AI: targets, objectives, idle behaviour, followers and grenades. |
| [`Damage`](library/damage.lua) | 2 | Damage states of destructible objects. |
| [`Filter`](library/filter.lua) | 3 | Filters test the labels of actors. Many events accept one, so that they only react to certain people. |
| [`FocusPt`](library/focuspt.lua) | 18 | Focus points: places the camera looks at when the player presses the focus button. |
| [`Freeplay`](library/freeplay.lua) | 21 | Ambient freeplay: the side targets on the map, their tags and totals, and collectables. |
| [`HUD`](library/hud.lua) | 57 | The display: templates, objectives, markers, progress bars, messages, minimap, GPS and tutorials. |
| [`Inventory`](library/inventory.lua) | 18 | Weapons, ammunition, items and money. |
| [`Nav`](library/nav.lua) | 23 | Moving characters and vehicles: to a point, along paths, behind others and in formations. |
| [`Object`](library/object.lua) | 44 | Everything in the world: position, health, spawning, doors and spawners. |
| [`Render`](library/render.lua) | 42 | Weather, screen effects, particles, lights and the look of the "will to fight" (WTF) areas. |
| [`Sabotage`](library/sabotage.lua) | 8 | Sabotage points: places where the player puts explosives. |
| [`SaveLoad`](library/saveload.lua) | 13 | Reading and writing the saved game, checkpoints and snapshots. The Load functions must be called in the same order as the Save functions. |
| [`Searchlight`](library/searchlight.lua) | 2 | Searchlights on towers and vehicles. |
| [`Sensory`](library/sensory.lua) | 8 | What characters see. |
| [`Sound`](library/sound.lua) | 21 | Sound banks, sound events, music and chatter. |
| [`Squad`](library/squad.lua) | 18 | Squads: groups that fight together. A squad is always given by its name. |
| [`Suspicion`](library/suspicion.lua) | 34 | The suspicion of the Nazis and the alarm (escalation) levels 0 to 5. |
| [`Train`](library/train.lua) | 31 | Trains. Most functions take the name of the rail the train runs on. |
| [`Trigger`](library/trigger.lua) | 23 | Trigger regions: areas in the world that notice who enters and leaves. |
| [`Util`](library/util.lua) | 173 | Everything else: handles, events, loading parts of the world, time, tutorials, interiors, planes, shops and more. |
| [`Vehicle`](library/vehicle.lua) | 81 | Vehicles: seats and passengers, traffic, driving, races. |
| [`Zone`](library/zone.lua) | 2 | Zones: the areas that switch between occupied (black and white) and free (color). |

[constants.lua](library/constants.lua) has the constants of the game's scripts, [events.lua](library/events.lua) the event types.

## Good to know

- `Handle` is the game's reference to an object, a person or a sound. `Util.GetHandleByName("Saboteur")` is the player.
- Positions are x, y, z, and y is the height. Angles are in degrees, times in seconds.
- `?` behind a parameter means that it may be left out. Give `nil` to skip one in the middle.
- Struck through functions exist, but do nothing in the released game.
- A parameter called `option` has a meaning we don't know yet.

The parameters and return values were read from the game's code, the examples come from its scripts. Not every function was
tried in the running game.
