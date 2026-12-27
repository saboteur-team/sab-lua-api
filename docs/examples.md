# Examples

The examples use `MyMission`, a script with the global table `MyMission = {}`. Names of places and paths depend on the world;
the ones in the examples are placeholders, blueprint names are the game's.

## The player

```lua
local hSab = Util.GetHandleByName("Saboteur")
local x, y, z = Object.GetPosition(hSab)

print(x, y, z, Object.GetAngle(hSab), Object.GetHealth(hSab))
Object.SetInvincible(hSab, true)
Inventory.GiveItem(hSab, "WP_GR_StickGrenade", false, 5)
```

## Spawn a soldier and send them somewhere

```lua
function MyMission.Start(self)
    Object.Spawn("Human_WM_Grunt", 10, 0, 20, 90, nil, "MyMission.OnSpawned", self)
end

function MyMission.OnSpawned(self, tResults)
    self.hGuard = tResults[1]
    Nav.MoveToPoint(self.hGuard, 30, 0, 20, cMOVE_NORMAL, "MyMission.OnArrived", self)
end

function MyMission.OnArrived(self)
    Combat.SetTarget(self.hGuard, Util.GetHandleByName("Saboteur"))
    Combat.SetCombat(self.hGuard)
end
```

## Wait until something is loaded

A handle is `nil` until its object is loaded.

```lua
function MyMission.WaitForTruck(self)
    Util.CreateEvent({
        EventType = "StreamEvent",
        Objects = {"Missions\\my_mission\\Truck1"},
        WaitForGameObject = true
    }, "MyMission.TruckReady", self)
end

function MyMission.TruckReady(self)
    self.hTruck = Util.GetHandleByName("Missions\\my_mission\\Truck1")
    Vehicle.LockAllSeats(self.hTruck, true)
end
```

## A trigger region

```lua
local hSab = Util.GetHandleByName("Saboteur")
local sGate = "Missions\\my_mission\\PT_Gate"

self.iGate = Trigger.WaitFor(sGate, hSab, "MyMission.AtTheGate", self, nil, cTRIGGEREVENT_ONENTER, false)

-- not needed any more
Trigger.ClearCallback(sGate, self.iGate)
```

## An objective with a marker and a progress bar

```lua
local hTruck = Util.GetHandleByName("Missions\\my_mission\\Truck1")

self.iObjective = HUD.AddObjective(eOT_DESTROY, "Destroy the truck", 1)
HUD.SetupProgressBar(self.iObjective, hTruck)
HUD.SetObjectiveMarker(hTruck, cMMI_Destroy, cOM_Destroy, true, true, true)

Util.CreateEvent({EventType = "DeathEvent", ObjectHandle = hTruck}, "MyMission.TruckDestroyed", self)

function MyMission.TruckDestroyed(self)
    HUD.SetObjectiveStatus(self.iObjective, eOS_COMPLETED)
end
```

`SetObjectiveMarker` wants a `cMMI_` value and then a `cOM_` value. The `eOT_` values are only for `AddObjective`.

## A timer on the screen

```lua
-- 60 seconds, red for the last 10
HUD.AddTimer(60, false, 10, 255, 0, 0)
self.iTimer = Util.CreateEvent({EventType = "TimerEvent", Time = 60}, "MyMission.TimeIsUp", self)

-- made it in time
HUD.RemoveTimer()
Util.KillEvent(self.iTimer)
```

## Drive somewhere together

```lua
function MyMission.GetIn(self)
    Nav.BoardVehicle(self.hDriver, self.hCar, "PILOT", cMOVE_FAST, "MyMission.Drive", self)
end

function MyMission.Drive(self)
    -- with the driver's handle the car follows the path
    Nav.SetScriptedPath(self.hDriver, "Missions\\my_mission\\PATH_Road", true, "MyMission.GetOut", self)
    Nav.SetScriptedPathSpeed(self.hDriver, 15)
end

function MyMission.GetOut(self)
    -- false: the driver gets out, too
    Vehicle.UnboardAll(self.hCar, false, nil, nil, nil, "MyMission.AllOut", self)
end
```

## Two squads

```lua
Squad.Create("Resistance")
Squad.Create("Nazis")
Squad.AddMember("Resistance", self.hFriend)
Squad.AddMember("Nazis", self.hGuard)
Squad.SetLeader("Nazis", self.hGuard)
Squad.SetEnemy("Resistance", "Nazis")
```

## The alarm

```lua
Suspicion.SetEscalationCap(2)
Suspicion.SetEscalationLevel(1)

if Suspicion.GetEscalation() > 0 then
    Suspicion.ResetEscalation()
end
```

## Weather, time and fades

```lua
Util.SetTime(22, 30)
Render.Rain(0.5, 10)
Render.FadeTo(0, 0, 0, 255, 1) -- to black in one second
Render.FadeTo(0, 0, 0, 0, 1) -- and back
```
