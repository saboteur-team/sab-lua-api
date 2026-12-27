# Callbacks

Many functions finish later: a person arrives, an object is loaded, a timer runs out. They all take the same three values:

| Value | Meaning |
|---|---|
| `callback` | Your function, as text: `"Module.Function"`. The module is the global table of your script |
| `self` | A table that is given to your function as its first value, usually the mission's `self`. May be `nil` |
| `data` | A list with your own values. They are given to your function **one by one**, at the end |

```lua
Nav.MoveToPoint(hGuard, 10, 0, 20, true, "MyMission.GuardArrived", self, {hGuard, "gate"})

function MyMission.GuardArrived(self, hGuard, sPlace)
    print("arrived at " .. sPlace)
end
```

## When the game has something to tell you

Then your function gets a list with the game's values as its **second** value, before your data:

```lua
Object.Spawn("Human_WM_Grunt", 10, 0, 20, 90, nil, "MyMission.GuardSpawned", self, {"gate"})

function MyMission.GuardSpawned(self, tResults, sPlace)
    local hGuard = tResults[1]
    Actor.SetLabel(hGuard, "Guard")
end
```

If you aren't sure which form a call uses, print the values once: `print(self, a, b, c)`.

## Common mistakes

All of these are in the game's own scripts:

- A typing mistake in the name of the callback. There is no error, the function just never runs.
- `data` that isn't a table, or `true` for "persistent" in the place of `data`. It is ignored.
- A name where a handle is wanted. Use `Util.GetHandleByName("...")`.
- A handle of something that isn't loaded is `nil`. Wait with a `StreamEvent` first.
