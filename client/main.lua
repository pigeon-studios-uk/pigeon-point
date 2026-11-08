--[[
    Pigeon Point: client.

    B points the player's finger where the camera is looking, with GTA Online's own pointing animation
    (the task_mp_pointing move network in anim@mp_point). The arm follows the camera up, down and around,
    and drops a little when something is in the way. Press again (or let go, with Config.Mode = 'hold') to
    stop. Move networks are synced by the game, so everyone sees where the player points.

    Only on foot: in a vehicle the key does nothing, so it can share B with a seatbelt key.
]]

local RESOURCE = GetCurrentResourceName()

local DICT = 'anim@mp_point'
local NETWORK = 'task_mp_pointing'
local NETWORK_FLAGS = 24
local FIRST_PERSON = 4
local REACH = 0.6               -- metres in front of the shoulder checked for something in the way

-- 'auto' follows ox_lib's language (the ox:locale convar), and English when that isn't set.
local locale = Config.Locale == 'auto' and GetConvar('ox:locale', 'en') or Config.Locale
local strings = Locales[locale] or Locales.en

local pointing = false

local function clamp(value, low, high)
    return math.max(low, math.min(high, value))
end

local function cantHere(ped)
    return IsPedInAnyVehicle(ped, true) or IsPedSwimming(ped) or IsPedFalling(ped) or IsPedRagdoll(ped)
        or IsPedDeadOrDying(ped, true) or IsPedClimbing(ped)
end

--- Is something right in front of the pointing arm? Then the arm is lowered.
local function blocked(ped, heading)
    local angle = math.rad(clamp(heading, -180.0, 180.0))
    local x, y = -math.sin(angle) * REACH, math.cos(angle) * REACH
    local from = GetOffsetFromEntityInWorldCoords(ped, 0.0, 0.0, 0.6)
    local to = GetOffsetFromEntityInWorldCoords(ped, x, y, 0.6)
    local test = StartShapeTestCapsule(from.x, from.y, from.z, to.x, to.y, to.z, 0.2, 95, ped, 7)
    local _, hit = GetShapeTestResult(test)
    return hit == 1 or hit == true
end

local function stop()
    if not pointing then return end
    pointing = false
    local ped = PlayerPedId()
    RequestTaskMoveNetworkStateTransition(ped, 'Stop')
    if not IsPedInjured(ped) then ClearPedSecondaryTask(ped) end
    if not IsPedInAnyVehicle(ped, true) then SetPedCurrentWeaponVisible(ped, true, true, true, true) end
end

local function start()
    if pointing then return end
    local ped = PlayerPedId()
    if cantHere(ped) then return end
    if not HasAnimDictLoaded(DICT) then
        RequestAnimDict(DICT)
        local giveUp = GetGameTimer() + 3000
        while not HasAnimDictLoaded(DICT) and GetGameTimer() < giveUp do Wait(0) end
        if not HasAnimDictLoaded(DICT) then return end
    end

    pointing = true
    SetPedCurrentWeaponVisible(ped, false, true, true, true)
    TaskMoveNetworkByName(ped, NETWORK, 0.5, false, DICT, NETWORK_FLAGS)
    RemoveAnimDict(DICT)

    CreateThread(function()
        local started = GetGameTimer()
        while pointing do
            ped = PlayerPedId()
            if cantHere(ped) then
                stop()
            elseif not IsTaskMoveNetworkActive(ped) then
                -- Give the network a moment to start; after that, another task ended it.
                if GetGameTimer() - started > 1000 then stop() end
            else
                local pitch = clamp(GetGameplayCamRelativePitch(), -70.0, 42.0)
                local heading = clamp(GetGameplayCamRelativeHeading(), -180.0, 180.0)
                SetTaskMoveNetworkSignalFloat(ped, 'Pitch', (pitch + 70.0) / 112.0)
                SetTaskMoveNetworkSignalFloat(ped, 'Heading', 1.0 - (heading + 180.0) / 360.0)
                SetTaskMoveNetworkSignalBool(ped, 'isBlocked', blocked(ped, heading))
                SetTaskMoveNetworkSignalBool(ped, 'isFirstPerson', GetCamViewModeForContext(GetCamActiveViewModeContext()) == FIRST_PERSON)
            end
            Wait(0)
        end
    end)
end

---------------------------------------------------------------------------
-- Key, command and exports

local description = strings.key_point or Locales.en.key_point

if Config.Mode == 'hold' then
    RegisterCommand('+' .. Config.Command, start, false)
    RegisterCommand('-' .. Config.Command, stop, false)
    RegisterKeyMapping('+' .. Config.Command, description, 'keyboard', Config.Key)
else
    RegisterCommand(Config.Command, function()
        if pointing then stop() else start() end
    end, false)
    RegisterKeyMapping(Config.Command, description, 'keyboard', Config.Key)
end

--- True while the player is pointing.
exports('IsPointing', function() return pointing end)

--- Stops pointing, for example before another resource plays an animation.
exports('Stop', stop)

AddEventHandler('onResourceStop', function(resource)
    if resource == RESOURCE then stop() end
end)
