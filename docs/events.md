# Events

`Util.CreateEvent(event, callback, self, data, persistent)` waits for something to happen and then calls your function.

- `event` is a table: `EventType` and the fields of that type. Every type also takes `EventName`, a name for `Util.KillEvent`.
- The event is used up when it has fired. Give `true` as the **5th** value to keep it.
- Mind the spelling: an unknown `EventType` creates nothing, and an unknown field is ignored without a message.

```lua
Util.CreateEvent({EventType = "TimerEvent", Time = 5}, "MyMission.FiveSecondsLater", self)
```

## Events that wait

### TimerEvent

After a time.

| Field | Type | Meaning |
|---|---|---|
| `Time` | number | seconds |

### TimeOfDayEvent

At a time of day.

| Field | Type | Meaning |
|---|---|---|
| `Hour` | integer | 0 to 23 |
| `Minute` | integer | 0 to 59 |
| `Second` | integer | 0 to 59 |
| `Year` | integer |  |
| `Month` | integer |  |
| `Day` | integer |  |

### StreamEvent

When objects are loaded (or unloaded).

| Field | Type | Meaning |
|---|---|---|
| `Objects` | table | a list of names |
| `WaitForGameObject` | boolean | wait until the objects and their scripts are ready |
| `WaitForPhysics` | boolean | wait until their collision is ready |
| `WaitForPathfinding` | boolean | wait until people can find their way around them |
| `WaitForStreamOut` | boolean | wait until the objects are gone instead |

### ProximityEvent

When two objects, or an object and a position, are close to each other (or far apart).

| Field | Type | Meaning |
|---|---|---|
| `ObjectA` | Handle | the first object |
| `ObjectB` | Handle | the second object |
| `PosX` | number | a position instead of ObjectB |
| `PosY` | number |  |
| `PosZ` | number |  |
| `Proximity` | number | the distance |
| `Negate` | boolean | true: when they are further apart than the distance |
| `Check3D` | boolean | true: the height counts, too |
| `Filter` | integer | only people who fit this filter, see Filter.New |

### ProximityEventBone

Like ProximityEvent, but measured to a bone.

| Field | Type | Meaning |
|---|---|---|
| `ObjectA` | Handle | the first object |
| `BoneA` | Handle | a bone of ObjectA |
| `ObjectB` | Handle | the second object |
| `BoneB` | Handle | a bone of ObjectB, see Object.GetBoneHandleFromCarriage |
| `Proximity` | number | the distance |
| `Negate` | boolean | true: when they are further apart than the distance |
| `Check3D` | boolean | true: the height counts, too |

### DeathEvent

When an object dies or is destroyed.

| Field | Type | Meaning |
|---|---|---|
| `ObjectHandle` | Handle | the object or person |

### DamageEvent

When an object takes damage.

| Field | Type | Meaning |
|---|---|---|
| `ObjectHandle` | Handle | the object or person |
| `ObjectName` | string | the name of the object, if it may not be loaded yet |
| `MinDamage` | number | ignore less damage than this |
| `AnyChange` | boolean | every change of the health counts |

### EnteredVehicleEvent

When someone gets into a vehicle.

| Field | Type | Meaning |
|---|---|---|
| `ObjectHandle` | Handle | the object or person |
| `VehicleHandle` | Handle | only this vehicle |
| `VehicleBlueprint` | string | only vehicles of this blueprint |

### SeatChangedEvent

When someone gets into a certain seat.

| Field | Type | Meaning |
|---|---|---|
| `Vehicle` | Handle or string | the vehicle |
| `SeatName` | string or Handle | the seat, for example "PILOT" |
| `Passenger` | Handle | only this person |

### SeatEmptyEvent

When a seat is empty.

| Field | Type | Meaning |
|---|---|---|
| `Vehicle` | Handle or string | the vehicle |
| `SeatName` | string or Handle | the seat, for example "PILOT" |

### SeatsFilledEvent

When all these seats are taken.

| Field | Type | Meaning |
|---|---|---|
| `Vehicle` | Handle or string | the vehicle |
| `SeatNames` | table | a list of seats |

### SeeLocatorEvent

When someone looks at a place for a while.

| Field | Type | Meaning |
|---|---|---|
| `Locator` | Handle or string | the place to look at |
| `Seer` | Handle | who has to look; the player by default |
| `InViewTime` | number | for how many seconds |
| `Proximity` | number | the distance |

### InventoryCheckEvent

When a person has a certain item.

| Field | Type | Meaning |
|---|---|---|
| `HumanHandle` | Handle | the person |
| `Item` | string | the item |
| `IsBlueprint` | boolean | Item is the name of a blueprint |
| `ItemInHand` | boolean | the item has to be in the hand |
| `WeaponOnly` | boolean | only weapons count |

### CinematicDoneEvent

When a cinematic is over.

| Field | Type | Meaning |
|---|---|---|
| `CinematicName` | string | the name of the cinematic |

`DamageEvent` gives your function a list with the attacker, the damage type and the amount. The other types give it no list, so your own data comes right after `self`.

## Events of an object ("On...")

These need the field `Target`, a handle. Your function gets a list with the values of the last column as its second value.

| EventType | When | Values |
|---|---|---|
| `OnDeath` | Target dies. | killer, stealth kill (bool), damage type |
| `OnDamage` | Target takes damage. | attacker, damage type, amount |
| `OnSpawn` | Target is spawned. | the new object |
| `OnTriggerEnter` | Someone enters the trigger region Target. | who, the trigger |
| `OnTriggerExit` | Someone leaves the trigger region Target. | who |
| `OnVehicleEnter` | Target, or someone into the vehicle Target, gets in. | the other one of the two |
| `OnVehicleExit` | Someone gets out. | the other one of the two |
| `OnActorComplete` | Someone has finished using the attraction point Target. | who |
| `OnActorEnter` | Someone starts to use the attraction point Target. | who |
| `OnCombatEnter` | Target starts to fight. | their target |
| `OnCombatExit` | Target stops fighting. | - |
| `OnEscalation` | The alarm level changes. | in a restricted zone (bool), level |
| `OnEscalationLite` | The light alarm starts. | x, y, z |
| `OnHuntSuccess` | Target finds whom they hunt. | - |
| `OnHuntFail` | Target gives up the hunt. | - |
| `OnPaperCheckPass` | Target passes a check of the papers. | - |
| `OnPaperCheckFail` | Target fails a check of the papers. | - |
| `OnSabotage` | Target puts explosives somewhere. | kind, target name, item name |
| `OnSabotageExplode` | The charge Target explodes. | - |
| `OnItemPickup` | Target picks an item up. | blueprint, item |
| `OnIdleScriptedEnter` | Target gets into the scripted idle state. | - |
| `OnIdleScriptedExit` | Target leaves the scripted idle state. | - |
| `OnMeleeAttack` | Target strikes. | move, victim, blocked (bool) |
| `OnPanicEnter` | Target panics. | - |
| `OnPanicExit` | Target calms down. | - |
| `OnSeatLocked` | Someone tries a locked seat. | the seat |
| `OnKissed` | Target is kissed. | the player |
| `OnShopEnter` | The player opens a shop. | the shop owner |
| `OnShopExit` | The player closes a shop. | the shop owner |

The scripts also use these types: `OnActivated`, `OnActorIdleBegin`, `OnActorUsed`, `OnBaseEscalation0`, `OnBaseEscalation1`, `OnButtonPress`, `OnCheckpointEntered`, `OnEscLiteSuspRadius`, `OnEscalation0`, `OnEscalation1`, `OnEscalation2`, `OnEscalation3`, `OnEscalation4`, `OnEscalation5`, `OnExit`, `OnInvestigateFail`, `OnInvestigateSuccess`, `OnPaperCheckComplete`, `OnPaperCheckSuccess`, `OnSabotageDeleted`, `OnSabotageLight`, `OnStateChange`, `OnWeaponFire`.

## Events of a script module

An `EventType` with a dot, such as `"Civilian.OnDeath"`, fires for every object with that script. It needs no `Target`.
