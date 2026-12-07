-- Limbo x L4D HUD port (v4). One file: L4D layout/data from the addon resources, runtime, entry.
-- Materials ship in materials/. Hints are handled by Game Instructor Framework, not this file.

-- ===== data =====
local L4D2 = {
  colors = {
    Orange = "255 176 0 255",
    OrangeDim = "255 176 0 120",
    LightOrange = "188 112 0 128",
    Red = "192 28 0 140",
    Black = "0 0 0 255",
    HealthHurtRed = "192 28 0 255",
    TransparentDarkBlack = "0 0 0 220",
    TransparentBlack = "0 0 0 196",
    TransparentLightBlack = "0 0 0 90",
    ProgressGreen = "0 128 0 255",
    HealthGreen = "0 200 0 255",
    BrightGreen = "0 255 0 255",
    BrightRed = "255 0 0 255",
    DeepRed = "168 26 26 255",
    Blue = "138 182 219 255",
    Tan = "209 199 151 255",
    BrightGray = "216 216 216 255",
    MediumGray = "145 145 145 255",
    TransparentGray = "192 192 192 192",
    Gray = "192 192 192 255",
    DarkGray = "64 64 64 255",
    DarkerGray = "40 40 40 255",
    Yellow = "255 255 0 255",
    White = "255 255 255 255",
    TransparentLightRed = "255 0 0 90",
    HudIcon_Cyan = "0 255 255 120",
    HudIcon_Cyan_Pulse = "0 255 255 255",
    BrightCyan = "0 255 255 255",
    Credits = "192 192 192 192",
    TransparentGreen = "64 255 64 192",
    LightBlue = "60 143 175 255",
    Blank = "0 0 0 0",
    ForTesting = "255 0 0 32",
    ForTesting_Magenta = "255 0 255 255",
    ForTesting_MagentaDim = "255 0 255 120",
    dialogueSubTitle = "158 158 158 255",
    VersusBrown = "129 114 89 255",
    VersusSelected = "143 50 19 255",
    VersusDarkGrey = "55 56 60 255",
  },
  fonts = {
    Default = {
      ["1"] = {
        tall = "12",
        weight = "400",
        range = "0x0000 0x017F",
        antialias = "1",
      },
    },
    DefaultDropShadow = {
      ["1"] = {
        tall = "12",
        weight = "900",
        range = "0x0000 0x017F",
        dropshadow = "1",
        antialias = "1",
      },
    },
    DefaultDropShadowBold = {
      ["1"] = {
        tall = "12",
        weight = "900",
        range = "0x0000 0x017F",
        dropshadow = "1",
        antialias = "1",
      },
    },
    DefaultSmall = {
      ["1"] = {
        tall = "12",
        weight = "0",
        range = "0x0000 0x017F",
        antialias = "1",
      },
    },
    DefaultVerySmall = {
      ["1"] = {
        name = "Tahoma",
        tall = "12",
        weight = "0",
        range = "0x0000 0x017F",
        antialias = "1",
      },
    },
    DefaultLarge = {
      ["1"] = {
        tall = "18",
        weight = "700",
        antialias = "1",
      },
    },
    DefaultLargeDropShadow = {
      ["1"] = {
        tall = "18",
        weight = "700",
        antialias = "1",
        dropshadow = "1",
      },
    },
    DefaultLargeDropShadowBold = {
      ["1"] = {
        tall = "18",
        weight = "700",
        antialias = "1",
        dropshadow = "1",
      },
    },
    DefaultMedium = {
      ["1"] = {
        tall = "12",
        weight = "400",
        antialias = "1",
      },
    },
    FrameTitle = {
      ["1"] = {
        tall = "18",
        weight = "700",
        antialias = "1",
      },
    },
    HudHintText = {
      ["1"] = {
        tall = "12",
        weight = "400",
        antialias = "1",
      },
    },
    AwardText = {
      ["1"] = {
        tall = "12",
        weight = "700",
        dropshadow = "1",
        antialias = "1",
      },
    },
    MessageText = {
      ["1"] = {
        tall = "10",
        weight = "400",
        antialias = "1",
      },
    },
    OuttroStatsCrawl = {
      ["1"] = {
        tall = "14",
        weight = "400",
        antialias = "1",
      },
    },
    OuttroStatsCrawlUnderline = {
      ["1"] = {
        tall = "16",
        weight = "400",
        antialias = "1",
      },
    },
    OuttroStatsCrawlTitles = {
      ["1"] = {
        tall = "18",
        weight = "400",
        antialias = "1",
      },
    },
    PlayerDisplayName = {
      ["1"] = {
        tall = "14",
        weight = "400",
        antialias = "1",
      },
    },
    PlayerDisplayNameSmall = {
      ["1"] = {
        tall = "12",
        weight = "400",
        antialias = "1",
      },
    },
    PlayerDisplayHealth = {
      ["1"] = {
        tall = "15",
        weight = "400",
        antialias = "1",
      },
    },
    HudNumbersSmall = {
      ["1"] = {
        tall = "16",
        weight = "1000",
        additive = "1",
        antialias = "1",
        range = "0x0000 0x017F",
      },
    },
    HudSelectionNumbers = {
      ["1"] = {
        tall = "11",
        weight = "700",
        antialias = "1",
        additive = "1",
        range = "0x0000 0x017F",
      },
    },
    HudSelectionText = {
      ["1"] = {
        tall = "11",
        weight = "700",
        antialias = "1",
        yres = "1 599",
        range = "0x0000 0x017F",
        additive = "1",
      },
      ["2"] = {
        tall = "11",
        weight = "700",
        antialias = "1",
        yres = "600 767",
        range = "0x0000 0x017F",
        additive = "1",
      },
      ["3"] = {
        tall = "12",
        weight = "900",
        antialias = "1",
        yres = "768 1023",
        range = "0x0000 0x017F",
      },
      ["4"] = {
        tall = "16",
        weight = "900",
        antialias = "1",
        yres = "1024 1199",
        range = "0x0000 0x017F",
      },
      ["5"] = {
        tall = "17",
        weight = "1000",
        antialias = "1",
        yres = "1200 10000",
        range = "0x0000 0x017F",
      },
    },
    DebugOverlay = {
      ["1"] = {
        name = "Courier New",
        weight = "400",
        outline = "1",
        range = "0x0000 0x017F",
      },
    },
    ClientTitleFont = {
      ["1"] = {
        name = "Stubble bold",
        tall = "60",
        weight = "700",
        antialias = "1",
      },
    },
    InstructorButtons = {
      ["1"] = {
        bitmap = "1",
        name = "Buttons",
        scalex = "0.8",
        scaley = "0.8",
      },
    },
    InstructorButtonsSteamController = {
      ["1"] = {
        bitmap = "1",
        name = "ButtonsSC",
        scalex = "0.5",
        scaley = "0.5",
      },
    },
    GameUIButtons = {
      ["1"] = {
        bitmap = "1",
        name = "Buttons",
        scalex = "0.5",
        scaley = "0.5",
      },
    },
    HudNumbers = {
      ["1"] = {
        name = "Stubble bold",
        tall = "28",
        weight = "400",
        additive = "1",
        antialias = "1",
      },
    },
    SurvivalNumbers = {
      ["1"] = {
        name = "Stubble bold",
        tall = "38",
        weight = "400",
        additive = "1",
        antialias = "1",
      },
    },
    HudAmmo = {
      ["1"] = {
        weight = "0",
        additive = "1",
        antialias = "1",
      },
    },
    HudAmmoSmall = {
      ["1"] = {
        weight = "0",
        additive = "1",
        antialias = "1",
      },
    },
    HUDHealth = {
      ["1"] = {
        weight = "0",
        additive = "1",
        antialias = "1",
      },
    },
    SpectatorTarget = {
      ["1"] = {
        tall = "14",
        weight = "400",
        additive = "1",
        antialias = "1",
      },
    },
    CloseCaption_Normal = {
      ["1"] = {
        tall = "26",
        weight = "500",
        yres = "601 10000",
        antialias = "1",
      },
      ["2"] = {
        tall = "18",
        weight = "500",
        yres = "1 600",
        antialias = "1",
      },
    },
    CloseCaption_Italic = {
      ["1"] = {
        tall = "26",
        weight = "500",
        italic = "1",
        yres = "601 10000",
        antialias = "1",
      },
      ["2"] = {
        tall = "18",
        weight = "500",
        italic = "1",
        yres = "1 600",
        antialias = "1",
      },
    },
    CloseCaption_Bold = {
      ["1"] = {
        tall = "26",
        weight = "900",
        yres = "601 10000",
        antialias = "1",
      },
      ["2"] = {
        tall = "18",
        weight = "900",
        yres = "1 600",
        antialias = "1",
      },
    },
    CloseCaption_BoldItalic = {
      ["1"] = {
        tall = "26",
        weight = "900",
        italic = "1",
        yres = "601 10000",
        antialias = "1",
      },
      ["2"] = {
        tall = "18",
        weight = "900",
        italic = "1",
        yres = "1 600",
        antialias = "1",
      },
    },
    CloseCaption_Small = {
      ["1"] = {
        tall = "18",
        weight = "900",
        range = "0x0000 0x017F",
        yres = "601 10000",
        antialias = "1",
      },
      ["2"] = {
        tall = "16",
        weight = "900",
        range = "0x0000 0x017F",
        yres = "1 600",
        antialias = "1",
      },
    },
    Marlett = {
      ["1"] = {
        name = "Marlett",
        tall = "11",
        weight = "0",
        symbol = "1",
        range = "0x0000 0x007F",
      },
    },
    TransitionTitle = {
      ["1"] = {
        tall = "24",
        weight = "400",
        antialias = "1",
      },
    },
    MenuTitle = {
      ["1"] = {
        tall = "18",
        weight = "400",
        antialias = "1",
      },
    },
    MenuTitle_DropShadow = {
      ["1"] = {
        tall = "18",
        weight = "400",
        antialias = "1",
        dropshadow = "1",
      },
    },
    MenuSubTitle = {
      ["1"] = {
        tall = "12",
        weight = "400",
        antialias = "1",
      },
    },
    BodyText_medium = {
      ["1"] = {
        tall = "14",
        weight = "400",
        antialias = "1",
      },
    },
    BodyText_small = {
      ["1"] = {
        tall = "11",
        weight = "500",
        antialias = "1",
      },
    },
    InstructorTitle = {
      ["1"] = {
        tall = "18",
        weight = "400",
        antialias = "1",
        dropshadow = "1",
      },
    },
    InstructorTitle_ss = {
      ["1"] = {
        tall = "14",
        weight = "400",
        antialias = "1",
        dropshadow = "1",
      },
    },
    TargetID = {},
    Credits = {
      ["1"] = {
        name = "Stubble bold",
        tall = "30",
        weight = "400",
        range = "0x0000 0x007F",
        antialias = "1",
        additive = "1",
      },
    },
    HL2WeaponIcons = {
      ["1"] = {
        name = "HalfLife2",
        tall = "64",
        weight = "0",
        antialias = "1",
        additive = "1",
        custom = "1",
      },
    },
    L4D_Icons = {
      ["1"] = {
        name = "ToolBox",
        tall = "16",
        weight = "400",
        range = "0x0000 0x007F",
        antialias = "1",
        additive = "1",
      },
    },
    L4D_Icons_medium = {
      ["1"] = {
        name = "ToolBox",
        tall = "18",
        weight = "400",
        range = "0x0000 0x007F",
        antialias = "1",
        additive = "1",
      },
    },
    L4D_Icons_large = {
      ["1"] = {
        name = "ToolBox",
        tall = "24",
        weight = "400",
        range = "0x0000 0x007F",
        antialias = "1",
        additive = "1",
      },
    },
    L4D_Weapons = {
      ["1"] = {
        name = "ToolBox",
        tall = "30",
        weight = "400",
        range = "0x0000 0x007F",
        antialias = "1",
        additive = "1",
      },
    },
    L4D_WeaponsSmall = {
      ["1"] = {
        name = "ToolBox",
        tall = "28",
        weight = "400",
        range = "0x0000 0x007F",
        antialias = "1",
        additive = "1",
      },
    },
    CommentaryDefault = {
      ["1"] = {
        name = "Verdana",
        tall = "12",
        weight = "900",
        range = "0x0000 0x017F",
        yres = "480 599",
        antialias = "1",
      },
      ["2"] = {
        name = "Verdana",
        tall = "13",
        weight = "900",
        range = "0x0000 0x017F",
        yres = "600 767",
        antialias = "1",
      },
      ["3"] = {
        name = "Verdana",
        tall = "14",
        weight = "900",
        range = "0x0000 0x017F",
        yres = "768 1023",
        antialias = "1",
      },
      ["4"] = {
        name = "Verdana",
        tall = "20",
        weight = "900",
        range = "0x0000 0x017F",
        yres = "1024 1199",
        antialias = "1",
      },
      ["5"] = {
        name = "Verdana",
        tall = "24",
        weight = "900",
        range = "0x0000 0x017F",
        yres = "1200 6000",
        antialias = "1",
      },
      ["6"] = {
        name = "Verdana",
        tall = "12",
        range = "0x0000 0x00FF",
        weight = "900",
        antialias = "1",
      },
      ["7"] = {
        name = "Arial",
        tall = "12",
        range = "0x0000 0x00FF",
        weight = "800",
        antialias = "1",
      },
    },
    MainBold = {
      ["1"] = {
        tall = "20",
        weight = "800",
        antialias = "1",
      },
    },
    MainBoldBlur = {
      ["1"] = {
        tall = "20",
        weight = "800",
        blur = "3",
        antialias = "1",
      },
    },
  },
  events = {
    LevelInit = {},
    FlashCurrentTime = {{
        cmd = "Animate",
        panel = "CurrentTimeDigits",
        var = "FgColor",
        value = "0 255 0 255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.0,
      }, {
        cmd = "Animate",
        panel = "CurrentTimeDigits",
        var = "FgColor",
        value = "255 255 255 255",
        interp = "Accel",
        param = 0.0,
        start = 0.1,
        dur = 0.5,
      }},
    FlashCurrentScavengeTime = {{
        cmd = "Animate",
        panel = "CurrentScavengeTimeDigits",
        var = "FgColor",
        value = "255 0 0 255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.0,
      }, {
        cmd = "Animate",
        panel = "CurrentScavengeTimeDigits",
        var = "FgColor",
        value = "255 255 255 255",
        interp = "Accel",
        param = 0.0,
        start = 0.1,
        dur = 0.5,
      }},
    StartScavengeOvertime = {{
        cmd = "Animate",
        panel = "CurrentTimeBackgroundOverlay",
        var = "Alpha",
        value = "128",
        interp = "Pulse",
        param = 999.0,
        start = 0.0,
        dur = 999.0,
      }},
    EndScavengeOvertime = {{
        cmd = "StopEvent",
        event = "StartScavengeOvertime",
        start = 0.0,
      }, {
        cmd = "Animate",
        panel = "CurrentTimeBackgroundOverlay",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.5,
      }},
    FlashCurrentCooldownTime = {{
        cmd = "Animate",
        panel = "CurrentHoldoutTimeDigits",
        var = "FgColor",
        value = "255 0 0 255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.0,
      }, {
        cmd = "Animate",
        panel = "CurrentHoldoutTimeDigits",
        var = "FgColor",
        value = "255 255 255 255",
        interp = "Accel",
        param = 0.0,
        start = 0.1,
        dur = 0.5,
      }},
    TargetTimeTransition = {{
        cmd = "Animate",
        panel = "TargetTimeDigits",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 2.0,
      }, {
        cmd = "Animate",
        panel = "TargetTransition",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.75,
      }, {
        cmd = "Animate",
        panel = "HudSurvivalTimer",
        var = "TargetTransitionYOffset",
        value = "150",
        interp = "Accel",
        param = 0.0,
        start = 0.0,
        dur = 1.0,
      }},
    RecordTimeTransition = {{
        cmd = "StopEvent",
        event = "TargetTimeTransition",
        start = 0.0,
      }, {
        cmd = "Animate",
        panel = "Timer",
        var = "Alpha",
        value = "0",
        interp = "Spline",
        param = 0.0,
        start = 0.0,
        dur = 0.5,
      }, {
        cmd = "Animate",
        panel = "GoalImage",
        var = "Alpha",
        value = "0",
        interp = "Spline",
        param = 0.0,
        start = 0.0,
        dur = 0.5,
      }, {
        cmd = "Animate",
        panel = "TargetTimeDigits",
        var = "Alpha",
        value = "0",
        interp = "Spline",
        param = 0.0,
        start = 0.0,
        dur = 0.5,
      }, {
        cmd = "Animate",
        panel = "TargetTransition",
        var = "Alpha",
        value = "0",
        interp = "Spline",
        param = 0.0,
        start = 0.0,
        dur = 0.5,
      }, {
        cmd = "Animate",
        panel = "NextGoalDescriptor",
        var = "Alpha",
        value = "0",
        interp = "Spline",
        param = 0.0,
        start = 0.0,
        dur = 0.5,
      }, {
        cmd = "Animate",
        panel = "SurvivalTimerBackgroundImage",
        var = "Alpha",
        value = "0",
        interp = "Spline",
        param = 0.0,
        start = 0.0,
        dur = 0.5,
      }, {
        cmd = "Animate",
        panel = "SurvivalTargetTimeBackgroundImage",
        var = "Alpha",
        value = "0",
        interp = "Spline",
        param = 0.0,
        start = 0.0,
        dur = 0.5,
      }, {
        cmd = "Animate",
        panel = "CurrentTimeDigits",
        var = "Position",
        value = "152, 32",
        interp = "Spline",
        param = 0.0,
        start = 0.0,
        dur = 1.0,
      }, {
        cmd = "Animate",
        panel = "CurrentTimeBackground",
        var = "Position",
        value = "130, 25",
        interp = "Spline",
        param = 0.0,
        start = 0.0,
        dur = 1.0,
      }, {
        cmd = "Animate",
        panel = "AwesomeLabel",
        var = "Alpha",
        value = "255",
        interp = "Spline",
        param = 0.0,
        start = 0.0,
        dur = 1.0,
      }},
    OpenWeaponSelectionMenu = {{
        cmd = "StopEvent",
        event = "CloseWeaponSelectionMenu",
        start = 0.0,
      }, {
        cmd = "StopEvent",
        event = "WeaponPickup",
        start = 0.0,
      }, {
        cmd = "Animate",
        panel = "HudWeaponSelection",
        var = "Alpha",
        value = "128",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudWeaponSelection",
        var = "SelectionAlpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudWeaponSelection",
        var = "FgColor",
        value = "FgColor",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudWeaponSelection",
        var = "TextScan",
        value = "1",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.1,
      }},
    CloseWeaponSelectionMenu = {{
        cmd = "StopEvent",
        event = "CloseWeaponSelectionMenu",
        start = 0.0,
      }, {
        cmd = "StopEvent",
        event = "WeaponPickup",
        start = 0.0,
      }, {
        cmd = "Animate",
        panel = "HudWeaponSelection",
        var = "Alpha",
        value = "128",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudWeaponSelection",
        var = "SelectionAlpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudWeaponSelection",
        var = "FgColor",
        value = "FgColor",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudWeaponSelection",
        var = "TextScan",
        value = "1",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.1,
      }},
    MenuOpen = {{
        cmd = "StopEvent",
        event = "MenuClose",
        start = 0.0,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "SelectionAlpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "FgColor",
        value = "FgColor",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "MenuColor",
        value = "MenuColor",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "ItemColor",
        value = "ItemColor",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "TextScan",
        value = "1",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "Blur",
        value = "1",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.01,
      }},
    MenuClose = {{
        cmd = "Animate",
        panel = "HudMenu",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 1.0,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "SelectionAlpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 1.0,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "FgColor",
        value = "0 0 0 0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 1.0,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "MenuColor",
        value = "0 0 0 0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 1.0,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "ItemColor",
        value = "0 0 0 0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 1.0,
      }},
    MenuPulse = {{
        cmd = "Animate",
        panel = "HudMenu",
        var = "Blur",
        value = "7",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "Blur",
        value = "2",
        interp = "Deaccel",
        param = 0.0,
        start = 0.1,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "Blur",
        value = "7",
        interp = "Linear",
        param = 0.0,
        start = 0.2,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "Blur",
        value = "2",
        interp = "Deaccel",
        param = 0.0,
        start = 0.3,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "Blur",
        value = "7",
        interp = "Linear",
        param = 0.0,
        start = 0.4,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "Blur",
        value = "2",
        interp = "Deaccel",
        param = 0.0,
        start = 0.5,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "Blur",
        value = "1",
        interp = "Deaccel",
        param = 0.0,
        start = 0.6,
        dur = 0.4,
      }},
    TimerIncrement = {{
        cmd = "Animate",
        panel = "HudTimer",
        var = "Blur",
        value = "7",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudTimer",
        var = "Blur",
        value = "2",
        interp = "Deaccel",
        param = 0.0,
        start = 0.1,
        dur = 0.8,
      }, {
        cmd = "Animate",
        panel = "HudTimer",
        var = "Blur",
        value = "0",
        interp = "Deaccel",
        param = 0.0,
        start = 1.1,
        dur = 1.5,
      }},
    TimerDecrement = {{
        cmd = "Animate",
        panel = "HudTimer",
        var = "Blur",
        value = "7",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.1,
      }, {
        cmd = "Animate",
        panel = "HudTimer",
        var = "Blur",
        value = "2",
        interp = "Deaccel",
        param = 0.0,
        start = 0.1,
        dur = 0.8,
      }, {
        cmd = "Animate",
        panel = "HudTimer",
        var = "Blur",
        value = "0",
        interp = "Deaccel",
        param = 0.0,
        start = 1.1,
        dur = 1.5,
      }},
    ResourceIncrement = {{
        cmd = "Animate",
        panel = "HudResources",
        var = "Blur",
        value = "3",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.0,
      }, {
        cmd = "Animate",
        panel = "HudResources",
        var = "PulseAmount",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.01,
      }, {
        cmd = "Animate",
        panel = "HudResources",
        var = "Blur",
        value = "1",
        interp = "Deaccel",
        param = 0.0,
        start = 0.1,
        dur = 1.5,
      }, {
        cmd = "Animate",
        panel = "HudResources",
        var = "PulseAmount",
        value = "1",
        interp = "Linear",
        param = 0.0,
        start = 0.1,
        dur = 2.0,
      }, {
        cmd = "Animate",
        panel = "HudResources",
        var = "PulseAmount",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 2.0,
        dur = 2.0,
      }},
    ResourceDecrement = {{
        cmd = "Animate",
        panel = "HudResources",
        var = "Blur",
        value = "7",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.0,
      }, {
        cmd = "Animate",
        panel = "HudResources",
        var = "PulseAmount",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.01,
      }, {
        cmd = "Animate",
        panel = "HudResources",
        var = "Blur",
        value = "1",
        interp = "Deaccel",
        param = 0.0,
        start = 0.1,
        dur = 1.5,
      }, {
        cmd = "Animate",
        panel = "HudResources",
        var = "PulseAmount",
        value = "1",
        interp = "Linear",
        param = 0.0,
        start = 0.1,
        dur = 2.0,
      }, {
        cmd = "Animate",
        panel = "HudResources",
        var = "PulseAmount",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 2.0,
        dur = 2.0,
      }},
    ResourcePickup = {{
        cmd = "Animate",
        panel = "HudResourcesPickup",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.0,
      }, {
        cmd = "Animate",
        panel = "HudResourcesPickup",
        var = "Position",
        value = "80 r40",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.0,
      }, {
        cmd = "Animate",
        panel = "HudResourcesPickup",
        var = "Position",
        value = "80 r120",
        interp = "Deaccel",
        param = 0.0,
        start = 0.0,
        dur = 1.0,
      }, {
        cmd = "Animate",
        panel = "HudResourcesPickup",
        var = "Blur",
        value = "7",
        interp = "Deaccel",
        param = 0.0,
        start = 0.0,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "HudResourcesPickup",
        var = "Alpha",
        value = "0",
        interp = "Deaccel",
        param = 0.0,
        start = 0.8,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "HudResourcesPickup",
        var = "Blur",
        value = "1",
        interp = "Deaccel",
        param = 0.0,
        start = 0.2,
        dur = 0.3,
      }},
    PrimaryAmmoIncrement = {},
    PrimaryAmmoDecrement = {{
        cmd = "Animate",
        panel = "HudAmmoPrimary",
        var = "FgColor",
        value = "HudIcon_Red",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.0001,
      }, {
        cmd = "Animate",
        panel = "HudAmmoPrimary",
        var = "FgColor",
        value = "FgColor",
        interp = "Accel",
        param = 0.0,
        start = 0.0,
        dur = 3.0,
      }},
    PrimaryAmmoEmpty = {},
    SecondaryAmmoIncrement = {},
    SecondaryAmmoDecrement = {{
        cmd = "Animate",
        panel = "HudAmmoPrimary",
        var = "FgColor",
        value = "HudIcon_Red",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.0001,
      }, {
        cmd = "Animate",
        panel = "HudAmmoPrimary",
        var = "FgColor",
        value = "FgColor",
        interp = "Accel",
        param = 0.0,
        start = 0.0,
        dur = 3.0,
      }},
    SecondaryAmmoEmpty = {},
    ShowPrimaryAmmoClipShowSecondaryAmmo = {{
        cmd = "Animate",
        panel = "HudAmmoSecondary",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.4,
      }, {
        cmd = "Animate",
        panel = "HudAmmoPrimaryClip",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.4,
      }},
    ShowPrimaryAmmoClipHideSecondaryAmmo = {{
        cmd = "Animate",
        panel = "HudAmmoSecondary",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.4,
      }, {
        cmd = "Animate",
        panel = "HudAmmoPrimaryClip",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.4,
      }},
    HidePrimaryAmmoClipShowSecondaryAmmo = {{
        cmd = "Animate",
        panel = "HudAmmoSecondary",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.4,
      }, {
        cmd = "Animate",
        panel = "HudAmmoPrimaryClip",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.4,
      }},
    HidePrimaryAmmoClipHideSecondaryAmmo = {{
        cmd = "Animate",
        panel = "HudAmmoSecondary",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.4,
      }, {
        cmd = "Animate",
        panel = "HudAmmoPrimaryClip",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.4,
      }},
    AccountMoneyRemoved = {{
        cmd = "Animate",
        panel = "HudAccount",
        var = "FgColor",
        value = "HudIcon_Red",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.0001,
      }, {
        cmd = "Animate",
        panel = "HudAccount",
        var = "FgColor",
        value = "OrangeDim",
        interp = "Accel",
        param = 0.0,
        start = 0.0,
        dur = 3.0,
      }, {
        cmd = "Animate",
        panel = "HudAccount",
        var = "Ammo2Color",
        value = "HudIcon_Red",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.0001,
      }, {
        cmd = "Animate",
        panel = "HudAccount",
        var = "Ammo2Color",
        value = "0 0 0 0",
        interp = "Accel",
        param = 0.0,
        start = 0.0,
        dur = 3.0,
      }},
    AccountMoneyAdded = {{
        cmd = "Animate",
        panel = "HudAccount",
        var = "FgColor",
        value = "HudIcon_Green",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.0001,
      }, {
        cmd = "Animate",
        panel = "HudAccount",
        var = "FgColor",
        value = "OrangeDim",
        interp = "Accel",
        param = 0.0,
        start = 0.0,
        dur = 3.0,
      }, {
        cmd = "Animate",
        panel = "HudAccount",
        var = "Ammo2Color",
        value = "HudIcon_Green",
        interp = "Accel",
        param = 0.0,
        start = 0.0,
        dur = 0.0001,
      }, {
        cmd = "Animate",
        panel = "HudAccount",
        var = "Ammo2Color",
        value = "0 0 0 0",
        interp = "Accel",
        param = 0.0,
        start = 0.0,
        dur = 3.0,
      }},
    AccountMoneyInvisible = {{
        cmd = "Animate",
        panel = "HudAccount",
        var = "FgColor",
        value = "OrangeDim",
        interp = "Accel",
        param = 0.0,
        start = 0.0,
        dur = 0.0001,
      }, {
        cmd = "Animate",
        panel = "HudAccount",
        var = "Ammo2Color",
        value = "0 0 0 0",
        interp = "Accel",
        param = 0.0,
        start = 0.0,
        dur = 0.0001,
      }},
    HealthOnPills = {{
        cmd = "Animate",
        panel = "HudHealth",
        var = "FgColor",
        value = "HudIcon_Cyan",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.01,
      }},
    HealthTookDamage = {{
        cmd = "Animate",
        panel = "HudHealth",
        var = "FgColor",
        value = "HudIcon_Red",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.01,
      }, {
        cmd = "Animate",
        panel = "HudHealth",
        var = "FgColor",
        value = "FgColor",
        interp = "Pulse",
        param = 8.0,
        start = 0.0,
        dur = 1.0,
      }},
    HealthTookDamageOnPills = {{
        cmd = "Animate",
        panel = "HudHealth",
        var = "FgColor",
        value = "HudIcon_Red",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.01,
      }, {
        cmd = "Animate",
        panel = "HudHealth",
        var = "FgColor",
        value = "HudIcon_Cyan",
        interp = "Pulse",
        param = 8.0,
        start = 0.0,
        dur = 1.0,
      }},
    HealthRestored = {{
        cmd = "Animate",
        panel = "HudHealth",
        var = "FgColor",
        value = "OrangeDim",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.01,
      }},
    HealthRestoredTerritory = {{
        cmd = "Animate",
        panel = "HudHealth",
        var = "FgColor",
        value = "HudIcon_Green",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.01,
      }, {
        cmd = "Animate",
        panel = "HudHealth",
        var = "FgColor",
        value = "FgColor",
        interp = "Pulse",
        param = 2.0,
        start = 0.0,
        dur = 1.0,
      }},
    ShoppingCartEnteredZone = {{
        cmd = "Animate",
        panel = "HudShoppingCart",
        var = "IconColor",
        value = "FgColor",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.01,
      }, {
        cmd = "Animate",
        panel = "HudShoppingCart",
        var = "IconColor",
        value = "HudIcon_Green",
        interp = "Pulse",
        param = 6.0,
        start = 0.0,
        dur = 10.0,
      }},
    TerritoryScoreCritical = {{
        cmd = "Animate",
        panel = "TerritoryScore",
        var = "TextColor",
        value = "FgColor",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.01,
      }, {
        cmd = "Animate",
        panel = "TerritoryScore",
        var = "TextColor",
        value = "HudIcon_Red",
        interp = "Pulse",
        param = 900.0,
        start = 0.0,
        dur = 1000.0,
      }},
    HintMessageShow = {{
        cmd = "Animate",
        panel = "HudHintDisplay",
        var = "HintSize",
        value = "1",
        interp = "Deaccel",
        param = 0.0,
        start = 0.0,
        dur = 0.3,
      }, {
        cmd = "Animate",
        panel = "HudHintDisplay",
        var = "FgColor",
        value = "HintMessageFg",
        interp = "Linear",
        param = 0.0,
        start = 0.4,
        dur = 0.4,
      }, {
        cmd = "Animate",
        panel = "HudHintDisplay",
        var = "FgColor",
        value = "HintMessageFg",
        interp = "Linear",
        param = 0.0,
        start = 1.5,
        dur = 0.01,
      }, {
        cmd = "Animate",
        panel = "HudHintDisplay",
        var = "FgColor",
        value = "255 220 0 255",
        interp = "Linear",
        param = 0.0,
        start = 2.0,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "HudHintDisplay",
        var = "FgColor",
        value = "HintMessageFg",
        interp = "Linear",
        param = 0.0,
        start = 2.2,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "HudHintDisplay",
        var = "FgColor",
        value = "255 220 0 255",
        interp = "Linear",
        param = 0.0,
        start = 3.0,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "HudHintDisplay",
        var = "FgColor",
        value = "HintMessageFg",
        interp = "Linear",
        param = 0.0,
        start = 3.2,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "HudHintDisplay",
        var = "FgColor",
        value = "255 220 0 0",
        interp = "Linear",
        param = 0.0,
        start = 10.0,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "HudHintDisplay",
        var = "HintSize",
        value = "0",
        interp = "Deaccel",
        param = 0.0,
        start = 10.2,
        dur = 0.3,
      }},
    HintMessageHide = {{
        cmd = "Animate",
        panel = "HudHintDisplay",
        var = "FgColor",
        value = "255 220 0 0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "HudHintDisplay",
        var = "HintSize",
        value = "0",
        interp = "Deaccel",
        param = 0.0,
        start = 0.2,
        dur = 0.3,
      }},
    KeyHintMessageShow = {{
        cmd = "Animate",
        panel = "HudHintKeyDisplay",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.5,
      }, {
        cmd = "Animate",
        panel = "HudHintKeyDisplay",
        var = "FgColor",
        value = "FgColor",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.01,
      }, {
        cmd = "Animate",
        panel = "HudHintKeyDisplay",
        var = "FgColor",
        value = "255 220 0 255",
        interp = "Linear",
        param = 0.0,
        start = 0.5,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "HudHintKeyDisplay",
        var = "FgColor",
        value = "FgColor",
        interp = "Linear",
        param = 0.0,
        start = 0.7,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "HudHintKeyDisplay",
        var = "FgColor",
        value = "255 220 0 255",
        interp = "Linear",
        param = 0.0,
        start = 1.5,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "HudHintKeyDisplay",
        var = "FgColor",
        value = "FgColor",
        interp = "Linear",
        param = 0.0,
        start = 1.7,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "HudHintKeyDisplay",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 12.0,
        dur = 1.0,
      }},
    KeyHintMessageHide = {{
        cmd = "Animate",
        panel = "HudHintKeyDisplay",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.5,
      }},
    MapOff = {{
        cmd = "Animate",
        panel = "overview",
        var = "Position",
        value = "640 0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "overview",
        var = "Size",
        value = "0 0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }},
    MapZoomToSmall = {{
        cmd = "Animate",
        panel = "overview",
        var = "Position",
        value = "r165 5",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "overview",
        var = "Size",
        value = "160 120",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.2,
      }, {
        cmd = "StopAnimation",
        panel = "overview",
        var = "zoom",
        start = 0.0,
      }, {
        cmd = "Animate",
        panel = "overview",
        var = "zoom",
        value = "1.0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.0001,
      }, {
        cmd = "Animate",
        panel = "overview",
        var = "zoom",
        value = "3.0",
        interp = "Spline",
        param = 0.0,
        start = 0.0001,
        dur = 1.0,
      }},
    MapZoomToLarge = {{
        cmd = "Animate",
        panel = "overview",
        var = "Position",
        value = "c-300 20",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "overview",
        var = "Size",
        value = "600 440",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.2,
      }, {
        cmd = "StopAnimation",
        panel = "overview",
        var = "zoom",
        start = 0.0,
      }, {
        cmd = "Animate",
        panel = "overview",
        var = "zoom",
        value = "1.0",
        interp = "Spline",
        param = 0.0,
        start = 0.0,
        dur = 0.2,
      }},
    TargetIDReviveProgress = {{
        cmd = "Animate",
        panel = "TargetIDLabel",
        var = "Position",
        value = "c-86 c+54",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }},
    TargetIDNormal = {{
        cmd = "Animate",
        panel = "TargetIDLabel",
        var = "Position",
        value = "c-10 c+20",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }},
    ZombieIntroPanelOpen = {{
        cmd = "Animate",
        panel = "HudChat",
        var = "Position",
        value = "10 135",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "Position",
        value = "0 -140",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "HudCredits",
        var = "Position",
        value = "c-270 50",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "HudCredits",
        var = "Size",
        value = "540 200",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }},
    DeathPanelOpen = {{
        cmd = "Animate",
        panel = "HudChat",
        var = "Position",
        value = "200 275",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "Position",
        value = "200 0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }},
    ResetChatPosition = {{
        cmd = "Animate",
        panel = "HudChat",
        var = "Position",
        value = "10 275",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "HudMenu",
        var = "Position",
        value = "0 0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "HudCredits",
        var = "Position",
        value = "c-270 c-190",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "HudCredits",
        var = "Size",
        value = "540 380",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }},
    StartItemPickup1 = {{
        cmd = "Animate",
        panel = "image1",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "image1",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.001,
        dur = 0.3,
      }, {
        cmd = "Animate",
        panel = "bg1",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "bg1",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.001,
        dur = 0.3,
      }, {
        cmd = "Animate",
        panel = "image1",
        var = "Position",
        value = "c20 c-10",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "image1",
        var = "Position",
        value = "c60 c-65",
        interp = "Linear",
        param = 0.0,
        start = 0.001,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "bg1",
        var = "Position",
        value = "c18 c-12",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "bg1",
        var = "Position",
        value = "c58 c-67",
        interp = "Linear",
        param = 0.0,
        start = 0.001,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "image1",
        var = "Position",
        value = "r10 c-50",
        interp = "Linear",
        param = 0.0,
        start = 1.5,
        dur = 0.5,
      }, {
        cmd = "Animate",
        panel = "bg1",
        var = "Position",
        value = "r12 c-52",
        interp = "Linear",
        param = 0.0,
        start = 1.5,
        dur = 0.5,
      }, {
        cmd = "Animate",
        panel = "image1",
        var = "Alpha",
        value = "0",
        interp = "Accel",
        param = 0.0,
        start = 1.6,
        dur = 0.3,
      }, {
        cmd = "Animate",
        panel = "bg1",
        var = "Alpha",
        value = "0",
        interp = "Accel",
        param = 0.0,
        start = 1.6,
        dur = 0.3,
      }},
    StartItemPickup2 = {{
        cmd = "Animate",
        panel = "image2",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "image2",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.001,
        dur = 0.3,
      }, {
        cmd = "Animate",
        panel = "bg2",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "bg2",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.001,
        dur = 0.3,
      }, {
        cmd = "Animate",
        panel = "image2",
        var = "Position",
        value = "c20 c-10",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "image2",
        var = "Position",
        value = "c60 c-25",
        interp = "Linear",
        param = 0.0,
        start = 0.001,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "bg2",
        var = "Position",
        value = "c18 c-12",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "bg2",
        var = "Position",
        value = "c58 c-27",
        interp = "Linear",
        param = 0.0,
        start = 0.001,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "image2",
        var = "Position",
        value = "r10 c-50",
        interp = "Linear",
        param = 0.0,
        start = 1.5,
        dur = 0.5,
      }, {
        cmd = "Animate",
        panel = "bg2",
        var = "Position",
        value = "r12 c-52",
        interp = "Linear",
        param = 0.0,
        start = 1.5,
        dur = 0.5,
      }, {
        cmd = "Animate",
        panel = "image2",
        var = "Alpha",
        value = "0",
        interp = "Accel",
        param = 0.0,
        start = 1.6,
        dur = 0.3,
      }, {
        cmd = "Animate",
        panel = "bg2",
        var = "Alpha",
        value = "0",
        interp = "Accel",
        param = 0.0,
        start = 1.6,
        dur = 0.3,
      }},
    StartItemPickup3 = {{
        cmd = "Animate",
        panel = "image3",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "image3",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.001,
        dur = 0.3,
      }, {
        cmd = "Animate",
        panel = "bg3",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "bg3",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.001,
        dur = 0.3,
      }, {
        cmd = "Animate",
        panel = "image3",
        var = "Position",
        value = "c20 c-10",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "image3",
        var = "Position",
        value = "c60 c15",
        interp = "Linear",
        param = 0.0,
        start = 0.001,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "bg3",
        var = "Position",
        value = "c18 c-12",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "bg3",
        var = "Position",
        value = "c58 c13",
        interp = "Linear",
        param = 0.0,
        start = 0.001,
        dur = 0.2,
      }, {
        cmd = "Animate",
        panel = "image3",
        var = "Position",
        value = "r10 c-50",
        interp = "Linear",
        param = 0.0,
        start = 1.5,
        dur = 0.5,
      }, {
        cmd = "Animate",
        panel = "bg3",
        var = "Position",
        value = "r12 c-52",
        interp = "Linear",
        param = 0.0,
        start = 1.5,
        dur = 0.5,
      }, {
        cmd = "Animate",
        panel = "image3",
        var = "Alpha",
        value = "0",
        interp = "Accel",
        param = 0.0,
        start = 1.6,
        dur = 0.3,
      }, {
        cmd = "Animate",
        panel = "bg3",
        var = "Alpha",
        value = "0",
        interp = "Accel",
        param = 0.0,
        start = 1.6,
        dur = 0.3,
      }},
    CleanupItemPickup = {{
        cmd = "Animate",
        panel = "image1",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.0,
      }, {
        cmd = "Animate",
        panel = "image2",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.0,
      }, {
        cmd = "Animate",
        panel = "image3",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.0,
      }, {
        cmd = "Animate",
        panel = "bg1",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.0,
      }, {
        cmd = "Animate",
        panel = "bg2",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.0,
      }, {
        cmd = "Animate",
        panel = "bg3",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.0,
      }},
    PulsePickedUpWeaponSlot = {{
        cmd = "Animate",
        panel = "HudWeaponSelection",
        var = "pulse_alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "HudWeaponSelection",
        var = "pulse_alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 1.5,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "HudWeaponSelection",
        var = "pulse_alpha",
        value = "255",
        interp = "Pulse",
        param = 4.0,
        start = 1.501,
        dur = 2.5,
      }},
    ShowCommentary = {{
        cmd = "StopEvent",
        event = "HideCommentary",
        start = 0.0,
      }, {
        cmd = "Animate",
        panel = "HudCommentary",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.5,
      }},
    HideCommentary = {{
        cmd = "StopEvent",
        event = "ShowCommentary",
        start = 0.0,
      }, {
        cmd = "Animate",
        panel = "HudCommentary",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.5,
      }},
    PulseYesVote = {{
        cmd = "Animate",
        panel = "NoBackground_Selected",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "YesBackground_Selected",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "YesBackground_Selected",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.5,
        dur = 1.5,
      }, {
        cmd = "Animate",
        panel = "YesLeftLabel",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 1.25,
        dur = 1.7,
      }, {
        cmd = "Animate",
        panel = "YesIcon",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 1.25,
        dur = 1.7,
      }, {
        cmd = "Animate",
        panel = "YesRightLabel",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 1.25,
        dur = 1.7,
      }, {
        cmd = "Animate",
        panel = "NoLeftLabel",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 1.25,
        dur = 1.7,
      }, {
        cmd = "Animate",
        panel = "NoIcon",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 1.25,
        dur = 1.7,
      }, {
        cmd = "Animate",
        panel = "NoRightLabel",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 1.25,
        dur = 1.7,
      }, {
        cmd = "Animate",
        panel = "YesPCLabel",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 1.25,
        dur = 1.7,
      }, {
        cmd = "Animate",
        panel = "NoPCLabel",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 1.25,
        dur = 1.7,
      }},
    PulseNoVote = {{
        cmd = "Animate",
        panel = "YesBackground_Selected",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "NoBackground_Selected",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "NoBackground_Selected",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.5,
        dur = 1.5,
      }, {
        cmd = "Animate",
        panel = "YesLeftLabel",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 1.25,
        dur = 1.7,
      }, {
        cmd = "Animate",
        panel = "YesIcon",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 1.25,
        dur = 1.7,
      }, {
        cmd = "Animate",
        panel = "YesRightLabel",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 1.25,
        dur = 1.7,
      }, {
        cmd = "Animate",
        panel = "NoLeftLabel",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 1.25,
        dur = 1.7,
      }, {
        cmd = "Animate",
        panel = "NoIcon",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 1.25,
        dur = 1.7,
      }, {
        cmd = "Animate",
        panel = "NoRightLabel",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 1.25,
        dur = 1.7,
      }, {
        cmd = "Animate",
        panel = "YesPCLabel",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 1.25,
        dur = 1.7,
      }, {
        cmd = "Animate",
        panel = "NoPCLabel",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 1.25,
        dur = 1.7,
      }},
    HideVoteBackgrounds = {{
        cmd = "Animate",
        panel = "YesBackground_Selected",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "NoBackground_Selected",
        var = "Alpha",
        value = "0",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "YesLeftLabel",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "YesIcon",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "YesRightLabel",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "NoLeftLabel",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "NoIcon",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "NoRightLabel",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "YesPCLabel",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }, {
        cmd = "Animate",
        panel = "NoPCLabel",
        var = "Alpha",
        value = "255",
        interp = "Linear",
        param = 0.0,
        start = 0.0,
        dur = 0.001,
      }},
  },
  images = {
    ["hud/healthbar_bg_player-ash"] = "vgui/hud/healthbar_bg_player-ash",
    ["hud/overlay_deam"] = "vgui/hud/overlay_dead",
    ["hud/crouch_survivor"] = "hud/crouch_survivor",
    ["vgui/hud/healthbar_withglow_greem"] = "vgui/hud/healthbar_withglow_green",
    ["vgui/hud/healthbar_withglow_orangm"] = "vgui/hud/healthbar_withglow_orange",
    ["vgui/hud/healthbar_withglow_rem"] = "vgui/hud/healthbar_withglow_red",
    ["vgui/hud/healthbar_withglow_whitm"] = "vgui/hud/healthbar_withglow_white",
    ["vgui/hud/healthbar_ticks_withglow_greem"] = "vgui/hud/healthbar_ticks_withglow_green",
    ["vgui/hud/healthbar_ticks_withglow_orangm"] = "vgui/hud/healthbar_ticks_withglow_orange",
    ["vgui/hud/healthbar_ticks_withglow_rem"] = "vgui/hud/healthbar_ticks_withglow_red",
    ["vgui/hud/healthbar_ticks_withglow_whitm"] = "vgui/hud/healthbar_ticks_withglow_white",
    ["hud/healthbam_bg_1"] = "vgui/hud/healthbar_bg_1",
    ["../vgui/s_panel_backgrounp"] = "vgui/s_panel_background",
  },
  layouts = {
    LocalDisplay = {
      ControlName = "LocalPlayerPanel",
      fieldName = "LocalPlayer",
      xpos = "0",
      ypos = "-5",
      wide = "160",
      tall = "120",
      visible = "1",
      enabled = "1",
      WeaponIconSize = "0",
    },
    LocalChildren = {
      BackgroundImage = {
        ControlName = "ImagePanel",
        fieldName = "BackgroundImage",
        xpos = "-2",
        ypos = "23",
        wide = "161",
        tall = "75",
        zpos = "-1",
        visible = "1",
        enabled = "1",
        scaleImage = "1",
        drawColor = "80 76 82 255",
        image = "hud/healthbam_bg_1",
      },
      Voice = {
        ControlName = "TeamDisplayVoicePanel",
        fieldName = "Voice",
        xpos = "-10",
        ypos = "10",
        wide = "50",
        tall = "50",
        visible = "1",
        enabled = "1",
        zpos = "3",
        voice_icon = "voice_self",
      },
      Head = {
        ControlName = "ImagePanel",
        fieldName = "Head",
        xpos = "3",
        ypos = "31",
        wide = "40",
        tall = "40",
        visible = "1",
        enabled = "1",
        scaleImage = "1",
      },
      Dead = {
        ControlName = "ImagePanel",
        fieldName = "Dead",
        xpos = "58",
        ypos = "-9",
        wide = "256",
        tall = "128",
        zpos = "3",
        visible = "1",
        enabled = "1",
        scaleImage = "1",
        image = "hud/overlay_deam",
      },
      DuckingIcon = {
        ControlName = "ImagePanel",
        fieldName = "DuckingIcon",
        xpos = "127",
        ypos = "29",
        wide = "25",
        tall = "25",
        zpos = "2",
        visible = "1",
        enabled = "1",
        scaleImage = "1",
        image = "hud/crouch_survivor",
      },
      Incapacitated = {
        ControlName = "ImagePanel",
        fieldName = "Incapacitated",
        xpos = "44",
        ypos = "1",
        wide = "111",
        tall = "111",
        visible = "1",
        enabled = "1",
        scaleImage = "1",
        zpos = "1",
      },
      Health = {
        ControlName = "HealthPanel",
        fieldName = "Health",
        xpos = "44",
        ypos = "54",
        wide = "111",
        tall = "17",
        visible = "1",
        enabled = "1",
        zpos = "1",
        new_material_style = "1",
        healthbar_image_high = "vgui/hud/healthbar_withglow_greem",
        healthbar_image_medium = "vgui/hud/healthbar_withglow_orangm",
        healthbar_image_low = "vgui/hud/healthbar_withglow_rem",
        healthbar_image_grey = "vgui/hud/healthbar_withglow_whitm",
        healthbar_image_high_ticks = "vgui/hud/healthbar_ticks_withglow_greem",
        healthbar_image_medium_ticks = "vgui/hud/healthbar_ticks_withglow_orangm",
        healthbar_image_low_ticks = "vgui/hud/healthbar_ticks_withglow_rem",
        healthbar_image_grey_ticks = "vgui/hud/healthbar_ticks_withglow_whitm",
      },
      HealthIcon = {
        ControlName = "Label",
        fieldName = "HealthIcon",
        xpos = "46",
        ypos = "29",
        wide = "70",
        tall = "26",
        visible = "1",
        enabled = "1",
        labelText = ",",
        textAlignment = "west",
        font = "L4D_Icons",
        zpos = "2",
      },
      HealthNumber = {
        ControlName = "Label",
        fieldName = "HealthNumber",
        xpos = "56",
        ypos = "28",
        wide = "35",
        tall = "30",
        visible = "1",
        enabled = "1",
        labelText = "%HealthNumber%",
        textAlignment = "west",
        font = "HUDHealth",
        zpos = "2",
      },
      Name = {
        ControlName = "Label",
        fieldName = "Name",
        xpos = "15",
        ypos = "73",
        wide = "130",
        tall = "12",
        visible = "1",
        enabled = "1",
        labelText = "",
        textAlignment = "west",
        font = "PlayerDisplayName",
        fgcolor_override = "White",
      },
    },
    TeamDisplay = {
      TeamPlayer1 = {
        ControlName = "TeammatePanel",
        fieldName = "TeamPlayer1",
        xpos = "0",
        ypos = "25",
        wide = "150",
        tall = "300",
        pinCorner = "2",
        visible = "1",
        enabled = "1",
      },
      TeamPlayer2 = {
        ControlName = "TeammatePanel",
        fieldName = "TeamPlayer2",
        xpos = "138",
        ypos = "25",
        wide = "150",
        tall = "150",
        pinCorner = "2",
        visible = "1",
        enabled = "1",
        image = "../vgui/s_panel_backgrounp",
      },
      TeamPlayer3 = {
        ControlName = "TeammatePanel",
        fieldName = "TeamPlayer3",
        xpos = "276",
        ypos = "25",
        wide = "150",
        tall = "150",
        pinCorner = "2",
        visible = "1",
        enabled = "1",
        image = "../vgui/s_panel_backgrounp",
      },
      TeamPlayer4 = {
        ControlName = "TeammatePanel",
        fieldName = "TeamPlayer4",
        xpos = "414",
        ypos = "25",
        wide = "150",
        tall = "150",
        pinCorner = "2",
        visible = "1",
        enabled = "1",
        image = "../vgui/s_panel_backgrounp",
      },
    },
    TeamChildren = {
      BackgroundImage = {
        ControlName = "ImagePanel",
        fieldName = "BackgroundImage",
        xpos = "3",
        ypos = "31",
        wide = "140",
        tall = "68",
        zpos = "-1",
        visible = "1",
        enabled = "1",
        scaleImage = "1",
        drawColor = "80 76 82 255",
        image = "hud/healthbam_bg_1",
      },
      Voice = {
        ControlName = "TeamDisplayVoicePanel",
        fieldName = "Voice",
        xpos = "31",
        ypos = "23",
        wide = "16",
        tall = "16",
        visible = "0",
        enabled = "1",
        zpos = "3",
        voice_icon = "voice_player",
      },
      Head = {
        ControlName = "ImagePanel",
        fieldName = "Head",
        xpos = "8",
        ypos = "38",
        wide = "34",
        tall = "34",
        visible = "1",
        enabled = "1",
        scaleImage = "1",
      },
      Incapacitated = {
        ControlName = "ImagePanel",
        fieldName = "Incapacitated",
        xpos = "10",
        ypos = "6",
        wide = "111",
        tall = "111",
        visible = "1",
        enabled = "1",
        scaleImage = "1",
        zpos = "2",
      },
      Dead = {
        ControlName = "ImagePanel",
        fieldName = "Dead",
        xpos = "2",
        ypos = "10",
        wide = "140",
        tall = "145",
        zpos = "3",
        visible = "0",
        enabled = "1",
        scaleImage = "1",
        image = "hud/overlay_deam",
      },
      Health = {
        ControlName = "HealthPanel",
        fieldName = "Health",
        xpos = "44",
        ypos = "61",
        wide = "93",
        tall = "13",
        visible = "1",
        enabled = "1",
        zpos = "1",
        textAlignment = "east",
        new_material_style = "1",
        healthbar_image_high = "vgui/hud/healthbar_withglow_greem",
        healthbar_image_medium = "vgui/hud/healthbar_withglow_orangm",
        healthbar_image_low = "vgui/hud/healthbar_withglow_rem",
        healthbar_image_grey = "vgui/hud/healthbar_withglow_whitm",
        healthbar_image_high_ticks = "vgui/hud/healthbar_ticks_withglow_greem",
        healthbar_image_medium_ticks = "vgui/hud/healthbar_ticks_withglow_orangm",
        healthbar_image_low_ticks = "vgui/hud/healthbar_ticks_withglow_rem",
        healthbar_image_grey_ticks = "vgui/hud/healthbar_ticks_withglow_whitm",
      },
      Name = {
        ControlName = "Label",
        fieldName = "Name",
        xpos = "18",
        ypos = "75",
        wide = "120",
        tall = "12",
        visible = "1",
        enabled = "1",
        labelText = "",
        textAlignment = "west",
        font = "PlayerDisplayName",
        zpos = "3",
        fgcolor_override = "White",
      },
      Status = {
        ControlName = "Label",
        fieldName = "Status",
        xpos = "5",
        ypos = "23",
        wide = "70",
        tall = "12",
        visible = "1",
        enabled = "1",
        labelText = "",
        textAlignment = "west",
        font = "DefaultSmall",
        zpos = "3",
        fgcolor_override = "White",
      },
      IconForSlot_Grenade = {
        ControlName = "CIconPanel",
        fieldName = "IconForSlot_Grenade",
        xpos = "90",
        ypos = "55",
        wide = "12",
        tall = "12",
        visible = "0",
        enabled = "1",
        zpos = "2",
        scaleImage = "1",
        icon = "icon_equip_pipebomb_small",
      },
      IconForSlot_First_Aid = {
        ControlName = "CIconPanel",
        fieldName = "IconForSlot_First_Aid",
        xpos = "104",
        ypos = "43",
        wide = "14",
        tall = "14",
        visible = "0",
        enabled = "1",
        zpos = "2",
        scaleImage = "1",
        icon = "icon_equip_medkit_small",
      },
      IconForSlot_Pills = {
        ControlName = "CIconPanel",
        fieldName = "IconForSlot_Pills",
        xpos = "121",
        ypos = "45",
        wide = "12",
        tall = "12",
        visible = "0",
        enabled = "1",
        zpos = "2",
        scaleImage = "1",
        icon = "icon_equip_pills_small",
      },
      HealthIcon = {
        ControlName = "Label",
        fieldName = "HealthIcon",
        xpos = "45",
        ypos = "36",
        wide = "70",
        tall = "26",
        visible = "1",
        enabled = "1",
        labelText = ",",
        textAlignment = "west",
        font = "L4D_Icons",
        zpos = "2",
      },
      HealthNumber = {
        ControlName = "Label",
        fieldName = "HealthNumber",
        xpos = "55",
        ypos = "34",
        wide = "35",
        tall = "30",
        visible = "1",
        enabled = "1",
        labelText = "%HealthNumber%",
        textAlignment = "west",
        font = "HUDHealth",
        zpos = "1",
      },
      Items = {
        ControlName = "Label",
        fieldName = "Items",
        xpos = "44",
        ypos = "41",
        wide = "75",
        tall = "14",
        visible = "1",
        enabled = "1",
        labelText = "",
        textAlignment = "east",
        font = "L4D_Icons_medium",
        zpos = "2",
      },
    },
    Hint = {
      fieldName = "HudHintDisplay",
      visible = "0",
      enabled = "1",
      xpos = "c-200",
      ypos = "294",
      wide = "400",
      tall = "50",
      text_xpos = "8",
      text_ypos = "8",
      center_x = "0",
      center_y = "-1",
    },
    HintKey = {
      fieldName = "HudHintKeyDisplay",
      visible = "0",
      enabled = "1",
      xpos = "r120",
      ypos = "r340",
      wide = "100",
      tall = "200",
      text_xpos = "8",
      text_ypos = "8",
      text_xgap = "8",
      text_ygap = "8",
      TextColor = "255 170 0 220",
      PaintBackgroundType = "2",
    },
    Pickup = {
      image1 = {
        ControlName = "IconPanel",
        fieldName = "image1",
        xpos = "0",
        ypos = "0",
        wide = "24",
        tall = "24",
        visible = "0",
        enabled = "1",
        zpos = "1",
        icon = "icon_painpills",
        scaleImage = "1",
      },
      bg1 = {
        ControlName = "IconPanel",
        fieldName = "bg1",
        xpos = "0",
        ypos = "0",
        wide = "28",
        tall = "28",
        visible = "0",
        enabled = "1",
        zpos = "0",
        icon = "itempickup_background",
        scaleImage = "1",
      },
      image2 = {
        ControlName = "IconPanel",
        fieldName = "image2",
        xpos = "0",
        ypos = "0",
        wide = "24",
        tall = "24",
        visible = "0",
        enabled = "1",
        zpos = "1",
        icon = "icon_painpills",
        scaleImage = "1",
      },
      bg2 = {
        ControlName = "IconPanel",
        fieldName = "bg2",
        xpos = "0",
        ypos = "0",
        wide = "28",
        tall = "28",
        visible = "0",
        enabled = "1",
        zpos = "0",
        icon = "itempickup_background",
        scaleImage = "1",
      },
      image3 = {
        ControlName = "IconPanel",
        fieldName = "image3",
        xpos = "0",
        ypos = "0",
        wide = "24",
        tall = "24",
        visible = "0",
        enabled = "1",
        zpos = "1",
        icon = "icon_painpills",
        scaleImage = "1",
      },
      bg3 = {
        ControlName = "IconPanel",
        fieldName = "bg3",
        xpos = "0",
        ypos = "0",
        wide = "28",
        tall = "28",
        visible = "0",
        enabled = "1",
        zpos = "0",
        icon = "itempickup_background",
        scaleImage = "1",
      },
    },
    PickupRoot = {
      fieldName = "CItemPickupPanel",
      xpos = "0",
      ypos = "0",
      wide = "f0",
      tall = "f0",
      visible = "1",
      enabled = "1",
      PaintBackgroundType = "2",
      usetitlesafe = "0",
    },
    LocalAnchor = {
      fieldName = "CHudLocalPlayerDisplay",
      visible = "1",
      enabled = "1",
      usetitlesafe = "1",
      xpos = "r160",
      ypos = "r91",
      wide = "160",
      tall = "320",
      if_split_screen_left = {
        xpos = "0",
      },
      if_split_screen_top = {
        ypos = "r90",
      },
    },
    TeamAnchor = {
      fieldName = "CHudTeamDisplay",
      visible = "1",
      enabled = "1",
      usetitlesafe = "1",
      xpos = "0",
      ypos = "r123",
      wide = "f0",
      tall = "300",
      if_split_screen_horizontal = {
        ypos = "c-59",
      },
      if_split_screen_vertical = {
        xpos = "c-300",
        wide = "600",
        tall = "300",
        usetitlesafe = "1",
      },
    },
  },
}

-- ===== L4D HUD runtime =====
-- Layouts come from the addon's resource files (localplayerdisplay.res, localplayerpanel.res,
-- teamdisplayhud.res, teammatepanel.res, scripts/hudlayout.res). Coordinates are in L4D's 640x480
-- virtual space. Each panel group is pinned to a screen corner/edge (left/right, top/bottom).

local RT = {}
local VW, VH = 640, 480
local SCREEN = {x = 0, y = 0, w = VW, h = VH}
local WHITE = {r = 255, g = 255, b = 255, a = 255}

local CV_scale = CreateClientConVar("limbo_l4d2_scale", "0.8", true, false, "HUD scale. 1 = L4D's scale for this screen height", 0.3, 2)

local warned, matCache, fontCache = {}, {}, {}
local scheduled, active = {}, {}
RT.values = {}

local function warnOnce(key, msg)
	if warned[key] then return end
	warned[key] = true
	print("[limbo_l4d2] " .. msg)
end

local function parseColor(s, fallback)
	if not s then return fallback end
	local r, g, b, a = string.match(s, "^(%d+)%s+(%d+)%s+(%d+)%s*(%d*)$")
	if r then return {r = tonumber(r), g = tonumber(g), b = tonumber(b), a = tonumber(a) or 255} end
	local named = L4D2.colors[s]
	if named and named ~= s then return parseColor(named, fallback) end
	return fallback
end

-- wide/tall: "123" absolute, "f0" fills the parent.
local function sizeOf(v, parent)
	v = tostring(v or "0")
	local f = string.match(v, "^f(%-?%d+)$")
	if f then return parent + tonumber(f) end
	return tonumber(v) or 0
end

-- "c<n>": left edge at parent centre + n. "r<n>": inset n from parent's right/bottom.
-- Negative numbers on a screen-level root: from right/bottom. Other numbers: offset from parent's left/top.
local function posOf(v, parent, size, screenRoot)
	v = tostring(v or "0")
	local c = string.match(v, "^c(%-?%d+)$")
	if c then return parent / 2 + tonumber(c) end
	local r = string.match(v, "^r(%-?%d+)$")
	if r then return parent - tonumber(r) - size end
	local n = tonumber(v) or 0
	if screenRoot and n < 0 then return parent + n - size end
	return n
end

local function rectOf(def, parent, screenRoot)
	local w = sizeOf(def.wide, parent.w)
	local h = sizeOf(def.tall, parent.h)
	return {
		x = parent.x + posOf(def.xpos, parent.w, w, screenRoot),
		y = parent.y + posOf(def.ypos, parent.h, h, screenRoot),
		w = w, h = h,
	}
end

local function buildChildren(defs, parent)
	local list = {}
	for name, def in pairs(defs) do
		if type(def) == "table" and def.ControlName then
			local r = rectOf(def, parent, false)
			table.insert(list, {
				name = name, field = def.fieldName or name, ctrl = def.ControlName, def = def,
				x = r.x, y = r.y, w = r.w, h = r.h,
				visible = def.visible ~= "0", zpos = tonumber(def.zpos) or 0,
				alpha = 255, fg = parseColor(def.fgcolor, WHITE),
			})
		end
	end
	table.sort(list, function(a, b) return a.zpos < b.zpos end)
	return list
end

-- HUD scale: L4D's 480-line scale times the limbo_l4d2_scale convar.
local function hudScale()
	return (ScrH() / VH) * CV_scale:GetFloat()
end

-- Virtual rect -> screen rect, pinned to the chosen corner.
-- ax: "left" | "right" (x measured from that edge), ay: "top" | "bottom" (y measured from that edge).
local function toScreen(r, ax, ay, scaleMul, offsetX)
	local s = hudScale() * (scaleMul or 1)
	local sx = ((ax == "right") and (ScrW() - (VW - r.x) * s) or (r.x * s)) + (offsetX or 0)
	local sy = (ay == "bottom") and (ScrH() - (VH - r.y) * s) or (r.y * s)
	return sx, sy, r.w * s, r.h * s, s
end

local function mat(path)
	if not path or path == "" then return nil end
	local resolved = L4D2.images[path] or path
	if not matCache[resolved] then matCache[resolved] = Material(resolved, "smooth") end
	return matCache[resolved]
end

-- Font from the scheme, scaled with the HUD. Key includes the size so scale changes take effect.
local function fontFor(fontName, s)
	local def = fontName and L4D2.fonts[fontName]
	local family, tall = "Stubble bold", 12
	if def and def["1"] then
		family = def["1"].name or family
		tall = tonumber(def["1"].tall) or tall
	end
	local size = math.max(8, math.floor(tall * s))
	local key = (fontName or "default") .. ":" .. size
	if not fontCache[key] then
		surface.CreateFont("L4DHUD_" .. key, {font = family, size = size, weight = 600, antialias = true})
		fontCache[key] = "L4DHUD_" .. key
	end
	return fontCache[key]
end

-- ----- panels, built once -----
local L = L4D2.layouts
local localEls, localRect
local teamSlots = {}
local teamRect
local ammoRect = {x = VW - 150, y = VH - 62, w = 140, h = 56}

function RT.Init()
	-- Local player: bottom-right, leaving the left side for teammate panels.
	local base = {x = VW - 160, y = VH - 120, w = 160, h = 120}
	localRect = rectOf(L.LocalDisplay, base, false)
	localEls = buildChildren(L.LocalChildren, localRect)

	-- Teammates: three panels along the bottom-left, at the same scale as the local panel.
	teamRect = {x = 0, y = VH - 140, w = VW, h = 300}
	for i = 1, 3 do
		local slotDef = L.TeamDisplay["TeamPlayer" .. i]
		if slotDef then
			local slot = rectOf(slotDef, teamRect, false)
			teamSlots[i] = {rect = slot, els = buildChildren(L.TeamChildren, slot)}
		end
	end
end

local function findByField(name)
	for _, e in ipairs(localEls) do
		if e.field == name then return e end
	end
	return nil
end

-- ----- events and animation (stock hudanimations.txt) -----
local function lerp(a, b, t) return a + (b - a) * t end

local function eased(interp, p, param, from, to)
	if interp == "Accel" then return lerp(from, to, p * p) end
	if interp == "Deaccel" then return lerp(from, to, 1 - (1 - p) * (1 - p)) end
	if interp == "Spline" then return lerp(from, to, p * p * (3 - 2 * p)) end
	if interp == "Pulse" then return lerp(from, to, (1 - math.cos(2 * math.pi * param * p)) / 2) end
	return lerp(from, to, p)
end

local function startCommand(cmd, now)
	if cmd.cmd == "Animate" then
		local e = findByField(cmd.panel)
		if not e then return end
		local to, from
		if cmd.var == "Alpha" then
			to, from = tonumber(cmd.value) or 255, e.alpha
		elseif cmd.var == "FgColor" then
			if cmd.value == "FgColor" then return end
			to, from = parseColor(cmd.value, e.fg), e.fg
		else
			return
		end
		if cmd.dur <= 0 then
			if cmd.var == "Alpha" then e.alpha = to else e.fg = to end
			return
		end
		table.insert(active, {e = e, var = cmd.var, from = from, to = to, interp = cmd.interp,
			param = cmd.param, t0 = now, dur = cmd.dur})
	elseif cmd.cmd == "RunEvent" then
		RT.Fire(cmd.event, now)
	end
end

function RT.Fire(name, when)
	when = when or CurTime()
	local list = L4D2.events[name]
	if not list then warnOnce("ev" .. name, "unknown hud event " .. name); return end
	for _, cmd in ipairs(list) do table.insert(scheduled, {t = when + (cmd.start or 0), cmd = cmd}) end
end

function RT.Update(now)
	now = now or CurTime()
	for i = #scheduled, 1, -1 do
		local s = scheduled[i]
		if now >= s.t then
			table.remove(scheduled, i)
			startCommand(s.cmd, now)
		end
	end
	for i = #active, 1, -1 do
		local a = active[i]
		local p = math.Clamp((now - a.t0) / a.dur, 0, 1)
		if a.var == "Alpha" then
			a.e.alpha = math.Clamp(eased(a.interp, p, a.param, a.from, a.to), 0, 255)
		else
			a.e.fg = {
				r = eased(a.interp, p, a.param, a.from.r, a.to.r), g = eased(a.interp, p, a.param, a.from.g, a.to.g),
				b = eased(a.interp, p, a.param, a.from.b, a.to.b), a = eased(a.interp, p, a.param, a.from.a, a.to.a),
			}
		end
		if p >= 1 then table.remove(active, i) end
	end
end

-- ----- drawing -----
local function drawElements(list, rect, ax, ay, vals, headDrawer, animated, scaleMul, offsetX, overallAlpha)
	for _, e in ipairs(list) do
		local vis = e.visible
		if e.field == "Dead" then vis = vals.Dead and true or false end
		-- The stock incapacitated panel is an oversized blank overlay in this
		-- port. The Game Instructor hint handles teammate rescue guidance.
		if e.field == "Incapacitated" then vis = false end
		if e.field == "DuckingIcon" then vis = vals.Crouching and true or false end
		if e.field == "Voice" then vis = vals.Speaking and true or false end
		if e.field == "Head" then vis = true end
		if vis then
			local x, y, w, h = toScreen({x = e.x, y = e.y, w = e.w, h = e.h}, ax, ay, scaleMul, offsetX)
			local alpha = math.floor((animated and e.alpha or 255) * (overallAlpha or 1))
			local fg = animated and e.fg or WHITE
			if e.field == "Head" then
				if headDrawer then headDrawer(x, y, w, h) end
			elseif e.field == "Incapacitated" then
				-- No large downed-state panel. Rescue guidance comes from Game Instructor.
			elseif e.field == "DuckingIcon" then
				draw.SimpleText("▼", "DermaDefaultBold", x + w / 2, y + h / 2,
					Color(255, 255, 255, alpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			elseif e.ctrl == "TeamDisplayVoicePanel" then
				draw.RoundedBox(4, x, y, w, h, Color(0, 0, 0, math.min(alpha, 170)))
				draw.SimpleText("MIC", "DermaDefaultBold", x + w / 2, y + h / 2,
					Color(255, 255, 255, alpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
			elseif e.ctrl == "ImagePanel" then
				local m = mat(e.def.image)
				if m and not m:IsError() then
					surface.SetMaterial(m)
					surface.SetDrawColor(255, 255, 255, alpha)
					surface.DrawTexturedRect(x, y, w, h)
				elseif e.field == "Dead" then
					draw.SimpleText("DEAD", "DermaLarge", x + w / 2, y + h / 2,
						Color(220, 220, 220, alpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
				else
					warnOnce("img" .. tostring(e.def.image), "no material for " .. tostring(e.def.image))
				end
			elseif e.ctrl == "HealthPanel" then
				local frac = math.Clamp(vals.Health or 0, 0, 1)
				local d = e.def
				local bar, ticks
				if vals.Incapacitated then bar, ticks = d.healthbar_image_grey, d.healthbar_image_grey_ticks
				elseif frac > 0.6 then bar, ticks = d.healthbar_image_high, d.healthbar_image_high_ticks
				elseif frac > 0.3 then bar, ticks = d.healthbar_image_medium, d.healthbar_image_medium_ticks
				else bar, ticks = d.healthbar_image_low, d.healthbar_image_low_ticks end
				local m1, m2 = mat(bar), mat(ticks)
				-- Crop the bar texture by UV instead of stretching it. If an asset
				-- is missing, keep the health display readable with a native fallback.
				if m1 and not m1:IsError() then
					surface.SetMaterial(m1); surface.SetDrawColor(255, 255, 255, alpha)
					surface.DrawTexturedRectUV(x, y, w * frac, h, 0, 0, frac, 1)
				else
					local c = frac > 0.6 and Color(55, 190, 65, alpha)
						or (frac > 0.3 and Color(220, 145, 35, alpha) or Color(190, 45, 35, alpha))
					draw.RoundedBox(2, x, y, w, h, Color(12, 12, 12, alpha))
					if frac > 0 then draw.RoundedBox(2, x, y, w * frac, h, c) end
				end
				if m2 and not m2:IsError() then
					surface.SetMaterial(m2); surface.SetDrawColor(255, 255, 255, alpha)
					surface.DrawTexturedRect(x, y, w, h)
				end
			elseif e.ctrl == "Label" then
				local text
				if e.field == "Name" then text = vals.Name or ""
				elseif e.field == "HealthIcon" then text = "♥"
				else
					text = e.def.labelText or ""
					text = string.gsub(text, "%%(%w+)%%", function(k) return tostring(vals[k] or "") end)
				end
				if text ~= "" then
					local s = hudScale() * (scaleMul or 1)
					local font = e.field == "HealthIcon" and "DermaDefaultBold" or fontFor(e.def.font, s)
					draw.SimpleText(text, font, x, y, Color(fg.r, fg.g, fg.b, alpha), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
				end
			else
				warnOnce("ctrl" .. e.ctrl, e.ctrl .. " is not drawn by this runtime")
			end
		end
	end
end

-- Local HUD is bottom-right; teammate HUDs use the same scale along the bottom-left.
function RT.DrawLocal(vals, headDrawer)
	drawElements(localEls, localRect, "right", "bottom", vals, headDrawer, true, 1.4, -48)
end

function RT.DrawTeammate(slot, vals, headDrawer, alpha)
	local s = teamSlots[slot]
	if not s or (alpha or 0) <= 0 then return end
	drawElements(s.els, s.rect, "left", "bottom", vals, headDrawer, false, 1.4, nil, (alpha or 255) / 255)
end

-- Ammo: HudWeaponSelection's ammo layout (PrimaryAmmo 22,0 in HudAmmo; ReserveAmmo 22,14 in HudAmmoSmall),
-- colours SelectedItemColor 142 214 57 and SelectedReserveAmmoColor 93 142 32.
function RT.DrawAmmo(clip, reserve)
	local x, y, w, h, s = toScreen(ammoRect, "right", "bottom")
	draw.SimpleText(tostring(clip), fontFor("HudAmmo", s), x + 22 * s, y, Color(142, 214, 57, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
	draw.SimpleText(tostring(reserve), fontFor("HudAmmoSmall", s), x + 22 * s, y + 14 * s, Color(93, 142, 32, 255), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
end

-- Pickup text, bottom centre, fades after ~2.5 s.
local pickupText, pickupT = "", 0
function RT.SetPickupText(text)
	pickupText = text or ""
	pickupT = CurTime()
	RT.Fire("StartItemPickup1")
end

function RT.DrawPickup()
	local age = CurTime() - pickupT
	if pickupText == "" or age > 3 then return end
	local a = age < 2.5 and 255 or math.Clamp((3 - age) * 510, 0, 255)
	local s = hudScale()
	draw.SimpleText(pickupText, fontFor(nil, s), ScrW() / 2, ScrH() - 120 * s, Color(255, 255, 255, a), TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
end

-- ===== entry =====
-- Local player: bottom-right. Up to three nearby teammates: bottom-left.
-- Health: blood, reduced by pain and broken limbs. Incapacitated: unconscious or unable to stand.

local CV_on      = CreateClientConVar("limbo_l4d2_hud", "1", true, false, "Enable the L4D HUD port")
local CV_avatar  = CreateClientConVar("limbo_l4d2_avatar", "1", true, false, "Steam avatars in portrait slots")
local CV_pick    = CreateClientConVar("limbo_l4d2_pickups", "1", true, false, "Pickup notifications")
local CV_team    = CreateClientConVar("limbo_l4d2_teammates", "1", true, false, "Teammate panels")
local CV_range   = CreateClientConVar("limbo_l4d2_teammate_distance", "1200", true, false, "Maximum distance for teammate HUDs in Source units; 0 = unlimited", 0, 10000)
local CV_ammo    = CreateClientConVar("limbo_l4d2_ammo", "0", true, false, "Ammo readout (disabled; use the regular HUD)")
local CV_weaponmenu = CreateClientConVar("limbo_l4d2_weapon_menu", "1", true, false, "Use the L4D2-style weapon selection menu")
local CV_sel     = CreateClientConVar("limbo_l4d2_team_sel", "", true, false, "SteamID64s of the teammates to show, comma separated (max 3)")
local CV_pain    = CreateClientConVar("limbo_l4d2_pain_penalty", "200", true, false, "Pain at which the health bar loses 50%", 1, 2000)
local CV_limb    = CreateClientConVar("limbo_l4d2_limb_penalty", "0.1", true, false, "Health lost per broken arm or leg", 0, 0.5)

local BLOOD_MAX = 5000
local MAX_TEAM = 3
local TEAM_FADE_TIME = 0.16
local teamFadeSlots = {}
local avatars = {}
local lastHealth
local inited = false

hook.Add("HUDShouldDraw", "limbo_l4d2_hide", function(name)
	if not CV_on:GetBool() then return end
	-- Suppress the stock contextual "Press E to pick up" hint. The Game Instructor
	-- Framework now owns contextual pickup/rescue guidance for this HUD.
	if name == "CHudHintDisplay" then return false end
	if name == "CHudWeaponSelection" and CV_weaponmenu:GetBool() then return false end
	if name ~= "CHudHealth" and name ~= "CHudBattery" then return end
	local ply = LocalPlayer()
	-- The custom local panel now has a normal-health fallback, so it can
	-- safely replace the stock health and armor panels even without organism data.
	if IsValid(ply) then return false end
end)

-- ----- portraits -----
local function AvatarFor(ply)
	local id = ply:SteamID64()
	if not id then return nil end
	local av = avatars[id]
	if not IsValid(av) then
		av = vgui.Create("AvatarImage")
		av:SetPaintedManually(true)
		av:SetMouseInputEnabled(false)
		av:SetSteamID(id, 64)
		avatars[id] = av
	end
	return av
end

local function PortraitDrawer(ply, alpha)
	return function(x, y, w, h)
		if not CV_avatar:GetBool() then return end
		local av = AvatarFor(ply)
		if not av then return end
		av:SetPos(x, y)
		av:SetSize(w, h)
		av:SetAlpha(alpha or 255)
		av:PaintManual()
		av:SetAlpha(255)
	end
end

local function PruneAvatars()
	local present = {}
	for _, p in ipairs(player.GetAll()) do
		local id = p:SteamID64()
		if id then present[id] = true end
	end
	for id, av in pairs(avatars) do
		if not present[id] then
			if IsValid(av) then av:Remove() end
			avatars[id] = nil
		end
	end
end

-- ----- health and condition -----
-- Returns the health fraction shown on the bar, and whether the player is incapacitated.
local function StateOf(ply)
	local org = ply.organism
	if not istable(org) then
		-- LocalPlayer's organism table is not consistently available clientside
		-- on every Limbo build. Fall back to the replicated player health so
		-- the local panel still draws instead of disappearing.
		local maxHealth = math.max(1, ply:GetMaxHealth())
		local health = math.Clamp(ply:Health() / maxHealth, 0, 1)
		return health, not ply:Alive()
	end
	local blood = (org.blood or BLOOD_MAX) / BLOOD_MAX
	local pain = org.pain or 0
	local painLoss = math.Clamp(pain / math.max(1, CV_pain:GetFloat()), 0, 0.5)
	local limbs = 0
	for _, k in ipairs({"lleg", "rleg", "larm", "rarm"}) do
		if org[k] == 1 then limbs = limbs + 1 end
	end
	local health = math.Clamp(blood - painLoss - limbs * CV_limb:GetFloat(), 0, 1)
	local cantStand = org.lleg == 1 and org.rleg == 1
	local unconscious = org.consciousness ~= nil and org.consciousness <= 0.4
	local down = (org.otrub and true or false) or cantStand or unconscious
	return health, down
end

local function ValsFor(ply)
	local health, down = StateOf(ply)
	return {
		Name = ply:Nick(),
		Health = health,
		HealthNumber = tostring(math.ceil(health * 100)),
		Incapacitated = down,
		Dead = not ply:Alive(),
		Crouching = ply:Crouching(),
		Speaking = ply:IsSpeaking(),
	}
end

-- ----- teammate selection -----
local function SelectedIds()
	local ids = {}
	for id in string.gmatch(CV_sel:GetString(), "[^,]+") do ids[id] = true end
	return ids
end

local function SaveSelection(ids)
	local list = {}
	for id in pairs(ids) do table.insert(list, id) end
	table.sort(list)
	CV_sel:SetString(table.concat(list, ","))
end

local function Teammates(me)
	local out = {}
	local sel = SelectedIds()
	local hasSel = next(sel) ~= nil
	local range = CV_range:GetFloat()
	local rangeSqr = range * range
	for _, p in ipairs(player.GetAll()) do
		if p ~= me and IsValid(p) and p.organism then
			local id = p:SteamID64()
			local wanted = hasSel and sel[id] or (not hasSel and p:Team() == me:Team())
			local closeEnough = range <= 0 or p:GetPos():DistToSqr(me:GetPos()) <= rangeSqr
			if wanted and closeEnough and (p:Alive() or p.organism.otrub) then table.insert(out, p) end
		end
	end
	-- Keep the three closest eligible teammates, so the available slots are useful.
	table.sort(out, function(a, b)
		return a:GetPos():DistToSqr(me:GetPos()) < b:GetPos():DistToSqr(me:GetPos())
	end)
	while #out > MAX_TEAM do table.remove(out) end
	return out
end

local teamMenu
local function OpenTeamMenu()
	if IsValid(teamMenu) then teamMenu:Remove() end
	local frame = vgui.Create("DFrame")
	frame:SetTitle("L4D HUD: teammates to show (max " .. MAX_TEAM .. ")")
	frame:SetSize(340, 380)
	frame:Center()
	frame:MakePopup()
	teamMenu = frame

	local scroll = vgui.Create("DScrollPanel", frame)
	scroll:Dock(FILL)
	scroll:DockMargin(6, 6, 6, 6)

	local ids = SelectedIds()
	local boxes = {}
	local function count()
		local n = 0
		for _, b in ipairs(boxes) do if b:GetChecked() then n = n + 1 end end
		return n
	end

	for _, p in ipairs(player.GetAll()) do
		if p ~= LocalPlayer() and IsValid(p) and p:SteamID64() then
			local cb = vgui.Create("DCheckBoxLabel", scroll)
			cb:Dock(TOP)
			cb:DockMargin(4, 4, 4, 0)
			cb:SetText(p:Nick())
			cb:SetValue(ids[p:SteamID64()] and true or false)
			cb.sid = p:SteamID64()
			cb.OnChange = function(self, val)
				if val and count() > MAX_TEAM then
					self:SetValue(false)
					return
				end
				local now = {}
				for _, b in ipairs(boxes) do
					if b:GetChecked() then now[b.sid] = true end
				end
				SaveSelection(now)
			end
			table.insert(boxes, cb)
		end
	end
end
concommand.Add("limbo_l4d2_team_menu", OpenTeamMenu)

-- ----- weapons -----
local function DrawAmmo(me)
	if not CV_ammo:GetBool() or not me:Alive() then return end
	local wep = me:GetActiveWeapon()
	if not IsValid(wep) then return end
	local clip = wep:Clip1()
	local ammoType = wep:GetPrimaryAmmoType()
	if clip < 0 or ammoType < 0 then return end
	RT.DrawAmmo(clip, me:GetAmmoCount(ammoType))
end

-- ----- L4D2-style weapon selector -----
local weaponMenuUntil = 0
local weaponMenuSelected = nil
local weaponMenuWeapons = {}

local function GetSelectableWeapons(ply)
	local list = {}
	for _, wep in ipairs(ply:GetWeapons()) do
		if IsValid(wep) then list[#list + 1] = wep end
	end
	table.sort(list, function(a, b)
		if a:GetSlot() == b:GetSlot() then return a:GetSlotPos() < b:GetSlotPos() end
		return a:GetSlot() < b:GetSlot()
	end)
	return list
end

local function SelectL4DWeapon(ply, wep)
	if not IsValid(wep) or not IsValid(ply) then return end
	if input and input.SelectWeapon then input.SelectWeapon(wep) end
	weaponMenuSelected = wep
	weaponMenuUntil = CurTime() + 1.15
end

local function CycleL4DWeapon(ply, direction)
	local list = GetSelectableWeapons(ply)
	if #list == 0 then return end
	local active = ply:GetActiveWeapon()
	local index = 1
	for i, wep in ipairs(list) do
		if wep == active then index = i break end
	end
	index = ((index - 1 + direction) % #list) + 1
	SelectL4DWeapon(ply, list[index])
end

hook.Add("PlayerBindPress", "limbo_l4d2_weapon_selector", function(ply, bind, pressed)
	if not pressed or not CV_on:GetBool() or not CV_weaponmenu:GetBool() then return end
	bind = string.lower(bind or "")
	if bind == "invnext" then CycleL4DWeapon(ply, 1); return true end
	if bind == "invprev" then CycleL4DWeapon(ply, -1); return true end
	local slot = string.match(bind, "^slot([1-6])$")
	if slot then
		local list = GetSelectableWeapons(ply)
		for _, wep in ipairs(list) do
			if wep:GetSlot() == tonumber(slot) - 1 then
				SelectL4DWeapon(ply, wep)
				return true
			end
		end
	end
end)

local function DrawL4DWeaponSelector(ply)
	if not CV_weaponmenu:GetBool() or not IsValid(ply) or not ply:Alive() then return end
	if CurTime() > weaponMenuUntil then return end
	local list = GetSelectableWeapons(ply)
	if #list == 0 then return end
	local active = IsValid(weaponMenuSelected) and weaponMenuSelected or ply:GetActiveWeapon()
	local selected = 1
	for i, wep in ipairs(list) do if wep == active then selected = i break end end

	local scale = math.Clamp(ScrH() / 900, 0.72, 1.25)
	local rowW, rowH, gap = 300 * scale, 48 * scale, 5 * scale
	local visible = math.min(#list, 5)
	local first = math.Clamp(selected - math.floor(visible / 2), 1, math.max(1, #list - visible + 1))
	local x = ScrW() - rowW - 34 * scale
	local y = ScrH() * 0.38 - (visible * (rowH + gap)) * 0.5
	for i = first, math.min(#list, first + visible - 1) do
		local wep = list[i]
		local rowY = y + (i - first) * (rowH + gap)
		local isSelected = i == selected
		local bgAlpha = isSelected and 225 or 145
		draw.RoundedBox(3, x, rowY, rowW, rowH, Color(12, 13, 13, bgAlpha))
		draw.RoundedBox(3, x, rowY, 4 * scale, rowH, isSelected and Color(190, 42, 28, 245) or Color(90, 90, 90, 180))
		if wep.DrawWeaponSelection then
			wep:DrawWeaponSelection(x + 10 * scale, rowY + 3 * scale, 58 * scale, 42 * scale, 255)
		end
		local name = wep.GetPrintName and wep:GetPrintName() or wep:GetClass()
		if not isstring(name) or name == "" then name = wep:GetClass() end
		draw.SimpleText(string.upper(name), "DermaDefaultBold", x + 78 * scale, rowY + 8 * scale,
			Color(235, 235, 230, isSelected and 255 or 210), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
		local clip = wep:Clip1()
		if clip >= 0 then
			draw.SimpleText(tostring(clip), "DermaDefaultBold", x + rowW - 12 * scale, rowY + 8 * scale,
				Color(205, 205, 195, isSelected and 255 or 180), TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)
		end
	end
end

-- ----- main draw -----
hook.Add("HUDPaint", "limbo_l4d2_draw", function()
	if not inited then RT.Init(); inited = true end
	if not CV_on:GetBool() then return end
	local me = LocalPlayer()
	if not IsValid(me) then return end
	PruneAvatars()
	RT.Update(CurTime())

	do
		local vals = ValsFor(me)
		-- Damage/restore events follow the health bar, not raw blood.
		if me:Alive() then
			if lastHealth then
				if vals.Health < lastHealth - 0.03 then RT.Fire("HealthTookDamage") end
				if vals.Health > lastHealth + 0.03 then RT.Fire("HealthRestored") end
			end
			lastHealth = vals.Health
		else
			lastHealth = nil
		end
		RT.DrawLocal(vals, PortraitDrawer(me))
	end

	-- Keep the game's regular ammo HUD. The L4D2 ammo readout is intentionally disabled.

	local selfOnly = GetConVar("limbo_l4d2_self_only")
	local teamEnabled = CV_team:GetBool() and not (selfOnly and selfOnly:GetBool())
	local wanted, wantedList = {}, {}
	if teamEnabled then
		wantedList = Teammates(me)
		for _, p in ipairs(wantedList) do wanted[p:SteamID64()] = p end
	end

	-- Each of the three teammate slots has a binary target (shown/hidden).
	-- The only in-between state is the brief transition animation.
	for slot = 1, MAX_TEAM do
		local state = teamFadeSlots[slot]
		if state and IsValid(state.player) then
			local id = state.player:SteamID64()
			state.target = (id and wanted[id] == state.player) and 255 or 0
			if state.target == 255 then wanted[id] = nil end
		elseif state then
			teamFadeSlots[slot] = nil
		end
	end
	for _, p in ipairs(wantedList) do
		local id = p:SteamID64()
		local alreadySlotted = false
		for slot = 1, MAX_TEAM do
			local state = teamFadeSlots[slot]
			if state and state.player == p then alreadySlotted = true break end
		end
		if not alreadySlotted then
			for slot = 1, MAX_TEAM do
				if not teamFadeSlots[slot] then
					teamFadeSlots[slot] = {player = p, alpha = 0, target = 255}
					wanted[id] = nil
					break
				end
			end
		end
	end
	local fadeStep = FrameTime() * (255 / TEAM_FADE_TIME)
	for slot = 1, MAX_TEAM do
		local state = teamFadeSlots[slot]
		if state then
			state.alpha = math.Approach(state.alpha, state.target, fadeStep)
			if state.alpha > 0 then
				local p = state.player
				RT.DrawTeammate(slot, ValsFor(p), PortraitDrawer(p, state.alpha), state.alpha)
			elseif state.target == 0 then
				teamFadeSlots[slot] = nil
			end
		end
	end

	DrawL4DWeaponSelector(me)
	RT.DrawPickup()
end)

-- ----- pickups -----
local function ShowPickup(name)
	if CV_pick:GetBool() then RT.SetPickupText("+ " .. tostring(name)) end
end

hook.Add("HUDWeaponPickedUp", "limbo_l4d2_pick_wep", function(wep)
	if not IsValid(wep) then return end
	ShowPickup(wep.GetPrintName and wep:GetPrintName() or wep:GetClass())
end)
hook.Add("HUDAmmoPickedUp", "limbo_l4d2_pick_ammo", function(name, amt)
	ShowPickup(tostring(amt) .. " " .. tostring(name))
end)
hook.Add("HUDItemPickedUp", "limbo_l4d2_pick_item", function(name)
	ShowPickup(name)
end)
