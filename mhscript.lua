 
local cloneref = (cloneref or clonereference or function(i) return i end)
local Players    = cloneref(game:GetService("Players"))
local RS         = cloneref(game:GetService("ReplicatedStorage"))
local RunService = cloneref(game:GetService("RunService"))

local lp      = Players.LocalPlayer
local MoneyLib = require(RS.MoneyLib)
local Obsidian = loadstring(game:HttpGet("https://raw.githubusercontent.com/sbertinato1-lang/Obsidian/main/Init.lua"))()

local FURNACE_DB = {
    
    ["Basic Furnace"]                  = { Type="Standard",  CashMult=1,                    RPPerOre=0.01,  SellPart="Lava" },
    ["Basic Research Center"]          = { Type="Research",  CashMult=0.25,                 RPPerOre=0.08,  SellPart="Lava" },
    ["Basic Cell Furnace"]             = { Type="Cell",      CashMult=20,                   RPPerOre=0.005, SellPart="Lava", CellOnly=true },
    ["Advanced Furnace"]               = { Type="Standard",  CashMult=1.5,                  RPPerOre=0.013, SellPart="Lava" },
    ["Ore Incinerator"]                = { Type="Standard",  CashMult=3,                    RPPerOre=0.02,  SellPart="Lava" },
    ["Yuge Furnace"]                   = { Type="Standard",  CashMult=10,                   RPPerOre=0.01,  SellPart="Lava" },
    ["Proficient Research Center"]     = { Type="Research",  CashMult=1,                    RPPerOre=0.133, SellPart="Lava", MinOreValue=20 },
    ["Cell Incinerator"]               = { Type="Cell",      CashMult=300,                  RPPerOre=0.01,  SellPart="Lava", CellOnly=true, UnupgradedOnly=true },
    ["Quantum Processor"]              = { Type="Standard",  CashMult=4,                    RPPerOre=0.03,  SellPart="Lava" },
    ["Quantum Research Center"]        = { Type="Research",  CashMult=2,                    RPPerOre=0.2,   SellPart="Lava", MinOreValue=300 },
    ["Cell Processor"]                 = { Type="Cell",      CashMult=1000,                 RPPerOre=0.018, SellPart="Lava", CellOnly=true },
    ["Elevated Furnace"]               = { Type="Standard",  CashMult=5,                    RPPerOre=0.04,  SellPart="Lava" },
    ["Raised Furnace"]                 = { Type="Standard",  CashMult=6,                    RPPerOre=0.025, SellPart="Lava" },
    ["Reinforced Furnace"]             = { Type="Standard",  CashMult=5,                    RPPerOre=0.067, SellPart="Lava" },
    ["Heavenly Forge"]                 = { Type="Standard",  CashMult=6,                    RPPerOre=0.04,  SellPart="Lava" },
    ["Research Center"]                = { Type="Research",  CashMult=3,                    RPPerOre=0.278, SellPart="Lava", MinOreValue=1000 },
    ["Natural Spring"]                 = { Type="Standard",  CashMult=8,                    RPPerOre=0.075, SellPart="Lava" },
    ["Sacrificial Altar"]              = { Type="Standard",  CashMult=10,                   RPPerOre=0.063, SellPart="Lava" },
    ["Sacrificial Cell"]               = { Type="Cell",      CashMult=50000,                RPPerOre=0.018, SellPart="Lava", CellOnly=true },
    ["Electronic Furnace"]             = { Type="Standard",  CashMult=20,                   RPPerOre=0.063, SellPart="Lava" },
    ["The Dream-Maker"]                = { Type="Standard",  CashMult=15,                   RPPerOre=0.075, SellPart="Lava" },
    ["Shrine of Penitence"]            = { Type="Standard",  CashMult=25,                   RPPerOre=0.093, SellPart="Lava" },
    ["Cell Particalizer"]              = { Type="Cell",      CashMult=5000000000000,         RPPerOre=0.16,  SellPart="Lava", CellOnly=true, UnupgradedOnly=true },
    ["The Black Hole"]                 = { Type="Standard",  CashMult=40,                   RPPerOre=0,     SellPart="Lava" },
    ["Cell Collider"]                  = { Type="Cell",      CashMult=120000000000000,       RPPerOre=0.281, SellPart="Lava", CellOnly=true, UnupgradedOnly=true },
    ["Fusion Reactor"]                 = { Type="Research",  CashMult=5,                    RPPerOre=2.0,   SellPart="Lava", MinUpgradeCounter=20 },
    ["Cell Singularity"]               = { Type="Cell",      CashMult=200000000000000,       RPPerOre=0,     SellPart="Lava", CellOnly=true, UnupgradedOnly=true },
    ["Angelic Grace"]                  = { Type="Standard",  CashMult=100,                  RPPerOre=0.133, SellPart="Lava" },
    ["Heart of Dusk"]                  = { Type="Standard",  CashMult=150,                  RPPerOre=0.133, SellPart="Lava" },
    ["Pirate's Loot Collector"]        = { Type="Cell",      CashMult=1500,                 RPPerOre=0,     SellPart="Lava", CellOnly=true },
    ["Frozen Justice"]                 = { Type="Standard",  CashMult=26,                   RPPerOre=0.056, SellPart="Lava" },
    ["Nature's Grip"]                  = { Type="Cell",      CashMult=200000000,             RPPerOre=0.05,  SellPart="Lava", CellOnly=true },
    ["Invasive Cyberlord"]             = { Type="Standard",  CashMult=250,                  RPPerOre=0.65,  SellPart="Lava" },
    ["Dreamer's Might"]                = { Type="Standard",  CashMult=40,                   RPPerOre=0.1,   SellPart="Lava" },
    ["Dreamer's Fright"]               = { Type="Standard",  CashMult=22.5,                 RPPerOre=0,     SellPart="Lava" },
    ["Dark Magic"]                     = { Type="Standard",  CashMult=45,                   RPPerOre=0.15,  SellPart="Lava" },
    ["The Fracture"]                   = { Type="Cell",      CashMult=300000000,             RPPerOre=0.125, SellPart="Lava", CellOnly=true },
    ["Eternal Journey"]                = { Type="Standard",  CashMult=100,                  RPPerOre=2.0,   SellPart="Lava" },
    ["Solar Flare"]                    = { Type="Standard",  CashMult=25,                   RPPerOre=0.056, SellPart="Lava" },
    ["Sage Redeemer"]                  = { Type="Standard",  CashMult=50,                   RPPerOre=0.056, SellPart="Lava" },
    ["Blind Justice"]                  = { Type="Cell",      CashMult=700000000,             RPPerOre=0.4,   SellPart="Lava", CellOnly=true },
    ["Phase Processor"]                = { Type="Standard",  CashMult=500,                  RPPerOre=0.3,   SellPart="Lava" },
    ["Aether Refinery"]                = { Type="Standard",  CashMult=300,                  RPPerOre=0.333, SellPart="Lava" },
    ["Dreamer's Anguish"]              = { Type="Cell",      CashMult=50000000000000,        RPPerOre=0.175, SellPart="Lava", CellOnly=true },
    ["Sakura Garden"]                  = { Type="Standard",  CashMult=300,                  RPPerOre=0.5,   SellPart="Lava" },
    ["Ambrosia Fountain"]              = { Type="Standard",  CashMult=300,                  RPPerOre=0.01,  SellPart="Lava" },
    ["Guardian of the Gate"]           = { Type="Standard",  CashMult=200,                  RPPerOre=0.1,   SellPart="Lava" },
    ["Timeless Enhancement"]           = { Type="Standard",  CashMult=50,                   RPPerOre=0.24,  SellPart="Lava" },
    ["Nuclear Stronghold"]             = { Type="Standard",  CashMult=290,                  RPPerOre=2.333, SellPart="Lava" },
    ["Industrial Scarab"]              = { Type="Standard",  CashMult=9752,                 RPPerOre=3.1,   SellPart="Lava", IsRPFurnace=true },
    ["Interstellar Conqueror"]         = { Type="Cell",      CashMult=22500000000,           RPPerOre=1.0,   SellPart="Lava", CellOnly=true },
    ["Funky Town"]                     = { Type="Standard",  CashMult=600,                  RPPerOre=0.1,   SellPart="Lava" },
    ["Eternal Limbo"]                  = { Type="Standard",  CashMult=10000,                RPPerOre=25.0,  SellPart="Lava" },
    ["Aethereal Synthesizer"]          = { Type="Standard",  CashMult=5000,                 RPPerOre=0.56,  SellPart="Lava" },
    ["Sakura Falls"]                   = { Type="Standard",  CashMult=9500,                 RPPerOre=0.5,   SellPart="Lava" },
    ["Swift Justice"]                  = { Type="Cell",      CashMult=5000000000,            RPPerOre=0.1,   SellPart="Lava", CellOnly=false },
    ["Ambrosia Forest"]                = { Type="Standard",  CashMult=1500,                 RPPerOre=0.01,  SellPart="Lava" },
    ["Sage King"]                      = { Type="Standard",  CashMult=210,                  RPPerOre=0.6,   SellPart="Lava" },
    ["Guardian of the Portal"]         = { Type="Standard",  CashMult=900,                  RPPerOre=0.571, SellPart="Lava" },
    ["Breached Motherboard"]           = { Type="Standard",  CashMult=4000,                 RPPerOre=0.2,   SellPart="Lava" },
    ["Gaia's Grasp"]                   = { Type="Cell",      CashMult=3000000000000,         RPPerOre=0.8,   SellPart="Lava", CellOnly=true },
    ["The Fissure"]                    = { Type="Cell",      CashMult=1250000000,            RPPerOre=0.667, SellPart="Lava", CellOnly=true },
    ["Forbidden Magic"]                = { Type="Standard",  CashMult=600,                  RPPerOre=0.15,  SellPart="Lava" },
    ["Frozen Peaks"]                   = { Type="Standard",  CashMult=600,                  RPPerOre=0.5,   SellPart="Lava" },
    ["Dreamer's Nightmare"]            = { Type="Cell",      CashMult=1000000000000000000,   RPPerOre=0.833, SellPart="Lava", CellOnly=true },
    ["Dreamer's Terror"]               = { Type="Standard",  CashMult=10000,                RPPerOre=0.7,   SellPart="Lava" },
    ["Dreamer's Valor"]                = { Type="Standard",  CashMult=9500,                 RPPerOre=0.5,   SellPart="Lava" },
    ["Temporal Enchantment"]           = { Type="Standard",  CashMult=2100,                 RPPerOre=2.0,   SellPart="Lava" },
    ["Solar Eruption"]                 = { Type="Standard",  CashMult=190,                  RPPerOre=1.0,   SellPart="Lava" },
    ["Lunar Bombardment"]              = { Type="Standard",  CashMult=475,                  RPPerOre=1.0,   SellPart="Lava" },
    ["Nuclear Castle"]                 = { Type="Standard",  CashMult=3100,                 RPPerOre=2.545, SellPart="Lava" },
    ["Eternal Fracture"]               = { Type="Cell",      CashMult=2000000000,            RPPerOre=1.0,   SellPart="Lava", CellOnly=true },
    ["Anguished Garden"]               = { Type="Standard",  CashMult=1,                    RPPerOre=0.8,   SellPart="Lava" },
    ["Sage Justice"]                   = { Type="Standard",  CashMult=100,                  RPPerOre=0.1,   SellPart="Lava" },
    ["Nature's Temple"]                = { Type="Cell",      CashMult=5000000000000000,      RPPerOre=0.767, SellPart="Lava", CellOnly=true },
    ["Dark Illuminator"]               = { Type="Standard",  CashMult=500,                RPPerOre=0.15,  SellPart="Lava" },
    ["Anguished Guardian of the Gate"] = { Type="Standard",  CashMult=25600,                RPPerOre=0.6,   SellPart="Lava", IsRPFurnace=true },
    ["Ambrosia Garden"]                = { Type="Standard",  CashMult=25000,                RPPerOre=0.6,   SellPart="Lava" },
    ["Northern Lights"]                = { Type="Standard",  CashMult=4000,                 RPPerOre=0.2,   SellPart="Lava" },
    ["Crystal Shrine"]                 = { Type="Standard",  CashMult=3000,                 RPPerOre=0.6,   SellPart="Lava" },
    ["Igneous Forge"]                  = { Type="Standard",  CashMult=2000,                 RPPerOre=0.35,  SellPart="Lava" },
    ["Precursor Furnace"]              = { Type="Standard",  CashMult=500,                  RPPerOre=0.533, SellPart="Lava" },
    ["Dreamer's Blight"]               = { Type="Standard",  CashMult=500,                  RPPerOre=0.5,   SellPart="Lava" },
    ["Aurora Borealis"]                = { Type="Standard",  CashMult=21875,                RPPerOre=0.143, SellPart="Lava" },
    ["Tyrant's Forge"]                 = { Type="Standard",  CashMult=18000,                RPPerOre=0.667, SellPart="Lava" },
    ["Crystal Altar"]                  = { Type="Standard",  CashMult=20000,                RPPerOre=0.5,   SellPart="Lava" },
    ["Dreamer's Devastation"]          = { Type="Standard",  CashMult=14000,                RPPerOre=1.778, SellPart="Lava" },
    ["Phasecursor Furnace"]            = { Type="Standard",  CashMult=10000,                RPPerOre=0.8,   SellPart="Lava" },
    ["The Sunken Past"]                = { Type="Standard",  CashMult=30,                   RPPerOre=0.35,  SellPart="Lava" },
    ["Thingamajig"]                    = { Type="Cell",      CashMult=1000000000,            RPPerOre=1.25,  SellPart="Lava", CellOnly=true },
    ["The Dreamcatcher"]               = { Type="Standard",  CashMult=5,                    RPPerOre=0.02,  SellPart="Lava" },
    ["Canis Processus"]                = { Type="Standard",  CashMult=10,                   RPPerOre=0.01,  SellPart="Lava" },
    ["Diamond Falls"]                  = { Type="Standard",  CashMult=21,                   RPPerOre=0.138, SellPart="Lava" },
    ["THE UNDERTAKER"]                 = { Type="Cell",      CashMult=0.666,                RPPerOre=0.01,  SellPart="Lava", CellOnly=true },
    ["The Great Parasite"]             = { Type="Cell",      CashMult=100,                  RPPerOre=0.16,  SellPart="Lava", CellOnly=true },
    ["Nature's Enchantment"]           = { Type="Standard",  CashMult=55000,                RPPerOre=4.0,   SellPart="Lava" },
    ["Spooky Research Center"]         = { Type="Research",  CashMult=5,                    RPPerOre=1.833, SellPart="Lava", MinOreValue=50000 },
    ["Haunted Carnival"]               = { Type="Cell",      CashMult=80000000,             RPPerOre=0.625, SellPart="Lava", CellOnly=true },
    ["Sweet Tooth"]                    = { Type="Standard",  CashMult=25,                   RPPerOre=0.15,  SellPart="Lava" },
    ["Bag of Stars"]                   = { Type="Cell",      CashMult=9950000,              RPPerOre=0,     SellPart="Lava", CellOnly=true },
    ["New Year's City"]                = { Type="Standard",  CashMult=65,                   RPPerOre=0,     SellPart="Lava" },
    ["Lucky Research Center"]          = { Type="Research",  CashMult=7,                    RPPerOre=0.233, SellPart="Lava" },
    ["Pizza Research Center"]          = { Type="Research",  CashMult=5,                    RPPerOre=0.4,   SellPart="Lava" },
    ["Excalibur"]                      = { Type="Standard",  CashMult=1,                    RPPerOre=0.01,  SellPart="Lava" },
    ["Equinox"]                        = { Type="Standard",  CashMult=70,                   RPPerOre=0.01,  SellPart="Lava" },
    ["Grand Willow"]                   = { Type="Standard",  CashMult=45,                   RPPerOre=0.05,  SellPart="Lava" },
    ["Volcango"]                       = { Type="Standard",  CashMult=500,                  RPPerOre=0,     SellPart="Lava" },
    ["Oasis"]                          = { Type="Standard",  CashMult=2000,                 RPPerOre=0.01,  SellPart="Lava" },
    ["Octopi Council"]                 = { Type="Standard",  CashMult=100,                  RPPerOre=0.333, SellPart="Lava" },
    ["Coconut Drencher"]               = { Type="Cell",      CashMult=4000000,              RPPerOre=0,     SellPart="Lava", CellOnly=true },
    ["The Easter Shrine"]              = { Type="Standard",  CashMult=1000,                 RPPerOre=0.5,   SellPart="Lava" },
    ["Blood Magic"]                    = { Type="Standard",  CashMult=300,                  RPPerOre=0.02,  SellPart="Lava" },
    ["Flying Dutchman"]                = { Type="Standard",  CashMult=70,                   RPPerOre=0,     SellPart="Lava" },
    ["Hungry Spirit"]                  = { Type="Standard",  CashMult=50000000000,          RPPerOre=0.588, SellPart="Lava" },
    ["Dracula's Coffin"]               = { Type="Cell",      CashMult=20000000000,          RPPerOre=0,     SellPart="Lava", CellOnly=true },
    ["Plagued Forest"]                 = { Type="Standard",  CashMult=75,                   RPPerOre=1.0,   SellPart="Lava" },
    ["Conquered Wasteland"]            = { Type="Standard",  CashMult=45,                   RPPerOre=0.647, SellPart="Lava" },
    ["Birthday Cake"]                  = { Type="Standard",  CashMult=100,                  RPPerOre=0.01,  SellPart="Lava" },
    ["Grand Birthday Cake"]            = { Type="Standard",  CashMult=350,                  RPPerOre=0.01,  SellPart="Lava" },
    ["Supreme Birthday Cake"]          = { Type="Standard",  CashMult=700,                  RPPerOre=0,     SellPart="Lava" },
    ["Queen Birthday Cake"]            = { Type="Standard",  CashMult=11000,                RPPerOre=0.833, SellPart="Lava" },
    ["Forsaken Cake"]                  = { Type="Standard",  CashMult=30,                   RPPerOre=0,     SellPart="Lava" },
    ["All Star Behemoth Cake"]         = { Type="Standard",  CashMult=645,                  RPPerOre=0,     SellPart="Lava" },
    ["Belated 4th Birthday Cake"]      = { Type="Standard",  CashMult=100,                  RPPerOre=0,     SellPart="Lava" },
    ["Pot of Gold"]                    = { Type="Standard",  CashMult=5000,                 RPPerOre=0.05,  SellPart="Lava" },
    ["Leprechaun's Hat"]               = { Type="Cell",      CashMult=9500000000,           RPPerOre=0,     SellPart="Lava", CellOnly=true },
    ["Santa's Chimney"]                = { Type="Cell",      CashMult=50000,                RPPerOre=0.05,  SellPart="Lava", CellOnly=true },
    ["Ethereal Sanctuary"]             = { Type="Standard",  CashMult=150,                  RPPerOre=0.333, SellPart="Lava" },
    ["Grand Christmas Tree"]           = { Type="Standard",  CashMult=1125,                 RPPerOre=0.02,  SellPart="Lava" },
    ["Supreme Christmas Tree"]         = { Type="Standard",  CashMult=200,                  RPPerOre=0.1,   SellPart="Lava" },
    ["Ancient Magic"]                  = { Type="Standard",  CashMult=1,                    RPPerOre=0.125, SellPart="Lava" },
    ["Heavenly Wisp"]                  = { Type="Standard",  CashMult=300,                  RPPerOre=1.8,   SellPart="Lava" },
    ["Gladiator's Fury"]               = { Type="Standard",  CashMult=75,                   RPPerOre=0.175, SellPart="Lava" },
    ["Redwood Compass"]                = { Type="Standard",  CashMult=385,                  RPPerOre=1.5,   SellPart="Lava" },
    ["Ore Encapsulator"]               = { Type="Standard",  CashMult=100,                  RPPerOre=0,     SellPart="Lava" },
    ["Sword Master's Spirit"]          = { Type="Standard",  CashMult=75,                   RPPerOre=0.8,   SellPart="Lava" },
    ["Awakened Jack O Lantern"]        = { Type="Standard",  CashMult=600,                  RPPerOre=0.8,   SellPart="Lava" },
    ["Book of Knowledge"]              = { Type="Standard",  CashMult=50000,                RPPerOre=0.1,   SellPart="Lava" },
    ["Devourer of Nightmares"]         = { Type="Standard",  CashMult=100000,               RPPerOre=0,     SellPart="Lava" },
    ["Coliseum Catharsis"]             = { Type="Standard",  CashMult=42500,                RPPerOre=0,     SellPart="Lava" },
    ["Pizza Furnace"]                  = { Type="Standard",  CashMult=1000,                 RPPerOre=1.875, SellPart="Lava" },
    ["Oblivion Emission"]              = { Type="Standard",  CashMult=22000,                RPPerOre=2.885, SellPart="Lava" },
    ["Elysium Solemnity"]              = { Type="Standard",  CashMult=200000,               RPPerOre=0.8,   SellPart="Lava" },
    ["Tyrant's Throne"]                = { Type="Standard",  CashMult=85000,                RPPerOre=0.667, SellPart="Lava" },
    ["Pandora's Box"]                  = { Type="Cell",      CashMult=1e32,                 RPPerOre=10.0,  SellPart="Lava", CellOnly=true, UnupgradedOnly=true },
    ["The Heart of Void"]              = { Type="Standard",  CashMult=66666,                RPPerOre=-2.0,  SellPart="Lava" },
}
local UPGRADER_DB = {
    ["Fine-Point Upgrader"]         = { Loopability="Unlimited", IsAdditive=true, Multiplier=1.0 },
    ["Sparking Boba"]         = { Loopability="No", MaxUses=1, Multiplier=22.0 },
    ["Pineapple! Stand"]         = { Loopability="No", MaxUses=1, Multiplier=3},
    ["Basic Ore Purifier"]          = { Loopability="Unlimited", CapValue=1000,   Multiplier=1.1, IsAdditive=true },
    ["Large Ore Upgrader"]          = { Loopability="Unlimited", CapValue=50000,  Multiplier=1.35 },
    ["Ore Scanner"]                 = { Loopability="Unlimited",                  Multiplier=3.5 },
    ["Solar Large Upgrader"]        = { Loopability="Unlimited", CapValue=50000,  Multiplier=1.35 },
    ["Jagged Enhancer"]             = { Loopability="No", MaxUses=1,              Multiplier=3.5,  SpecialFlag="low_counter_only" },
    ["Plasma Iron Polisher"]        = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Ore Cannon"]                  = { Loopability="Multi", MaxUses=5,           Multiplier=1.3 },
    ["Ore Steamer"]                 = { Loopability="Multi", MaxUses=4,  MinInterval=0.25, Multiplier=2.0 },
    ["Spectral Upgrader"]           = { Loopability="No", MaxUses=1,              Multiplier=4.2 },
    ["Portable Ore Advancer"]       = { Loopability="Multi", MaxUses=10,          Multiplier=1.05 },
    ["Overhang Upgrader"]           = { Loopability="No", MaxUses=1,              Multiplier=4.0,  SpecialFlag="launched_only" },
    ["Ore Crane"]                   = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Portable Ore Enhancer"]       = { Loopability="Multi", MaxUses=31,          Multiplier=1.08 },
    ["Radioactive Refiner"]         = { Loopability="Unlimited", AppliesEffect="radioactive", CapValue=500000000000, Multiplier=2.0 },
    ["Raised Wide Upgrader"]        = { Loopability="Unlimited",                  Multiplier=1.6 },
    ["Ore Magnifier"]               = { Loopability="No", MaxUses=1,              Multiplier=5.0,  SpecialFlag="unupgraded_only" },
    ["Industrial Ore Welder"]       = { Loopability="Multi", MaxUses=4,           Multiplier=1.75, SpecialFlag="coal_required" },
    ["Ore Roaster"]                 = { Loopability="Multi", MaxUses=4, AppliesEffect="fire", Multiplier=2.0, SpecialFlag="fire_only" },
    ["Heat Condenser"]              = { Loopability="Multi", MaxUses=4,           Multiplier=3.0,  SpecialFlag="fire_only" },
    ["Ore Tracker"]                 = { Loopability="No", MaxUses=1,              Multiplier=1.0 },
    ["Rush Upgrader"]               = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Ore Hoister"]                 = { Loopability="No", MaxUses=1,              Multiplier=2.5 },
    ["Ore Replicator"]              = { Loopability="No", MaxUses=1,              Multiplier=1.0 },
    ["Portable Ore Stopper"]        = { Loopability="Multi", MaxUses=31,          Multiplier=1.14 },
    ["Freshly Baked Upside-down Pineapple Cake"] = { Loopability="No", MaxUses=1, Multiplier=5.0 },
    ["Pizza Cutter"]                = { Loopability="No", MaxUses=1,              Multiplier=10.0 },
    ["Ore Recliner"]                = { Loopability="Multi", MaxUses=5,           Multiplier=1.5 },
    ["Ore Zapper"]                  = { Loopability="Multi", MaxUses=3,           Multiplier=1.25 },
    ["Endpoint Refiner"]            = { Loopability="No", MaxUses=1,              Multiplier=3.0,  SpecialFlag="counter_dependent" },
    ["Satellite Beam"]              = { Loopability="Multi", MaxUses=2,           Multiplier=2.0 },
    ["Precision Refiner"]           = { Loopability="Unlimited", CapValue=100000000, Multiplier=1.4 },
    ["Way-Up-High Upgrader"]        = { Loopability="Unlimited", CapValue=1000000000, Multiplier=1.8 },
    ["Digital Ore Cleaner "]        = { Loopability="Unlimited", CapValue=10000000000, Multiplier=2.0 },
    ["Advanced Ore Scanner"]        = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Freon-Blast Upgrader"]        = { Loopability="Unlimited", ClearsEffect={"fire"}, CapValue=125000000000, Multiplier=1.45 },
    ["Cursed Ore Purifier"]         = { Loopability="Unlimited", IsAdditive=true, Multiplier=1.0 },
    ["Ore Collider"]                = { Loopability="Multi", MaxUses=2,           Multiplier=4.0 },
    ["Schrodinger Evaluator"]       = { Loopability="Multi", MaxUses=3, AppliesEffect="fire", Multiplier=3.2 },
    ["Flaming Ore Scanner"]         = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Ion Field"]                   = { Loopability="Multi", MaxUses=4,           Multiplier=1.8 },
    ["Orbitable Upgrader"]          = { Loopability="Multi", MaxUses=3,           Multiplier=1.4 },
    ["Portable Macrowave"]          = { Loopability="Multi", MaxUses=7,           Multiplier=1.8 },
    ["Serpentine Upgrader"]         = { Loopability="Unlimited", CapValue=10000000000000, Multiplier=1.4 },
    ["Fire-Blast Upgrader"]         = { Loopability="Unlimited", CapValue=64000000000, AppliesEffect="fire", Multiplier=2.0 },
    ["Drone Upgrader"]              = { Loopability="No", MaxUses=1,              Multiplier=2.0, IsAdditive=true },
    ["Ore Winder"]                  = { Loopability="Multi", MaxUses=3,           Multiplier=3.0 },
    ["Suspended Refiner"]           = { Loopability="Unlimited", FloorValue=1e15, Multiplier=1.7 },
    ["Molten Upgrader"]             = { Loopability="Unlimited", FloorValue=1e12, CapValue=5e16, Multiplier=1.8 },
    ["Ore Magmafier"]               = { Loopability="No", MaxUses=1,              Multiplier=2.52, FloorValue=1e15 },
    ["Nuclear Chamber"]             = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Rotary Upgrader"]             = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Advanced Ore Atomizer"]       = { Loopability="Unlimited", CapValue=1e21,   Multiplier=1.4 },
    ["Toxic Schrodinger Evaluator"] = { Loopability="Multi", MaxUses=3, AppliesEffect="poison", Multiplier=4.0 },
    ["Mini Upgrader"]               = { Loopability="Multi", MaxUses=6,           Multiplier=2.5,  EffMultOverride=80.0 },
    ["Freon Suppressor"]            = { Loopability="Unlimited", CapValue=1e23,   Multiplier=1.7, ClearsEffect={"fire"} },
    ["Repulsion Device"]            = { Loopability="No", MaxUses=1,              Multiplier=6.0 },
    ["Aerogel Refiner"]             = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Horizon Centrifuge"]          = { Loopability="Unlimited", FloorValue=1e21, CapValue=1e24, Multiplier=1.55 },
    ["Cryogenic Upgrader"]          = { Loopability="Multi", MaxUses=3,           Multiplier=1.45 },
    ["Ore Thermocrusher"]           = { Loopability="Unlimited", CapValue=1e26,   Multiplier=1.3 },
    ["Suspended Lava Refiner"]      = { Loopability="Unlimited", CapValue=1e30,   Multiplier=1.4 },
    ["Ore Transistor"]              = { Loopability="Unlimited", FloorValue=1e27, CapValue=1e33, Multiplier=1.45 },
    ["Loop-de-Loop"]                = { Loopability="Unlimited", CapValue=1e38, MinInterval=3,   Multiplier=2.5 },
    ["Ore Transponder"]             = { Loopability="Unlimited", CapValue=1e41,   Multiplier=2.0 },
    ["Hydraulic Freefall Upgrader"] = { Loopability="Multi", MaxUses=5,           Multiplier=1.3,  SpecialFlag="launched_only" },
    ["Hydraulic Duality Refiner"]   = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Hydraulic Ramp Upgrader"]     = { Loopability="Multi", MaxUses=4,           Multiplier=1.25 },
    ["Portable Tractor Beam"]       = { Loopability="Multi", MaxUses=16,          Multiplier=1.2 },
    ["Anti-Gravity Scanner"]        = { Loopability="No", MaxUses=1,              Multiplier=7.0 },
    ["Schrodinger Chamber"]         = { Loopability="Multi", MaxUses=3,              Multiplier=3.0 },
    ["Portable Flamethrower"]       = { Loopability="Multi", MaxUses=6,           Multiplier=1.0, IsAdditive=true },
    ["Rainbow Upgrader"]            = { Loopability="Unlimited", CapValue=100000000, Multiplier=1.5 },
    ["Pineapple Refiner"]           = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Twitch-Powered Upgrader"]     = { Loopability="No", MaxUses=1,              Multiplier=1.6 },
    ["Professional Upgrader"]       = { Loopability="Multi", MaxUses=4,           Multiplier=1.3 },
    ["Twitch Scanner"]              = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Lunar Refiner"]               = { Loopability="Multi", MaxUses=3,           Multiplier=2.0 },
    ["Chemical Refiner"]            = { Loopability="No", MaxUses=1, AppliesEffect="poison",      Multiplier=7.0 },
    ["Alien Relic"]                 = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Freon Sprayer"]               = { Loopability="Unlimited",                  Multiplier=1.0, ClearsEffect={"fire"}, IsClearer=true },
    ["Ore Negator"]                 = { Loopability="No", MaxUses=1,              Multiplier=1.3 },
    ["Robotic Enhancer"]            = { Loopability="No", MaxUses=1,              Multiplier=6.0 },
    ["Premium Tracker"]             = { Loopability="No", MaxUses=1,              Multiplier=1.0 },
    ["Purity Tracker"]              = { Loopability="No", MaxUses=1,              Multiplier=1.0 },
    ["Molten Forge"]                = { Loopability="No", MaxUses=1,              Multiplier=6.0 },
    ["Maintenance Supporter"]       = { Loopability="Multi", MaxUses=5,           Multiplier=5.0, ClearsEffect={"poison","smoking"} },
    ["Blazing Annihilator"]         = { Loopability="Unlimited",                  Multiplier=1.0 },
    ["Hydraulic Presser"]           = { Loopability="Unlimited",                  Multiplier=1.0 },
    ["Helium Blaster"]              = { Loopability="Unlimited",                  Multiplier=1.0 },
    ["Berezaa Car Upgrader"]        = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Bouncy House!!!!111!!11!1"]   = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Pistachio Slice"]             = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["BUNZILLA"]                    = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Quantum Ore Cleaner"]         = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Tesla Resetter"]              = { IsTesla=true, Loopability="No",           Multiplier=1.0 },
    ["Ore Illuminator"]             = { Loopability="No", MaxUses=1,              Multiplier=5.0, PostDelay=5.5 },
    ["Flaming Schrodinger"]         = { Loopability="Multi", MaxUses=3,           Multiplier=3.0 },
    ["Big Bad Blaster"]             = { Loopability="Unlimited", AppliesEffect="fire", Multiplier=2.65 },
    ["Lightningbolt Refiner"]       = { Loopability="Multi", MaxUses=2,           Multiplier=4.0 },
    ["Big Bertha"]                  = { Loopability="No", MaxUses=1,              Multiplier=10.0, SpecialFlag="launched_only" },
    ["The Catalyst"]                = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Clockwork"]                   = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Gate of Eclipse"]             = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Ancient Temple"]              = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Wild Spore"]                  = { Loopability="No", MaxUses=1,              Multiplier=5.0, ClearsEffect={"fire","poison","radioactive"}, IsClearer=true },
    ["Azure Refiner"]               = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Morning Star"]                = { Loopability="Unlimited", AppliesEffect="fire", CapValue=1e33, Multiplier=1.4 },
    ["Astral Predictor"]            = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Scorching Heat"]              = { Loopability="No", MaxUses=1,              Multiplier=5.0,  SpecialFlag="fire_only" },
    ["Pizza Blaster"]               = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Red Giant"]                   = { Loopability="Unlimited", CapValue=1e38, AppliesEffect="fire", Multiplier=1.4 },
    ["Crystallized System"]         = { Loopability="No", MaxUses=1,              Multiplier=6.0 },
    ["Ore Sawmill"]                 = { Loopability="No", MaxUses=1,              Multiplier=0.5 },
    ["Plasma Scanner"]              = { Loopability="No", MaxUses=1,              Multiplier=6.0 },
    ["Shard Park"]                  = { Loopability="No", MaxUses=1,              Multiplier=10.0 },
    ["Gravitational Gearwork"]      = { Loopability="No", MaxUses=1,              Multiplier=7.0,  SpecialFlag="launched_only" },
    ["Toxic Waste Disposal"]        = { Loopability="No", MaxUses=1, AppliesEffect="radioactive",   Multiplier=4.5 },
    ["Green Tea Latte"]             = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Fractured Reality"]           = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Mineral Wheel"]               = { Loopability="No", MaxUses=1,              Multiplier=6.0 },
    ["Newtonic Corroder"]           = { Loopability="No", MaxUses=1, AppliesEffect="poison",        Multiplier=7.0 },
    ["Atlantic Monolith"]           = { Loopability="No", MaxUses=1,              Multiplier=4.0, ClearsEffect={"fire"} },
    ["Cooling Chamber"]             = { Loopability="No", MaxUses=1,              Multiplier=7.0, ClearsEffect={"fire"} },
    ["Vortex Chamber"]              = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Phase Refiner"]               = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Desert Monument"]             = { Loopability="No", MaxUses=1,              Multiplier=13.0 },
    ["The Sporest"]                 = { Loopability="No", MaxUses=1, AppliesEffect="poison",        Multiplier=8.0 },
    ["Banana Split Upgrader"]       = { Loopability="No", MaxUses=1,              Multiplier=5.5 },
    ["Skyliner Flux"]               = { Loopability="Multi", MaxUses=3,           Multiplier=4.0,  EffMultOverride=64.0 },
    ["Ore Skillet"]                 = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Ooftopian Refiner"]           = { Loopability="No", MaxUses=1,              Multiplier=20.0 },
    ["Ore Memer"]                   = { Loopability="No", MaxUses=1,              Multiplier=4.2 },
    ["Meatball Sandwich"]           = { Loopability="No", MaxUses=1,              Multiplier=10.0 },
    ["Turtle Dignifier"]            = { Loopability="No", MaxUses=1,              Multiplier=8.0 },
    ["Utopian Refiner"]             = { Loopability="No", MaxUses=1,              Multiplier=50.0 },
    ["Ore Supernova"]               = { Loopability="No", MaxUses=1,              Multiplier=500.0 },
    ["Dystopian Refiner"]           = { Loopability="No", MaxUses=1,              Multiplier=40.0 },
    ["Burst Refiner"]               = { Loopability="No", MaxUses=1,              Multiplier=15.0 },
    ["Behemoth Blossom"]            = { Loopability="No", MaxUses=1,              Multiplier=80.0 },
    ["Neutropian Refiner"]          = { Loopability="No", MaxUses=1,              Multiplier=90.0 },
    ["Suitopian Refiner"]           = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Orbital Cataclysm"]           = { Loopability="No", MaxUses=1,              Multiplier=8.0 },
    ["Oblivion Weaver"]             = { Loopability="No", MaxUses=1,              Multiplier=9.0 },
    ["The Grand Prism"]             = { Loopability="No", MaxUses=1,              Multiplier=100.0 },
    ["Santa's Workshop"]            = { Loopability="Unlimited",                  Multiplier=1.2 },
    ["Santa's Sleigh"]              = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Ghost of Christmas Past"]     = { Loopability="No", MaxUses=1,              Multiplier=6.0 },
    ["Gingerbread House"]           = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Winterheart"]                 = { Loopability="Multi", MaxUses=4,           Multiplier=3.0 },
    ["Festive Spirit"]              = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Santa's Deluxe Sleigh"]       = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Snowglobe Refiner"]           = { Loopability="Multi", MaxUses=4,           Multiplier=2.0 },
    ["Permafrost Refiner"]          = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Phantom of Christmas Future"] = { Loopability="No", MaxUses=1,              Multiplier=10.0 },
    ["Wholesome Skull Blaster"]     = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["The Cosmic Tower"]            = { Loopability="No", MaxUses=1,              Multiplier=35.0, SpecialFlag="no_reset_compat" },
    ["Tree of Giving"]              = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Deluxe Santa's Workshop"]     = { Loopability="Multi", MaxUses=5,           Multiplier=1.2 },
    ["Winter Snowflake"]            = { Loopability="No", MaxUses=1,              Multiplier=4.75 },
    ["Gingerbread Mansion"]         = { Loopability="No", MaxUses=1,              Multiplier=8.0 },
    ["Spector of Christmas Present"]= { Loopability="No", MaxUses=1,              Multiplier=6.0 },
    ["Easter Statues"]              = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Santa's Castle"]              = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Hanging Wreath"]              = { Loopability="No", MaxUses=1,              Multiplier=12.0 },
    ["Grand Fruitcake"]             = { Loopability="No", MaxUses=1,              Multiplier=6.0 },
    ["Gingerbread Boat"]            = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Santa's Nice List"]           = { Loopability="No", MaxUses=1,              Multiplier=3.0,  SpecialFlag="no_reset_compat" },
    ["The Ice Fortress"]            = { Loopability="No", MaxUses=1,              Multiplier=4.5 },
    ["Abominable Screaming Tree"]   = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Golden Clover Blaster"]       = { Loopability="No", MaxUses=1, AppliesEffect="fire",          Multiplier=4.0 },
    ["Clover Shrine"]               = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Rainbow Refiner"]             = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Pot of Gold-inator"]          = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Golden Horseshoe"]            = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Golden Clover Refiner"]       = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Diamond Egg"]                 = { Loopability="Multi", MaxUses=4, MinInterval=3.5,            Multiplier=2.5 },
    ["Big Bunny"]                   = { Loopability="No", MaxUses=1, AppliesEffect="fire",          Multiplier=4.0 },
    ["Royal Rabbit"]                = { Loopability="No", MaxUses=1,              Multiplier=5.5 },
    ["Amber Fossilizer"]            = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Cosmic Device"]               = { Loopability="No", MaxUses=1,              Multiplier=13.0 },
    ["Methane Sky Fleet"]           = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["CYBEGG9000"]                  = { Loopability="No", MaxUses=1, AppliesEffect="fire",          Multiplier=10.0 },
    ["Deviled Blaster"]             = { Loopability="No", MaxUses=1, AppliesEffect="fire",          Multiplier=13.0 },
    ["The Dust Devil"]              = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Eggscream Refiner"]           = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Energy Core"]                 = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Gator's Cove"]                = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Moai God"]                    = { Loopability="No", MaxUses=1,              Multiplier=8.0 },
    ["Malicious Incubator"]         = { Loopability="No", MaxUses=1, AppliesEffect="poison",        Multiplier=15.0 },
    ["ITeleporter"]                 = { Loopability="No", MaxUses=1,              Multiplier=9.0,  SpecialFlag="teleports" },
    ["Reaper's Fortress"]           = { Loopability="No", MaxUses=1,              Multiplier=6.0 },
    ["Obsidian Infusion Device"]    = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Sandshark"]                   = { Loopability="No", MaxUses=1,              Multiplier=10.0, SpecialFlag="teleports" },
    ["Vaporwave Vibe Visualizer"]   = { Loopability="No", MaxUses=1,              Multiplier=7.0 },
    ["Vitamin C-Coater"]            = { Loopability="No", MaxUses=1,              Multiplier=6.0 },
    ["Illusions of Void"]           = { Loopability="No", MaxUses=1,              Multiplier=9.0 },
    ["Portable Pearl Enhancer"]     = { Loopability="No", MaxUses=1,              Multiplier=6.0 },
    ["Leggendary Black Hole"]       = { Loopability="No", MaxUses=1,              Multiplier=20.0 },
    ["Ruby Crystallizer"]           = { Loopability="No", MaxUses=1,              Multiplier=10.0 },
    ["Glass Butterfly"]             = { Loopability="No", MaxUses=1,              Multiplier=8.0 },
    ["Eggplosive Refiner"]          = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Cactus Mirage"]               = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Chicken Legg Cookout"]        = { Loopability="No", MaxUses=1,              Multiplier=3.5 },
    ["Soaring Chopper"]             = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Lucky Hat"]                   = { Loopability="No", MaxUses=1,              Multiplier=6.0 },
    ["Radio Tower"]                 = { Loopability="No", MaxUses=1,              Multiplier=20.0, SpecialFlag="no_reset_compat" },
    ["Soapy Refiner"]               = { Loopability="No", MaxUses=1,              Multiplier=3.0, ClearsEffect={"fire","poison","radioactive"} },
    ["Speggtral Rose"]              = { Loopability="No", MaxUses=1,              Multiplier=7.0 },
    ["Sporegg Hut"]                 = { Loopability="No", MaxUses=1,              Multiplier=4.5 },
    ["Time-Space Scrambler"]        = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Borker's Luxury Villa"]       = { Loopability="No", MaxUses=1,              Multiplier=7.0 },
    ["Final Faberge"]               = { Loopability="No", MaxUses=1,              Multiplier=6.0 },
    ["Ore Striker"]                 = { Loopability="No", MaxUses=1,              Multiplier=5.0,  SpecialFlag="no_reset_compat" },
    ["The Beehive"]                 = { Loopability="No", MaxUses=1,              Multiplier=3.5 },
    ["Deluxe Beehive"]              = { Loopability="No", MaxUses=1,              Multiplier=3.5 },
    ["Citrus Enhancer"]             = { Loopability="No", MaxUses=1,              Multiplier=4.75 },
    ["Honeycomb Solace"]            = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Grand Willow"]                = { Loopability="No", MaxUses=1,              Multiplier=35.0, SpecialFlag="no_reset_compat" },
    ["Cupid's Arrow"]               = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["The Heartbreaker"]            = { Loopability="Multi", MaxUses=5,           Multiplier=2.5 },
    ["SpookLord-95000"]             = { Loopability="Unlimited",                  Multiplier=3.0 },
    ["SpookDemon-66666"]            = { Loopability="Unlimited",                  Multiplier=2.0 },
    ["Transylvanian Refiner"]       = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Great Pumpkin"]               = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Goliath Skull"]               = { Loopability="No", MaxUses=1,              Multiplier=20.0, SpecialFlag="teleports" },
    ["The Haunted House"]           = { Loopability="No", MaxUses=1,              Multiplier=8.71 },
    ["Eerie Marsh"]                 = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Pumpkin Hut"]                 = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Industrial Skeletal Salvation"]={ Loopability="No", MaxUses=1,              Multiplier=4.0,  SpecialFlag="coal_required" },
    ["Castle of Apocalypse"]        = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Sugar Corroder"]              = { Loopability="No", MaxUses=1,              Multiplier=1.3 },
    ["Pumpkin Pie Refiner"]         = { Loopability="No", MaxUses=1,              Multiplier=1.8 },
    ["Candy Corn Real Estate"]      = { Loopability="No", MaxUses=1,              Multiplier=1.8 },
    ["Plague Doctor"]               = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Strawberry Cake"]             = { Loopability="No", MaxUses=1,              Multiplier=10.0 },
    ["Caramel Birthday Cake"]       = { Loopability="No", MaxUses=1,              Multiplier=15.0 },
    ["All Star Sundae"]             = { Loopability="No", MaxUses=1,              Multiplier=15.0 },
    ["Smore Cake"]                  = { Loopability="Multi", MaxUses=3, AppliesEffect="fire",          Multiplier=7.0 },
    ["Dragon Cake"]                 = { Loopability="Multi", MaxUses=3, AppliesEffect="fire", Multiplier=8.0 },
    ["Honeycomb Cake"]              = { Loopability="Multi", MaxUses=3,           Multiplier=6.0 },
    ["Peanut Butter Cake"]          = { Loopability="Multi", MaxUses=3,           Multiplier=5.0 },
    ["Jelly Cake"]                  = { Loopability="Multi", MaxUses=3,           Multiplier=8.0 },
    ["Citrus Cake"]                 = { Loopability="Multi", MaxUses=3,           Multiplier=5.0 },
    ["Angel's Cake"]                = { Loopability="Multi", MaxUses=3,           Multiplier=6.0 },
    ["Devil's Cake"]                = { Loopability="Multi", MaxUses=3,           Multiplier=7.0 },
    ["The Cherry Pie"]              = { Loopability="Multi", MaxUses=3,           Multiplier=1.8 },
    ["King Birthday Cake"]          = { Loopability="No", MaxUses=1,              Multiplier=15.0 },
    ["Blueberry Pie"]               = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Red Velvet Cake"]             = { Loopability="No", MaxUses=1,              Multiplier=12.0 },
    ["Chocolate Cupcake"]           = { Loopability="No", MaxUses=1,              Multiplier=7.0 },
    ["Acorn Avenue"]                = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Autumn Breeze"]               = { Loopability="Multi", MaxUses=8,           Multiplier=1.5 },
    ["Ghoul Lagoon"]                = { Loopability="No", MaxUses=1,              Multiplier=5.5, ClearsEffect={"fire"} },
    ["Sacred Totem"]                = { Loopability="No", MaxUses=1, AppliesEffect="fire",          Multiplier=7.0 },
    ["Pirate Cove"]                 = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Ore Tixicator"]               = { Loopability="No", MaxUses=1,              Multiplier=1.66 },
    ["The Master"]                  = { Loopability="No", MaxUses=1,              Multiplier=6.6 },
    ["The Boy"]                     = { Loopability="No", MaxUses=1,              Multiplier=1.75 },
    ["The Lord"]                    = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["The Demon"]                   = { Loopability="No", MaxUses=1,              Multiplier=6.0 },
    ["The Baron"]                   = { Loopability="No", MaxUses=1,              Multiplier=6.5 },
    ["The Storm"]                   = { Loopability="No", MaxUses=1,              Multiplier=6.0 },
    ["The Phantasm"]                = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Bubonic Plague"]              = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Ghosdeeri's Antidote"]        = { Loopability="No", MaxUses=1,              Multiplier=6.0 },
    ["Famish Wasteland"]            = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Forsaken Battleground"]       = { Loopability="No", MaxUses=1,              Multiplier=3.0,  SpecialFlag="counter_dependent" },
    ["The Guillotine"]              = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Spires of Conquest"]          = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["King Darkseed"]               = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["⭐ Ye Olde Hades' Palace ⭐"] = { Loopability="No", MaxUses=1,              Multiplier=30.0 },
    ["⭐ Galilean Newtonic Corroder ⭐"] = { Loopability="No", MaxUses=1, AppliesEffect="poison",        Multiplier=7.0 },
    ["Birthday Upgrader"]           = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Hopeless Bog"]                = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Pumpkin Hero"]                = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Spooktastic Refiner"]         = { Loopability="Unlimited", CapValue=5000000, Multiplier=1.75 },
    ["Steel Refinery"]              = { Loopability="Unlimited",                  Multiplier=1.5 },
    ["Eggcelent Refiner"]           = { Loopability="Multi", MaxUses=5,           Multiplier=2.5 },
    ["Pumpkin Patch"]               = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Leprechaun's Rune"]           = { Loopability="Unlimited",                  Multiplier=2.0 },
    ["Clover Refiner"]              = { Loopability="No", MaxUses=1,              Multiplier=1.8 },
    ["100M Upgrader"]               = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Spooky Schrodinger"]          = { Loopability="No", MaxUses=2,              Multiplier=3.0 },
    ["Gloom Refiner"]               = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Undead Assistance"]           = { Loopability="Multi", MaxUses=6,           Multiplier=1.5 },
    ["Candy Refiner"]               = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Chocolate Forest"]            = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Ice Crusher"]                 = { Loopability="No", MaxUses=1,              Multiplier=6.0 },
    ["Candy Cane Cannon"]           = { Loopability="Unlimited", AppliesEffect="fire",               Multiplier=2.05 },
    ["The Cryolyst"]                = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Fruitcake Blaster"]           = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Digital Peppermint Refiner"]  = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Santa's Workclock"]           = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["North Star"]                  = { Loopability="Multi", MaxUses=4,           Multiplier=1.15 },
    ["Frosted Refiner"]             = { Loopability="No", MaxUses=1,              Multiplier=1.75 },
    ["Igloo Refiner"]               = { Loopability="No", MaxUses=1,              Multiplier=1.15, SpecialFlag="fire_only" },
    ["Snowflake Suppressor"]        = { Loopability="No", MaxUses=1,              Multiplier=1.25 },
    ["Auroral Wings"]               = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Walrus Blaster"]              = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Behemoth Snowflake"]          = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Shiny Red Upgrader"]          = { Loopability="No", MaxUses=1,              Multiplier=1.5 },
    ["Tropical Holidays"]           = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Melancholy Holidays"]         = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Golden Bell Upgrader"]        = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Dual Festive Refiner"]        = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Holiday Street Refiner"]      = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Ornament Blaster"]            = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Hearty Refiner"]              = { Loopability="Multi", MaxUses=4,           Multiplier=1.35 },
    ["Ore Basket"]                  = { Loopability="No", MaxUses=1,              Multiplier=2.5, IsAdditive=true },
    ["Carrot Farm"]                 = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Three Years Upgrader"]        = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Gift Blaster"]                = { Loopability="Multi", MaxUses=2,           Multiplier=3.15 },
    ["Macaroon Upgrader"]           = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Ore Gielder"]                 = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Ore Caramelizer"]             = { Loopability="No", MaxUses=1,              Multiplier=1.3 },
    ["Candycorn Refiner"]           = { Loopability="No", MaxUses=1,              Multiplier=1.4 },
    ["Gummy Refiner"]               = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Frank'n'Cupcake"]             = { Loopability="No", MaxUses=1,              Multiplier=1.5 },
    ["Chocolate Coater"]            = { Loopability="No", MaxUses=1,              Multiplier=1.5 },
    ["Lollipop-inator"]             = { Loopability="No", MaxUses=1,              Multiplier=1.0 },
    ["Pumpkin Spice Refiner"]       = { Loopability="No", MaxUses=1,              Multiplier=2.5 },
    ["Candy Castle"]                = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Silkweaver"]                  = { Loopability="No", MaxUses=1,              Multiplier=1.75 },
    ["Ghastly Graveyard"]           = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Pumpkin Carriage"]            = { Loopability="No", MaxUses=1,              Multiplier=2.25 },
    ["Spider Queen"]                = { Loopability="No", MaxUses=1, AppliesEffect="poison",        Multiplier=2.0 },
    ["The Cookinator"]              = { Loopability="No", MaxUses=1,              Multiplier=1.3 },
    ["Grand Wafer"]                 = { Loopability="No", MaxUses=1,              Multiplier=1.4 },
    ["Ghost Town"]                  = { Loopability="No", MaxUses=1,              Multiplier=3.5 },
    ["The Crazy Hamburger"]         = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Big Candy Cane"]              = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Present Refiner"]             = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Aromatic Holidays"]           = { Loopability="No", MaxUses=1,              Multiplier=1.0 },
    ["L.I.M.E."]                    = { Loopability="Multi", MaxUses=3,           Multiplier=1.2 },
    ["Donut Refiner"]               = { Loopability="No", MaxUses=1,              Multiplier=1.75 },
    ["Orange Rock Candyizer"]       = { Loopability="No", MaxUses=1,              Multiplier=1.5 },
    ["Green Rock Candyizer"]        = { Loopability="No", MaxUses=1,              Multiplier=1.5 },
    ["Purple Rock Candyizer"]       = { Loopability="No", MaxUses=1,              Multiplier=1.5 },
    ["Overlord Device"]             = { Loopability="No", MaxUses=1,              Multiplier=10.0 },
    ["True Overlord Device"]        = { Loopability="No", MaxUses=1,              Multiplier=100.0 },
    ["The Ultimate Sacrifice"]      = { Loopability="No", MaxUses=1,              Multiplier=50.0 },
    ["The Final Upgrader"]          = { IsTesla=true, Loopability="Multi", MaxUses=10, Multiplier=5.0 },
    ["Tropical Breeze"]             = { Loopability="No", MaxUses=1,              Multiplier=6.0 },
    ["Spooklord Device"]            = { Loopability="No", MaxUses=1,              Multiplier=7.0 },
    ["Catalyzed Star"]              = { Loopability="Unlimited",                  Multiplier=2.0 },
    ["Azure Spore"]                 = { Loopability="Unlimited",                  Multiplier=2.5 },
    ["Quantum Clockwork"]           = { Loopability="No", MaxUses=1,              Multiplier=60.0 },
    ["Aether Schrodinger"]          = { Loopability="No", MaxUses=2,              Multiplier=6.0 },
    ["Lightningbolt Predictor"]     = { Loopability="Unlimited",                  Multiplier=5.0 },
    ["Firecrystallized System"]     = { Loopability="No", MaxUses=1,              Multiplier=12.75, SpecialFlag="coal_required" },
    ["Illuminator Evaluator"]       = { Loopability="Multi", MaxUses=2,                  Multiplier=3.0 },
    ["The Pizzalyst"]               = { Loopability="No", MaxUses=1,              Multiplier=59.7 },
    ["Frozen Eclipse"]              = { Loopability="No", MaxUses=1,              Multiplier=20.0 },
    ["Massive Quantum Diamond Cleaner"] = { Loopability="No", MaxUses=1,          Multiplier=14.0 },
    ["Saturated Catalyst"]          = { Loopability="No", MaxUses=1,              Multiplier=8.0 },
    ["Astral Setter"]               = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Quantum Ore Polisher"]        = { Loopability="No", MaxUses=1,              Multiplier=8.0 },
    ["Neutron Star"]                = { Loopability="Unlimited", CapValue=1e48,   Multiplier=2.0 },
    ["Deadly Spore"] = { Loopability="No", Multiplier=5.0, ClearsEffect = {"fire","radioactive","poison","darkness"}, IsClearer = true},
    ["Final Eclipse Gate"]          = { Loopability="No", MaxUses=1,              Multiplier=10.0 },
    ["Ore Indoctrinator"]           = { Loopability="No", MaxUses=1,              Multiplier=666.0, PostDelay=67 },
    ["Ancient Coliseum"]            = { Loopability="No", MaxUses=1,              Multiplier=13.0 },
    ["Tesla Refuter"]               = { IsTesla=true, Loopability="No",           Multiplier=1.0,  SpecialFlag="no_reset_compat" },
    ["Super Schrodinger"]           = { Loopability="Multi", MaxUses=2,           Multiplier=4.0 },
    ["Tsar Bomba"]                  = { Loopability="Multi", MaxUses=3,           Multiplier=50.0, EffMultOverride=125000.0 },
    ["Pizza Bombarder"]             = { Loopability="No", MaxUses=1,              Multiplier=10.0 },
    ["Crystallized Engine"]         = { Loopability="No", MaxUses=1,              Multiplier=11.0 },
    ["Tempest Refiner"]             = { Loopability="Multi", MaxUses=2,           Multiplier=8.0 },
    ["Grandfather Clockwork"]       = { Loopability="No", MaxUses=1,              Multiplier=15.0 },
    ["Turbine Chamber"]             = { Loopability="No", MaxUses=1,              Multiplier=14.0 },
    ["Azure Purifier"]              = { Loopability="No", MaxUses=1,              Multiplier=9.0 },
    ["Searing Heat"]                = { Loopability="No", MaxUses=1,              Multiplier=15.0, SpecialFlag="fire_only" },
    ["Atmospheric Steamwork"]       = { Loopability="No", MaxUses=1,              Multiplier=14.0 },
    ["Atlantic Monument"]           = { Loopability="No", MaxUses=1,              Multiplier=13.0 },
    ["Phase Bombarder"]             = { Loopability="No", MaxUses=1,              Multiplier=15.0 },
    ["Mad Monstrous Melter"]        = { Loopability="Unlimited", AppliesEffect="fire",               Multiplier=6.1 },
    ["Ore Chainsaw"]                = { Loopability="No", MaxUses=1,              Multiplier=8.0 },
    ["Banana Sundae Refiner"]       = { Loopability="No", MaxUses=1,              Multiplier=9.0 },
    ["Universal Collapse"]          = { Loopability="No", MaxUses=1,              Multiplier=10.0 },
    ["Temporal Armageddon"]         = { Loopability="No", MaxUses=1,              Multiplier=10.0 },
    ["Shard City"]                  = { Loopability="No", MaxUses=1,              Multiplier=16.0 },
    ["Green Tea Kettle"]            = { Loopability="No", MaxUses=1,              Multiplier=9.0 },
    ["Demon Core"]                  = { Loopability="No", MaxUses=1,              Multiplier=11.0 },
    ["Heavenly Flux"]               = { Loopability="Multi", MaxUses=3,           Multiplier=7.0 },
    ["Vortex Singularity"]          = { Loopability="No", MaxUses=1,              Multiplier=9.0 },
    ["Freon Bombarder"]             = { Loopability="No", MaxUses=1,              Multiplier=1.0, ClearsEffect={"fire"} },
    ["Ore Painter"]                 = { Loopability="Unlimited",                  Multiplier=1.0 },
    ["Dragon Blaster"]              = { Loopability="No", MaxUses=1, AppliesEffect="fire",           Multiplier=4.0 },
    ["Nova Star"]                   = { Loopability="Unlimited",                  Multiplier=1.0 },
    ["Vulcan's Grasp"]              = { Loopability="No", MaxUses=1,              Multiplier=10.0 },
    ["Virtual Enhancer"]            = { Loopability="No", MaxUses=1,              Multiplier=15.0 },
    ["Arcane Lightning"]            = { Loopability="No", MaxUses=1,              Multiplier=25.0 },
    ["Blue Supergiant"]             = { Loopability="Unlimited", AppliesEffect="fire", CapValue=1e90, Multiplier=60.0 },
    ["Stardust Pulsar"]             = { Loopability="No", MaxUses=1,              Multiplier=35.0, SpecialFlag="no_reset_compat" },
    ["Frigid Dystopia"]             = { Loopability="No", MaxUses=1,              Multiplier=15.0, SpecialFlag="fire_only" },
    ["Vampire Spore"]               = { Loopability="No", MaxUses=1, AppliesEffect="poison",        Multiplier=11.0 },
    ["Hades' Palace"]               = { Loopability="No", MaxUses=1,              Multiplier=10.0 },
    ["Black Dwarf"]                 = { IsTesla=true, Loopability="No",           Multiplier=1.0,  SpecialFlag="no_reset_compat" },
    ["Father of Freon"]             = { Loopability="No", MaxUses=1,              Multiplier=10.0 },
    ["Spirit of Fire"]              = { Loopability="No", MaxUses=1,              Multiplier=10.0 },
    ["Son of Poison"]               = { Loopability="No", MaxUses=1,              Multiplier=10.0 },
    ["Railgun Cannon"]              = { Loopability="No", MaxUses=1,              Multiplier=3.0 },
    ["Big Alberto"]                 = { Loopability="No", MaxUses=1,              Multiplier=25.0 },
    ["Hydra Blaster"]               = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Brimstone Spires"]            = { Loopability="No", MaxUses=1,              Multiplier=15.0 },
    ["Void Star"]                   = {  IsTesla=true, Loopability="No", MaxUses=1,              Multiplier=10.0, SpecialFlag="no_reset_compat" },
    ["Vulcan's Destiny"]            = { Loopability="No", MaxUses=1,              Multiplier=20.0, SpecialFlag="no_reset_compat" },
    ["Mystical Thunder"]            = { Loopability="No", MaxUses=1,              Multiplier=47.0 },
    ["Virtual Enchanter"]           = { Loopability="No", MaxUses=1,              Multiplier=22.0 },
    ["Castle Bravo"]                = { Loopability="No", MaxUses=1,              Multiplier=75.0 },
    ["Devil's Spore"]               = { Loopability="No", MaxUses=1, AppliesEffect="radioactive",   Multiplier=22.0 },
    ["Auroral Metropolis"]          = { Loopability="No", MaxUses=1,              Multiplier=10.0 },
    ["Dragonglass Blaster"]         = { Loopability="Multi", MaxUses=1, AppliesEffect="fire",               Multiplier=9.0 },
    ["Igneous Lightning"]           = { Loopability="No", MaxUses=1,              Multiplier=60.0, SpecialFlag="coal_required" },
    ["Ore Nova"]                    = { Loopability="No", MaxUses=1,              Multiplier=1.0 },
    ["Stardust Illuminator"]        = { Loopability="No", MaxUses=1,              Multiplier=66.0, SpecialFlag="no_reset_compat" },
    ["Virtual Gearwork"]            = { Loopability="No", MaxUses=1,              Multiplier=17.0 },
    ["Dragon Cannon"]               = { Loopability="No", MaxUses=1,              Multiplier=30.0 },
    ["Big Fungus"]                  = { Loopability="No", MaxUses=1,              Multiplier=90.0 },
    ["Big Fluxxus"]                  = { Loopability="Multi", MaxUses=2,              Multiplier=90.0 },
    ["Nova Evaluator"]              = { Loopability="Unlimited",                  Multiplier=1.0 },
    ["CONTRALAND"]                  = { Loopability="No", MaxUses=1,              Multiplier=11.0 },
    ["Blazing Agriculture"]         = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Pillars of Creation"]         = { Loopability="No", MaxUses=1,              Multiplier=12.0 },
    ["Solar Apocalypse"]            = { Loopability="No", MaxUses=1, AppliesEffect="fire",           Multiplier=8.0 },
    ["Legendary Peppermint"]        = { Loopability="No", MaxUses=1,              Multiplier=8.0 },
    ["Mighty Sugar Cookie"]         = { Loopability="No", MaxUses=1,              Multiplier=8.5 },
    ["Angel's Blessing"]            = { Loopability="No", MaxUses=1,              Multiplier=150.0 },
    ["Empyrean Monument"]           = { Loopability="No", MaxUses=1,              Multiplier=56.0 },
    ["Dreamer's Life"]              = { Loopability="No", MaxUses=1,              Multiplier=525.0 },
    ["Void Drive"]                  = { Loopability="No", MaxUses=0,              Multiplier=100.0 },
    ["The Trinity"]                 = { Loopability="No", MaxUses=1,              Multiplier=30.0 },
    ["The Cornucopia"]              = { Loopability="No", MaxUses=1,              Multiplier=40.0 },
    ["The Chaosrealm"]              = { Loopability="No", MaxUses=1,              Multiplier=8.0,  SpecialFlag="no_reset_compat" },
    ["Draedon's Gauntlet"]          = { Loopability="No", MaxUses=1,              Multiplier=250.0, PostDelay=11 },
    ["Daestrophe"]                  = { isTesla=true, Loopability="No", MaxUses=1,              Multiplier=100.0, SpecialFlag="no_reset_compat" },
    ["Delta Phantom"]               = { Loopability="No", MaxUses=1,              Multiplier=100.0 },
    ["Optic Origin"]                = { Loopability="No", MaxUses=1,              Multiplier=10.0 },
    ["The Death Cap"]               = { Loopability="No", MaxUses=1,              Multiplier=130.0 },
    ["Midas Blaster"]               = { Loopability="Unlimited",                  Multiplier=5.0 },
    ["Vulcan's Wrath"]              = { Loopability="No", MaxUses=1,              Multiplier=50.0 },
    ["Garden of Gaia"]              = { Loopability="No", MaxUses=1,              Multiplier=90.0 },
    ["Enchanted Library"]           = { Loopability="No", MaxUses=1,              Multiplier=20.0 },
    ["Ore Hypernova"]               = { Loopability="No", MaxUses=1,              Multiplier=1500.0, SpecialFlag="no_reset_compat" },
    ["The Hourglass"]               = { Loopability="No", MaxUses=1,              Multiplier=70.0 },
    ["Swag City"]                   = { Loopability="No", MaxUses=1,              Multiplier=91.0 },
    ["Methuselah's Mask"]           = { Loopability="No", MaxUses=1,              Multiplier=20.0 },
    ["Meralin's Sorcery"]           = { Loopability="No", MaxUses=1,              Multiplier=127.0 },
    ["Executive Pillars"]           = { Loopability="No", MaxUses=1,              Multiplier=5.5 },
    ["Statue of Knowledge"]         = { Loopability="No", MaxUses=1,              Multiplier=2.5 },
    ["Vesterian Upgrader"]          = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["The Darkest Upgrader"]        = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Test Upgrader"]               = { Loopability="No", MaxUses=1,              Multiplier=1.01 },
    ["The Dreamcatcher"]            = { Loopability="No", MaxUses=1,              Multiplier=5.0 },
    ["Stratospheric Refiner"]       = { Loopability="No", MaxUses=1,              Multiplier=2.5 },
    ["The Holy Cheese"]             = { Loopability="No", MaxUses=1,              Multiplier=4.0 },
    ["Way-Up-High Cake Pop"]        = { Loopability="Multi", MaxUses=3,           Multiplier=3.0 },
    ["Inflatable Party Upgrader"]   = { Loopability="No", MaxUses=1,              Multiplier=3.0,  SpecialFlag="height_based" },
    ["Vanilla Scanner"]             = { Loopability="No", MaxUses=1,              Multiplier=3.0,  SpecialFlag="size_limited_23" },
    ["⭐ New Age Quantum Ore Cleaner ⭐"] = { Loopability="No", MaxUses=1,         Multiplier=4.0 },
    ["Red Velvet Cupcake"]          = { Loopability="No", MaxUses=1,              Multiplier=4.0,  SpecialFlag="cake_boost" },
    ["Lucky Seven's Cake"]          = { Loopability="No", MaxUses=1,              Multiplier=7.0,  SpecialFlag="rng_multiplier" },
    ["Friends Forever"]             = { Loopability="No", MaxUses=1,              Multiplier=10.0,  SpecialFlag="friend_count_multiplier" },
    ["Freshly Baked Upsidedown Pineapple Cake"] = { Loopability="No", MaxUses=1,  Multiplier=10.0,  SpecialFlag="wet" },
    ["Eternal Cake"]                = { Loopability="No", MaxUses=1,              Multiplier=8.0,  SpecialFlag="anti_gravity" },
    ["Funnel Cake"]                 = { Loopability="No", MaxUses=1,              Multiplier=44.0 },
    ["Pancake Stack"]               = { Loopability="No", MaxUses=1,              Multiplier=33.0 },
    ["Blizzard Predictor"]          = { Loopability="No", MaxUses=1,              Multiplier=2.0 },
    ["Frostbite Chamber"]           = { Loopability="No", MaxUses=1,              Multiplier=5.0,  SpecialFlag="no_reset_compat" },
    ["Snowflake Wheel"]             = { Loopability="No", MaxUses=1,              Multiplier=6.0,  SpecialFlag="no_reset_compat" },
    ["Present Schrodinger"]         = { Loopability="No", MaxUses=5,              Multiplier=2.0,  SpecialFlag="no_reset_compat" },
    ["Witch's Cauldron"]            = { Loopability="No", MaxUses=1,              Multiplier=7.5 },
    ["One Million Upgrader"]        = { Loopability="No", MaxUses=1,              Multiplier=10.0 },
    ["Pizza Parlor"]                = { Loopability="No", MaxUses=1,              Multiplier=5.0 }
}

-- Items that only fire ONCE, right before sell. Never in upgrade cycles.
local EDUCATION_UPGRADERS = {
    ["Ore Illuminator"]    = true,
    ["Ore Indoctrinator"]  = true,
    ["Draedon's Gauntlet"] = true,
}

local INCOMPATIBLE_AFTER = {
    ["Angel's Blessing"] = { ["Azure Spore"] = true },
}
local BOX_TYPES = {
    "Regular","Unreal","Inferno","Red-Banded","Spectral","Pumpkin",
    "Luxury","Festive","Magnificent","Twitch","Birthday","Heavenly",
    "Easter","Cake Raffle",
}
local State = {
    RebirthPending = false,
    firecystalFeed    = false,
    cellFurnaceMode = false,
    oreBooster        = false,
    autoRemote        = false,
    autoBoxes         = false,
    autoOpenBoxes     = false,
    usePostDelayItems = false,
    rpFarm            = false,
    autoRebirth       = false,
    waitSkip          = false,
    skipCount         = 5,
    skipDestructive   = true,
    passDelay         = 0.08,
    noCapeStallWindow = 3,
    uiOpen            = true,  
    autoLoadLayout1       = false,
    sellForRebirth        = false,
    layout1Choice         = "Layout1",   -- which layout to load post-rebirth
    autoLoadLayout2       = false,
    layout2Choice         = "Layout2",   -- which layout to load as 2nd
    layout2TriggerType    = "Time",      -- "Time" | "Cash"
    layout2TimeDelay      = 10,          -- seconds (1-60)
    layout2CashThreshold  = 1000,        -- cash value
}

local activeBoxToggles = {}
for _, bt in ipairs(BOX_TYPES) do activeBoxToggles[bt] = true end

local OreEffectTimers = {}
local EFFECT_LIFETIME = 4
local EFFECT_CLEAN_AT = 3.3

local function recordEffectApplied(ore, effect)
    if not OreEffectTimers[ore] then OreEffectTimers[ore] = {} end
    OreEffectTimers[ore][effect] = os.clock()
end

local function clearAllOreTimers(ore)
    OreEffectTimers[ore] = nil
end

local function effectReadyToClean(ore, effect)
    if not OreEffectTimers[ore] then return false end
    local t = OreEffectTimers[ore][effect]
    if not t then return false end
    local age = os.clock() - t
    return age >= EFFECT_CLEAN_AT and age < EFFECT_LIFETIME
end

local OreStates     = {}
local EngineConns   = {}
local EngineStopped = false
local PostDelayLocks = {}

local Tycoons = workspace:FindFirstChild("Tycoons")

local function startAntiAFK()
    local VirtualUser = game:GetService("VirtualUser")
    task.spawn(function()
        while true do
            task.wait(240) -- 4 minutes
            pcall(function()
                VirtualUser:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
                task.wait(0.1)
                VirtualUser:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
            end)
            pcall(function()
                local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local cf = hrp.CFrame
                    hrp.CFrame = cf * CFrame.new(0.001, 0, 0)
                    task.wait(0.05)
                    hrp.CFrame = cf
                end
            end)
        end
    end)
end

startAntiAFK()
local function getMyFactory()
    if not Tycoons then return nil end
    for _, f in ipairs(Tycoons:GetChildren()) do
        local o = f:FindFirstChild("Owner")
        if o and o.Value == lp.Name then return f end
    end
    return nil
end

local function getOreContainer()
    local factory = getMyFactory()
    if not factory then return nil, nil end
    local dp = workspace:FindFirstChild("DroppedParts")
    if not dp then return nil, nil end
    return dp:FindFirstChild(factory.Name), factory
end

local function isValidOre(ore, factoryName)
    if not ore or not ore.Parent then return false end
    if not ore:IsA("BasePart") then return false end
    if ore.Name:lower():find("coal") then return false end
    if not ore:FindFirstChild("Cash") then return false end
    local owner = ore:GetAttribute("Owner")
    if owner and factoryName then return owner == factoryName end
    return true
end
local UPGRADE_PART_PRIORITY = { "Upgrade", "Upgrader", "Cannon", "Beam", "Trigger", "Touch", "Scan", "Scanner", "Sensor" }
local SKIP_PART_NAMES = { Conv=true, HitBox=true, Hitbox=true, hitbox=true, Conveyor=true, conveyor=true }

local function findUpgradePart(item)
    local model = item:FindFirstChildOfClass("Model") or item
    for _, name in ipairs(UPGRADE_PART_PRIORITY) do
        local p = model:FindFirstChild(name)
        if p and p:IsA("BasePart") and p.CanTouch then return p end
    end
    for _, c in ipairs(model:GetChildren()) do
        if c:IsA("BasePart") and c.CanTouch and not SKIP_PART_NAMES[c.Name] then return c end
    end
    for _, name in ipairs(UPGRADE_PART_PRIORITY) do
        local p = item:FindFirstChild(name, true)  -- recursived
        if p and p:IsA("BasePart") and p.CanTouch and not SKIP_PART_NAMES[p.Name] then return p end
    end
    local hb = item:FindFirstChild("HitBox", true) or item:FindFirstChild("Hitbox", true)
    if hb and hb:IsA("BasePart") then return hb end
    return nil
end

local function revalidateTrigger(rec)
    local tp = rec.TriggerPart
    if tp and tp.Parent then return tp end
    if rec.Model and rec.Model.Parent then
        local fresh = findUpgradePart(rec.Model)
        if fresh then rec.TriggerPart = fresh; return fresh end
    end
    return nil
end
local function findFurnaceSellPart(item)
    local dbEntry = FURNACE_DB[item.Name]
    local target  = dbEntry and dbEntry.SellPart or "Lava"
    local model   = item:FindFirstChildOfClass("Model") or item
    local sp = model:FindFirstChild(target)
    if sp and sp:IsA("BasePart") then return sp end
    local lower = target:lower()
    for _, c in ipairs(model:GetChildren()) do
        if c:IsA("BasePart") and c.Name:lower() == lower then return c end
    end
    local mini = model:FindFirstChild("MiniLava")
    if mini and mini:IsA("BasePart") then return mini end
    local found = item:FindFirstChild(target, true)
    if found and found:IsA("BasePart") then return found end
    return nil
end
local function tpOre(ore, part)
    if not ore or not ore.Parent then return false end
    if not part or not part.Parent then return false end
    local ok = pcall(function()
        ore.CFrame = part.CFrame + Vector3.new(0, 0.5, 0) -- tighter clearance
        ore.AssemblyLinearVelocity  = Vector3.zero
        ore.AssemblyAngularVelocity = Vector3.zero
    end)
    return ok
end

local HIGHEST_ORE_VALUE = 0
local INSTA_SELL_VALUE = 1e303

local HighestOreGui = nil
local HighestOreFrame = nil
local HighestOreLabel = nil

local function formatScientific(value)
    if type(value) ~= "number" then return "0" end
    if value == 0 then return "0" end
    return string.format("%.3e", value)
end

local function getOreCash(ore)
    if not ore or not ore.Parent then return nil end
    local c = ore:FindFirstChild("Cash")
    if not c then return nil end
    local value = c.Value
    if type(value) ~= "number" then return nil end
    return value
end

-- Live top-right tracker: current total ore value on base
local function updateTopRightTracker()
    if not HighestOreLabel then return end
    local highest = 0
    local container, factory = getOreContainer()
    if container and factory then
        local factoryName = factory.Name
        for _, ore in ipairs(container:GetChildren()) do
            pcall(function()
                if not ore or not ore.Parent then return end
                local owner = ore:GetAttribute("Owner")
                if owner and owner ~= factoryName then return end
                local c = ore:FindFirstChild("Cash")
                if c and c.Value and c.Value > highest then
                    highest = c.Value
                end
            end)
        end
    end
    if highest > 0 then
        HighestOreLabel.Text = "Highest live ore: " .. formatScientific(highest)
    else
        HighestOreLabel.Text = "Highest live ore: 0"
    end
end

local function oreIsAtMaxValue(ore)
    local cash = getOreCash(ore)

    return cash ~= nil and cash >= INSTA_SELL_VALUE
end

local function getRoutePriority(entry)
    local loop = entry.Loopability

    if loop == "Unlimited" and entry.CapValue then
        return 1
    elseif loop == "Multi" then
        return 2
    elseif loop == "No" then
        return 3
    elseif loop == "Unlimited" then
        return 4
    end

    return 99
end

local FIRST = {
    ["Angel's Blessing"] = 1,
    ["Ore Magnifier"] = 2,
    ["Astral Predictor"] = 3,
}

local LAST = {
    ["Radioactive Refiner"] = 1,
    ["Ooftopian Refiner"] = 2,
    ["Flaming Ore Scanner"] = 3,
    ["Portable Flamethrower"] = 4,
    ["⭐ Ye Olde Hades' Palace ⭐"] = 5,
    ["Deadly Spore"] = 5,
}
local function detectUpgraders(factory)
    local byName = {}
    local teslaList = {}

    for _, item in ipairs(factory:GetChildren()) do
        if not item:IsA("Model") then
            continue
        end

        local dbEntry = UPGRADER_DB[item.Name]
        if not dbEntry then
            continue
        end

        local tp = findUpgradePart(item)
        if not tp then
            continue
        end

        if dbEntry.IsTesla then
            table.insert(teslaList, {
                Name = item.Name,
                Model = item,
                TriggerPart = tp,
                DB = dbEntry
            })

            continue
        end

        local flag = dbEntry.SpecialFlag
        if flag == "launched_only" or flag == "coal_required" then
            continue
        end

        -- When usePostDelayItems is OFF, education upgraders are reserved
        -- for the single pre-sell touch. Exclude them from normal cycles.
        if EDUCATION_UPGRADERS[item.Name] and not State.usePostDelayItems then
            continue
        end

        local rec = {
            Name            = item.Name,
            Model           = item,
            TriggerPart     = tp,
            Loopability     = dbEntry.Loopability,
            CapValue        = dbEntry.CapValue,
            FloorValue      = dbEntry.FloorValue,
            MaxUses         = dbEntry.MaxUses,
            MinInterval     = dbEntry.MinInterval,
            SpecialFlag     = dbEntry.SpecialFlag,
            Multiplier      = dbEntry.Multiplier,
            IsAdditive      = dbEntry.IsAdditive,
            EffMultOverride = dbEntry.EffMultOverride,
            PostDelay       = dbEntry.PostDelay,
            AppliesEffect   = dbEntry.AppliesEffect,
            ClearsEffect    = dbEntry.ClearsEffect,
        }

        if not byName[item.Name] then
            byName[item.Name] = {}
        end

        table.insert(byName[item.Name], rec)
    end

    local names = {}

    for name in pairs(byName) do
        table.insert(names, name)
    end

    table.sort(names, function(a, b)
        if FIRST[a] and not FIRST[b] then
            return true
        end

        if FIRST[b] and not FIRST[a] then
            return false
        end

        if FIRST[a] and FIRST[b] then
            return FIRST[a] < FIRST[b]
        end
        if LAST[a] and not LAST[b] then
            return false
        end

        if LAST[b] and not LAST[a] then
            return true
        end

        if LAST[a] and LAST[b] then
            return LAST[a] < LAST[b]
        end
        local ra = getRoutePriority(byName[a][1])
        local rb = getRoutePriority(byName[b][1])

        if ra ~= rb then
            return ra < rb
        end
        if ra == 1 then
            local ca = byName[a][1].CapValue or 0
            local cb = byName[b][1].CapValue or 0

            if ca ~= cb then
                return ca < cb
            end
        end

        return a < b
    end)

    local normalList = {}

    for _, name in ipairs(names) do
        for _, rec in ipairs(byName[name]) do
            table.insert(normalList, rec)
        end
    end

    return normalList, teslaList
end

local function detectBestEducationUpgrader(factory)
    local best, bestMult = nil, -math.huge
    for _, item in ipairs(factory:GetChildren()) do
        if not item:IsA("Model") then continue end
        if not EDUCATION_UPGRADERS[item.Name] then continue end
        local db = UPGRADER_DB[item.Name]
        if not db or not db.PostDelay then continue end
        local tp = findUpgradePart(item)
        if not tp then continue end
        local mult = db.Multiplier or 1.0
        if mult > bestMult then
            bestMult = mult
            best = {
                Name       = item.Name,
                Model      = item,
                TriggerPart = tp,
                Multiplier = mult,
                PostDelay  = db.PostDelay,
            }
        end
    end
    return best
end

local function runEducationUpgraderNoWait(ore, factory)
    if not ore or not ore.Parent then return end
    local eduRec = detectBestEducationUpgrader(factory)
    if not eduRec then return end
    local tp = findUpgradePart(eduRec.Model)
    if not tp then return end
    tpOre(ore, tp)
    task.wait(0.3)
end

local function detectBestFurnace(factory, preferRP, cellOnly)
    local best, bestScore = nil, -math.huge
    for _, item in ipairs(factory:GetChildren()) do
        if not item:IsA("Model") then continue end
        local dbEntry = FURNACE_DB[item.Name]
        if not dbEntry then continue end
        -- cellOnly mode: must have CellOnly flag
        if cellOnly and not dbEntry.CellOnly then continue end
        -- normal mode: skip CellOnly furnaces
        if not cellOnly and not preferRP and dbEntry.CellOnly then continue end
        local sellPart = findFurnaceSellPart(item)
        if not sellPart then continue end
        local score
        if preferRP then
            if not dbEntry.IsRPFurnace and dbEntry.Type ~= "Research" then continue end
            score = dbEntry.RPPerOre or 0
        else
            score = dbEntry.CashMult or 0
        end
        if score > bestScore then
            bestScore = score
            best = { Item=item, SellPart=sellPart, Name=item.Name, DB=dbEntry }
        end
    end
    return best
end

local function upgraderCanAct(upgraderRec, cash)
    local flag  = upgraderRec.SpecialFlag
    local floor = upgraderRec.FloorValue
    local cap   = upgraderRec.CapValue
    if floor and cash < floor then return false end
    if cap and upgraderRec.Loopability == "Unlimited" and cash >= cap then return false end
    if flag == "launched_only" then return false end
    if flag == "coal_required" then return false end
    return true
end
local ORE_RADIUS  = 1.5   -- conservative ore half-size
local LIFT_MARGIN = 3.0   -- clearance above top surface before re-entry

local function getTopSurfaceWorld(triggerPart)
    local cf = triggerPart.CFrame
    local s  = triggerPart.Size
    local worldHalfY =
        math.abs(cf.RightVector.Y) * (s.X / 2) +
        math.abs(cf.UpVector.Y)    * (s.Y / 2) +
        math.abs(cf.LookVector.Y)  * (s.Z / 2)
    return cf.Position.Y + worldHalfY
end

local function getLiftCFrame(triggerPart)
    local topY   = getTopSurfaceWorld(triggerPart)
    local liftY  = topY + ORE_RADIUS + LIFT_MARGIN
    local pos    = triggerPart.CFrame.Position
    return CFrame.new(pos.X, liftY, pos.Z)
end
local STALL_WAIT = 0.03

local function getTotalLiveOreCash()
    local total = 0
    local container, factory = getOreContainer()
    if not container or not factory then return 0 end
    local factoryName = factory.Name
    for _, ore in ipairs(container:GetChildren()) do
        local ok, val = pcall(function()
            if not ore or not ore.Parent then return 0 end
            local owner = ore:GetAttribute("Owner")
            if owner and owner ~= factoryName then return 0 end
            local c = ore:FindFirstChild("Cash")
            return c and (c.Value or 0) or 0
        end)
        if ok and val then total = total + val end
    end
    return total
end

local function getCash()
    local mirror = RS:FindFirstChild("MoneyMirror")
    if mirror then
        local m = mirror:FindFirstChild(lp.Name)
        if m then return m.Value end
    end
    return 0
end

local function checkAndFlagAllOresForRebirth()
    if not State.sellForRebirth then return false end
    local ok, cost = pcall(MoneyLib.RebornPrice, lp)
    if not ok or type(cost) ~= "number" then return false end
    if State.waitSkip and State.skipCount > 0 then
        local sok, scost = pcall(MoneyLib.CalculateLifeSkips, lp, State.skipCount)
        if sok and type(scost) == "number" then
            cost = math.max(cost, scost)
        end
    end
    local current = getCash()
    local totalOre = getTotalLiveOreCash()
    if (current + totalOre) < cost then return false end
    -- Flag every tracked ore for immediate sell
    for ore, st in pairs(OreStates) do
        if st then st.Status = "REBIRTH_FUNDED" end
    end
    return true
end

local function oreWouldFundRebirth(oreCash)
    if not State.sellForRebirth then return false end
    local ok, cost = pcall(MoneyLib.RebornPrice, lp)
    if not ok or type(cost) ~= "number" then return false end
    local current = getCash()
    if State.waitSkip and State.skipCount > 0 then
        local sok, scost = pcall(MoneyLib.CalculateLifeSkips, lp, State.skipCount)
        if sok and type(scost) == "number" then
            cost = math.max(cost, scost)
        end
    end
    -- Single ore check OR aggregate check
    if (current + oreCash) >= cost then return true end
    return checkAndFlagAllOresForRebirth()
end

local function upgradeOreOnUpgrader(ore, upgraderRec)
    local delay = State.passDelay

    if upgraderRec.Loopability == "No" then
        if not State.oreBooster or EngineStopped then return "stopped" end
        local cash = getOreCash(ore)
        if cash and not upgraderCanAct(upgraderRec, cash) then return "exhausted" end
        local tp = revalidateTrigger(upgraderRec)
        if not tp then return "exhausted" end

        if upgraderRec.PostDelay then
            if not State.usePostDelayItems then return "exhausted" end
            local parkCF = CFrame.new(tp.Position.X, tp.Position.Y + 2000, tp.Position.Z)
            local preSoakEnd = os.clock() + 2
            while os.clock() < preSoakEnd do
                if not State.oreBooster or EngineStopped then return "stopped" end
                if not ore or not ore.Parent then return "destroyed" end
                pcall(function()
                    ore.CFrame = parkCF
                    ore.AssemblyLinearVelocity  = Vector3.zero
                    ore.AssemblyAngularVelocity = Vector3.zero
                end)
                task.wait(0.016)
            end
            if not ore or not ore.Parent then return "destroyed" end
            while PostDelayLocks[upgraderRec.Name] do
                if not State.oreBooster or EngineStopped then return "stopped" end
                if not ore or not ore.Parent then return "destroyed" end
                pcall(function()
                    ore.CFrame = parkCF
                    ore.AssemblyLinearVelocity  = Vector3.zero
                    ore.AssemblyAngularVelocity = Vector3.zero
                end)
                task.wait(0.016)
            end
            PostDelayLocks[upgraderRec.Name] = true
            tpOre(ore, tp)
            task.wait(0.3)
            PostDelayLocks[upgraderRec.Name] = nil
            if not ore or not ore.Parent then return "destroyed" end
            local holdCF   = tp.CFrame + Vector3.new(0, 10, 0)
            local holdEnd  = os.clock() + upgraderRec.PostDelay
            local frameCount = 0
            while os.clock() < holdEnd do
                if not State.oreBooster or EngineStopped then return "stopped" end
                -- Rebirth-fund check inside PostDelay hold
                if State.sellForRebirth then
                    local _rfc = getOreCash(ore)
                    if _rfc and oreWouldFundRebirth(_rfc) then
                        PostDelayLocks[upgraderRec.Name] = nil
                        return "exhausted"
                    end
                end
                pcall(function()
                    ore.CFrame = holdCF
                    ore.AssemblyLinearVelocity  = Vector3.zero
                    ore.AssemblyAngularVelocity = Vector3.zero
                end)
                frameCount += 1
                if frameCount % 60 == 0 then
                    print(string.format("[GAUNTLET] holding... %.1fs remaining", holdEnd - os.clock()))
                end
                task.wait(0.016)
            end
        else
            tpOre(ore, tp)
            if upgraderRec.AppliesEffect then
                recordEffectApplied(ore, upgraderRec.AppliesEffect)
            end
            task.wait(delay)
        end
        if not ore or not ore.Parent then return "destroyed" end
        return "exhausted"
    end

    if upgraderRec.Loopability == "Multi" then
        local uses     = upgraderRec.MaxUses or 1
        local interval = upgraderRec.MinInterval or 0
        for pass = 1, uses do
            if not State.oreBooster or EngineStopped then return "stopped" end
            if not ore or not ore.Parent then return "destroyed" end
            -- Rebirth-fund check each Multi pass
            if State.sellForRebirth then
                local _rfc = getOreCash(ore)
                if _rfc and oreWouldFundRebirth(_rfc) then return "exhausted" end
            end
            local cash = getOreCash(ore)
            if cash and not upgraderCanAct(upgraderRec, cash) then return "exhausted" end
            local tp = revalidateTrigger(upgraderRec)
            if not tp then return "exhausted" end
            if pass > 1 then
                local liftY = getTopSurfaceWorld(tp) + ORE_RADIUS + LIFT_MARGIN
                pcall(function()
                    ore.CFrame = CFrame.new(tp.CFrame.Position.X, liftY, tp.CFrame.Position.Z)
                    ore.AssemblyLinearVelocity  = Vector3.zero
                    ore.AssemblyAngularVelocity = Vector3.zero
                end)
                if not ore or not ore.Parent then return "destroyed" end
            end
            tpOre(ore, tp)
            if upgraderRec.AppliesEffect then
                recordEffectApplied(ore, upgraderRec.AppliesEffect)
            end
            task.wait(0.03)
            if not ore or not ore.Parent then return "destroyed" end
            if interval > 0 and pass < uses then task.wait(interval) end
        end
        return "exhausted"
    end

 local MIN_GAIN_FRACTION = 0.05

if upgraderRec.Loopability == "Unlimited"
    and not upgraderRec.EffectOnlyUnlimited then
        local floor         = upgraderRec.FloorValue or 0
        local interval      = upgraderRec.MinInterval or 0
        local windowSize    = State.noCapeStallWindow or 6
        local deltaHistory  = {}

        while true do
            if not State.oreBooster or EngineStopped then
                return "stopped"
            end

            if not ore or not ore.Parent then
                return "destroyed"
            end

            local cashBefore = getOreCash(ore)
            if cashBefore == nil then
                return "destroyed"
            end

            if cashBefore < floor then
                return "exhausted"
            end

            local tp = revalidateTrigger(upgraderRec)
            if not tp then
                return "exhausted"
            end

            local topY  = getTopSurfaceWorld(tp)
            local liftY = topY + ORE_RADIUS + LIFT_MARGIN
            local liftX = tp.CFrame.Position.X
            local liftZ = tp.CFrame.Position.Z

            pcall(function()
                ore.CFrame = CFrame.new(liftX, liftY, liftZ)
                ore.AssemblyLinearVelocity = Vector3.zero
                ore.AssemblyAngularVelocity = Vector3.zero
            end)

            if not ore or not ore.Parent then
                return "destroyed"
            end

            tpOre(ore, tp)

            if upgraderRec.AppliesEffect then
                recordEffectApplied(ore, upgraderRec.AppliesEffect)
            end

            if State.RebirthPending then
                return "stopped"
            end

            if interval > 0 then
                task.wait(interval)
            else
                task.wait(delay)
            end

            if State.RebirthPending then
                return "stopped"
            end

            -- Rebirth-fund live check — exits unlimited loop immediately
            if State.sellForRebirth then
                local _rfc = getOreCash(ore)

                if _rfc and oreWouldFundRebirth(_rfc) then
                    return "exhausted"
                end
            end

            if not ore or not ore.Parent then
                return "destroyed"
            end

            local cashAfter = getOreCash(ore)
            if cashAfter == nil then
                return "destroyed"
            end

            local delta = cashAfter - cashBefore

            table.insert(deltaHistory, delta)

            if #deltaHistory > windowSize then
                table.remove(deltaHistory, 1)
            end

            if #deltaHistory >= windowSize then

                -- Check for completely stalled ore
                local allZero = true

                for _, d in ipairs(deltaHistory) do
                    if d ~= 0 then
                        allZero = false
                        break
                    end
                end

                if allZero then
                    print(
                        "Ore stalled on: "
                        .. tostring(
                            upgraderRec.Name
                            or upgraderRec.Item
                            or "Unknown Upgrader"
                        )
                    )

                    return "exhausted"
                end

                -- Check for weak gains
                local threshold = cashAfter * MIN_GAIN_FRACTION
                local allWeak = true

                for _, d in ipairs(deltaHistory) do
                    if d >= threshold then
                        allWeak = false
                        break
                    end
                end

                if allWeak then
                    print(
                        "Ore stalled on: "
                        .. tostring(
                            upgraderRec.Name
                            or upgraderRec.Item
                            or "Unknown Upgrader"
                        )
                    )

                    return "stopped"
                end

                if State.RebirthPending then
                    return "stopped"
                end
            end

            if delta == 0 then
                if State.RebirthPending then
                    return "stopped"
                end

                task.wait(STALL_WAIT)
            end
        end

        return "exhausted"
    end

    return nil
end

local function sellOre(ore, furnaceInfo)
    if not ore or not ore.Parent then
        return true
    end

    if not furnaceInfo then
        return false
    end

    local startTime = os.clock()
    local timeout = 15

    while ore and ore.Parent do
        if os.clock() - startTime >= timeout then
            break
        end
        local sellPart = findFurnaceSellPart(furnaceInfo.Item)

        if sellPart and sellPart.Parent then
            pcall(function()
                tpOre(ore, sellPart)

                if ore:IsA("BasePart") then
                    ore.AssemblyLinearVelocity = Vector3.zero
                    ore.AssemblyAngularVelocity = Vector3.zero
                end
            end)
        end
        task.wait(0.03)

        if not ore or not ore.Parent then
            return true
        end
    end
    if ore and ore.Parent then
        local model = furnaceInfo.Item
            and furnaceInfo.Item:FindFirstChildOfClass("Model")

        local mini = model
            and model:FindFirstChild("MiniLava")

        if mini and mini:IsA("BasePart") then
            local fallbackStart = os.clock()
            local fallbackTimeout = 5

            while ore and ore.Parent do
                if os.clock() - fallbackStart >= fallbackTimeout then
                    break
                end

                pcall(function()
                    tpOre(ore, mini)

                    if ore:IsA("BasePart") then
                        ore.AssemblyLinearVelocity = Vector3.zero
                        ore.AssemblyAngularVelocity = Vector3.zero
                    end
                end)

                task.wait(0.03)

                if not ore or not ore.Parent then
                    return true
                end
            end
        end
    end

    return not (ore and ore.Parent)
end
local function fireTesla(ore, teslaRec)
    if not ore or not ore.Parent then return false end
    local tp = revalidateTrigger(teslaRec)
    if not tp then return false end
    tpOre(ore, tp)
    task.wait(State.passDelay)
    return ore and ore.Parent ~= nil
end

local function applyForcedUpgraderOrder(list)
    local first = {}
    local middle = {}
    local last = {}

    for _, u in ipairs(list) do
        local name = u.Name

        if FIRST[name] then
            first[FIRST[name]] = u

        elseif LAST[name] then
            last[LAST[name]] = u

        else
            table.insert(middle, u)
        end
    end

    local result = {}
    for i = 1, 100 do
        if first[i] then
            table.insert(result, first[i])
        end
    end
    for _, u in ipairs(middle) do
        table.insert(result, u)
    end
    for i = 1, 100 do
        if last[i] then
            table.insert(result, last[i])
        end
    end

    return result
end

-- ── TRINITY PRE-SEQUENCE OVERRIDE ────────────────────────────
-- If "The Trinity" is present on the base, the following upgraders
-- MUST appear immediately before it, in this exact priority order:
--   1. Father of Freon
--   2. Spirit of Fire
--   3. Son of Poison
-- Son of Poison is the highest priority of the three if only one slot
-- is available. If two are present, Son of Poison goes last (closest
-- to Trinity). All three precursors are pulled from wherever the normal
-- sort placed them and re-injected immediately before Trinity.

local TRINITY_PRECURSORS_ORDERED = {
    "Father of Freon",
    "Spirit of Fire",
    "Son of Poison",
}
-- Priority for partial presence: Son of Poison > Spirit of Fire > Father of Freon
-- i.e. if only 1 is down, always prefer Son of Poison, then Spirit of Fire, then Father of Freon
local TRINITY_PRECURSOR_PRIORITY = {
    ["Son of Poison"]  = 1,
    ["Spirit of Fire"] = 2,
    ["Father of Freon"]= 3,
}

local function hasTrinityOnBase(factory)
    for _, item in ipairs(factory:GetChildren()) do
        if item:IsA("Model") and item.Name == "The Trinity" then
            local tp = findUpgradePart(item)
            if tp then return true end
        end
    end
    return false
end

-- Call this AFTER getOptimalUpgraderOrder, BEFORE applyForcedUpgraderOrder.
-- Mutates the list in-place. Returns the (possibly modified) list.
local function applyTrinityOverride(list, factory)
    if not factory then return list end
    if not hasTrinityOnBase(factory) then return list end

    -- Find Trinity's position in the list
    local trinityIdx = nil
    for i, u in ipairs(list) do
        if u.Name == "The Trinity" then
            trinityIdx = i
            break
        end
    end
    if not trinityIdx then return list end -- Trinity in DB but no trigger part found, skip

    -- Collect which precursors are actually present in the list
    local precursorMap = {} -- name → rec
    for _, u in ipairs(list) do
        if TRINITY_PRECURSOR_PRIORITY[u.Name] then
            precursorMap[u.Name] = u
        end
    end

    local presentPrecursors = {}
    for name, rec in pairs(precursorMap) do
        table.insert(presentPrecursors, { name=name, rec=rec })
    end

    if #presentPrecursors == 0 then return list end -- nothing to inject

    -- Sort present precursors by their slot in the required sequence
    -- Full sequence order (1=first before Trinity, 3=directly before Trinity):
    --   Father of Freon (1), Spirit of Fire (2), Son of Poison (3)
    -- Partial rules:
    --   1 present  → use that one directly before Trinity
    --   2 present  → Son of Poison is always last (directly before Trinity)
    --   3 present  → full order: FoF, SoF, SoP

    local injectionOrder = {}

    if #presentPrecursors == 1 then
        injectionOrder = { presentPrecursors[1].rec }

    elseif #presentPrecursors == 2 then
        -- Son of Poison must be last. The other one goes before it.
        local hasSoP = precursorMap["Son of Poison"] ~= nil
        if hasSoP then
            -- Find the non-SoP one
            for _, p in ipairs(presentPrecursors) do
                if p.name ~= "Son of Poison" then
                    table.insert(injectionOrder, p.rec)
                end
            end
            table.insert(injectionOrder, precursorMap["Son of Poison"])
        else
            -- Both non-SoP: use canonical order (FoF before SoF)
            for _, name in ipairs(TRINITY_PRECURSORS_ORDERED) do
                if precursorMap[name] then
                    table.insert(injectionOrder, precursorMap[name])
                end
            end
        end

    else
        -- All 3: canonical order
        for _, name in ipairs(TRINITY_PRECURSORS_ORDERED) do
            table.insert(injectionOrder, precursorMap[name])
        end
    end

    -- Remove all precursors and Trinity from the list
    local precursorNames = {}
    for _, p in ipairs(injectionOrder) do precursorNames[p.Name] = true end

    local filtered = {}
    local trinityRec = nil
    for _, u in ipairs(list) do
        if u.Name == "The Trinity" then
            trinityRec = u -- pulled, re-inserted after precursors
        elseif precursorNames[u.Name] then
            -- pulled — will be re-injected in correct slot
        else
            table.insert(filtered, u)
        end
    end

    -- Re-insert Trinity at its original index position in the filtered list
    -- (clamped to bounds), then inject precursors immediately before it
    local insertAt = math.min(trinityIdx, #filtered + 1)

    -- Inject: precursors first, then Trinity
    for i = #injectionOrder, 1, -1 do
        table.insert(filtered, insertAt, injectionOrder[i])
    end
    -- Trinity goes after all injected precursors
    table.insert(filtered, insertAt + #injectionOrder, trinityRec)

    return filtered
end

local function oreHasEffect(ore, effect)
    if not ore or not ore.Parent then return false end
    if effect == "fire" then
        local c = ore:FindFirstChild("Fire")
        return c ~= nil and c:IsA("Fire")
    elseif effect == "poison" then
        local c = ore:FindFirstChild("Smoke")
        return c ~= nil and c:IsA("Smoke")
    elseif effect == "radioactive" then
        local c = ore:FindFirstChild("Radio")
        return c ~= nil and c:IsA("BoolValue")
    elseif effect == "frostbite" then
        return ore.Material == Enum.Material.Ice
    end
    return false
end

local function getOreEffects(ore)
    if not ore or not ore.Parent then return {} end
    return {
        fire        = oreHasEffect(ore, "fire"),
        poison      = oreHasEffect(ore, "poison"),
        radioactive = oreHasEffect(ore, "radioactive"),
        frostbite   = oreHasEffect(ore, "frostbite"),
    }
end

local function getOptimalUpgraderOrder(ore, normalList)
    local cash    = getOreCash(ore) or 0
    local effects = getOreEffects(ore)

    local additive  = {}
    local capped    = {}
    local uncapped  = {}
    local unknown   = {}
    local fireOnly  = {}   -- NEW: sequenced explicitly after fire appliers

    for _, u in ipairs(normalList) do
        local db = UPGRADER_DB[u.Name]
        if not db then continue end

        -- Fire-only: ore must have fire OR we can get it from a fire applier in this pass.
        -- Don't filter them out yet — collect them separately and slot after appliers.
        if u.SpecialFlag == "fire_only" then
            -- Only include if ore already has fire, OR there's a fire applier available
            local hasFireSource = effects.fire or effects.frostbite
            if not hasFireSource then
                -- Check if any non-fireOnly upgrader in normalList applies fire
                for _, other in ipairs(normalList) do
                    local odb = UPGRADER_DB[other.Name]
                    if odb and odb.AppliesEffect == "fire" and other.SpecialFlag ~= "fire_only" then
                        hasFireSource = true
                        break
                    end
                end
            end
            if hasFireSource then
                table.insert(fireOnly, u)
            end
            continue  -- never goes into any other bucket
        end

        if db.IsClearer and (db.Multiplier or 1.0) <= 1.0 then
            local hasTarget = false
            if db.ClearsEffect then
                for _, eff in ipairs(db.ClearsEffect) do
                    if effects[eff] then hasTarget = true; break end
                end
            end
            if not hasTarget then continue end
        end

        if u.IsAdditive then
            table.insert(additive, u)
        elseif u.Loopability == "Unlimited" and u.CapValue then
            if cash < u.CapValue then
                table.insert(capped, { rec=u, cap=u.CapValue })
            end
        elseif u.Multiplier == nil then
            table.insert(unknown, u)
        else
            local mult   = u.Multiplier
            local effMult
            if u.EffMultOverride then
                effMult = u.EffMultOverride
            elseif u.Loopability == "Multi" then
                effMult = mult ^ (u.MaxUses or 1)
            elseif u.Loopability == "Unlimited" then
                effMult = mult * 3
            else
                effMult = mult
            end
            if u.FloorValue and cash < u.FloorValue then
                table.insert(unknown, u)
            else
                table.insert(uncapped, { rec=u, eff=effMult })
            end
        end
    end

    table.sort(capped,   function(a, b) return a.cap < b.cap end)
    table.sort(uncapped, function(a, b) return a.eff < b.eff end)

    -- Base order: additive → capped unlimited → uncapped/multi/no → unknown
    local base = {}
    for _, u in ipairs(additive)  do table.insert(base, u) end
    for _, e in ipairs(capped)    do table.insert(base, e.rec) end
    for _, e in ipairs(uncapped)  do table.insert(base, e.rec) end
    for _, u in ipairs(unknown)   do table.insert(base, u) end

    local placed  = {}
    local result  = {}

    local function findClearer(effect, list)
        for _, u in ipairs(list) do
            local db = UPGRADER_DB[u.Name]
            if db and db.ClearsEffect then
                for _, eff in ipairs(db.ClearsEffect) do
                    if eff == effect then return u end
                end
            end
        end
        return nil
    end

    local function findFireApplier(list)
        for _, u in ipairs(list) do
            local db = UPGRADER_DB[u.Name]
            if db and db.AppliesEffect == "fire" then return u end
        end
        return nil
    end

    -- Frostbite: need a fire applier first so fire-only upgraders can act
    if effects.frostbite then
        local fireApplier = findFireApplier(base)
        if fireApplier and not placed[fireApplier] then
            table.insert(result, fireApplier)
            placed[fireApplier] = true
            effects.fire = true
        end
    end

    -- Clear existing negative effects before upgrading
    for _, eff in ipairs({"fire", "poison", "radioactive"}) do
        if effects[eff] then
            local clearer = findClearer(eff, base)
            if clearer and not placed[clearer] then
                table.insert(result, clearer)
                placed[clearer] = true
            end
        end
    end

    

    -- Main base pass: slot each upgrader, inserting its effect-clearer immediately after
    for _, u in ipairs(base) do
        if not placed[u] then
            table.insert(result, u)
            placed[u] = true
        end

        local db = UPGRADER_DB[u.Name]
        if db and db.AppliesEffect then
            local eff     = db.AppliesEffect
            local clearer = findClearer(eff, base)
            if clearer and not placed[clearer] then
                if eff == "fire" or eff == "poison" or eff == "radioactive" then
                    table.insert(result, clearer)
                    placed[clearer] = true
                end
            end
        end
    end

    -- CRITICAL: fire-only upgraders go here — AFTER all fire appliers are already in result.
    -- If the ore doesn't have fire yet, ensure at least one fire applier precedes them.
    if #fireOnly > 0 then
        local fireAlreadyApplied = effects.fire or effects.frostbite
        if not fireAlreadyApplied then
            -- Find the first fire applier already placed in result
            local applierAlreadyIn = false
            for _, r in ipairs(result) do
                local db = UPGRADER_DB[r.Name]
                if db and db.AppliesEffect == "fire" then
                    applierAlreadyIn = true
                    break
                end
            end
            -- If no fire applier was placed yet (e.g. ore had no effects),
            -- pull the best fire applier from normalList and prepend it.
            if not applierAlreadyIn then
                local applier = findFireApplier(normalList)
                if applier and not placed[applier] then
                    table.insert(result, applier)
                    placed[applier] = true
                end
            end
        end

        -- Now slot all fire-only upgraders — fire is guaranteed to be applied before them
        for _, u in ipairs(fireOnly) do
            if not placed[u] then
                table.insert(result, u)
                placed[u] = true
            end
        end
    end

    result = applyForcedUpgraderOrder(result)
    local _factory = getMyFactory()
    result = applyTrinityOverride(result, _factory)
    return result
end

-- ============================================================
-- HIGHEST ORE VALUE TRACKER
-- ============================================================

-- Create UI
do
    local gui = Instance.new("ScreenGui")
    gui.Name = "HighestOreValue"
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    pcall(function()
        gui.Parent = game:GetService("CoreGui")
    end)

    if not gui.Parent then
        gui.Parent = lp:WaitForChild("PlayerGui")
    end

    local frame = Instance.new("Frame")
    frame.Name = "Container"
    frame.Size = UDim2.new(0, 260, 0, 42)
    frame.Position = UDim2.new(0, 15, 0, 15)
    frame.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
    frame.BackgroundTransparency = 0.08
    frame.BorderSizePixel = 0
    frame.Parent = gui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = frame

    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 1
    stroke.Transparency = 0.5
    stroke.Parent = frame

    HighestOreLabel = Instance.new("TextLabel")
    HighestOreLabel.Name = "Value"
    HighestOreLabel.Size = UDim2.new(1, -16, 1, 0)
    HighestOreLabel.Position = UDim2.new(0, 8, 0, 0)
    HighestOreLabel.BackgroundTransparency = 1
    HighestOreLabel.Font = Enum.Font.GothamMedium
    HighestOreLabel.TextSize = 14
    HighestOreLabel.TextXAlignment = Enum.TextXAlignment.Left
    HighestOreLabel.TextColor3 = Color3.fromRGB(235, 235, 240)
    HighestOreLabel.Text = "Highest ore value: 0"
    HighestOreLabel.Parent = frame
end

local function updateHighestOreValue()
    updateTopRightTracker()
end

-- Drive the top-right tracker on a heartbeat
task.spawn(function()
    while true do
        task.wait(0.5)
        pcall(updateTopRightTracker)
    end
end)
 
local function runUpgraderPass(ore, normalList, st, cycleIdx, ranUpgraders)
    local orderedList = getOptimalUpgraderOrder(ore, normalList)

    local function findClearerForEffect(effect)
        for _, u in ipairs(orderedList) do
            if u.ClearsEffect then
                for _, eff in ipairs(u.ClearsEffect) do
                    if eff == effect then return u end
                end
            end
        end
        return nil
    end

    local function findFireApplierInList()
        for _, u in ipairs(orderedList) do
            local db = UPGRADER_DB[u.Name]
            if db and db.AppliesEffect == "fire" and u.SpecialFlag ~= "fire_only" then
                return u
            end
        end
        return nil
    end

    local function immediateClean(effect)
        local clearer = findClearerForEffect(effect)
        if not clearer then return end
        local tp = revalidateTrigger(clearer)
        if not tp then return end
        tpOre(ore, tp)
        task.wait(0.15)
    end

    local function immediateApplyFire()
        local applier = findFireApplierInList()
        if not applier then return end
        local tp = revalidateTrigger(applier)
        if not tp then return end
        tpOre(ore, tp)
        task.wait(0.15)
    end

    for i, u in ipairs(orderedList) do

        -- ====================================================
        -- REBIRTH-FUND SELL — highest priority gate
        -- Trips on single ore OR aggregate across all live ores
        -- ====================================================
        if State.sellForRebirth then
            local currentOreCash = getOreCash(ore)

            if currentOreCash then
                st.LastCash = currentOreCash

                if oreWouldFundRebirth(currentOreCash) then
                    st.Status = "REBIRTH_FUNDED"
                    return "sellnow"
                end
            end
        end

        -- ====================================================
        -- INSTA-SELL CHECK
        -- ====================================================
        local oreCash = getOreCash(ore)

        if oreCash and oreCash >= INSTA_SELL_VALUE then
            st.Status = "MAX_VALUE"
            st.LastCash = oreCash
            return "sellnow"
        end

        if not State.oreBooster or EngineStopped then return "stopped" end
        if not ore or not ore.Parent then return "destroyed" end

        local skip = false
        for prev, blocked in pairs(INCOMPATIBLE_AFTER) do
            if ranUpgraders[prev] and blocked[u.Name] then
                skip = true
                break
            end
        end
        if skip then continue end

        local db = UPGRADER_DB[u.Name]

        if u.SpecialFlag == "fire_only" then
            local hasFire = oreHasEffect(ore, "fire") or oreHasEffect(ore, "frostbite")
            if not hasFire then
                immediateApplyFire()
                task.wait(0.1)
                if not oreHasEffect(ore, "fire") and not oreHasEffect(ore, "frostbite") then
                    continue
                end
            end
        end

        if db and db.SpecialFlag == "no_fire" then
            if oreHasEffect(ore, "fire") then
                immediateClean("fire")
                task.wait(0.05)
            end
        end

        if db and db.SpecialFlag == "no_poison" then
            if oreHasEffect(ore, "poison") then
                immediateClean("poison")
                task.wait(0.05)
            end
        end

        if u.ClearsEffect and (db and db.Multiplier or 1.0) <= 1.0 then
            local hasTarget = false
            for _, eff in ipairs(u.ClearsEffect) do
                if oreHasEffect(ore, eff) then hasTarget = true; break end
            end
            if not hasTarget then continue end
        end

        local cash = getOreCash(ore)
        if cash and not upgraderCanAct(u, cash) then
            continue
        end

        st.UpgraderIndex = i
        st.Status = string.format("CYCLE%d:%s", cycleIdx, u.Name)

        local result = upgradeOreOnUpgrader(ore, u)

        local newCash = getOreCash(ore)

        st.Passes += 1
        ranUpgraders[u.Name] = true

        if result == "destroyed" then return "destroyed" end
        if result == "stopped" then return "stopped" end

        -- Post-upgrader rebirth-fund check — catches value gained
        -- by the upgrader that just ran before the next loop iteration
        if State.sellForRebirth then
            local currentOreCash = getOreCash(ore)

            if currentOreCash then
                st.LastCash = currentOreCash

                if oreWouldFundRebirth(currentOreCash) then
                    st.Status = "REBIRTH_FUNDED"
                    return "sellnow"
                end
            end
        end

        -- ====================================================
        -- CHECK AGAIN AFTER THE UPGRADER
        -- ====================================================
        if oreIsAtMaxValue(ore) then
            st.Status = "MAX_VALUE"
            return "sellnow"
        end
    end

    return "ok"
end

local UpgraderCache = {}

-- ── REPLACEMENT 1: routeOreWorker ────────────────────────────
local function routeOreWorker(ore, factoryName)
    if OreStates[ore] then return end
    if State.cellFurnaceMode then return end
    OreStates[ore] = {
        UpgraderIndex = 0,
        Passes = 0,
        Status = "INIT",
        LastCash = nil,
    }
    local st = OreStates[ore]

    local function release()
        OreStates[ore]    = nil
        UpgraderCache[ore] = nil
        clearAllOreTimers(ore)
    end

    if not isValidOre(ore, factoryName) then release(); return end
    local _initCash = getOreCash(ore)
    if _initCash ~= nil and _initCash <= 0 then
        pcall(function() ore:Destroy() end)
        release(); return
    end

    local factory = getMyFactory()
    if not factory or factory.Name ~= factoryName then release(); return end

    local ranUpgraders = {}

    -- Effect-watcher: reads from UpgraderCache instead of calling detectUpgraders.
    task.spawn(function()
        while OreStates[ore] do
            if not ore or not ore.Parent then break end
            local cached = UpgraderCache[ore]
            local normal = cached and cached.normal or {}
            for _, effect in ipairs({"fire", "poison", "radioactive"}) do
                if effectReadyToClean(ore, effect) and oreHasEffect(ore, effect) then
                    for _, u in ipairs(normal) do
                        if u.ClearsEffect then
                            for _, eff in ipairs(u.ClearsEffect) do
                                if eff == effect then
                                    local tp = revalidateTrigger(u)
                                    if tp then
                                        tpOre(ore, tp)
                                        task.wait(0.15)
                                        if OreEffectTimers[ore] then
                                            OreEffectTimers[ore][effect] = nil
                                        end
                                    end
                                    break
                                end
                            end
                        end
                    end
                end
            end
            task.wait(0.1)
        end
        clearAllOreTimers(ore)
    end)

    -- Seed cycle count from first detection.
    local normal0, teslas0 = detectUpgraders(factory)
    UpgraderCache[ore] = { normal=normal0, teslas=teslas0 }
    local numCycles = #teslas0 + 1

    for cycleIdx = 0, numCycles - 1 do
        if not State.oreBooster or EngineStopped then release(); return end
        if not ore or not ore.Parent            then release(); return end

        local currentFactory = getMyFactory()
        if not currentFactory or currentFactory.Name ~= factoryName then release(); return end

        -- Re-detect once per CYCLE (not per upgrader, not per 0.25s tick).
        local normalList, teslaList = detectUpgraders(currentFactory)
        UpgraderCache[ore] = { normal=normalList, teslas=teslaList }
        local furnaceInfo = detectBestFurnace(currentFactory, false)

        numCycles = math.max(numCycles, #teslaList + 1)

        local passResult = runUpgraderPass(
            ore,
            normalList,
            st,
            cycleIdx,
            ranUpgraders
        )

        if passResult == "destroyed" then
            release()
            return
        end

        if passResult == "stopped" then
            release()
            return
        end

        if passResult == "sellnow" then
            if not State.oreBooster or EngineStopped then
                release()
                return
            end

            if ore and ore.Parent and furnaceInfo then
                st.Status = "INSTA_SELL"
                sellOre(ore, furnaceInfo)
            end

            release()
            return
        end

        local teslaIdx = cycleIdx + 1
        if teslaIdx <= #teslaList then
            if not State.oreBooster or EngineStopped then release(); return end
            if not ore or not ore.Parent            then release(); return end
            st.Status = string.format("RESET%d:%s", teslaIdx, teslaList[teslaIdx].Name)
            local survived = fireTesla(ore, teslaList[teslaIdx])
            if not survived then release(); return end
            task.wait(0.05)
        else
            if not State.oreBooster or EngineStopped then release(); return end
            if not ore or not ore.Parent            then release(); return end
            if not State.usePostDelayItems then
                st.Status = "EDU_PRESELL"
                runEducationUpgraderNoWait(ore, currentFactory)
                if not State.oreBooster or EngineStopped then release(); return end
                if not ore or not ore.Parent            then release(); return end
            end
            st.Status = "SELLING"
            if furnaceInfo then sellOre(ore, furnaceInfo) end
            release(); return
        end
    end

    release()
end


local CellOreStates   = {}
local CellEngineConns = {}
local CellStopped     = false

local function routeCellOreWorker(ore, factoryName)
    if CellOreStates[ore] then return end
    CellOreStates[ore] = true

    if not isValidOre(ore, factoryName) then CellOreStates[ore] = nil; return end

    local timeout = os.clock() + 20
    while ore and ore.Parent do
        if not State.cellFurnaceMode or CellStopped then break end
        if os.clock() > timeout then break end

        -- Resolve best cell furnace fresh every iteration
        local factory = getMyFactory()
        if not factory or factory.Name ~= factoryName then break end

        local cellFurnace = detectBestFurnace(factory, false, true)
        if not cellFurnace then
            -- Nothing available right now — wait and retry
            task.wait(0.5)
            continue
        end

        local sellPart = findFurnaceSellPart(cellFurnace.Item)
        if sellPart and sellPart.Parent then
            pcall(function()
                ore.CFrame = sellPart.CFrame + Vector3.new(0, 0.6, 0)
                ore.AssemblyLinearVelocity  = Vector3.zero
                ore.AssemblyAngularVelocity = Vector3.zero
            end)
        end

        task.wait(0.03)
    end

    CellOreStates[ore] = nil
end

local function processCellOreCandidate(ore, factoryName)
    if not isValidOre(ore, factoryName) then return end
    if CellOreStates[ore] then return end
    task.spawn(routeCellOreWorker, ore, factoryName)
end

local function stopCellDiscovery()
    CellStopped           = true
    State.cellFurnaceMode = false
    for _, conn in ipairs(CellEngineConns) do pcall(function() conn:Disconnect() end) end
    CellEngineConns = {}
    CellOreStates   = {}
end

local function startCellDiscovery()
    CellStopped = false
    CellOreStates = {}
    for _, conn in ipairs(CellEngineConns) do pcall(function() conn:Disconnect() end) end
    CellEngineConns = {}

    local oreContainer, factory = getOreContainer()
    if not oreContainer or not factory then return end
    local factoryName = factory.Name

    -- Verify a cell furnace exists before starting
    local testFurnace = detectBestFurnace(factory, false, true)
    if not testFurnace then
        Obsidian:Notify({
            Title   = "Cell Furnace Mode",
            Content = "No cell furnace found on base. Place one first.",
            Type    = "Error",
            Duration = 5,
        })
        State.cellFurnaceMode = false
        return
    end

    for _, ore in ipairs(oreContainer:GetChildren()) do
        processCellOreCandidate(ore, factoryName)
    end

    local addConn = oreContainer.ChildAdded:Connect(function(ore)
        if not State.cellFurnaceMode then return end
        task.delay(0.04, function() processCellOreCandidate(ore, factoryName) end)
    end)
    table.insert(CellEngineConns, addConn)

    local removeConn = oreContainer.ChildRemoved:Connect(function(ore)
        CellOreStates[ore] = nil
    end)
    table.insert(CellEngineConns, removeConn)

    task.spawn(function()
        while State.cellFurnaceMode and not CellStopped do
            task.wait(4)
            if not State.cellFurnaceMode or CellStopped then break end
            local container, fac = getOreContainer()
            if container and fac then
                for _, ore in ipairs(container:GetChildren()) do
                    processCellOreCandidate(ore, fac.Name)
                end
            end
        end
    end)
end

local function processOreCandidate(ore, factoryName)
    if not isValidOre(ore, factoryName) then return end
    if OreStates[ore] then return end
    task.spawn(routeOreWorker, ore, factoryName)
end

local function stopOreDiscovery()
    EngineStopped    = true
    State.oreBooster = false
    for _, conn in ipairs(EngineConns) do pcall(function() conn:Disconnect() end) end
    EngineConns = {}
    OreStates   = {}
end

local function startOreDiscovery()
    EngineStopped = false
    OreStates     = {}
    for _, conn in ipairs(EngineConns) do pcall(function() conn:Disconnect() end) end
    EngineConns = {}

    local oreContainer, factory = getOreContainer()
    if not oreContainer or not factory then return end
    local factoryName = factory.Name

    -- Batch spawn all existing ores in parallel instead of sequential
    for _, ore in ipairs(oreContainer:GetChildren()) do
        local _ore = ore
        task.spawn(function() processOreCandidate(_ore, factoryName) end)
    end

    local addConn = oreContainer.ChildAdded:Connect(function(ore)
        if not State.oreBooster then return end
        -- Zero delay — ore is valid the moment it lands
        task.spawn(function() processOreCandidate(ore, factoryName) end)
    end)
    table.insert(EngineConns, addConn)

    local removeConn = oreContainer.ChildRemoved:Connect(function(ore)
        OreStates[ore] = nil
    end)
    table.insert(EngineConns, removeConn)

    task.spawn(function()
        while State.oreBooster and not EngineStopped do
            task.wait(1.5) -- was 4s, tighter sweep catches stragglers faster
            if not State.oreBooster or EngineStopped then break end
            local container, fac = getOreContainer()
            if container and fac then
                if fac.Name ~= factoryName then
                    stopOreDiscovery()
                    State.oreBooster = true
                    startOreDiscovery()
                    return
                end
                for _, ore in ipairs(container:GetChildren()) do
                    task.spawn(function() processOreCandidate(ore, fac.Name) end)
                end
            end
        end
    end)
end



local function canAffordRebirth(cash)
    local ok, cost = pcall(MoneyLib.RebornPrice, lp)
    return ok and cash >= cost
end

local function readyToRebirth()
    local cash = getCash()   -- single read, no race
    if not canAffordRebirth(cash) then return false end
    if State.waitSkip and State.skipCount > 0 then
        local ok, cost = pcall(MoneyLib.CalculateLifeSkips, lp, State.skipCount)
        if not ok then return false end
        return cash >= cost
    end
    return true
end


local UpdateLimit = RS:WaitForChild("UpdateLimit")

local ChangeSetting = RS:WaitForChild("ChangeSetting")

local function enableLifeSkipIfNeeded()
    local playerSettings = lp:FindFirstChild("PlayerSettings")
    if not playerSettings then return end
    local lifeSkipVal = playerSettings:FindFirstChild("LifeSkip")
    if lifeSkipVal and not lifeSkipVal.Value then
        pcall(function() ChangeSetting:InvokeServer("LifeSkip") end)
    end
end

local function setMaxLivesSkipped(n)
    enableLifeSkipIfNeeded()
    local fraction = math.clamp(n, 0, 20) / 20
    pcall(function() UpdateLimit:FireServer("Skipped", fraction) end)
end

local function canAffordSkips(n)
    local ok, cost = pcall(MoneyLib.CalculateLifeSkips, lp, n)
    return ok and getCash() >= cost
end

local function doRebirth()
    State.RebirthPending = false  -- reset for next life
    local fraction = math.clamp(State.skipCount, 0, 20) / 20
    pcall(function() UpdateLimit:FireServer("Skipped", fraction) end)
    pcall(function() RS:WaitForChild("processAction"):InvokeServer("SkipLife", State.skipCount) end)
    pcall(function() RS:WaitForChild("Rebirth"):InvokeServer() end)
end

local function doSkipLives(n)
    pcall(function() RS:WaitForChild("processAction"):InvokeServer("SkipLife", n) end)
end

local function tpToFactory()
    local factory = getMyFactory()
    if not factory then return end
    local base = factory:FindFirstChild("Base")
    local hrp  = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    if hrp and base then hrp.CFrame = base.CFrame + Vector3.new(0, 12, 0) end
end
local function doWithdrawAll()
    pcall(function() RS:WaitForChild("DestroyAll"):InvokeServer() end)
end
local function doLoadLayout(key)
    doWithdrawAll()
    task.wait(0.06)
    pcall(function() RS:WaitForChild("Layouts"):InvokeServer("Load", key) end)
end

local function getBoxPart(box)
    if box:IsA("BasePart") then return box end
    if box:IsA("Model") then return box.PrimaryPart or box:FindFirstChildWhichIsA("BasePart") end
    return nil
end

local OreTrackerConfig = {

    labelWidth = 100,
    labelHeight = 24,
    textSize = 13,
    studsOffsetY = 2.5,
    maxDistance = 2000,
    alwaysOnTop = true,
    backgroundTransparency = 0.45,
    updateInterval = 0,
}

local OreTracker = {
    active = false,
    labels = {}, -- [ore] = { bb = BillboardGui, lbl = TextLabel }
    conn = nil,
    elapsed = 0,
}

local CashSuffixes = {

    { 1e3,   "k" },
    { 1e6,   "M" },
    { 1e9,   "B" },
    { 1e12,  "T" },
    { 1e15,  "qd" },
    { 1e18,  "Qn" },
    { 1e21,  "sx" },
    { 1e24,  "Sp" },
    { 1e27,  "O" },
    { 1e30,  "N" },

    { 1e33,  "de" },
    { 1e36,  "Ud" },
    { 1e39,  "DD" },
    { 1e42,  "tdD" },
    { 1e45,  "qdD" },
    { 1e48,  "QnD" },
    { 1e51,  "sxD" },
    { 1e54,  "SpD" },
    { 1e57,  "OcD" },
    { 1e60,  "NvD" },

    { 1e63,  "Vgn" },
    { 1e66,  "UVg" },
    { 1e69,  "DVg" },
    { 1e72,  "TVg" },
    { 1e75,  "qtV" },
    { 1e78,  "QnV" },
    { 1e81,  "SeV" },
    { 1e84,  "SPG" },
    { 1e87,  "OVG" },
    { 1e90,  "NVG" },

    { 1e93,  "TGN" },
    { 1e96,  "UTG" },
    { 1e99,  "DTG" },
    { 1e102, "tsTG" },
    { 1e105, "qtTG" },
    { 1e108, "QnTG" },
    { 1e111, "ssTG" },
    { 1e114, "SpTG" },
    { 1e117, "OcTG" },
    { 1e120, "NoTG" },

    { 1e123, "QdDR" },
    { 1e126, "uQDR" },
    { 1e129, "dQDR" },
    { 1e132, "tQDR" },
    { 1e135, "qdQDR" },
    { 1e138, "QnQDR" },
    { 1e141, "sxQDR" },
    { 1e144, "SpQDR" },
    { 1e147, "OQDDr" },
    { 1e150, "NQDDr" },

    { 1e153, "qQGNT" },
    { 1e156, "uQGNT" },
    { 1e159, "dQGNT" },
    { 1e162, "tQGNT" },
    { 1e165, "qdQGNT" },
    { 1e168, "QnQGNT" },
    { 1e171, "sxQGNT" },
    { 1e174, "SpQGNT" },
    { 1e177, "OQQGNT" },
    { 1e180, "NQQGNT" },

    { 1e183, "SXGNTL" },
    { 1e186, "USXGNTL" },
    { 1e189, "DSXGNTL" },
    { 1e192, "TSXGNTL" },
    { 1e195, "QTSXGNTL" },
    { 1e198, "QNSXGNTL" },
    { 1e201, "SXSXGNTL" },
    { 1e204, "SPSXGNTL" },
    { 1e207, "OSXGNTL" },
    { 1e210, "NVSXGNTL" },

    { 1e213, "SPTGNTL" },
    { 1e216, "USPTGNTL" },
    { 1e219, "DSPTGNTL" },
    { 1e222, "TSPTGNTL" },
    { 1e225, "QTSPTGNTL" },
    { 1e228, "QNSPTGNTL" },
    { 1e231, "SXSPTGNTL" },
    { 1e234, "SPSPTGNTL" },
    { 1e237, "OSPTGNTL" },
    { 1e240, "NVSPTGNTL" },

    { 1e243, "OTGNTL" },
    { 1e246, "UOTGNTL" },
    { 1e249, "DOTGNTL" },
    { 1e252, "TOTGNTL" },
    { 1e255, "QTOTGNTL" },
    { 1e258, "QNOTGNTL" },
    { 1e261, "SXOTGNTL" },
    { 1e264, "SPOTGNTL" },
    { 1e267, "OTOTGNTL" },
    { 1e270, "NVOTGNTL" },

    { 1e273, "NONGNTL" },
    { 1e276, "UNONGNTL" },
    { 1e279, "DNONGNTL" },
    { 1e282, "TNONGNTL" },
    { 1e285, "QTNONGNTL" },
    { 1e288, "QNNONGNTL" },
    { 1e291, "SXNONGNTL" },
    { 1e294, "SPNONGNTL" },
    { 1e297, "OTNONGNTL" },
    { 1e300, "NONONGNTL" },

    { 1e303, "CENT" },
    { 1e306, "UNCENT" },
}

local function fmtOreValue(n)

    if n == nil then
        return "$?"
    end

    n = tonumber(n)

    if not n then
        return "$?"
    end
    if n ~= n then
        return "$nan"
    end
    if n == math.huge then
        return "$inf"
    end
    if n == -math.huge then
        return "$-inf"
    end
    if n < 0 then

        local abs = math.abs(n)

        if abs < 1000 then
            return string.format("$-%d", math.floor(abs))
        end

        for _, pair in ipairs(CashSuffixes) do

            local threshold = pair[1]
            local suffix = pair[2]

            if abs >= threshold then
                return string.format(
                    "$-%.2f%s",
                    abs / threshold,
                    suffix
                )
            end
        end
        return string.format("$-%.13e", abs)
    end
    if n < 1000 then
        return string.format("$%d", math.floor(n))
    end
    for i = #CashSuffixes, 1, -1 do

        local pair = CashSuffixes[i]
        local threshold = pair[1]
        local suffix = pair[2]

        if n >= threshold then
            if i == #CashSuffixes then
                if n >= 1e306 then
                    return string.format("$%.13e", n)
                end
            end

            return string.format(
                "$%.2f%s",
                n / threshold,
                suffix
            )
        end
    end

    return string.format("$%d", math.floor(n))
end

local function makeLabel(ore)

    local bb = Instance.new("BillboardGui")

    bb.Name = "OreValueLabel"
    bb.Adornee = ore

    bb.AlwaysOnTop = OreTrackerConfig.alwaysOnTop

    bb.StudsOffset = Vector3.new(
        0,
        OreTrackerConfig.studsOffsetY,
        0
    )

    bb.Size = UDim2.new(
        0,
        OreTrackerConfig.labelWidth,
        0,
        OreTrackerConfig.labelHeight
    )

    bb.MaxDistance = OreTrackerConfig.maxDistance
    bb.ResetOnSpawn = false

    local frame = Instance.new("Frame")

    frame.Name = "Background"

    frame.Size = UDim2.new(
        1,
        0,
        1,
        0
    )

    frame.BackgroundColor3 = Color3.fromRGB(
        0,
        0,
        0
    )

    frame.BackgroundTransparency =
        OreTrackerConfig.backgroundTransparency

    frame.BorderSizePixel = 0

    frame.Parent = bb

    local corner = Instance.new("UICorner")

    corner.CornerRadius = UDim.new(
        0,
        4
    )

    corner.Parent = frame

    local label = Instance.new("TextLabel")

    label.Name = "Val"

    label.Size = UDim2.new(
        1,
        -4,
        1,
        0
    )

    label.Position = UDim2.new(
        0,
        2,
        0,
        0
    )

    label.BackgroundTransparency = 1

    label.TextColor3 = Color3.fromRGB(
        255,
        220,
        60
    )

    label.TextStrokeTransparency = 0.3

    label.TextStrokeColor3 = Color3.fromRGB(
        0,
        0,
        0
    )

    label.Font = Enum.Font.GothamBold

    label.TextSize = OreTrackerConfig.textSize

    label.TextScaled = false

    label.TextTruncate = Enum.TextTruncate.AtEnd

    label.TextXAlignment = Enum.TextXAlignment.Center
    label.TextYAlignment = Enum.TextYAlignment.Center

    label.Text = "$?"

    label.Parent = frame

    bb.Parent = ore

    return bb, label
end

local function removeLabel(ore)

    local entry = OreTracker.labels[ore]

    if not entry then
        return
    end

    pcall(function()

        if entry.bb then
            entry.bb:Destroy()
        end

    end)

    OreTracker.labels[ore] = nil
end

local function startOreTracker()

    if OreTracker.active then
        return
    end

    OreTracker.active = true
    OreTracker.elapsed = 0


    OreTracker.conn = RunService.Heartbeat:Connect(
        function(dt)

            if not OreTracker.active then

                if OreTracker.conn then

                    pcall(function()
                        OreTracker.conn:Disconnect()
                    end)

                    OreTracker.conn = nil
                end

                return
            end

            OreTracker.elapsed =
                OreTracker.elapsed + dt

            if OreTrackerConfig.updateInterval > 0 then

                if OreTracker.elapsed <
                    OreTrackerConfig.updateInterval
                then
                    return
                end

                OreTracker.elapsed = 0
            end

            local container, factory = getOreContainer()

            if not container or not factory then
                return
            end

            local factoryName = factory.Name
            local live = {}

            for _, ore in ipairs(
                container:GetChildren()
            ) do
                -- Only show ores that belong to YOUR base (live, on-base filter)
                local owner = ore:GetAttribute("Owner")
                local ownedByMe = (not owner) or (owner == factoryName)

                if ore
                    and ore.Parent
                    and ore:IsA("BasePart")
                    and ore:FindFirstChild("Cash")
                    and ownedByMe
                then

                    live[ore] = true

                    if not OreTracker.labels[ore] then

                        local bb, lbl =
                            makeLabel(ore)

                        OreTracker.labels[ore] = {
                            bb = bb,
                            lbl = lbl,
                        }

                        ore.AncestryChanged:Connect(
                            function()

                                if not ore.Parent then
                                    removeLabel(ore)
                                end

                            end
                        )
                    end

                    local cash =
                        ore:FindFirstChild("Cash")

                    local entry =
                        OreTracker.labels[ore]


                    if cash
                        and entry
                        and entry.lbl
                    then

                        entry.lbl.Text =
                            fmtOreValue(cash.Value)

                    end
                end
            end

            for ore in pairs(
                OreTracker.labels
            ) do

                if not live[ore] then
                    removeLabel(ore)
                end

            end
        end
    )
end

local function stopOreTracker()

    OreTracker.active = false
    for ore in pairs(
        OreTracker.labels
    ) do

        removeLabel(ore)

    end


    OreTracker.labels = {}
    if OreTracker.conn then

        pcall(function()
            OreTracker.conn:Disconnect()
        end)

        OreTracker.conn = nil
    end

    OreTracker.elapsed = 0
end

-- ── ORE HIDE TOGGLE ──────────────────────────────────────────
local OreHideActive = false
local OreHideConn   = nil

local function setOreVisibility(hidden)
    -- Apply to all currently existing ores
    local container, factory = getOreContainer()
    if container and factory then
        local factoryName = factory.Name
        for _, ore in ipairs(container:GetChildren()) do
            pcall(function()
                if not ore or not ore.Parent then return end
                local owner = ore:GetAttribute("Owner")
                if owner and owner ~= factoryName then return end
                if ore:IsA("BasePart") then
                    ore.LocalTransparencyModifier = hidden and 1 or 0
                    ore.CastShadow = not hidden
                end
            end)
        end
    end
end

local function startOreHide()
    if OreHideConn then return end
    OreHideActive = true
    setOreVisibility(true)

    -- Watch for new ores and hide them immediately as they land
    local container, factory = getOreContainer()
    if not container or not factory then return end
    local factoryName = factory.Name

    OreHideConn = container.ChildAdded:Connect(function(ore)
        if not OreHideActive then return end
        pcall(function()
            if not ore or not ore.Parent then return end
            local owner = ore:GetAttribute("Owner")
            if owner and owner ~= factoryName then return end
            if ore:IsA("BasePart") then
                ore.LocalTransparencyModifier = 1
                ore.CastShadow = false
            end
        end)
    end)
end

local function stopOreHide()
    OreHideActive = false
    if OreHideConn then
        pcall(function() OreHideConn:Disconnect() end)
        OreHideConn = nil
    end
    setOreVisibility(false)
end

-- ── FPS BOOST MODULE ─────────────────────────────────────────
local FPS = {
    particlesDisabled  = false,
    shadowsDisabled    = false,
    soundsMuted        = false,
    lodActive          = false,
    particleConns      = {},
    savedEmitterRates  = {},   -- [emitter] = originalRate
    savedSoundVolumes  = {},   -- [sound]   = originalVolume
    savedShadow        = nil,
    savedTech          = nil,
}

-- PARTICLES: disable all emitters in workspace
local function disableParticles()
    if FPS.particlesDisabled then return end
    FPS.particlesDisabled = true
    FPS.savedEmitterRates = {}

    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("ParticleEmitter") then
            FPS.savedEmitterRates[obj] = obj.Rate
            obj.Rate = 0
            pcall(function() obj:Clear() end)
        elseif obj:IsA("Beam") then
            FPS.savedEmitterRates[obj] = obj.Enabled
            obj.Enabled = false
        elseif obj:IsA("Trail") then
            FPS.savedEmitterRates[obj] = obj.Enabled
            obj.Enabled = false
        end
    end

    -- Watch for new ones added after the fact (mines spawning new effects)
    local conn = workspace.DescendantAdded:Connect(function(obj)
        if not FPS.particlesDisabled then return end
        if obj:IsA("ParticleEmitter") then
            task.defer(function()
                if FPS.particlesDisabled then
                    FPS.savedEmitterRates[obj] = obj.Rate
                    obj.Rate = 0
                    pcall(function() obj:Clear() end)
                end
            end)
        elseif obj:IsA("Beam") or obj:IsA("Trail") then
            task.defer(function()
                if FPS.particlesDisabled then
                    FPS.savedEmitterRates[obj] = obj.Enabled
                    obj.Enabled = false
                end
            end)
        end
    end)
    table.insert(FPS.particleConns, conn)
end

local function enableParticles()
    if not FPS.particlesDisabled then return end
    FPS.particlesDisabled = false

    for _, conn in ipairs(FPS.particleConns) do
        pcall(function() conn:Disconnect() end)
    end
    FPS.particleConns = {}

    for obj, saved in pairs(FPS.savedEmitterRates) do
        pcall(function()
            if not obj or not obj.Parent then return end
            if obj:IsA("ParticleEmitter") then
                obj.Rate = saved
            elseif obj:IsA("Beam") or obj:IsA("Trail") then
                obj.Enabled = saved
            end
        end)
    end
    FPS.savedEmitterRates = {}
end

-- SHADOWS: drop to No shadows (biggest single GPU win on ShadowMap)
local function disableShadows()
    if FPS.shadowsDisabled then return end
    FPS.shadowsDisabled = true
    local L = game:GetService("Lighting")
    FPS.savedTech   = L.Technology
    FPS.savedShadow = L.ShadowSoftness
    -- Disable shadow casting on every part in workspace
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            pcall(function() obj.CastShadow = false end)
        end
    end
    -- Also watch for new parts
    local conn = workspace.DescendantAdded:Connect(function(obj)
        if not FPS.shadowsDisabled then return end
        if obj:IsA("BasePart") then
            task.defer(function()
                if FPS.shadowsDisabled then
                    pcall(function() obj.CastShadow = false end)
                end
            end)
        end
    end)
    table.insert(FPS.particleConns, conn)
end

local function enableShadows()
    if not FPS.shadowsDisabled then return end
    FPS.shadowsDisabled = false
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            pcall(function() obj.CastShadow = true end)
        end
    end
end

-- SOUNDS: mute all playing sounds
local function muteSounds()
    if FPS.soundsMuted then return end
    FPS.soundsMuted = true
    FPS.savedSoundVolumes = {}
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Sound") then
            FPS.savedSoundVolumes[obj] = obj.Volume
            obj.Volume = 0
        end
    end
    local conn = workspace.DescendantAdded:Connect(function(obj)
        if not FPS.soundsMuted then return end
        if obj:IsA("Sound") then
            task.defer(function()
                if FPS.soundsMuted then
                    FPS.savedSoundVolumes[obj] = obj.Volume
                    obj.Volume = 0
                end
            end)
        end
    end)
    table.insert(FPS.particleConns, conn)
end

local function unmuteSounds()
    if not FPS.soundsMuted then return end
    FPS.soundsMuted = false
    for obj, vol in pairs(FPS.savedSoundVolumes) do
        pcall(function()
            if obj and obj.Parent then obj.Volume = vol end
        end)
    end
    FPS.savedSoundVolumes = {}
end

-- LOD: reduce render distance and disable decorations
local function enableLOD()
    if FPS.lodActive then return end
    FPS.lodActive = true
    local L = game:GetService("Lighting")
    -- Fog to kill distant rendering
    pcall(function()
        L.FogEnd   = 300
        L.FogStart = 200
        L.FogColor = Color3.fromRGB(0, 0, 0)
    end)
    -- Kill decorations (grass, etc)
    local terrain = workspace:FindFirstChildOfClass("Terrain")
    if terrain then
        pcall(function() terrain.Decoration = false end)
    end
end

local function disableLOD()
    if not FPS.lodActive then return end
    FPS.lodActive = false
    local L = game:GetService("Lighting")
    pcall(function()
        L.FogEnd   = 100000
        L.FogStart = 0
    end)
    local terrain = workspace:FindFirstChildOfClass("Terrain")
    if terrain then
        pcall(function() terrain.Decoration = true end)
    end
end
-- ── END FPS BOOST MODULE ─────────────────────────────────────

-- ── NUKE MODE: hide everything except your base ───────────────
local NukeMode = {
    active = false,
    hidden = {},       -- [obj] = { parts that had transparency changed }
    conns  = {},
}

local function nukeSetVisible(obj, visible)
    -- Make a model/part visible or invisible locally
    if not obj or not obj.Parent then return end
    local transparency = visible and 0 or 1
    local castShadow   = visible and true or false
    if obj:IsA("BasePart") then
        pcall(function()
            obj.LocalTransparencyModifier = transparency
            obj.CastShadow = castShadow
        end)
    end
    for _, d in ipairs(obj:GetDescendants()) do
        if d:IsA("BasePart") then
            pcall(function()
                d.LocalTransparencyModifier = transparency
                d.CastShadow = castShadow
            end)
        elseif d:IsA("ParticleEmitter") then
            pcall(function() d.Rate = visible and d.Rate or 0 end)
        elseif d:IsA("Beam") or d:IsA("Trail") then
            pcall(function() d.Enabled = visible end)
        elseif d:IsA("BillboardGui") or d:IsA("SurfaceGui") or d:IsA("ScreenGui") then
            pcall(function() d.Enabled = visible end)
        end
    end
end

local function startNukeMode()
    if NukeMode.active then return end
    NukeMode.active = true
    NukeMode.hidden = {}

    local myFactory = getMyFactory()
    if not myFactory then
        Obsidian:Notify({ Title="Nuke Mode", Content="Can't find your factory.", Type="Error" })
        NukeMode.active = false
        return
    end

    local myFactoryName = myFactory.Name
    local dp = workspace:FindFirstChild("DroppedParts")

    -- List of workspace children to completely nuke
    local nukeNames = {
        "LeaderboardModels",
        "Map",
        "Market",
        "ZOMBIE_SPAWNS",
        "Evil Roomba",
        "Boxes",
        "FakeBases",
        "TutorialHolograms",
        "TutorialObstructedHolograms",
        "GunRays",
        "New Models",
        "NewLocations",
        "SafeZones",
        "Paths",
        "Clovers",
    }

    -- Nuke named folders
    for _, name in ipairs(nukeNames) do
        local obj = workspace:FindFirstChild(name)
        if obj then
            table.insert(NukeMode.hidden, obj)
            task.spawn(nukeSetVisible, obj, false)
        end
    end

    -- Nuke Void Guardians (there are 2)
    for _, obj in ipairs(workspace:GetChildren()) do
        if obj.Name == "Void Guardian" then
            table.insert(NukeMode.hidden, obj)
            task.spawn(nukeSetVisible, obj, false)
        end
    end

    -- Nuke other players' tycoons
    local Tycoons = workspace:FindFirstChild("Tycoons")
    if Tycoons then
        for _, f in ipairs(Tycoons:GetChildren()) do
            if f.Name ~= myFactoryName then
                table.insert(NukeMode.hidden, f)
                task.spawn(nukeSetVisible, f, false)
            end
        end
    end

    -- Nuke other players' DroppedParts
    if dp then
        for _, container in ipairs(dp:GetChildren()) do
            if container.Name ~= myFactoryName then
                table.insert(NukeMode.hidden, container)
                task.spawn(nukeSetVisible, container, false)
            end
        end
    end

    -- Nuke other player character models (floating names in world)
    for _, p in ipairs(game:GetService("Players"):GetPlayers()) do
        if p ~= lp and p.Character then
            table.insert(NukeMode.hidden, p.Character)
            task.spawn(nukeSetVisible, p.Character, false)
        end
    end

    -- Watch for new characters/tycoons that get added while nuke is active
    local c1 = game:GetService("Players").PlayerAdded:Connect(function(p)
        if not NukeMode.active then return end
        p.CharacterAdded:Connect(function(char)
            if not NukeMode.active then return end
            task.wait(0.1)
            table.insert(NukeMode.hidden, char)
            nukeSetVisible(char, false)
        end)
    end)
    local c2 = game:GetService("Players").PlayerRemoving:Connect(function() end)
    table.insert(NukeMode.conns, c1)
    table.insert(NukeMode.conns, c2)

    -- Watch for new tycoons added (shouldn't happen mid-session but just in case)
    if Tycoons then
        local c3 = Tycoons.ChildAdded:Connect(function(f)
            if not NukeMode.active then return end
            if f.Name ~= myFactoryName then
                task.wait(0.5)
                table.insert(NukeMode.hidden, f)
                nukeSetVisible(f, false)
            end
        end)
        table.insert(NukeMode.conns, c3)
    end

    Obsidian:Notify({
        Title   = "Nuke Mode",
        Content = "Everything except Factory5 hidden. Should be night and day.",
        Type    = "Success",
        Duration = 5,
    })
end

local function stopNukeMode()
    if not NukeMode.active then return end
    NukeMode.active = false

    for _, conn in ipairs(NukeMode.conns) do
        pcall(function() conn:Disconnect() end)
    end
    NukeMode.conns = {}

    for _, obj in ipairs(NukeMode.hidden) do
        task.spawn(nukeSetVisible, obj, true)
    end
    NukeMode.hidden = {}

    Obsidian:Notify({ Title="Nuke Mode", Content="Everything restored.", Type="Info" })
end
-- ── END NUKE MODE ─────────────────────────────────────────────

-- ── ULTRA PERFORMANCE MODE ────────────────────────────────────
local UltraMode = {
    active          = false,
    savedTech       = nil,
    savedShadows    = nil,
    savedQuality    = nil,
    savedFogEnd     = nil,
    savedFogStart   = nil,
    savedBrightness = nil,
}

local function startUltraMode()
    if UltraMode.active then return end
    UltraMode.active = true

    local L   = game:GetService("Lighting")
    local ugs = UserSettings().GameSettings

    -- Save current state
    UltraMode.savedTech       = L.Technology
    UltraMode.savedShadows    = L.GlobalShadows
    UltraMode.savedQuality    = ugs.SavedQualityLevel
    UltraMode.savedFogEnd     = L.FogEnd
    UltraMode.savedFogStart   = L.FogStart
    UltraMode.savedBrightness = L.Brightness

    -- 1. Switch lighting to Compatibility (cheapest tech, no shadow map pass at all)
    pcall(function() L.Technology      = Enum.Technology.Compatibility end)
    pcall(function() L.GlobalShadows   = false end)
    pcall(function() L.Brightness      = 2 end)

    -- 2. Drop to minimum quality level (LOD kicks in, texture streaming drops)
    pcall(function()
        ugs.SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1
    end)

    -- 3. Aggressive fog — kills anything past 150 studs dead
    pcall(function()
        L.FogStart = 100
        L.FogEnd   = 150
        L.FogColor = Color3.fromRGB(0, 0, 0)
    end)

    -- 4. Kill decorations
    local terrain = workspace:FindFirstChildOfClass("Terrain")
    if terrain then
        pcall(function() terrain.Decoration = false end)
    end

    -- 5. Make every non-essential part on your base transparent that isn't
    --    a conveyor, hitbox, or sell part — purely visual decoration parts
    local Players = game:GetService("Players")
    local lp2     = Players.LocalPlayer
    local Tycoons = workspace:FindFirstChild("Tycoons")
    local factory
    if Tycoons then
        for _, f in ipairs(Tycoons:GetChildren()) do
            local o = f:FindFirstChild("Owner")
            if o and o.Value == lp2.Name then factory = f; break end
        end
    end

    if factory then
        -- Names of parts that MUST stay visible (functional)
        local KEEP = {
            Lava=true, MiniLava=true, Conv=true, Conveyor=true,
            Base=true, Upgrade=true, Upgrader=true, Cannon=true,
            Beam=true, Trigger=true, Touch=true, Scan=true,
            Scanner=true, Sensor=true, HitBox=true, Hitbox=true,
        }
        local hidden = 0
        for _, d in ipairs(factory:GetDescendants()) do
            if d:IsA("BasePart") and not KEEP[d.Name] then
                -- Only hide pure decoration (small, non-functional parts)
                -- Keep parts with functional children
                local hasFunctional = false
                for _, c in ipairs(d:GetChildren()) do
                    if c:IsA("Script") or c:IsA("LocalScript")
                        or c:IsA("TouchTransmitter") then
                        hasFunctional = true
                        break
                    end
                end
                if not hasFunctional and d.Size.Magnitude < 4 then
                    pcall(function()
                        d.LocalTransparencyModifier = 1
                        d.CastShadow = false
                    end)
                    hidden += 1
                end
            end
        end
        print("[UltraMode] Hid", hidden, "decoration parts on base")
    end

    Obsidian:Notify({
        Title   = "Ultra Performance Mode",
        Content = "Compatibility lighting, QualityLevel1, aggressive fog, decoration parts hidden. Should gain 20-40 FPS.",
        Type    = "Success",
        Duration = 6,
    })
end

local function stopUltraMode()
    if not UltraMode.active then return end
    UltraMode.active = false

    local L   = game:GetService("Lighting")
    local ugs = UserSettings().GameSettings

    pcall(function() L.Technology    = UltraMode.savedTech end)
    pcall(function() L.GlobalShadows = UltraMode.savedShadows end)
    pcall(function() L.Brightness    = UltraMode.savedBrightness end)
    pcall(function() L.FogEnd        = UltraMode.savedFogEnd end)
    pcall(function() L.FogStart      = UltraMode.savedFogStart end)
    pcall(function() ugs.SavedQualityLevel = UltraMode.savedQuality end)

    -- Restore decoration parts
    local Players = game:GetService("Players")
    local lp2 = Players.LocalPlayer
    local Tycoons = workspace:FindFirstChild("Tycoons")
    local factory
    if Tycoons then
        for _, f in ipairs(Tycoons:GetChildren()) do
            local o = f:FindFirstChild("Owner")
            if o and o.Value == lp2.Name then factory = f; break end
        end
    end
    if factory then
        for _, d in ipairs(factory:GetDescendants()) do
            if d:IsA("BasePart") then
                pcall(function() d.LocalTransparencyModifier = 0 end)
            end
        end
    end

    local terrain = workspace:FindFirstChildOfClass("Terrain")
    if terrain then pcall(function() terrain.Decoration = true end) end

    Obsidian:Notify({ Title="Ultra Mode", Content="Restored.", Type="Info" })
end
-- ── END ULTRA PERFORMANCE MODE ───────────────────────────────

local firecystalConn = nil

local function findFirecystalMine(factory)
    for _, item in ipairs(factory:GetChildren()) do
        if item.Name == "Industrial Rainbow Mine"
            or item.Name == "Industrial Firecrystal Mine" then
            local model = item:FindFirstChildOfClass("Model") or item
            for _, partName in ipairs({"Lava"}) do
                local p = model:FindFirstChild(partName)
                if p and p:IsA("BasePart") then return item, p end
            end
            for _, c in ipairs(model:GetChildren()) do
                if c:IsA("BasePart") and c.Name ~= "Mine" and c.Name ~= "Base" then
                    return item, c
                end
            end
        end
    end
    return nil, nil
end

local function findCoalInContainer(container, factoryName)
    local coal = {}
    for _, ore in ipairs(container:GetChildren()) do
        if ore and ore.Parent and ore:IsA("BasePart") then
            local name = ore.Name:lower()
            if name:find("coal") then
                local owner = ore:GetAttribute("Owner")
                if not owner or owner == factoryName then
                    table.insert(coal, ore)
                end
            end
        end
    end
    return coal
end

local function startFirecystalFeed()
    if firecystalConn then return end
    firecystalConn = RunService.Heartbeat:Connect(function()
        if not State.firecystalFeed then
            firecystalConn:Disconnect()
            firecystalConn = nil
            return
        end

        local factory = getMyFactory()
        if not factory then return end

        local _, sellPart = findFirecystalMine(factory)
        if not sellPart then return end

        local container, fac = getOreContainer()
        if not container or not fac then return end

        local coalList = findCoalInContainer(container, fac.Name)
        for _, coal in ipairs(coalList) do
            if coal and coal.Parent then
                tpOre(coal, sellPart)
            end
        end
    end)
end
local layout2WatcherActive = false
local layout2LastFired     = 0
local LAYOUT2_DEBOUNCE     = 3  -- seconds

local function startLayout2Watcher()
    local now = tick()
    if layout2WatcherActive then return end
    if now - layout2LastFired < LAYOUT2_DEBOUNCE then return end
    layout2WatcherActive = true
    layout2LastFired     = now
    task.spawn(function()
        local triggered = false
        local startTime = tick()

        if State.layout2TriggerType == "Time" then
            task.wait(State.layout2TimeDelay)
            if State.autoLoadLayout2 and not triggered then
                triggered = true
                layout2WatcherActive = false
                doLoadLayout(State.layout2Choice)
                if State.oreBooster then
                    task.delay(3, function()
                        if State.oreBooster then
                            stopOreDiscovery()
                            State.oreBooster = true
                            startOreDiscovery()
                        end
                    end)
                end
                Obsidian:Notify({ Title="Layout 2 Loaded", Content=State.layout2Choice.." loaded (time trigger).", Type="Info", Duration=4 })
            end
        else
            while State.autoLoadLayout2 and not triggered do
                task.wait(0.5)
                if getCash() >= State.layout2CashThreshold then
                    triggered = true
                    layout2WatcherActive = false
                    doLoadLayout(State.layout2Choice)
                    if State.oreBooster then
                        task.delay(3, function()
                            if State.oreBooster then
                                stopOreDiscovery()
                                State.oreBooster = true
                                startOreDiscovery()
                            end
                        end)
                    end
                    Obsidian:Notify({ Title="Layout 2 Loaded", Content=State.layout2Choice.." loaded (cash trigger).", Type="Info", Duration=4 })
                    return
                end
            end
            layout2WatcherActive = false
        end
    end)
end
local function validateDatabase(factory)
    if not factory then return end
    local counts = { KNOWN=0, UNKNOWN=0, SKIPPED=0, MISSING_TRIGGER=0 }
    local unknowns = {}
    for _, item in ipairs(factory:GetChildren()) do
        if not item:IsA("Model") then continue; end
        local dbU = UPGRADER_DB[item.Name]
        local dbF = FURNACE_DB[item.Name]
        if dbF then
        elseif dbU then
            if dbU.SkipByDefault then
                counts.SKIPPED += 1
            else
                local tp = findUpgradePart(item)
                if tp then
                    counts.KNOWN += 1
                else
                    counts.MISSING_TRIGGER += 1
                    print("  [MISSING TRIGGER]", item.Name)
                end
            end
        else
            local model = item:FindFirstChildOfClass("Model")
            if model and #model:GetChildren() > 0 then
                counts.UNKNOWN += 1
                table.insert(unknowns, item.Name)
            end
        end
    end
    print(string.format("  KNOWN=%d UNKNOWN=%d SKIPPED=%d MISSING_TRIGGER=%d",
        counts.KNOWN, counts.UNKNOWN, counts.SKIPPED, counts.MISSING_TRIGGER))
    if #unknowns > 0 then
        print("  UNKNOWN items:")
        for _, n in ipairs(unknowns) do print("    -", n) end
    end
end


local Window = Obsidian:CreateWindow({
    Title   = "obsidian mh",
    Badge   = "buske",
    Version = ""
})

local AutoTab   = Window:CreateTab("Automation", "settings")
local OreTab    = Window:CreateTab("Ore Booster", "sparkles")
local BoxTab    = Window:CreateTab("Boxes", "box")
local LayoutTab = Window:CreateTab("Layouts", "files")
local UtilTab   = Window:CreateTab("Utility", "cog")
local TpTab     = Window:CreateTab("Teleport", "map")
local NpcTab    = Window:CreateTab("NPC Shops", "shopping-cart")
local ProgTab   = Window:CreateTab("Progression", "star")
local WebhookTab = Window:CreateTab("Webhook", "bell")

local WebhookState = {
    lastLifeNum     = 0,
    lastRebirthTick = 0,
    url             = "https://discord.com/api/webhooks/1537715992967516171/FWze-Rta0cw35mvNKzOeaf4r7467RBlGrtOwRzDBfjECOc-7J-WsUKyhn22P8pSGc086",
    pingUserId      = "",
    pingOnRebirth   = true,
    pingOnKick      = false,
    pingOnLife      = true,
    lifeThreshold   = 50000,
    pingOnItem      = false,
    watchedItems    = {},
    slipstreamTargets = {},
    sessionStart    = tick(),
    rebirthCount    = 0,
}

local function getRequest()
    return request
        or http_request
        or (syn and syn.request)
        or (http and http.request)
        or (fluxus and fluxus.request)
end

local function sendWebhook(payload)
    if WebhookState.url == "" then
        return false, "Webhook URL is empty"
    end

    local requestFunc = getRequest()

    if typeof(requestFunc) ~= "function" then
        warn("[Webhook] No supported HTTP request function found.")
        return false, "No HTTP request function available"
    end

    local HttpService = game:GetService("HttpService")

    task.spawn(function()
        local success, response = pcall(function()
            return requestFunc({
                Url = WebhookState.url,
                Method = "POST",
                Headers = {
                    ["Content-Type"] = "application/json",
                },
                Body = HttpService:JSONEncode(payload),
            })
        end)

        if not success then
            warn("[Webhook] Request failed:", response)
            return
        end

        print("[Webhook] Sent successfully.")
    end)

    return true
end

local function mentionStr()
    local id = WebhookState.pingUserId
    return id ~= "" and ("<@" .. id .. "> ") or ""
end

local function fmtTime(secs)
    local h = math.floor(secs / 3600)
    local m = math.floor((secs % 3600) / 60)
    local s = math.floor(secs % 60)
    return h > 0 and string.format("%dh %dm %ds", h, m, s) or string.format("%dm %ds", m, s)
end

local function resetSession()
    WebhookState.sessionStart    = tick()
    WebhookState.rebirthCount    = 0
    WebhookState.lastLifeNum     = 0
    WebhookState.lastRebirthTick = 0
    Obsidian:Notify({ Title = "Session Reset", Content = "Stats reset.", Type = "Success" })
end

local function fmtCash(n)
    if n == nil then return "—" end
    if math.abs(n) >= 1e15 then return string.format("%.3e", n) end
    return tostring(math.floor(n))
end

local SUFFIXES = { k=1e3, m=1e6, b=1e9, t=1e12, q=1e15 }
local function parseLifeNumeric(val)
    local s = tostring(val):gsub(",", ""):gsub("^[^%d%.]+", ""):gsub("[a-zA-Z]+$", function(sfx)
        return SUFFIXES[sfx:lower()] and sfx or ""
    end)
    local num, suffix = s:match("^([%d%.]+)([a-zA-Z]?)$")
    if num then return (tonumber(num) or 0) * (SUFFIXES[suffix:lower()] or 1) end
    return tonumber(s:match("^[%d%.]+")) or 0
end

local function sendRebirthEmbed(lifeVal, itemName, rebirthSecs, cashVal, livesSkipped)
    local elapsed = fmtTime(tick() - WebhookState.sessionStart)
    local now = tick()
    local lifeStr = tostring(lifeVal):gsub(",", "")
    local lifeNum = tonumber(lifeStr:match("%d+")) or 0
    local livesGained = lifeNum - WebhookState.lastLifeNum
    local timeDelta = WebhookState.lastRebirthTick > 0 and (now - WebhookState.lastRebirthTick) or tonumber(rebirthSecs) or 0
    local livesPerHr = (timeDelta > 0 and livesGained > 0) and string.format("%.0f", (livesGained / timeDelta) * 3600) or "—"
    WebhookState.lastLifeNum = lifeNum
    WebhookState.lastRebirthTick = now
    local lifeDisplay = tostring(lifeVal):gsub("[snrt][tdh]$", "")
    sendWebhook({
        content = WebhookState.pingOnRebirth and (mentionStr() .. "Rebirth — Life " .. lifeDisplay) or nil,
        embeds = {{
            title = "⛏️ Rebirth — Life " .. lifeDisplay,
            description = "**Miner's Haven** — automated rebirth complete.",
            color = 0xFF6B35,
            fields = {
                { name = "Life Reached", value = lifeDisplay, inline = true },
                { name = "Rebirth Duration", value = rebirthSecs .. "s", inline = true },
                { name = "Cash at Rebirth", value = fmtCash(cashVal), inline = true },
                { name = "Lives Skipped", value = livesSkipped > 0 and tostring(livesSkipped) or "—", inline = true },
                { name = "Lives/hr", value = livesPerHr, inline = true },
                { name = "Session Time", value = elapsed, inline = true },
                { name = "Rebirths (session)", value = tostring(WebhookState.rebirthCount), inline = true },
                { name = "Reborn Item", value = itemName ~= "" and itemName or "—", inline = false },
            },
            footer = { text = "MH Hub v9 • " .. os.date("%X") },
        }},
    })
end

local function sendItemEmbed(itemName, lifeVal)
    sendWebhook({
        content = mentionStr() .. "🎯 Watched item obtained: **" .. itemName .. "**",
        embeds = {{
            title = "🎁 " .. itemName,
            description = "Obtained at Life **" .. tostring(lifeVal) .. "**",
            color = 0xFFE135,
            footer = { text = "MH Hub v9 • " .. os.date("%X") },
        }},
    })
end

local function sendLifeEmbed(lifeVal)
    sendWebhook({
        content = mentionStr() .. "🏁 Reached Life **" .. tostring(lifeVal) .. "**",
        embeds = {{ title = "Life Milestone", color = 0x10C550, footer = { text = "MH Hub v9 • " .. os.date("%X") } }},
    })
end

local function sendKickEmbed(reason)
    sendWebhook({
        content = mentionStr() .. "⚠️ Disconnected from Miner's Haven",
        embeds = {{
            title = "❌ Kicked / Disconnected",
            description = reason ~= "" and ("Reason: " .. reason) or "No reason provided.",
            color = 0xF74040,
            fields = {
                { name = "Rebirths this session", value = tostring(WebhookState.rebirthCount), inline = true },
                { name = "Session time", value = fmtTime(tick() - WebhookState.sessionStart), inline = true },
            },
            footer = { text = "MH Hub v9 • " .. os.date("%X") },
        }},
    })
end

local function startWebhookHooks()
    local lp = game:GetService("Players").LocalPlayer
    local RS = game:GetService("ReplicatedStorage")

    -- Wait for leaderstats/Life to exist
    local ls = lp:FindFirstChild("leaderstats")

    if not ls then
        ls = lp:WaitForChild("leaderstats", 15)
    end

    local lifeObj = ls and ls:FindFirstChild("Life")

    if ls and not lifeObj then
        lifeObj = ls:WaitForChild("Life", 15)
    end

    -- Cash
    local mirror = RS:FindFirstChild("MoneyMirror")
    local cashObj = mirror and mirror:FindFirstChild(lp.Name)

    local lifeTriggered = false

    -- Life milestone listener
    if lifeObj then
        lifeObj.Changed:Connect(function(val)
            if not WebhookState.pingOnLife then
                lifeTriggered = false
                return
            end

            local n = parseLifeNumeric(val)

            if not lifeTriggered and n >= WebhookState.lifeThreshold then
                lifeTriggered = true
                sendLifeEmbed(val)
            end

            if n < WebhookState.lifeThreshold then
                lifeTriggered = false
            end
        end)
    end

    -- Rebirth listener
    local TCS = game:GetService("TextChatService")

    TCS.MessageReceived:Connect(function(msg)
        local text = msg.Text or ""
        local plain = text:gsub("<[^>]+>", "")

        local player, life, item, secs =
            plain:match(
                "^(.+) was born into their (%S+) life with an? (.+) in (%d+)s%.$"
            )

        if not player then
            player, life, item, secs =
                plain:match(
                    "^(.+) was born into their (%S+) life with an? (.+) in (%d+)s ?%(Skipped %d+ lives?%)"
                )
        end

        local skippedCount =
            tonumber(plain:match("Skipped (%d+) lives")) or 0

        if player and player == lp.Name then
            WebhookState.rebirthCount =
                WebhookState.rebirthCount + 1

            local actualRebirth =
                tostring(life):gsub("[snrt][tdh]$", "")

            local cashVal =
                cashObj and cashObj.Value or 0

            if WebhookState.pingOnRebirth then
                sendRebirthEmbed(
                    actualRebirth,
                    item,
                    secs,
                    cashVal,
                    skippedCount
                )
            end

            if WebhookState.pingOnItem then
                local norm =
                    item:lower():match("^%s*(.-)%s*$")

                for _, watched in ipairs(WebhookState.watchedItems) do
                    local target =
                        watched:lower():match("^%s*(.-)%s*$")

                    if norm:find(target, 1, true) then
                        sendItemEmbed(item, actualRebirth)
                        break
                    end
                end
            end
        end
    end)

    -- Slipstream listener
    local itemObtained = RS:FindFirstChild("ItemObtained")

    if itemObtained then
        itemObtained.OnClientEvent:Connect(function(arg1, _qty)
            if typeof(arg1) ~= "Instance" then
                return
            end

            local tv = arg1:FindFirstChild("Tier")

            if not tv or tv.Value ~= 78 then
                return
            end

            local itemName = tostring(arg1)
            local lowerItemName = itemName:lower()

            local matchedTarget

            for _, target in ipairs(WebhookState.slipstreamTargets or {}) do
                target = target:match("^%s*(.-)%s*$")

                if target ~= ""
                    and lowerItemName:find(
                        target:lower(),
                        1,
                        true
                    )
                then
                    matchedTarget = target
                    break
                end
            end

            if not matchedTarget then
                return
            end

            -- Stop auto rebirth
            if typeof(_G.MHDisableAutoRebirth) == "function" then
                _G.MHDisableAutoRebirth()
            end

            -- Obsidian notification
            Obsidian:Notify({
                Title = "Slipstream Found!",
                Content = itemName .. " — Auto Rebirth stopped.",
                Type = "Success",
            })

            -- Discord notification
            sendWebhook({
                content =
                    mentionStr()
                    .. "🌀 Slipstream obtained: **"
                    .. itemName
                    .. "**",

                embeds = {{
                    title = "🌀 " .. itemName,

                    description =
                        "Auto Rebirth has been **disabled**. Check your inventory.",

                    color = 0x6365FF,

                    footer = {
                        text =
                            "MH Hub v9 • "
                            .. os.date("%X"),
                    },
                }},
            })
        end)
    end

    print("[MH Hub] Webhook hooks started.")
end

-- Webhook UI
do
local WebhookSection = WebhookTab:CreateSection("Configuration")
WebhookSection:AddTextbox({
    Name = "Discord Webhook URL",
    Placeholder = "https://discord.com/api/webhooks/...",
    Default = WebhookState.url,
    Callback = function(v)
        WebhookState.url = v:match("^%s*(.-)%s*$")
        if WebhookState.url ~= "" then Obsidian:Notify({ Title = "Webhook", Content = "URL saved.", Type = "Success" }) end
    end,
})
WebhookSection:AddTextbox({
    Name = "Your Discord User ID",
    Placeholder = "123456789012345678",
    Callback = function(v) WebhookState.pingUserId = v:match("%d+") or "" end,
})
WebhookSection:AddButton({ Name = "Reset Session", Callback = resetSession })
WebhookSection:AddButton({
    Name = "Test Webhook",
    Callback = function()
        if WebhookState.url == "" then
            Obsidian:Notify({
                Title = "Webhook",
                Content = "No URL set.",
                Type = "Error",
            })
            return
        end

        local success, err = sendWebhook({
            embeds = {{
                title = "✅ Webhook Connected",
                description = "Miner's Haven Hub v9 webhook is working.",
                color = 0x10C550,
                footer = {
                    text = "MH Hub v9 • " .. os.date("%X"),
                },
            }},
        })

        if success then
            Obsidian:Notify({
                Title = "Webhook",
                Content = "Test sent — check Discord.",
                Type = "Success",
            })
        else
            Obsidian:Notify({
                Title = "Webhook Error",
                Content = tostring(err),
                Type = "Error",
            })
        end
    end,
})

local PingSection = WebhookTab:CreateSection("Ping Settings")
PingSection:AddToggle({ Name = "Ping on Rebirth", Default = true, Callback = function(v) WebhookState.pingOnRebirth = v end })
PingSection:AddToggle({ Name = "Ping on Kick / Disconnect", Default = false, Callback = function(v) WebhookState.pingOnKick = v end })
PingSection:AddToggle({ Name = "Ping on Life Milestone", Default = true, Callback = function(v) WebhookState.pingOnLife = v end })
PingSection:AddTextbox({
    Name = "Life Milestone Threshold",
    Default = "50000",
    Callback = function(v) local n = tonumber(v); if n then WebhookState.lifeThreshold = n end end,
})

local WatchSection = WebhookTab:CreateSection("Item Watchlist")
WatchSection:AddToggle({ Name = "Ping on Watched Item", Default = false, Callback = function(v) WebhookState.pingOnItem = v end })
WatchSection:AddTextbox({
    Name = "Watched Items",
    Placeholder = "Neutron Star, Morning Star, Nova",
    Callback = function(v)
        WebhookState.watchedItems = {}
        for item in v:gmatch("[^,]+") do
            local trimmed = item:match("^%s*(.-)%s*$")
            if trimmed ~= "" then table.insert(WebhookState.watchedItems, trimmed) end
        end
    end,
})
WatchSection:AddButton({
    Name = "Print Watchlist",
    Callback = function()
        print("=== WATCHLIST ===")
        for i, name in ipairs(WebhookState.watchedItems) do print(string.format("  [%d] %s", i, name)) end
        print("===============")
    end,
})

local SlipSection = WebhookTab:CreateSection("Slipstream Watch")
SlipSection:AddTextbox({
    Name = "Target Slipstreams",
    Placeholder = "Oblivion Weaver, Morning Star, Nova",
    Callback = function(v)
        WebhookState.slipstreamTargets = {}
        for item in v:gmatch("[^,]+") do
            local trimmed = item:match("^%s*(.-)%s*$")
            if trimmed ~= "" then table.insert(WebhookState.slipstreamTargets, trimmed) end
        end
    end,
})
end

task.spawn(function()
    task.wait(1)
    startWebhookHooks()
end)

-- Automation Tab
do
local CoreAuto = AutoTab:CreateSection("Core Automation")
CoreAuto:AddToggle({
    Name = "Auto Remote Drop",
    Callback = function(v)
        State.autoRemote = v
        if v then 
            task.spawn(function()
                while State.autoRemote do 
                    pcall(function() RS:WaitForChild("RemoteDrop"):FireServer() end)
                    task.wait(0.05)
                end
            end) 
        end
    end,
})
CoreAuto:AddToggle({
    Name = "Auto Collect Boxes",
    Callback = function(v)
        State.autoBoxes = v
        if v then 
            task.spawn(function()
                while State.autoBoxes do
                    local boxFolder = workspace:FindFirstChild("Boxes")
                    local boxList = boxFolder and boxFolder:GetChildren() or {}
                    if #boxList == 0 then 
                        tpToFactory()
                        task.wait(2)
                    else
                        for _, box in ipairs(boxList) do
                            if not State.autoBoxes then break end
                            local part = getBoxPart(box)
                            local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
                            if hrp and part then 
                                hrp.CFrame = part.CFrame + Vector3.new(0,0.1,0)
                                task.wait(0.05) 
                            end
                        end
                        task.wait(0.3)
                    end
                end
            end) 
        end
    end,
})
CoreAuto:AddToggle({
    Name = "Firecrystal Mine Feed",
    Callback = function(v)
        State.firecystalFeed = v
        if v then
            local factory = getMyFactory()
            local _, sellPart = factory and findFirecystalMine(factory) or nil, nil
            if not sellPart and factory then _, sellPart = findFirecystalMine(factory) end
            if not sellPart and factory then 
                Obsidian:Notify({ Title="Error", Content="Mine not found.", Type="Error" })
                State.firecystalFeed = false
                return 
            end
            startFirecystalFeed()
            Obsidian:Notify({ Title="Active", Content="Coal feed active.", Type="Success" })
        else 
            Obsidian:Notify({ Title="Stopped", Content="Feed stopped.", Type="Info" }) 
        end
    end,
})

local RebirthAuto = AutoTab:CreateSection("Auto Rebirth")
RebirthAuto:AddToggle({
    Name = "Auto Rebirth",
    Callback = function(v)
        State.autoRebirth = v
        _G.MHDisableAutoRebirth = function() State.autoRebirth = false end
        if v then 
            task.spawn(function()
                local mirror = RS:FindFirstChild("MoneyMirror")
                local cashObj = mirror and mirror:FindFirstChild(lp.Name)
                local function tryRebirth()
                    if not State.autoRebirth or not readyToRebirth() then return end
                    local wasRunning = State.oreBooster
                    if wasRunning then stopOreDiscovery() end
                    doRebirth()
                    Obsidian:Notify({ Title = "Rebirth!", Content = "Reborn.", Type = "Success" })
                    if wasRunning then State.oreBooster = true; startOreDiscovery() end
                    if State.autoLoadLayout1 then
                        task.delay(1.5, function()
                            doLoadLayout(State.layout1Choice)
                            task.wait(2)
                            if State.oreBooster then
                                stopOreDiscovery()
                                State.oreBooster = true
                                startOreDiscovery()
                            end
                        end)
                    end
                    if State.autoLoadLayout2 then layout2WatcherActive = false; startLayout2Watcher() end
                    task.wait(0.5)
                end
                if cashObj then
                    tryRebirth()
                    local conn
                    conn = cashObj.Changed:Connect(function() 
                        if not State.autoRebirth then conn:Disconnect(); return end
                        tryRebirth() 
                    end)
                    task.spawn(function() while State.autoRebirth do task.wait(0.5) end; conn:Disconnect() end)
                else 
                    while State.autoRebirth do tryRebirth(); task.wait(0.1) end 
                end
            end) 
        end
    end,
})

local SkipSection = AutoTab:CreateSection("Life Skip")
SkipSection:AddToggle({ Name = "Wait for Skip Affordability", Callback = function(v) State.waitSkip = v end })
SkipSection:AddSlider({ Name = "Lives to Skip", Min = 1, Max = 20, Default = 5, Callback = function(v) State.skipCount = v end })

local FactorySection = AutoTab:CreateSection("Factory")
FactorySection:AddSlider({
    Name = "Conveyor Speed Multiplier", Min = 1, Max = 20, Default = 1,
    Callback = function(v)
        local factory = getMyFactory()
        if not factory then return end
        local adj = factory:FindFirstChild("AdjustSpeed")
        if adj then adj.Value = v end
        for _, item in ipairs(factory:GetChildren()) do
            local model = item:FindFirstChildOfClass("Model")
            if model then
                local conv = model:FindFirstChild("Conv")
                if conv then 
                    local cs = conv:FindFirstChild("ConveyorSpeed")
                    if cs then cs.Value = 82*v end 
                end
            end
        end
    end,
})
FactorySection:AddButton({ Name = "Teleport to Factory", Callback = tpToFactory })
end

-- Ore Booster Tab
do
local BoosterMain = OreTab:CreateSection("Booster Control")
BoosterMain:AddToggle({
    Name = "Ore Booster",
    Callback = function(v)
        State.oreBooster = v
        if v then
            if State.cellFurnaceMode then 
                stopCellDiscovery()
                State.cellFurnaceMode = false
                Obsidian:Notify({ Title="Cell Mode", Content="Stopped.", Type="Info" }) 
            end
            startOreDiscovery()
            Obsidian:Notify({ Title="Ore Booster", Content="v9 started.", Type="Success" })
        else 
            stopOreDiscovery()
            Obsidian:Notify({ Title="Ore Booster", Content="Stopped.", Type="Info" }) 
        end
    end,
})

local CellSection = OreTab:CreateSection("Cell Furnace Mode")
CellSection:AddToggle({
    Name = "Use Cell Furnace Only",
    Callback = function(v)
        if v and State.oreBooster then 
            stopOreDiscovery()
            State.oreBooster = false
            Obsidian:Notify({ Title="Ore Booster", Content="Stopped.", Type="Info" }) 
        end
        State.cellFurnaceMode = v
        if v then 
            startCellDiscovery()
            Obsidian:Notify({ Title="Cell Mode", Content="Active.", Type="Success" })
        else 
            stopCellDiscovery()
            Obsidian:Notify({ Title="Cell Mode", Content="Stopped.", Type="Info" }) 
        end
    end,
})

local BoosterSettings = OreTab:CreateSection("Settings")
BoosterSettings:AddToggle({ Name = "Skip Destructive Upgraders", Default = true, Callback = function(v) State.skipDestructive = v end })
BoosterSettings:AddToggle({ Name = "Use Education/Hold Items", Default = true, Callback = function(v) State.usePostDelayItems = v end })
BoosterSettings:AddToggle({
    Name = "Sell for Rebirth (Instant Sell When Funded)",
    Default = false,
    Callback = function(v)
        State.sellForRebirth = v
        if v then
            Obsidian:Notify({
                Title   = "Sell for Rebirth",
                Content = "Ores will sell the moment they can fund a rebirth.",
                Type    = "Success",
            })
        else
            Obsidian:Notify({
                Title   = "Sell for Rebirth",
                Content = "Disabled.",
                Type    = "Info",
            })
        end
    end,
})
BoosterSettings:AddSlider({ Name = "Pass Delay (ms)", Min = 0, Max = 250, Default = 5, Callback = function(v) State.passDelay = v/1000 end })
BoosterSettings:AddSlider({ Name = "No-Cap Stall Window", Min = 3, Max = 20, Default = 6, Callback = function(v) State.noCapeStallWindow = v end })

local TrackerSection = OreTab:CreateSection("Ore Tracker")
TrackerSection:AddToggle({ Name = "Show Ore Values", Callback = function(v) if v then startOreTracker() else stopOreTracker() end end })
TrackerSection:AddToggle({ Name = "Hide Ores (Performance)", Default = false, Callback = function(v)
    if v then startOreHide() else stopOreHide() end
end })

local FPSSection = OreTab:CreateSection("FPS Boost")

FPSSection:AddToggle({
    Name = "Nuke Mode (Base Only)",
    Default = false,
    Callback = function(v)
        if v then startNukeMode() else stopNukeMode() end
    end,
})

FPSSection:AddToggle({
    Name = "Ultra Performance Mode",
    Default = false,
    Callback = function(v)
        if v then startUltraMode() else stopUltraMode() end
    end,
})

FPSSection:AddToggle({
    Name = "Disable Particles & Beams",
    Default = false,
    Callback = function(v)
        if v then disableParticles() else enableParticles() end
        Obsidian:Notify({ Title="Particles", Content=v and "Disabled (532 effects killed)." or "Restored.", Type=v and "Success" or "Info" })
    end,
})
FPSSection:AddToggle({
    Name = "Disable Shadows",
    Default = false,
    Callback = function(v)
        if v then disableShadows() else enableShadows() end
        Obsidian:Notify({ Title="Shadows", Content=v and "Disabled." or "Restored.", Type=v and "Success" or "Info" })
    end,
})
FPSSection:AddToggle({
    Name = "Mute All Sounds",
    Default = false,
    Callback = function(v)
        if v then muteSounds() else unmuteSounds() end
        Obsidian:Notify({ Title="Sounds", Content=v and "Muted (45 sources)." or "Restored.", Type=v and "Success" or "Info" })
    end,
})
FPSSection:AddToggle({
    Name = "Reduce Render Distance (LOD)",
    Default = false,
    Callback = function(v)
        if v then enableLOD() else disableLOD() end
        Obsidian:Notify({ Title="LOD", Content=v and "Active." or "Restored.", Type=v and "Success" or "Info" })
    end,
})

local RouteSection = OreTab:CreateSection("Route Info")
RouteSection:AddButton({
    Name = "Print Route",
    Callback = function()
        local factory = getMyFactory()
        if not factory then return end
        local normal, teslas = detectUpgraders(factory)
        local furnaceInfo = detectBestFurnace(factory, false)
        print("=== ORE ROUTING v9 ===")
        print("Upgraders: " .. #normal .. " | Resets: " .. #teslas .. " | Furnace: " .. (furnaceInfo and furnaceInfo.Name or "none"))
        Obsidian:Notify({ Title="Route", Content="Printed to output.", Type="Info" })
    end,
})
RouteSection:AddButton({
    Name = "Live Ore State",
    Callback = function()
        local container = getOreContainer()
        if not container then return end
        local ores = container:GetChildren()
        local active = 0
        for _ in pairs(OreStates) do active = active + 1 end
        print("=== LIVE ORE STATE ===")
        print("Ores: " .. #ores .. " | Active: " .. active)
        Obsidian:Notify({ Title="Ores", Content=active .. " active ores.", Type="Info" })
    end,
})
RouteSection:AddButton({ 
    Name = "Validate DB", 
    Callback = function() 
        local factory = getMyFactory()
        if factory then 
            validateDatabase(factory)
            Obsidian:Notify({ Title="Validation", Content="Check output.", Type="Info" }) 
        end 
    end 
})
end

-- Boxes Tab
do
local OpenSection = BoxTab:CreateSection("Auto Open Boxes")
OpenSection:AddToggle({
    Name = "Auto Open All (Loop)",
    Callback = function(v)
        State.autoOpenBoxes = v
        if v then 
            task.spawn(function()
                while State.autoOpenBoxes do
                    for _, bt in ipairs(BOX_TYPES) do
                        if not State.autoOpenBoxes then break end
                        if activeBoxToggles[bt] then 
                            pcall(function() RS:WaitForChild("MysteryBox"):InvokeServer(bt) end)
                            task.wait(0.1) 
                        end
                    end
                    task.wait(0.2)
                end
            end) 
        end
    end,
})
OpenSection:AddButton({
    Name = "Open All Once",
    Callback = function()
        task.spawn(function()
            for _, bt in ipairs(BOX_TYPES) do 
                if activeBoxToggles[bt] then 
                    pcall(function() RS:WaitForChild("MysteryBox"):InvokeServer(bt) end)
                    task.wait(0.12) 
                end
            end
            Obsidian:Notify({ Title="Boxes", Content="Opened all enabled.", Type="Success" })
        end)
    end,
})

local ToggleSection = BoxTab:CreateSection("Toggle Box Types")
for _, bt in ipairs(BOX_TYPES) do
    ToggleSection:AddToggle({ Name = bt, Default = true, Callback = function(v) activeBoxToggles[bt] = v end })
end
end

-- Layouts Tab
do
local PostRebirthSection = LayoutTab:CreateSection("Auto Load — Post Rebirth")
PostRebirthSection:AddToggle({ Name = "Auto Load After Rebirth", Callback = function(v) State.autoLoadLayout1 = v end })
PostRebirthSection:AddDropdown({ Name = "Layout 1 Choice", Options = {"Layout1", "Layout2", "Layout3"}, Default = "Layout1", Callback = function(v) State.layout1Choice = v end })

local ConditionalSection = LayoutTab:CreateSection("Auto Load — Layout 2 (Conditional)")
ConditionalSection:AddToggle({ Name = "Enable Auto Load Layout 2", Callback = function(v) State.autoLoadLayout2 = v; if v and not layout2WatcherActive then startLayout2Watcher() end end })
ConditionalSection:AddDropdown({ Name = "Layout 2 Choice", Options = {"Layout1", "Layout2", "Layout3"}, Default = "Layout2", Callback = function(v) State.layout2Choice = v end })
ConditionalSection:AddDropdown({ Name = "Trigger Type", Options = {"Time", "Cash"}, Default = "Time", Callback = function(v) State.layout2TriggerType = v end })
ConditionalSection:AddSlider({ Name = "Time Delay (s)", Min = 1, Max = 60, Default = 10, Callback = function(v) State.layout2TimeDelay = v end })
ConditionalSection:AddTextbox({ Name = "Cash Threshold", Default = "1000", Callback = function(v) local n = tonumber(v); if n and n > 0 then State.layout2CashThreshold = n else Obsidian:Notify({ Title="Invalid", Content="Enter number.", Type="Error" }) end end })

local LayoutActions = LayoutTab:CreateSection("Quick Actions")
LayoutActions:AddButton({ Name = "Withdraw All", Callback = function() doWithdrawAll(); Obsidian:Notify({ Title="Sold!", Content="Withdrawn.", Type="Info" }) end })

local ManualSection = LayoutTab:CreateSection("Manual Load")
ManualSection:AddDropdown({ Name = "Layout to Load", Options = {"Layout1", "Layout2", "Layout3"}, Default = "Layout1", Callback = function(v) _G._ManualLayoutChoice = v end })
ManualSection:AddButton({
    Name = "Load Selected Layout",
    Callback = function()
        local key = _G._ManualLayoutChoice or "Layout1"
        doLoadLayout(key)
        if State.oreBooster then 
            task.delay(2, function() 
                if State.oreBooster then 
                    stopOreDiscovery()
                    State.oreBooster = true
                    startOreDiscovery() 
                end 
            end) 
        end
        Obsidian:Notify({ Title="Layout", Content=key .. " loaded.", Type="Success" })
    end,
})
end

-- Layout Copier
local HS_LC = game:GetService("HttpService")
local Players_LC = game:GetService("Players")
local FetchItem_LC = require(RS.FetchItem)
local function getCashLC() return lp.PlayerGui.GUI.Money.Value end
local function LC_getMyBase() 
    local t = lp:FindFirstChild("PlayerTycoon")
    local tv = t and t.Value
    return tv and tv:FindFirstChild("Base") 
end
local function LC_HasItem(itemId) 
    local ok, r = pcall(function() return RS.HasItem:InvokeServer(itemId) end)
    return ok and type(r) == "number" and r > 0 
end
local function LC_IsShopItem(itemId) 
    local def = FetchItem_LC:Get(itemId)
    if not def then return false end
    local itemEntry = RS.Items:FindFirstChild(def.Name)
    return itemEntry ~= nil and itemEntry:FindFirstChild("Cost") ~= nil 
end
local function LC_GetItemCost(itemId) 
    local def = FetchItem_LC:Get(itemId)
    if not def then return math.huge end
    local itemEntry = RS.Items:FindFirstChild(def.Name)
    if not itemEntry then return math.huge end
    local cost = itemEntry:FindFirstChild("Cost")
    return cost and cost.Value or math.huge 
end

local LayoutCopier = { Busy = false, SelectedPlayer = "", SelectedLayout = 1, PlayersList = {} }
local function LC_RefreshPlayers()
    LayoutCopier.PlayersList = {}

    for _, p in ipairs(Players_LC:GetPlayers()) do
        table.insert(LayoutCopier.PlayersList, p.Name)
    end

    local found = false
    for _, n in ipairs(LayoutCopier.PlayersList) do
        if n == LayoutCopier.SelectedPlayer then
            found = true
            break
        end
    end

    if not found then
        -- Default to yourself
        LayoutCopier.SelectedPlayer = lp.Name
    end
end

LC_RefreshPlayers()
Players_LC.PlayerAdded:Connect(LC_RefreshPlayers)
Players_LC.PlayerRemoving:Connect(function(p) 
    if LayoutCopier.SelectedPlayer == p.Name then 
        LayoutCopier.SelectedPlayer = ""
        Obsidian:Notify({ Title = "Copier", Content = p.Name .. " left.", Type = "Info" }) 
    end
    LC_RefreshPlayers() 
end)

local function LC_DecodeLayout(targetPlayer, layoutNum)
    local p = Players_LC:FindFirstChild(targetPlayer)
    if not p then return false, "Player not in server" end
    local layouts = p:FindFirstChild("Layouts")
    if not layouts then return false, "No Layouts" end
    local lv = layouts:FindFirstChild("Layout" .. layoutNum)
    if not lv then return false, "Layout not found" end
    local raw = lv.Value
    if not raw or raw == "" or raw == "[]" then return true, {} end
    local ok, data = pcall(HS_LC.JSONDecode, HS_LC, raw)
    if not ok then return false, "Decode failed" end
    return true, (type(data) == "table" and data or {})
end

local function LC_BuildCFrame(entry, base)
      local pos = entry.Position
    if not pos then return nil end
    local topLeft = base.CFrame * CFrame.new(Vector3.new(base.Size.X / 2, 0, base.Size.Z / 2))
    local worldPos = topLeft * Vector3.new(tonumber(pos[1]) or 0, tonumber(pos[2]) or 0, tonumber(pos[3]) or 0)
    local rot = Vector3.new(tonumber(pos[4]) or 0, tonumber(pos[5]) or 0, tonumber(pos[6]) or 0)
    return CFrame.new(worldPos, worldPos + (rot * 5))
end

local function LC_GetMissingItems()
    if LayoutCopier.SelectedPlayer == "" then return nil, "No player" end
    local ok, data = LC_DecodeLayout(LayoutCopier.SelectedPlayer, LayoutCopier.SelectedLayout)
    if not ok then return nil, data end
    local required = {}
    for _, entry in ipairs(data) do 
        local id = entry.ItemId
        if id then required[tostring(id)] = (required[tostring(id)] or 0) + 1 end 
    end
    local shopMissing, nonShopMissing = {}, {}
    for itemId, qty in pairs(required) do
        local def = FetchItem_LC:Get(tonumber(itemId))
        if not def then 
            table.insert(nonShopMissing, { name = "Unknown:" .. itemId, qty = qty })
        else
            local ok2, owned = pcall(function() return RS.HasItem:InvokeServer(tonumber(itemId)) end)
            local ownedQty = (ok2 and type(owned) == "number") and owned or 0
            local missing = qty - ownedQty
            if missing > 0 then 
                if LC_IsShopItem(tonumber(itemId)) then 
                    table.insert(shopMissing, { name = def.Name, qty = missing }) 
                else 
                    table.insert(nonShopMissing, { name = def.Name, qty = missing }) 
                end 
            end
        end
    end
    return { shop = shopMissing, nonShop = nonShopMissing }
end

function LayoutCopier.Build()
    if LayoutCopier.Busy or LayoutCopier.SelectedPlayer == "" then 
        Obsidian:Notify({ Title="Copier", Content="Busy or no player.", Type="Error" })
        return 
    end
    task.spawn(function()
        LayoutCopier.Busy = true
        local ok, data = LC_DecodeLayout(LayoutCopier.SelectedPlayer, LayoutCopier.SelectedLayout)
        if not ok or #data == 0 then 
            Obsidian:Notify({ Title="Copier", Content="Error.", Type="Error" })
            LayoutCopier.Busy = false
            return 
        end
        local base = LC_getMyBase()
        if not base then 
            Obsidian:Notify({ Title="Copier", Content="No base.", Type="Error" })
            LayoutCopier.Busy = false
            return 
        end
        Obsidian:Notify({ Title = "Copier", Content = "Building...", Type = "Info" })
        local stats = { placed=0, purchased=0, cant_afford=0, unavailable=0, failed=0 }
        for _, entry in ipairs(data) do
            base = LC_getMyBase()
            if not base then break end
            local itemId = entry.ItemId
            if not itemId then stats.failed = stats.failed + 1; continue end
            local def = FetchItem_LC:Get(itemId)
            if not def then stats.failed = stats.failed + 1; continue end
            local cf = LC_BuildCFrame(entry, base)
            if not cf then stats.failed = stats.failed + 1; continue end
            if LC_HasItem(itemId) then 
                local plOk = pcall(function() RS.PlaceItem:InvokeServer(def.Name, cf, { base }) end)
                if plOk then stats.placed = stats.placed + 1 else stats.failed = stats.failed + 1 end
                task.wait()
            elseif LC_IsShopItem(itemId) then
                local cost = LC_GetItemCost(itemId)
                if getCashLC() >= cost then 
                    pcall(function() RS.BuyItem:InvokeServer(def.Name, 1) end)
                    task.wait()
                    base = LC_getMyBase()
                    if base and LC_HasItem(itemId) then 
                        stats.purchased = stats.purchased + 1
                        cf = LC_BuildCFrame(entry, base)
                        local plOk2 = pcall(function() RS.PlaceItem:InvokeServer(def.Name, cf, { base }) end)
                        if plOk2 then stats.placed = stats.placed + 1 else stats.failed = stats.failed + 1 end
                    else 
                        stats.failed = stats.failed + 1 
                    end
                    task.wait()
                else 
                    stats.cant_afford = stats.cant_afford + 1 
                end
            else 
                stats.unavailable = stats.unavailable + 1 
            end
        end
        LayoutCopier.Busy = false
        Obsidian:Notify({ Title="Copier", Content="Done.", Type="Success" })
    end)
end

local CopierSection = LayoutTab:CreateSection("Layout Copier")

local _lcInit = {}
for _, n in ipairs(LayoutCopier.PlayersList) do
    table.insert(_lcInit, n)
end

if #_lcInit == 0 then
    _lcInit = { lp.Name }
end

-- Make yourself the default target
LayoutCopier.SelectedPlayer = lp.Name

local TargetPlayer = CopierSection:AddDropdown({
    Name = "Target Player",
    Options = _lcInit,
    Default = lp.Name,

    Callback = function(v)
        local p = Players_LC:FindFirstChild(v)

        if p then
            LayoutCopier.SelectedPlayer = v
        else
            LayoutCopier.SelectedPlayer = ""
        end
    end
})
CopierSection:AddDropdown({ Name = "Target Layout", Options = {"Layout1", "Layout2", "Layout3"}, Default = "Layout1", Callback = function(v) LayoutCopier.SelectedLayout = tonumber(v:match("%d+")) or 1 end })
CopierSection:AddButton({
    Name = "Refresh Players",
    Callback = function()
        LC_RefreshPlayers()

        local newList = {}

        for _, n in ipairs(LayoutCopier.PlayersList) do
            table.insert(newList, n)
        end

        if #newList == 0 then
            newList = { lp.Name }
        end

        TargetPlayer:SetOptions(newList)

        -- Keep yourself selected if nothing else is selected
        if LayoutCopier.SelectedPlayer == "" then
            LayoutCopier.SelectedPlayer = lp.Name
        end

        Obsidian:Notify({
            Title = "Copier",
            Content = "Player list refreshed.",
            Type = "Success"
        })
    end
})
CopierSection:AddButton({
    Name = "Build Layout",
    Callback = function()
        LayoutCopier.Build()
    end
})

CopierSection:AddButton({
    Name = "Get Missing",
    Callback = function()
        local result, err = LC_GetMissingItems()

        if not result then
            Obsidian:Notify({
                Title = "Missing Items",
                Content = err or "Failed to check missing items.",
                Type = "Error"
            })
            return
        end

        local lines = {}

        if #result.shop > 0 then
            table.insert(lines, "SHOP ITEMS:")
            for _, item in ipairs(result.shop) do
                table.insert(lines, item.name .. " x" .. item.qty)
            end
        end

        if #result.nonShop > 0 then
            table.insert(lines, "NON-SHOP ITEMS:")
            for _, item in ipairs(result.nonShop) do
                table.insert(lines, item.name .. " x" .. item.qty)
            end
        end

        if #lines == 0 then
            Obsidian:Notify({
                Title = "Missing Items",
                Content = "You have everything required!",
                Type = "Success",
                Duration = 5
            })
            return
        end

        Obsidian:Notify({
            Title = "Missing Items",
            Content = table.concat(lines, "\n"),
            Type = "Info",
            Duration = 10
        })
    end
})
local SaveSection = LayoutTab:CreateSection("Save Layouts")

local function doSaveLayout(i)
    local key = "Layout" .. i
    local layouts = game.Players.LocalPlayer:FindFirstChild("Layouts")
    local slot = layouts and layouts:FindFirstChild(key)
    local hasExisting = slot and slot.Value and slot.Value ~= "" and slot.Value ~= "[]"

    if hasExisting then
        pcall(function() RS:WaitForChild("Layouts"):InvokeServer("Save", key) end)
        task.wait(0.15)
    end

    pcall(function() RS:WaitForChild("Layouts"):InvokeServer("Save", key) end)
    Obsidian:Notify({ Title = "Layout Saved", Content = key .. " written.", Type = "Success" })
end

for i = 1, 3 do
    SaveSection:AddButton({
        Name = "Save to Slot " .. i,
        Callback = function() doSaveLayout(i) end,
    })
end

-- Utility Tab
local UtilActions = UtilTab:CreateSection("Quick Actions")
UtilActions:AddButton({
    Name = "Rebirth",
    Callback = function()
        local was = State.oreBooster
        if was then stopOreDiscovery() end
        if State.waitSkip then 
            enableLifeSkipIfNeeded()
            local frac = math.clamp(State.skipCount, 0, 20)/20
            pcall(function() UpdateLimit:FireServer("Skipped", frac) end)
            task.wait(0.1) 
        end
        doRebirth()
        task.wait(0.2)
        if State.autoLoadLayout1 then 
            doLoadLayout(State.layout1Choice)
            task.wait(2) 
        end
        if was then State.oreBooster = true; startOreDiscovery() end
        Obsidian:Notify({ Title="Rebirth", Content="Done.", Type="Success" })
    end,
})
UtilActions:AddButton({ Name = "Redeem Free Box", Callback = function() pcall(function() RS:WaitForChild("RedeemFreeBox"):FireServer() end); Obsidian:Notify({ Title="Free Box", Content="Redeemed.", Type="Success" }) end })
UtilActions:AddButton({ Name = "PANIC — Stop All", Callback = function() State.oreBooster = false; stopOreDiscovery(); State.cellFurnaceMode = false; stopCellDiscovery(); State.autoRemote = false; State.autoBoxes = false; State.autoRebirth = false; Obsidian:Notify({ Title="PANIC", Content="Stopped.", Type="Error" }) end })

local KeybindSection = UtilTab:CreateSection("Keybinds")
KeybindSection:AddKeybind({ Name = "Toggle UI", Default = Enum.KeyCode.RightShift, Callback = function(k) Obsidian:SetToggleKey(k) end })

-- Teleport Tab
local NPC_DATA = {
    { Label = "Craftsman", Tp = CFrame.new(-139, 224, 229), Gui = "Craftsman" },
    { Label = "Fleabag", Tp = CFrame.new(-117, 219, 183), Gui = "Fleabag" },
    { Label = "SpookMcDook", Tp = CFrame.new(3074, -373, 2165), Gui = "SpookMcDookShop" },
    { Label = "Event Shop", Tp = CFrame.new(-128, 222, 212), Gui = "EventShop" },
    { Label = "Draedon", Tp = CFrame.new(-142, -112, -104), Gui = "SuperstitiousCrafting" },
    { Label = "Item Shop", Tp = CFrame.new(-128, 222, 212), Gui = "Shop" },
    { Label = "Item Catalog", Tp = CFrame.new(-128, 222, 212), Gui = "ItemCatalog" },
}
local function tpToPos(cf, lbl) 
    local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    if hrp then hrp.CFrame = cf; Obsidian:Notify({ Title="TP", Content=lbl, Type="Info" }) end 
end

local LocSection = TpTab:CreateSection("Locations")
for _, n in ipairs(NPC_DATA) do 
    LocSection:AddButton({ Name = n.Label, Callback = function() tpToPos(n.Tp, n.Label) end }) 
end

-- NPC Shops Tab
local function openShop(name)
    local gui = lp.PlayerGui.GUI:FindFirstChild(name)
    if gui then 
        gui.Visible = not gui.Visible
        Obsidian:Notify({ Title="Shop", Content=name, Type="Info" }) 
    end
end

local ShopSection = NpcTab:CreateSection("Shops")
for _, n in ipairs(NPC_DATA) do 
    if n.Gui then ShopSection:AddButton({ Name = "Open " .. n.Label, Callback = function() openShop(n.Gui) end }) end 
end

-- Progression Tab
local CraftSection = ProgTab:CreateSection("Crafting")
CraftSection:AddButton({ Name = "Open Craftsman", Callback = function() openShop("Craftsman") end })
CraftSection:AddButton({ Name = "Open Draedon", Callback = function() openShop("SuperstitiousCrafting") end })

do
    local function getEvoItems()
        local list = {}
        for _, i in ipairs(RS.Items:GetChildren()) do 
            if i:FindFirstChild("Tier") and i.Tier.Value == 32 then table.insert(list, i.Name) end 
        end
        table.sort(list)
        return list
    end
    local evos = getEvoItems()
    if #evos == 0 then evos = {"None"} end
    local EvoSection = ProgTab:CreateSection("Evolution")
    EvoSection:AddDropdown({ Name = "Select Item", Options = evos, Default = evos[1], Callback = function(v) _G.SelectedEvo = v end })
    EvoSection:AddButton({ Name = "Evolve Selected", Callback = function() Obsidian:Notify({ Title="Evolve", Content="Attempting...", Type="Info" }) end })
end
do
    local function getBPItems()
        local list = {}
        for _, i in ipairs(RS.Items:GetChildren()) do 
            if i:FindFirstChild("BlueprintPrice") then table.insert(list, i.Name) end 
        end
        table.sort(list)
        return list
    end
    local bps = getBPItems()
    if #bps == 0 then bps = {"None"} end
    local BPSection = ProgTab:CreateSection("Blueprints")
    BPSection:AddDropdown({ Name = "Select Blueprint", Options = bps, Default = bps[1], Callback = function(v) _G.SelectedBP = v end })
    BPSection:AddButton({ Name = "Buy Selected", Callback = function() Obsidian:Notify({ Title="Buy", Content="Attempting...", Type="Info" }) end })
end
Obsidian:Notify({ Title = "Ready", Content = "Hub Loaded.", Type = "Success", Duration = 5 })
