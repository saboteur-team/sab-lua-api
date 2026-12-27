---@meta

--[[
    The constants of the game's scripts (Modules/__MagicNumbers.lua). The game knows only the numbers;
    the names exist in every script that is loaded together with the game's own scripts.
]]

---A handle: the game's reference to an object, a person or a sound.
---@class Handle : userdata

---How to move.
---@alias MovementType integer
---| 0 # cMOVE_NORMAL
---| 1 # cMOVE_FAST
---| 2 # cMOVE_STALK
---| 3 # cMOVE_PANIC
---| 4 # cMOVE_FORCERUN
---| 5 # cMOVE_GOOSESTEP
---| 100 # cMOVE_PRISONER
---@type MovementType
cMOVE_NORMAL = 0
---@type MovementType
cMOVE_FAST = 1
---@type MovementType
cMOVE_STALK = 2
---@type MovementType
cMOVE_PANIC = 3
---@type MovementType
cMOVE_FORCERUN = 4
---@type MovementType
cMOVE_GOOSESTEP = 5
---@type MovementType
cMOVE_PRISONER = 100

---When a character reaches or gives up a destination.
---@alias DestinationType integer
---| 0 # cDESTINATION_NORMAL
---| 1 # cDESTINATION_GO_UNTIL_SEAN_CLOSE
---| 2 # cDESTINATION_GO_NO_MATTER_WHAT
---@type DestinationType
cDESTINATION_NORMAL = 0
---@type DestinationType
cDESTINATION_GO_UNTIL_SEAN_CLOSE = 1
---@type DestinationType
cDESTINATION_GO_NO_MATTER_WHAT = 2

---What happens at the end of a path.
---@alias PathType integer
---| 0 # cPATHTYPE_ONCE
---| 1 # cPATHTYPE_LOOP
---| 2 # cPATHTYPE_BOUNCE
---| 3 # cPATHTYPE_RANDOM
---@type PathType
cPATHTYPE_ONCE = 0
---@type PathType
cPATHTYPE_LOOP = 1
---@type PathType
cPATHTYPE_BOUNCE = 2
---@type PathType
cPATHTYPE_RANDOM = 3

---The side a character is on.
---@alias TeamId integer
---| -1 # cTEAM_NONE
---| 0 # cTEAM_NAZI
---| 1 # cTEAM_PLAYER
---| 2 # cTEAM_CIVILIAN
---| 3 # cTEAM_ALLY
---@type TeamId
cTEAM_NONE = -1
---@type TeamId
cTEAM_NAZI = 0
---@type TeamId
cTEAM_PLAYER = 1
---@type TeamId
cTEAM_CIVILIAN = 2
---@type TeamId
cTEAM_ALLY = 3

---The needs of a character, which make it use attraction points.
---@alias NeedType integer
---| 0 # cNEED_FOOD
---| 1 # cNEED_FUN
---| 2 # cNEED_SOCIAL
---| 3 # cNEED_SEX
---| 4 # cNEED_SAFETY
---| 5 # cNEED_ALARM
---| 6 # cNEED_HUNT
---@type NeedType
cNEED_FOOD = 0
---@type NeedType
cNEED_FUN = 1
---@type NeedType
cNEED_SOCIAL = 2
---@type NeedType
cNEED_SEX = 3
---@type NeedType
cNEED_SAFETY = 4
---@type NeedType
cNEED_ALARM = 5
---@type NeedType
cNEED_HUNT = 6

---Whom a character attacks.
---@alias CombatTargetFlag integer
---| 0 # cTARGET_ALLENEMIES
---| 1 # cTARGET_ALLENEMIESHOSTILE
---| 2 # cTARGET_ENEMYLIST
---| 3 # cTARGET_PLAYER
---| 4 # cTARGET_NAZI
---| 5 # cTARGET_CIVILIAN
---| 6 # cTARGET_RESISTANCE
---| 7 # cTARGET_REACTTODAMAGE
---| 8 # cTARGET_SQUADASSIST
---| 9 # cTARGET_NOAUTORESPONSE
---@type CombatTargetFlag
cTARGET_ALLENEMIES = 0
---@type CombatTargetFlag
cTARGET_ALLENEMIESHOSTILE = 1
---@type CombatTargetFlag
cTARGET_ENEMYLIST = 2
---@type CombatTargetFlag
cTARGET_PLAYER = 3
---@type CombatTargetFlag
cTARGET_NAZI = 4
---@type CombatTargetFlag
cTARGET_CIVILIAN = 5
---@type CombatTargetFlag
cTARGET_RESISTANCE = 6
---@type CombatTargetFlag
cTARGET_REACTTODAMAGE = 7
---@type CombatTargetFlag
cTARGET_SQUADASSIST = 8
---@type CombatTargetFlag
cTARGET_NOAUTORESPONSE = 9

---A phase in the use of an attraction point.
---@alias AttractionPtAnimation integer
---| 0 # cATTRPT_ONINTOENTER
---| 1 # cATTRPT_ONIDLE
---| 2 # cATTRPT_ONOUTOFENTER
---| 3 # cATTRPT_ONCOMPLETION
---| 0 # cATTRPT_INTO
---| 1 # cATTRPT_IDLE
---| 2 # cATTRPT_OUTOF
---@type AttractionPtAnimation
cATTRPT_ONINTOENTER = 0
---@type AttractionPtAnimation
cATTRPT_ONIDLE = 1
---@type AttractionPtAnimation
cATTRPT_ONOUTOFENTER = 2
---@type AttractionPtAnimation
cATTRPT_ONCOMPLETION = 3
---@type AttractionPtAnimation
cATTRPT_INTO = 0
---@type AttractionPtAnimation
cATTRPT_IDLE = 1
---@type AttractionPtAnimation
cATTRPT_OUTOF = 2

---When a trigger region calls your function.
---@alias TriggerEventType integer
---| 0 # cTRIGGEREVENT_ONENTER
---| 1 # cTRIGGEREVENT_ONEXIT
---| 2 # cTRIGGEREVENT_ONACTIVATE
---| 3 # cTRIGGEREVENT_ONENTER_SMART
---@type TriggerEventType
cTRIGGEREVENT_ONENTER = 0
---@type TriggerEventType
cTRIGGEREVENT_ONEXIT = 1
---@type TriggerEventType
cTRIGGEREVENT_ONACTIVATE = 2
---@type TriggerEventType
cTRIGGEREVENT_ONENTER_SMART = 3

---The state of a zone ("will to fight").
---@alias ZoneState integer
---| 0 # cZONESTATE_LOWWTF
---| 1 # cZONESTATE_HIGHWTF
---| 2 # cZONESTATE_LOWCOLOR_HIGHTAG
---| 3 # cZONESTATE_HIGHCOLOR_LOWTAG
---@type ZoneState
cZONESTATE_LOWWTF = 0
---@type ZoneState
cZONESTATE_HIGHWTF = 1
---@type ZoneState
cZONESTATE_LOWCOLOR_HIGHTAG = 2
---@type ZoneState
cZONESTATE_HIGHCOLOR_LOWTAG = 3

---How a zone changes its edit nodes.
---@alias ZoneTransition integer
---| 0 # cENT_IMMEDIATE
---| 1 # cENT_DURINGSTREAM
---| 2 # cENT_NOCHANGE
---| 3 # cENT_REALLYNOCHANGE
---@type ZoneTransition
cENT_IMMEDIATE = 0
---@type ZoneTransition
cENT_DURINGSTREAM = 1
---@type ZoneTransition
cENT_NOCHANGE = 2
---@type ZoneTransition
cENT_REALLYNOCHANGE = 3

---The templates of the HUD.
---@alias HUDTemplateId integer
---| 0 # cHTM_Blank
---| 1 # cHTM_LanguageSelection
---| 2 # cHTM_LegalInfo
---| 3 # cHTM_Loading
---| 4 # cHTM_Transition
---| 5 # cHTM_Default
---| 6 # cHTM_Cinematic
---| 7 # cHTM_Shop
---| 8 # cHTM_Garage
---| 9 # cHTM_PauseMenu
---| 10 # cHTM_MissionFail
---| 11 # cHTM_Death
---| 12 # cHTM_PerksPopup
---| 13 # cHTM_MissionMessage
---| 14 # cHTM_BirdHunt
---| 15 # cHTM_DLCMiniGame
---| 16 # cHTM_Tutorial_Ambient
---| 17 # cHTM_Tutorial_Disguise
---| 18 # cHTM_Tutorial_Suspicion
---| 19 # cHTM_Tutorial_WTF
---@type HUDTemplateId
cHTM_Blank = 0
---@type HUDTemplateId
cHTM_LanguageSelection = 1
---@type HUDTemplateId
cHTM_LegalInfo = 2
---@type HUDTemplateId
cHTM_Loading = 3
---@type HUDTemplateId
cHTM_Transition = 4
---@type HUDTemplateId
cHTM_Default = 5
---@type HUDTemplateId
cHTM_Cinematic = 6
---@type HUDTemplateId
cHTM_Shop = 7
---@type HUDTemplateId
cHTM_Garage = 8
---@type HUDTemplateId
cHTM_PauseMenu = 9
---@type HUDTemplateId
cHTM_MissionFail = 10
---@type HUDTemplateId
cHTM_Death = 11
---@type HUDTemplateId
cHTM_PerksPopup = 12
---@type HUDTemplateId
cHTM_MissionMessage = 13
---@type HUDTemplateId
cHTM_BirdHunt = 14
---@type HUDTemplateId
cHTM_DLCMiniGame = 15
---@type HUDTemplateId
cHTM_Tutorial_Ambient = 16
---@type HUDTemplateId
cHTM_Tutorial_Disguise = 17
---@type HUDTemplateId
cHTM_Tutorial_Suspicion = 18
---@type HUDTemplateId
cHTM_Tutorial_WTF = 19

---The icon of a marker on the minimap.
---@alias MarkerMinimapIcon integer
---| 0 # cMMI_HidingSpot
---| 1 # cMMI_Objective
---| 2 # cMMI_Destroy
---| 3 # cMMI_MissionGiver
---| 4 # cMMI_SafeHouse
---| 5 # cMMI_Waypoint
---| 6 # cMMI_Escort
---| 7 # cMMI_Ambush
---| 8 # cMMI_BirdHunt
---| 9 # cMMI_Race
---| 10 # cMMI_DLC
---@type MarkerMinimapIcon
cMMI_HidingSpot = 0
---@type MarkerMinimapIcon
cMMI_Objective = 1
---@type MarkerMinimapIcon
cMMI_Destroy = 2
---@type MarkerMinimapIcon
cMMI_MissionGiver = 3
---@type MarkerMinimapIcon
cMMI_SafeHouse = 4
---@type MarkerMinimapIcon
cMMI_Waypoint = 5
---@type MarkerMinimapIcon
cMMI_Escort = 6
---@type MarkerMinimapIcon
cMMI_Ambush = 7
---@type MarkerMinimapIcon
cMMI_BirdHunt = 8
---@type MarkerMinimapIcon
cMMI_Race = 9
---@type MarkerMinimapIcon
cMMI_DLC = 10

---The icon of a marker in the world.
---@alias ObjectiveMarkerType integer
---| 0 # cOM_Objective
---| 1 # cOM_Goto
---| 2 # cOM_Use
---| 3 # cOM_Destroy
---| 4 # cOM_Kill
---| 5 # cOM_HidingSpot
---| 6 # cOM_MissionGiver
---| 7 # cOM_Vendor
---| 8 # cOM_SafeHouse
---| 9 # cOM_Waypoint
---| 10 # cOM_Escort
---@type ObjectiveMarkerType
cOM_Objective = 0
---@type ObjectiveMarkerType
cOM_Goto = 1
---@type ObjectiveMarkerType
cOM_Use = 2
---@type ObjectiveMarkerType
cOM_Destroy = 3
---@type ObjectiveMarkerType
cOM_Kill = 4
---@type ObjectiveMarkerType
cOM_HidingSpot = 5
---@type ObjectiveMarkerType
cOM_MissionGiver = 6
---@type ObjectiveMarkerType
cOM_Vendor = 7
---@type ObjectiveMarkerType
cOM_SafeHouse = 8
---@type ObjectiveMarkerType
cOM_Waypoint = 9
---@type ObjectiveMarkerType
cOM_Escort = 10

---The status of an objective.
---@alias ObjectiveStatus integer
---| 0 # eOS_NONE
---| 1 # eOS_INACTIVE
---| 2 # eOS_ACTIVE
---| 3 # eOS_CANCELLED
---| 4 # eOS_COMPLETED
---| 5 # eOS_FAILED
---| 6 # eOS_SELECTED
---@type ObjectiveStatus
eOS_NONE = 0
---@type ObjectiveStatus
eOS_INACTIVE = 1
---@type ObjectiveStatus
eOS_ACTIVE = 2
---@type ObjectiveStatus
eOS_CANCELLED = 3
---@type ObjectiveStatus
eOS_COMPLETED = 4
---@type ObjectiveStatus
eOS_FAILED = 5
---@type ObjectiveStatus
eOS_SELECTED = 6

---The icon of an objective in the list.
---@alias ObjectiveType integer
---| 0 # eOT_NONE
---| 1 # eOT_GOTO
---| 2 # eOT_KILL
---| 3 # eOT_DEFEND
---| 4 # eOT_USE
---| 5 # eOT_DESTROY
---| 6 # eOT_HEART
---| 7 # eOT_PLACE
---| 8 # eOT_LAP
---| 9 # eOT_TIMER
---@type ObjectiveType
eOT_NONE = 0
---@type ObjectiveType
eOT_GOTO = 1
---@type ObjectiveType
eOT_KILL = 2
---@type ObjectiveType
eOT_DEFEND = 3
---@type ObjectiveType
eOT_USE = 4
---@type ObjectiveType
eOT_DESTROY = 5
---@type ObjectiveType
eOT_HEART = 6
---@type ObjectiveType
eOT_PLACE = 7
---@type ObjectiveType
eOT_LAP = 8
---@type ObjectiveType
eOT_TIMER = 9

---How an execution is done.
---@alias ExecutionType integer
---| 0 # cEXECUTION_ONEBYONE_KNEELING
---| 1 # cEXECUTION_ONEBYONE_STANDING
---| 2 # cEXECUTION_KILLALLATONCE
---| 3 # cEXECUTION_SWEEP
---@type ExecutionType
cEXECUTION_ONEBYONE_KNEELING = 0
---@type ExecutionType
cEXECUTION_ONEBYONE_STANDING = 1
---@type ExecutionType
cEXECUTION_KILLALLATONCE = 2
---@type ExecutionType
cEXECUTION_SWEEP = 3

---The paper of a mission message.
---@alias MissionMessageType integer
---| 1 # cMESSAGETYPE_PAPER
---| 2 # cMESSAGETYPE_TELEGRAM
---| 3 # cMESSAGETYPE_LACE
---| 4 # cMESSAGETYPE_TELEGRAM_RES
---| 5 # cMESSAGETYPE_BELLENAPKIN_V
---| 6 # cMESSAGETYPE_PAPER_RES
---| 7 # cMESSAGETYPE_PAPER_S
---| 8 # cMESSAGETYPE_LINEPAPER
---| 9 # cMESSAGETYPE_LINEPAPER_RES
---@type MissionMessageType
cMESSAGETYPE_PAPER = 1
---@type MissionMessageType
cMESSAGETYPE_TELEGRAM = 2
---@type MissionMessageType
cMESSAGETYPE_LACE = 3
---@type MissionMessageType
cMESSAGETYPE_TELEGRAM_RES = 4
---@type MissionMessageType
cMESSAGETYPE_BELLENAPKIN_V = 5
---@type MissionMessageType
cMESSAGETYPE_PAPER_RES = 6
---@type MissionMessageType
cMESSAGETYPE_PAPER_S = 7
---@type MissionMessageType
cMESSAGETYPE_LINEPAPER = 8
---@type MissionMessageType
cMESSAGETYPE_LINEPAPER_RES = 9

---How urgent a mission message is.
---@alias MissionMessagePriority integer
---| 0 # cMESSAGEPRIORITY_LOW
---| 1 # cMESSAGEPRIORITY_NORMAL
---| 1 # cMESSAGEPRIORITY_DEFAULT
---| 1 # cMESSAGEPRIORITY_MEDIUM
---| 2 # cMESSAGEPRIORITY_HIGH
---@type MissionMessagePriority
cMESSAGEPRIORITY_LOW = 0
---@type MissionMessagePriority
cMESSAGEPRIORITY_NORMAL = 1
---@type MissionMessagePriority
cMESSAGEPRIORITY_DEFAULT = 1
---@type MissionMessagePriority
cMESSAGEPRIORITY_MEDIUM = 1
---@type MissionMessagePriority
cMESSAGEPRIORITY_HIGH = 2

-- other constants
cPREDEFMOD_IDLE = 0
cPREDEFMOD_COMBAT = 1
cSTATE_NULL = 0
cSTATE_IDLE = 1
cSTATE_CONFIGURE = 2
cSTATE_COMBAT = 3
cSTATE_INVESTIGATE = 10
cSTATE_INVESTIGATE_THREAT = 11
cSTATE_HUNT = 12
cSTATE_SCRIPTSEQUENCE = 40
cSTATE_ALERTED = 2
cSTATE_ALARMED = 3
cSTATE_HUNTING = 4
cSTATE_INVESTIGATING = 5
cMUSIC_SILENCE = 0
cMUSIC_RADIO = 1
cMUSIC_EXPLORE = 2
cMUSIC_ACTION = 3
cMUSIC_CRAZY = 4
cMUSIC_STEALTH = 5
cMUSIC_ZEP_ACTION = 6
cMUSIC_ZEP_END = 7
cHUD_ALIGN_LEFT = 0
cHUD_ALIGN_XCENTER = 1
cHUD_ALIGN_RIGHT = 2
cHUD_ALIGN_TOP = 3
cHUD_ALIGN_YCENTER = 4
cHUD_ALIGN_BOTTOM = 5
cRH_None = 0
cRH_Normal = 1
cRH_TimeTrial = 2
cDAMAGE_BULLETS = 1
cDAMAGE_COLLISIONS = 2
cDAMAGE_CHARACTERS = 4
cDAMAGE_EXPLOSIONS = 8
cCONVERSATION_NOSTATUS = -1
cCONVERSATION_ACCEPTED = 0
cCONVERSATION_DECLINED = 1
cCONVERSATION_INTERRUPTED = 2
cCONVERSATION_FINISHED = 3
cCINEMATIC_FAILED = 0
cCINEMATIC_SKIPPED = 1
cCINEMATIC_FINISHED = 2
cTCredits = 0
cTTitleScreen = 1
cTCrosshairs = 2
cTBirdHunt = 3
cTDamage = 4
cTHealth = 5
cTTMoneyTracker = 6
cTSabotage = 7
cTDebugText = 8
cTObjectiveTray = 9
cTToolTipText = 10
cTUpdateText = 11
cTSubtitleText = 12
cTDirectionalArrow = 13
cTTimer = 14
cTSuspicionMeter = 15
cTButtonSelect = 16
cTInventory = 17
cTTutorial = 18
cTButtonPrompt = 19
cTMiniGameObject = 20
cTCarDashboard = 21
cTMinimap = 22
cTPerksPopup = 23
cTMissionMessage = 24
cTMissionMessageNotification = 25
cTMissionComplete = 26
cTLanguageSelect = 27
cTLegal = 28
cTDLCMiniGame = 29
cTBladeScreen = 30
cTStartScreen = 31
cTShop = 32
cTGarage = 33
cTLoadingScreen = 34
cTPauseMenu = 35
cTAdvancedTutorial = 36
cTSignIn = 37
cTKeyboardUI = 38
cTAutoSave = 39
cTMessagebox = 40
cPROGRESSBAR_MANUAL = 0
cPROGRESSBAR_HEALTH = 1
cPROGRESSBAR_TIMER_UP = 2
cPROGRESSBAR_TIMER_DOWN = 3
cLIGHTGROUP_ALARMS = 1
eSAB_ITEM_Unknown = 0
eSAB_ITEM_RDXDetonator = 1
eSAB_ITEM_RDXCharge = 2
eSAB_ITEM_TrapBomb = 3
eSAB_ITEM_BridgeKiller = 4
eSAB_ITEM_Dynamite = 5
cSOLDIER_MOVE_FORWARD = "<SMF>"
cSOLDIER_MOVE_BACK = "<SMB>"
cSOLDIER_STRAFE_LEFT = "<SSL>"
cSOLDIER_STRAFE_RIGHT = "<SSR>"
cSOLDIER_TURN_LEFT = "<STL>"
cSOLDIER_TURN_RIGHT = "<STR>"
cSOLDIER_LOOK_UP = "<SLU>"
cSOLDIER_LOOK_DOWN = "<SLD>"
cSOLDIER_ACTION = "<SAN>"
cSOLDIER_JUMP = "<SJP>"
cSOLDIER_FIRE = "<SF1>"
cSOLDIER_FIRE2 = "<SF2>"
cSOLDIER_GRENADE = "<SGR>"
cSOLDIER_GRAB_ATTACK = "<SGA>"
cSOLDIER_STRONG_ATTACK = "<SSA>"
cSOLDIER_WEAK_ATTACK = "<SWA>"
cSOLDIER_GRAB_CLAMBER = "<SGC>"
cSOLDIER_RELEASE_CLAMBER = "<SRC>"
cSOLDIER_AUTO_TARGET = "<SAT>"
cSOLDIER_ZOOM = "<SZM>"
cSOLDIER_WEAPON = "<SWP>"
cSOLDIER_SPRINT = "<SSP>"
cSOLDIER_SABOTAGE = "<SSB>"
cSOLDIER_SNEAK = "<SSK>"
cOPTION_MENU = "<OPM>"
cDOSSIER_SCREEN = "<DSS>"
cINVENTORY_SHOW = "<INS>"
cINVENTORY_UP = "<INU>"
cINVENTORY_DOWN = "<IND>"
cINVENTORY_LEFT = "<INL>"
cINVENTORY_RIGHT = "<INR>"
cMENU_UP = "<MNU>"
cMENU_DOWN = "<MND>"
cMENU_LEFT = "<MNL>"
cMENU_RIGHT = "<MNR>"
cMENU_SELECT = "<MNS>"
cMENU_CANCEL = "<MNC>"
cCONVERSATION_UP = "<CVU>"
cCONVERSATION_DOWN = "<CVD>"
cCONVERSATION_LEFT = "<CVL>"
cCONVERSATION_RIGHT = "<CVR>"
cCONVERSATION_FOCUS = "<CVF>"
cFOCUS_OBJECTIVE = "<FOB>"
cFOCUS_OBJECTIVE_PREV = "<FOP>"
cFOCUS_OBJECTIVE_NEXT = "<FON>"
cVEHICLE_ENTEREXIT = "<VEE>"
cVEHICLE_GAS = "<VGS>"
cVEHICLE_BRAKE = "<VBR>"
cVEHICLE_HANDBRAKE = "<VHB>"
cVEHICLE_HONK = "<VHK>"
cCINEMATIC_SKIP = "<CSK>"
cCINEMATIC_TOGGLECAM = "<CTC>"
cVEHICLE_FIRE = "<VF1>"
cVEHICLE_FIRE2 = "<VF2>"
cSEAT_CAM_TOGGLE = "<SCT>"
cDIVERSION = 0
cBACKUP = 1
cGETAWAY = 2
cSHOPKEEPER = 3
cDAWN = 6
cNOON = 12
cDUSK = 18
cNIGHT = 24
