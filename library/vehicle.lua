---@meta

--[[
    Vehicles: seats and passengers, traffic, driving, races.
]]
---@class Vehicle
Vehicle = {}

--[[
    Makes a vehicle that already exists a racer.

    Example (RaceDayController.lua):
    ```lua
    Vehicle.AddRacer(a_sRacer, a_hCar, "SaarbruckenPreRace", -3, 100, 150)
    ```
]]
---@param name string
---@param vehicle Handle|string
---@param road string
---@param flags? integer
---@param minDistance? integer
---@param maxDistance? integer
function Vehicle.AddRacer(name, vehicle, road, flags, minDistance, maxDistance)
end

--[[
    Gives a vehicle to the traffic system, which drives it on. despawn: it may be removed later (default true).

    Example (Act_1_Escape.lua):
    ```lua
    Vehicle.AddToTraffic(WRAPPER_CheckForHandle(hVehicle))
    ```
]]
---@param vehicle Handle|string
---@param escaping? boolean
---@param despawn? boolean # it may be removed later (default true)
---@param x? number # position
---@param y? number # position (height)
---@param z? number # position
function Vehicle.AddToTraffic(vehicle, escaping, despawn, x, y, z)
end

--[[
    Brakes the vehicle down to a speed.

    Example (SOE_1_Mission_7b.lua):
    ```lua
    Vehicle.BrakeTo(Handle(self.tInfo.sAurora), 1)
    ```
]]
---@param vehicle Handle
---@param speed number
function Vehicle.BrakeTo(vehicle, speed)
end

--[[
    Returns true if the person can get into the seat.

    Example (WRAPPER_Vehicle.lua):
    ```lua
    Vehicle.CanBoard(a_hVehicle, a_hPassenger, hNextSeat)
    ```
]]
---@param vehicle Handle
---@param actor Handle
---@param seat Handle|string
---@return boolean
function Vehicle.CanBoard(vehicle, actor, seat)
end

--[[
    DOES NOTHING in the released game.

    Was meant to tell whether a person can get out.

    Example (WRAPPER_Vehicle.lua):
    ```lua
    Vehicle.CanPassengerGetOut(a_hVehicle, a_hPassenger)
    ```
]]
---@deprecated
---@param vehicle Handle
---@param actor Handle
function Vehicle.CanPassengerGetOut(vehicle, actor)
end

--[[
    DOES NOTHING in the released game.

    Was meant to move a person to another seat.

    Example (WRAPPER_Vehicle.lua):
    ```lua
    Vehicle.ChangeSeat(a_hVehicle, a_hPassenger, a_hNextSeat)
    ```
]]
---@deprecated
---@param vehicle Handle
---@param actor Handle
---@param seat Handle
function Vehicle.ChangeSeat(vehicle, actor, seat)
end

--[[
    Removes the callback of SetDeathCallback.

    Example (SabTaskObjective.lua):
    ```lua
    Vehicle.ClearDeathCallback(eVehicleDeath)
    ```
]]
---@param vehicle Handle
function Vehicle.ClearDeathCallback(vehicle)
end

--[[
    Makes an AI driver crash: at this speed, turning by this amount, after this time.
]]
---@param vehicle Handle|string
---@param speed number
---@param turnRight number
---@param time number
---@param handBrake? boolean
function Vehicle.Crash(vehicle, speed, turnRight, time, handBrake)
end

--[[
    Defines a racer: its name, car, the seat of the driver, the driver and the road. The distances default to 80 and 150. Spawn it with SpawnRacer.

    Example (Act_1_Race.lua):
    ```lua
    Vehicle.CreateRacer(a_tRacer.Name, a_tRacer.Car, "PILOT", a_tRacer.Driver, a_sTrack, a_iLap)
    ```
]]
---@param name string
---@param vehicleBlueprint string
---@param seat string
---@param driverBlueprint string
---@param road string
---@param flags? integer
---@param minDistance? number
---@param maxDistance? number
function Vehicle.CreateRacer(name, vehicleBlueprint, seat, driverBlueprint, road, flags, minDistance, maxDistance)
end

--[[
    Sets whether the player's input drives the vehicle.
]]
---@param vehicle Handle|string
---@param enable boolean
function Vehicle.EnableInput(vehicle, enable)
end

--[[
    Sets whether there are parked cars.
]]
---@param enable boolean
function Vehicle.EnableParked(enable)
end

--[[
    Turns the traffic on or off. remove: also remove the vehicles that are there.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Vehicle.EnableTraffic(false, false)
    ```
]]
---@param enable boolean
---@param remove? boolean # also remove the vehicles that are there
function Vehicle.EnableTraffic(enable, remove)
end

--[[
    Moves an AI vehicle exactly along its path, without physics.
]]
---@param vehicle Handle
function Vehicle.ForceKeyframing(vehicle)
end

--[[
    Takes a racer out of the race and lets it drive on.
]]
---@param racer Handle|string
function Vehicle.FreeRacer(racer)
end

--[[
    Frees a racer as soon as it is behind the player.
]]
---@param racer Handle|string
function Vehicle.FreeRacerWhenBehind(racer)
end

--[[
    Returns the person in a seat, for example "SHOTGUN".

    Example (P2FP_GrandSniper.lua):
    ```lua
    self.hLeftBikePilot = Vehicle.GetActorInSeat(self.hLeftBike, "PILOT")
    ```
]]
---@param vehicle Handle
---@param seat string
---@return Handle?
function Vehicle.GetActorInSeat(vehicle, seat)
end

--[[
    Returns where a person stands to get into a seat: x, y, z.

    Example (WRAPPER_Vehicle.lua):
    ```lua
    local x, y, z = Vehicle.GetBoardingPosition(hVehicle, a_sSeatName)
    ```
]]
---@param vehicle Handle
---@param seat string
---@return number
---@return number
---@return number
function Vehicle.GetBoardingPosition(vehicle, seat)
end

--[[
    Returns the health below which the vehicle burns.

    Example (P1FP_Carbomb.lua):
    ```lua
    local nFireThreshold = Vehicle.GetFireThreshold(self.hTargetCar)
    ```
]]
---@param vehicle Handle
---@return number
function Vehicle.GetFireThreshold(vehicle)
end

--[[
    DOES NOTHING in the released game.

    Was meant to return the next seat on the way out of the vehicle.

    Example (WRAPPER_Vehicle.lua):
    ```lua
    local hNextSeat = Vehicle.GetNextExitSeat(a_hVehicle, a_hPassenger)
    ```
]]
---@deprecated
---@param vehicle Handle
---@param actor Handle
function Vehicle.GetNextExitSeat(vehicle, actor)
end

--[[
    Returns the number of seats.

    Example (SabTaskObjectiveDeliver.lua):
    ```lua
    local CurrentVehicleNumSeats = Vehicle.GetNumSeats(hVehicle)
    ```
]]
---@param vehicle Handle
---@return integer
function Vehicle.GetNumSeats(vehicle)
end

--[[
    Returns how many wheels touch the ground.

    Example (MISSION_CFrench.lua):
    ```lua
    local wheelsOnGround = Vehicle.GetNumWheelsOnGround(a_hVehicle)
    ```
]]
---@param vehicle Handle
---@return integer
function Vehicle.GetNumWheelsOnGround(vehicle)
end

--[[
    Returns a table of the people in the vehicle, sorted into driver, gunners and passengers.

    Example (Saboteur.lua):
    ```lua
    local tOccupants = Vehicle.GetOccupantList(a_tPassengerData[2])
    ```
]]
---@param vehicle Handle
---@return table
function Vehicle.GetOccupantList(vehicle)
end

--[[
    Returns a list of everyone in the vehicle, the driver included.

    Example (Saboteur.lua):
    ```lua
    local tPassengers = Vehicle.GetPassengers(a_hVehicle)
    ```
]]
---@param vehicle Handle
---@return table
function Vehicle.GetPassengers(vehicle)
end

--[[
    Returns the driver, or nil.

    Example (Act_1_Race.lua):
    ```lua
    local hDierker = Vehicle.GetPilot(Util.GetHandleByName("Dierker"))
    ```
]]
---@param vehicle Handle
---@return Handle?
function Vehicle.GetPilot(vehicle)
end

--[[
    Returns the seat a person sits in, as a handle of its name.
]]
---@param vehicle Handle
---@param actor Handle
---@return Handle?
function Vehicle.GetSeat(vehicle, actor)
end

--[[
    Returns the controller of a seat itself, for example of a tank's "GUNNER".

    Example (BASE_LaVillette.lua):
    ```lua
    local hAA_South = Vehicle.GetSeatActor(Handle(sAA_South), "PILOT")
    ```
]]
---@param vehicle Handle
---@param seat string
---@return Handle?
function Vehicle.GetSeatActor(vehicle, seat)
end

--[[
    Returns the health below which the vehicle smokes.

    Example (ConvoHelper.lua):
    ```lua
    local wtf2 = Vehicle.GetSmokeThreshold(ConvoHelper[sID].hVehicle)
    ```
]]
---@param vehicle Handle
---@return number
function Vehicle.GetSmokeThreshold(vehicle)
end

--[[
    Returns the speed of the vehicle.

    Example (Paris_4_Mission_1.lua):
    ```lua
    local nTruckSpeed = Vehicle.GetSpeed(self.hTruck)
    ```
]]
---@param vehicle Handle
---@return number
function Vehicle.GetSpeed(vehicle)
end

--[[
    Sets the speed at once. 0 stops the vehicle.

    Example (Act_1_GetCaught.lua):
    ```lua
    Vehicle.HardSetLinVel(Act_1_GetCaught.hJulesCar, 0)
    ```
]]
---@param vehicle Handle
---@param speed number
function Vehicle.HardSetLinVel(vehicle, speed)
end

--[[
    Returns true if it is a Nazi vehicle.

    Example (Paris_1_Mission_1_ConnectB.lua):
    ```lua
    Vehicle.IsNaziVehicle(hVehicle)
    ```
]]
---@param vehicle Handle
---@return boolean
function Vehicle.IsNaziVehicle(vehicle)
end

--[[
    Returns true if the traffic is on.

    Example (Act_1_Mission_2B.lua):
    ```lua
    Vehicle.IsTrafficEnabled()
    ```
]]
---@return boolean
function Vehicle.IsTrafficEnabled()
end

--[[
    Locks or unlocks all seats. lock is true by default.

    Example (Act_1_RaceToGermany.lua):
    ```lua
    Vehicle.LockAllSeats(Handle(self.tInfo.RaceOverCar), true)
    ```
]]
---@param vehicle Handle
---@param lock? boolean
function Vehicle.LockAllSeats(vehicle, lock)
end

--[[
    Locks a seat, so that nobody gets in, or unlocks it.

    Example (SOE_1_Mission_7.lua):
    ```lua
    Vehicle.LockSeat(Handle(self.sAurora), "SHOTGUN", false)
    ```
]]
---@param vehicle Handle
---@param seat Handle|string
---@param lock boolean
function Vehicle.LockSeat(vehicle, seat, lock)
end

--[[
    Protects the vehicle from damage.

    Example (Act_1_Escape.lua):
    ```lua
    Vehicle.MakeInvincible(hVeh, false)
    ```
]]
---@param vehicle Handle
---@param enable boolean
function Vehicle.MakeInvincible(vehicle, enable)
end

--[[
    Sets another braking power, or goes back to the normal one with false.

    Example (__UtilFunctions.lua):
    ```lua
    Vehicle.OverrideBraking(hVehicle, true, 3.5)
    ```
]]
---@param vehicle Handle
---@param enable boolean
---@param braking number
function Vehicle.OverrideBraking(vehicle, enable, braking)
end

--[[
    Sets another engine power, or goes back to the normal one with false.

    Example (Act_1_Race.lua):
    ```lua
    Vehicle.OverrideHorsepower(Util.GetHandleByName("Dierker"), true, 400)
    ```
]]
---@param vehicle Handle
---@param enable boolean
---@param horsepower number
function Vehicle.OverrideHorsepower(vehicle, enable, horsepower)
end

--[[
    Sets another top speed, or goes back to the normal one with false.
]]
---@param vehicle Handle
---@param enable boolean
---@param speed number
function Vehicle.OverrideMaxSpeed(vehicle, enable, speed)
end

--[[
    Calls your function when the vehicle gets into water.
]]
---@param vehicle Handle
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Vehicle.RegisterWaterCallback(vehicle, callback, self, data)
end

--[[
    Calls your function when the vehicle is under water and lost.

    Example (WRAPPER_Event.lua):
    ```lua
    Vehicle.RegisterWaterLoggedCallback(a_vActor, a_sCallbackFunction, self, a_tUserTable)
    ```
]]
---@param vehicle Handle
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Vehicle.RegisterWaterLoggedCallback(vehicle, callback, self, data)
end

--[[
    Takes a vehicle out of the traffic system.
]]
---@param vehicle Handle|string
function Vehicle.RemoveFromTraffic(vehicle)
end

--[[
    Removes a racer from the race.

    Example (Act_1_RaceToGermany.lua):
    ```lua
    Vehicle.RemoveRacer(self.tInfo.Javier)
    ```
]]
---@param racer Handle|string
function Vehicle.RemoveRacer(racer)
end

--[[
    Marks the vehicle as important for the mission, so that the garage doesn't take it.

    Example (SOE_1_Mission_7b.lua):
    ```lua
    Vehicle.SetAsMissionCritical(Handle(self.tInfo.sAurora), true)
    ```
]]
---@param vehicle Handle
---@param critical boolean
function Vehicle.SetAsMissionCritical(vehicle, critical)
end

--[[
    Lets the vehicle join the hunt in the next alarm. joinNow: at once, if there is an alarm already.

    Example (Act_1_Mission_2B.lua):
    ```lua
    Vehicle.SetCanJoinEscalation(Handle(self.tInfo.sChaseKubel1), true)
    ```
]]
---@param vehicle Handle
---@param joinNow? boolean # at once, if there is an alarm already
function Vehicle.SetCanJoinEscalation(vehicle, joinNow)
end

--[[
    Makes a vehicle so heavy that it breaks through obstacles.

    Example (Saboteur.lua):
    ```lua
    Vehicle.SetCrashThrough(a_hEscalationVehicle, true)
    ```
]]
---@param vehicle Handle|string
---@param enable boolean
function Vehicle.SetCrashThrough(vehicle, enable)
end

--[[
    Calls your function when the vehicle is destroyed.

    Example (P1FP_KillCourtyard01.lua):
    ```lua
    Vehicle.SetDeathCallback(hTank, "P1FP_KillCourtyard01.OnTankDeath", self)
    ```
]]
---@param vehicle Handle
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Vehicle.SetDeathCallback(vehicle, callback, self, data)
end

--[[
    Keeps the vehicle under the control of the AI.

    Example (FP_CountryRace_1.lua):
    ```lua
    Vehicle.SetForceAIController(Actor.GetVehicle(hSab), false)
    ```
]]
---@param vehicle Handle
---@param enable boolean
function Vehicle.SetForceAIController(vehicle, enable)
end

--[[
    Keeps the vehicle from turning over.

    Example (Act_1_Race.lua):
    ```lua
    Vehicle.SetForceNeverFlip(Util.GetHandleByName("Dierker"), true)
    ```
]]
---@param vehicle Handle|string
---@param enable boolean
function Vehicle.SetForceNeverFlip(vehicle, enable)
end

--[[
    Makes the vehicle turn back onto its wheels by itself.

    Example (Act_1_Race.lua):
    ```lua
    Vehicle.SetForceSelfRight(Util.GetHandleByName("Dierker"), true)
    ```
]]
---@param vehicle Handle|string
---@param enable boolean
function Vehicle.SetForceSelfRight(vehicle, enable)
end

--[[
    Checks all wheels against the ground in every step. More exact, but slower.

    Example (SOE_1_Mission_7.lua):
    ```lua
    Vehicle.SetFullWheelRayScheduling(Handle(self.sAurora), true)
    ```
]]
---@param vehicle Handle
---@param enable boolean
function Vehicle.SetFullWheelRayScheduling(vehicle, enable)
end

--[[
    Gives a racer special grip, so that it keeps on the road.

    Example (Act_3_Mission_1.lua):
    ```lua
    Vehicle.SetMagicRacer(hRacer, true)
    ```
]]
---@param vehicle Handle
---@param enable boolean
function Vehicle.SetMagicRacer(vehicle, enable)
end

--[[
    Holds the vehicle in its place.

    Example (SOE_1_Mission_7.lua):
    ```lua
    Vehicle.SetPinned(Handle(self.sAurora), false)
    ```
]]
---@param vehicle Handle
---@param pinned? boolean
function Vehicle.SetPinned(vehicle, pinned)
end

--[[
    Calls your function when the player finishes a lap.

    Example (Act_3_Mission_1.lua):
    ```lua
    Vehicle.SetPlayerLappedCallback("Act_3_Mission_1.Lapped", self)
    ```
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Vehicle.SetPlayerLappedCallback(callback, self, data)
end

--[[
    Changes the road the player races on. The numbers are the same as in SetupRace.
]]
---@param road string
---@param finishLine? string
---@param laps? integer
---@param playerLap? integer
---@param maxRacers? integer
function Vehicle.SetPlayerRoad(road, finishLine, laps, playerLap, maxRacers)
end

--[[
    Calls your function when the player reaches this speed.
]]
---@param speed number
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Vehicle.SetPlayerSpeedCallback(speed, callback, self, data)
end

--[[
    Calls your function when the player passes a checkpoint.
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Vehicle.SetRaceCheckPointCallback(callback, self, data)
end

--[[
    Sets how strong collisions are in a race. 1 is normal.

    Example (Act_1_Race.lua):
    ```lua
    Vehicle.SetRaceCollisionMultiplier(1)
    ```
]]
---@param multiplier number
function Vehicle.SetRaceCollisionMultiplier(multiplier)
end

--[[
    Calls your function when the race is over.

    Example (Act_1_RaceToGermany.lua):
    ```lua
    Vehicle.SetRaceFinishedCallback("Act_1_RaceToGermany.EndRace", self)
    ```
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Vehicle.SetRaceFinishedCallback(callback, self, data)
end

--[[
    Calls your function when the race is loaded.

    Example (FP_CountryRace_1.lua):
    ```lua
    Vehicle.SetRaceLoadedCallback("FP_CountryRace_1.ProtectRacers", self)
    ```
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Vehicle.SetRaceLoadedCallback(callback, self, data)
end

--[[
    Calls your function when the player leaves the track.

    Example (Act_1_Race.lua):
    ```lua
    Vehicle.SetRaceOffTrackCallback("Act_1_Race.OffTrack", self)
    ```
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Vehicle.SetRaceOffTrackCallback(callback, self, data)
end

--[[
    Calls your function when the player's place changes. The first value of the results is the place.

    Example (Act_3_Mission_1.lua):
    ```lua
    Vehicle.SetRacePlaceChangeCallback("Act_3_Mission_1.PlaceChange", self)
    ```
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Vehicle.SetRacePlaceChangeCallback(callback, self, data)
end

--[[
    Calls your function when the race starts.

    Example (Act_3_Mission_1_E3.lua):
    ```lua
    Vehicle.SetRaceStartCallback("Act_3_Mission_1_E3.StartRace", self)
    ```
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Vehicle.SetRaceStartCallback(callback, self, data)
end

--[[
    Calls your function when the player drives the wrong way.
]]
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Vehicle.SetRaceWrongWayCallback(callback, self, data)
end

--[[
    Calls your function when a racer is this near to the player.

    Example (Act_1_Race.lua):
    ```lua
    Vehicle.SetRacerNearPlayerCallback(5, "Act_1_Race.SetBuddyTalk", self)
    ```
]]
---@param distance number
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Vehicle.SetRacerNearPlayerCallback(distance, callback, self, data)
end

--[[
    Moves a racer to another road.

    Example (Act_3_Mission_1.lua):
    ```lua
    Vehicle.SetRacerRoad(a_sRacer, "ParisGPCrash")
    ```
]]
---@param racer Handle|string
---@param road string
function Vehicle.SetRacerRoad(racer, road)
end

--[[
    Sets the speed range of a racer. With one value both are the same.

    Example (Act_1_RaceToGermany.lua):
    ```lua
    Vehicle.SetRacerSpeed(tArgs[1], PlayersSpeed + 10, PlayersSpeed + 10)
    ```
]]
---@param racer Handle|string
---@param minSpeed number
---@param maxSpeed? number
function Vehicle.SetRacerSpeed(racer, minSpeed, maxSpeed)
end

--[[
    Makes a racer keep a distance to a target (a racer or a vehicle). The scripts also use negative distances.

    Example (Act_1_Race.lua):
    ```lua
    Vehicle.SetRacerTarget(a_tDude[1], Util.GetHandleByName("Dierker"), -15)
    ```
]]
---@param racer Handle|string
---@param target Handle|string
---@param distance? number
function Vehicle.SetRacerTarget(racer, target, distance)
end

--[[
    Starts or ends the race mode. hudOnly: change only the display. timerMode is one of the cRH_ values.

    Example (Act_1_RaceToGermany.lua):
    ```lua
    Vehicle.SetRacing(true, false, cRH_None)
    ```
]]
---@param racing boolean
---@param hudOnly? boolean # change only the display
---@param timerMode? integer # one of the cRH_ values
function Vehicle.SetRacing(racing, hudOnly, timerMode)
end

--[[
    Calls your function when an AI driver gets stuck.
]]
---@param vehicle Handle
---@param callback string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Vehicle.SetStuckCallback(vehicle, callback, self, data)
end

--[[
    Makes the vehicle very heavy, so that others can't push it.

    Example (Act_1_Race.lua):
    ```lua
    Vehicle.SetSuperHeavy(Util.GetHandleByName("Dierker"), true)
    ```
]]
---@param vehicle Handle
---@param enable boolean
function Vehicle.SetSuperHeavy(vehicle, enable)
end

--[[
    Sets whether the vehicle takes damage during cinematics.

    Example (Paris_6_Mission_1.lua):
    ```lua
    Vehicle.SetTakeDamageInCinematic(hVehicle, true)
    ```
]]
---@param vehicle Handle
---@param enable boolean
function Vehicle.SetTakeDamageInCinematic(vehicle, enable)
end

--[[
    Prepares a race on a road, with the name of its finish line ("FinishLine" by default). laps is 2 by default, playerLap (the lap the player starts in) 0 and maxRacers 1.

    Example (RaceDayController.lua):
    ```lua
    Vehicle.SetupRace("SaarbruckenPreRace", "FinishLine", 100, -1, 25)
    ```
]]
---@param road string
---@param finishLine? string
---@param laps? integer
---@param playerLap? integer
---@param maxRacers? integer
function Vehicle.SetupRace(road, finishLine, laps, playerLap, maxRacers)
end

--[[
    Shows or hides the race timer, with an optional time to beat in seconds.

    Example (FP_Paris_Qualifier.lua):
    ```lua
    Vehicle.ShowRaceTimer(true, self.fTime2Beat)
    ```
]]
---@param show boolean
---@param bestTime? number
function Vehicle.ShowRaceTimer(show, bestTime)
end

--[[
    Spawns a racer defined with CreateRacer. The callback runs when it is there.

    Example (Act_1_Race.lua):
    ```lua
    Vehicle.SpawnRacer(a_tRacer.Name, x, y, z)
    ```
]]
---@param name string
---@param x number # position
---@param y number # position (height)
---@param z number # position
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Vehicle.SpawnRacer(name, x, y, z, callback, self, data)
end

--[[
    Makes the vehicle burn.

    Example (Act_1_Race.lua):
    ```lua
    Vehicle.StartFireEffect(a_hTunnelCrasher)
    ```
]]
---@param vehicle Handle
function Vehicle.StartFireEffect(vehicle)
end

--[[
    Moves the vehicle along a recorded drive, for example "A1Race_Crash1.vcr". The callback runs at the end.

    Example (Act_3_Mission_3.lua):
    ```lua
    Vehicle.StartPlayback(hTruck, "A3M3_Truck1.vcr", "Act_3_Mission_3.Truck1Out")
    ```
]]
---@param vehicle Handle
---@param recording string
---@param callback? string # the function to call, as "Module.Function"
---@param self? table # given to your function as its first value
---@param data? table # a list; its values are given to your function at the end
function Vehicle.StartPlayback(vehicle, recording, callback, self, data)
end

--[[
    Starts or stops the race timer and returns its time.

    Example (FP_Paris_Qualifier.lua):
    ```lua
    local fLaptime = Vehicle.StartRaceTimer(false)
    ```
]]
---@param start boolean
---@return number
function Vehicle.StartRaceTimer(start)
end

--[[
    Makes the vehicle smoke.

    Example (DamageVehicle.lua):
    ```lua
    Vehicle.StartSmokeEffect(hVehicle)
    ```
]]
---@param vehicle Handle
function Vehicle.StartSmokeEffect(vehicle)
end

--[[
    Sets whether the traffic reacts to accidents.
]]
---@param enable boolean
function Vehicle.TrafficAccidentResponse(enable)
end

--[[
    Turns the headlights off.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Vehicle.TurnHeadlightsOff(hVehicle)
    ```
]]
---@param vehicle Handle|string
function Vehicle.TurnHeadlightsOff(vehicle)
end

--[[
    Turns the headlights on.

    Example (SOE_2_Mission_2.lua):
    ```lua
    Vehicle.TurnHeadlightsOn(hVehicle)
    ```
]]
---@param vehicle Handle|string
---@param option? boolean # meaning unknown
function Vehicle.TurnHeadlightsOn(vehicle, option)
end

--[[
    Makes people get out. who: a list of seats or people, or a bool: true lets the driver stay, false takes everyone. The first callback runs for each person, the second when all are out.

    Example (WRAPPER_Vehicle.lua):
    ```lua
    Vehicle.UnboardAll(hVehicle, true, a_sCallback, self, a_tCallbackParams, a_sCallbackAll, self2, a_tCallbackParams2)
    ```
]]
---@param vehicle Handle
---@param who table|boolean # a list of seats or people, or a bool: true lets the driver stay, false takes everyone
---@param callbackEach? string
---@param self1? table
---@param data1? table
---@param callbackAll? string
---@param self2? table
---@param data2? table
function Vehicle.UnboardAll(vehicle, who, callbackEach, self1, data1, callbackAll, self2, data2)
end
