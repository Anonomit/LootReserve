--[[
ClassMask id
1  - 1    - Warrior
2  - 2    - Paladin
3  - 4    - Hunter
4  - 8    - Rogue
5  - 16   - Priest
6  - 32   - Death Knight
7  - 64   - Shaman
8  - 128  - Mage
9  - 256  - Warlock
10 - 512  - Monk
11 - 1024 - Druid
12 - 2048 - Demon Hunter
--]]



--[[
Classic:
    1.0: Initial
    1.5: AQ40 server attunement quest items added to raid loot

TBC:
    2.0: Prepatch: no changes
    2.1: Kharazan: no changes
    2.2: S1 arena gear available from tokens
    2.3: S2 arena gear available from tokens
    2.5: S3 arena gear available from tokens

Wrath:
    3.0: Prepatch: Naxx 60 removed, Amani War Bear removed from ZA
    3.1: Naxxramas / EoE / OS
    3.2: Ulduar, new VoA boss. Naxx/EoE/OS 10m drop 25m items instead, except the mount in OS.
    3.3: ToC / Ony, new VoA boss. Ulduar25 drops changed.
    3.4: ICC, new VoA boss
    3.5: RS

Cata:
    4.0: ZG and ZA removed
    4.1: Bastion of Twilight, Blackwing Descent, Throne of Four Winds, Baradin Hold (only Argaloth)
    4.2: World Boss loot upgrades
    4.3: Firelands, Occu'thar added to Baradin Hold
    4.4: Dragon Soul, Alizabal added to Baradin Hold

MoP:
    5.0: Prepatch: no changes
    5.1: Mogu'shan Vaults, Heart of Fear, Terrace of Endless Spring
    5.3: Throne of Thunder
--]]


-- Loot tables depend on this setting
-- Changing it demands a new required addon version in the TOC file
local FOREVER_PHASE             = 1.0;
local CLASSIC_PHASE             = 5.5;
local ANNIVERSARY_PHASE         = 2.3;
local CLASSIC_ERA_PHASE         = 1.5;
local SEASON_OF_DISCOVERY_PHASE = 1.5;

local EXPANSION_PHASE
local IS_SOD = LootReserve.SeasonID == Enum.SeasonID.SeasonOfDiscovery
local IS_FOREVER = LootReserve:IsForever();

if IS_FOREVER then
    EXPANSION_PHASE = FOREVER_PHASE;
elseif IS_SOD then
    EXPANSION_PHASE = SEASON_OF_DISCOVERY_PHASE;
elseif LootReserve.SeasonID == Enum.SeasonID.Fresh or LootReserve.SeasonID == 125 then
    EXPANSION_PHASE = ANNIVERSARY_PHASE;
else
    if LootReserve:GetCurrentExpansion() == 0 then
        EXPANSION_PHASE = CLASSIC_ERA_PHASE;
    else
        EXPANSION_PHASE = CLASSIC_PHASE;
    end
end
assert(EXPANSION_PHASE, "Expansion/phase is unknown")

local hidden = { Hidden = true };

local factionAlliance = { Faction = "Alliance" };
local factionHorde    = { Faction = "Horde" };


local function Squish(t)
    local result = { };
    for k in pairs(t) do
        table.insert(result, k);
    end
    table.sort(result);
    for i, k in ipairs(result) do
        result[i] = t[k];
    end
    return result;
end

local function ConcatenateIf(t1, bool, t2)
    if bool then
        for _, v in ipairs(t2) do
            table.insert(t1, v);
        end
    end
    return t1;
end

local function Ternary(expression, trueVal, falseVal)
    if expression then
        return trueVal
    else
        return falseVal
    end
end


LootReserve.Data =
{
    Categories =
    {
        [-100] = {
            Children =
            Squish{
                { Name = "My Reserves", Reserves = "my" },
                { Name = "All Reserves", Reserves = "all" },
                { Name = "|TInterface\\AddOns\\LootReserve\\Assets\\Textures\\FavoriteWhite:16:16:0:-1:32:32:7:25:2:20|t Favorites", Favorites = true },
                { Name = "|TInterface\\Common\\UI-SearchBox-Icon:16:16:2:-2|t Search Results", SearchResults = true },
            },
        },
        [-50] = {
            Name = "Custom",
            Custom = true,
            Children =
            Squish{
                { Name = "Edited Items", Edited = true },
                { Name = "Custom Items", Custom = true },
            },
        },
        
        
        -- Forever
        
        -- Barrow Deeps
        [60010] = Ternary(IS_FOREVER, {
            Name = "Barrow Deeps",
            ButtonName = "[10] Barrow Deeps",
            NameShort = "BD",
            Color = LootReserve.Constants.Colors.Size10,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Chillhowl",
                    Loot = {
                        278615, 278607, 278616, 278656, 278611, 278657, 279493, 0,
                        18204, 0,
                        278555, 278666, 0,
                        277172, 0,
                    },
                },
                {
                    Name = "Khalith the Dreadspinner",
                    Loot = {
                        278659, 278934, 278935, 278660, 278936, 278942, 278938, 279496, 0,
                        278939, 0,
                        278664, 0,
                        277174, 0,
                    },
                },
                {
                    Name = "Amethrax",
                    Loot = {
                        278662, 278663, 279494, 278914, 278918, 278919, 278920, 0,
                        278921, 0,
                        278614, 278658, 0,
                        277179, 0,
                    },
                },
                {
                    Name = "Elder Tangleclaw",
                    Loot = {
                        278958, 278947, 278959, 279497, 278961, 278960, 0,
                        278962, 278963, 0,
                        278668, 278669, 0,
                        277175, 0,
                    },
                },
                {
                    Name = "Well of Sorrow",
                    Loot = {
                        279495, 278928, 278929, 278930, 278931, 278932, 0,
                        278933, 278927, 0,
                        278667, 278661, 0,
                        277178, 0,
                    },
                },
                {
                    Name = "Ravus and Darlissa",
                    Loot = {
                        279036, 279035, 279034, 0,
                        278964, 278556, 278966, 278965, 278967, 278916, 278968, 0,
                        279498, 0,
                        278969, 278670, 0,
                    },
                },
                {
                    Name = "Del'lynar Songwood",
                    Loot = {
                        278971, 278940, 278941, 278943, 278937, 0,
                        279499, 278975, 278945, 0,
                        278671, 278665, 0,
                    },
                },
                {
                    Name = "Sonya Darkhallow", -- unconfirmed: 278987
                    Loot = {
                        279039, 279038, 279037, 0,
                        278976, 278977, 279503, 278987, 278978, 278944, 278979, 0,
                        278981, 278980, 0,
                        278957, 269027, 0,
                    },
                },
                {
                    Name = "Umbrinoth", -- unconfirmed: 278655, 278956, 278948, 278972, 278974
                    Loot = {
                        278946, 278922, 278923, 278986, 278970, 278608, 278972, 278948, 278924, 278988, 278951, 278925, 278973, 278655, 278956, 278915, 278685, 278989, 278926, 278974, 278613, 0,
                        278990, 278913, 278917, 280573, 0,
                        278985, 278678, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot = {
                        279511, 0,
                        279512, 0,
                        278991, 278992, 0,
                        275985, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot = {
                        279318, 279319, 279316, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot = {
                        279301, 279303, 279304, 279302, 279305, 0,
                        279307, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot = {
                        279311, 279308, 279310, 279314, 279309, 279313, 0,
                    },
                },
                {
                    Name = "Engineering",
                    IndentType = 1,
                    Loot = {
                        279322, 279321, 0,
                    },
                },
                {
                    Name = "Enchanting",
                    IndentType = 1,
                    Loot = {
                        18259, 279295, 279299, 279298, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Set Pieces",
                    IndentType = 2,
                    Loot = {
                        -- Warlock
                        280888, 280886, 0,
                        -- Mage
                        280451, 280453, 0,
                        -- Priest
                        280920, 280922, 0,
                        280913, 280915, 0,
                        -- Druid
                        281003, 281001, 0,
                        280965, 280971, 0,
                        280997, 280995, 0,
                        280991, 280989, 0,
                        -- Rogue
                        280875, 280872, 0,
                        -- Hunter
                        280893, 280895, 0,
                        -- Shaman
                        280958, 280960, 0,
                        280949, 280947, 0,
                        280952, 280954, 0,
                        -- Paladin
                        280931, 280933, 0,
                        280925, 280927, 0,
                        280938, 280940, 0,
                        -- Warrior
                        280899, 280901, 0,
                        280905, 280907, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot = {
                        276786, 0,
                    },
                },
            },
        }),
        -- Hyjal Summit
        [60020] = Ternary(IS_FOREVER, {
            Name = "Hyjal Summit",
            ButtonName = "[20] Hyjal Summit",
            NameShort = "Hyjal",
            Color = LootReserve.Constants.Colors.Size20,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Bandalar",
                    Loot = {
                        278210, 278203, 278204, 278211, 278509, 278212, 278496, 278213, 278206, 278205, 278214, 278207, 278513, 0,
                        278519, 278215, 278208, 0,
                        278209, 18202, 278202, 0,
                    },
                },
                {
                    Name = "Time-Lost Battalion",
                    Loot = {
                        278520, 278254, 278263, 278255, 278264, 279489, 278257, 278256, 278266, 278268, 278258, 278526, 278267, 0,
                        278539, 278498, 278259, 278269, 0,
                        278260, 278218, 0,
                    },
                },
                {
                    Name = "Old Gloomlurker",
                    Loot = {
                        278413, 278420, 278508, 278414, 278503, 278421, 278417, 278510, 278422, 278416, 278425, 278424, 278418, 0,
                        278419, 278426, 278514, 0,
                        278226, 278227, 0,
                    },
                },
                {
                    Name = "Kathris the Haunted",
                    Loot = {
                        279030, 279029, 279028, 0,
                        278463, 278505, 278449, 278450, 278474, 278445, 0,
                        278453, 0,
                        278229, 0,
                    },
                },
                {
                    Name = "Elder Minderel",
                    Loot = {
                        278312, 278541, 278318, 278501, 278542, 278313, 278480, 278319, 278320, 278321, 278314, 278544, 278322, 278315, 278316, 0,
                        278317, 278323, 0,
                        278223, 278222, 0,
                    },
                },
                {
                    Name = "Council of Thorns",
                    Loot = {
                        278407, 278455, 278457, 278522, 278456, 279488, 278409, 278443, 278458, 278392, 278459, 278411, 279490, 0,
                        278446, 278506, 0,
                        278460, 278454, 278447, 0,
                    },
                },
                {
                    Name = "Ancient of Decay",
                    Loot = {
                        279484, 278236, 278247, 279485, 278250, 278237, 278497, 278248, 278251, 278238, 278511, 278253, 278239, 279486, 272403, 278240, 0,
                        278270, 278271, 0,
                        278217, 278216, 0,
                    },
                },
                {
                    Name = "Sylvestris Dusksong",
                    Loot = {
                        278280, 278272, 278274, 278294, 278273, 278295, 278499, 278275, 278296, 278537, 278277, 278297, 0,
                        278547, 278546, 278298, 0,
                        278278, 278219, 278220, 18203, 0,
                    },
                },
                {
                    Name = "Gharalis the Abyssal",
                    Loot = {
                        278428, 278434, 279491, 278442, 278430, 278435, 278431, 278438, 279492, 278436, 278432, 278545, 278439, 0,
                        278504, 278433, 0,
                        278440, 280206, 278228, 0,
                    },
                },
                {
                    Name = "Anara Chillwind",
                    Loot = {
                        279487, 278299, 278306, 278307, 278308, 278300, 278301, 278309, 278524, 278302, 278310, 278303, 278500, 0,
                        278304, 278311, 278538, 0,
                        278221, 278305, 278540, 0,
                    },
                },
                {
                    Name = "Tracker Stillwind",
                    Loot = {
                        279042, 279041, 279040, 0,
                        278389, 278502, 278390, 278410, 278451, 278393, 0,
                        278412, 0,
                        278224, 0,
                        16665, 0,
                    },
                },
                {
                    Name = "Nythus the Dreambound",
                    Loot = {
                        278441, 278448, 278408, 278464, 278429, 278444, 278473, 278394, 278452, 278507, 0,
                        278395, 278476, 278475, 0,
                        278405, 278461, 0,
                        266151, 0,
                    },
                },
                {
                    Name = "The Wild King",
                    Loot = {
                        279026, 279025, 279024, 0,
                        280208, 279482, 280209, 278488, 280210, 278481, 280211, 278486, 0,
                        278495, 291869, 280213, 280205, 280212, 278487, 0,
                        278477, 278478, 280207, 278427, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot = {
                        279514, 279516, 279515, 279517, 0,
                        279518, 0,
                        279513, 0,
                        279519, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot = {
                        279318, 279315, 279317, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot = {
                        279302, 279306, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot = {
                        279308, 0,
                    },
                },
                {
                    Name = "Enchanting",
                    IndentType = 1,
                    Loot = {
                        18259, 279299, 279300, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Set Pieces",
                    IndentType = 2,
                    Loot = {
                        -- Warlock
                        280882, 280883, 280889, 0,
                        -- Mage
                        280454, 280450, 280452, 0,
                        -- Priest
                        280923, 280919, 280921, 0,
                        280917, 280912, 280914, 0,
                        -- Druid
                        280999, 281000, 281002, 0,
                        280976, 280974, 280967, 0,
                        280993, 280994, 280996, 0,
                        280987, 280988, 280990, 0,
                        -- Rogue
                        280876, 280879, 280878, 0,
                        -- Hunter
                        280897, 280896, 280894, 0,
                        -- Shaman
                        280962, 280961, 280959, 0,
                        280944, 280950, 280945, 0,
                        280956, 280955, 280953, 0,
                        -- Paladin
                        280935, 280934, 280932, 0,
                        280929, 280928, 280926, 0,
                        280942, 280941, 280939, 0,
                        -- Warrior
                        280903, 280902, 280900, 0,
                        280909, 280908, 280906, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot = {
                        266153, 0,
                    },
                },
            },
        }),
        -- Onyxia
        [60030] = Ternary(IS_FOREVER, {
            Name = "Onyxia",
            ButtonName = "[40] Onyxia",
            NameShort = "Ony",
            Color = LootReserve.Constants.Colors.Size40Tiny,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Onyxia",
                    Loot = {
                        279033, 279032, 279031, 0,
                        279047, 278548, 278552, 278553, 278549, 0,
                        17078, 17064, 18205, 18813, 278550, 0,
                        17067, 228166, 278551, 228165, 17068, 17075, 228162, 0,
                        18705, 0,
                        18423, 18422, 0,
                        17966, 15410, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Set Pieces",
                    IndentType = 2,
                    Loot = {
                        -- Warlock
                        280887, 0,
                        -- Mage
                        280455, 0,
                        -- Priest
                        280924, 0,
                        280918, 0,
                        -- Druid
                        280998, 0,
                        280977, 0,
                        280992, 0,
                        280986, 0,
                        -- Rogue
                        280877, 0,
                        -- Hunter
                        280898, 0,
                        -- Shaman
                        280963, 0,
                        280951, 0,
                        280957, 0,
                        -- Paladin
                        280936, 0,
                        280930, 0,
                        280937, 0,
                        -- Warrior
                        280904, 0,
                        280910, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot = {
                        18403, 18404, 18406, 0,
                    },
                },
            },
        }),
        
        
        
        -- Season of Discovery
        
        [910] = Ternary(IS_SOD, {
            Name = "Blackfathom Deeps",
            ButtonName = "[10] Blackfathom Deeps",
            NameShort = "BFD",
            Color = LootReserve.Constants.Colors.Size10,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Baron Aquanis",
                    Loot =
                    {
                        211852, 209828, 209421, 204804, 209676, 0,
                        209423, 209825, 209422, 209677, 0,
                        209590, 204807, 0,
                    },
                },
                {
                    Name = "Ghamoo-Ra",
                    Loot =
                    {
                        209432, 209675, 209524, 209678, 209418, 209824, 0,
                        209523, 0,
                        209436, 209424, 209830, 0,
                    },
                },
                {
                    Name = "Lady Sarevess",
                    Loot =
                    {
                        211842, 209679, 211789, 209527, 209566, 211843, 0,
                        209680, 209565, 209823, 0,
                        209822, 209525, 209564, 209563, 0,
                    },
                },
                {
                    Name = "Gelihast",
                    Loot =
                    {
                        209683, 209671, 209669, 209670, 211507, 211509, 211508, 209569, 209572, 211510, 211512, 211511, 209568, 211505, 211504, 211506, 0,
                        209820, 209681, 209821, 0,
                        209570, 209571, 209573, 209559, 209567, 0,
                        211491, 0,
                    },
                },
                {
                    Name = "Lorgus Jett",
                    Loot =
                    {
                        209683, 209671, 209669, 209578, 211507, 211509, 211508, 211510, 211512, 211511, 209682, 211504, 211505, 209581, 211506, 0,
                        209576, 209575, 209574, 0,
                        209818, 209577, 209579, 209560, 0,
                    },
                },
                {
                    Name = "Twilight Lord Kelris",
                    Loot =
                    {
                        209667, 209672, 211455, 211507, 211510, 211512, 211511, 211505, 211504, 211506, 211457, 0,
                        209668, 209686, 209673, 209817, 209816, 0,
                        211458, 209694, 209561, 209674, 209688, 0,
                        211492, 0,
                    },
                },
                {
                    Name = "Aku'mai",
                    Loot =
                    {
                        209684, 209669, 209685, 211508, 209687, 211510, 211511, 209692, 209689, 209690, 211505, 0,
                        211456, 209691, 209580, 209688, 209534, 209562, 0,
                        209693, 211452, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Set Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        209683, 209671, 209669, 0,
                        211507, 211509, 211508, 0,
                        211510, 211512, 211511, 0,
                        211505, 211504, 211506, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        211450, 211451, 211449, 0,
                    },
                },
            },
        }),
        [920] = Ternary(IS_SOD, {
            Name = "Gnomeregan",
            ButtonName = "[10] Gnomeregan",
            NameShort = "Gnomer",
            Color = LootReserve.Constants.Colors.Size10,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Grubbis",
                    Loot =
                    {
                        213321, 213323, 213322, 213324, 213304, 213326, 213327, 213288, 213294, 0,
                        215437, 215435, 215436, 0,
                        213542, 213351, 0,
                        216490, 0,
                        213427, 0,
                    },
                },
                {
                    Name = "Viscous Fallout",
                    Loot =
                    {
                        213290, 213285, 213301, 213299, 213413, 213302, 0,
                        213307, 0,
                        213291, 213352, 213353, 213355, 0,
                        213289, 0,
                        213427, 0,
                    },
                },
                {
                    Name = "Electrocutioner 6000",
                    Loot =
                    {
                        217008, 217009, 217007, 0,
                        215377, 215379, 215378, 213300, 213298, 213414, 213319, 213279, 213418, 0,
                        213309, 213287, 0,
                        213560, 213286, 213354, 213293, 213559, 0,
                        216494, 0,
                        213427, 0,
                    },
                },
                {
                    Name = "Crowd Pummeler 9-60",
                    Loot =
                    {
                        213415, 213340, 213278, 213317, 213305, 0,
                        213412, 213295, 213442, 213408, 210741, 213292, 213419, 0,
                        215449, 0,
                        213427, 0,
                    },
                },
                {
                    Name = "The Mechanical Menagerie",
                    Loot =
                    {
                        217008, 217009, 217007, 0,
                        215377, 215379, 215378, 213318, 213303, 213280, 213320, 213325, 213417, 215380, 0,
                        213306, 213308, 0,
                        213297, 213410, 213296, 213411, 0,
                        213427, 0,
                    },
                },
                {
                    Name = "Mekgineer Thermaplugg",
                    Loot =
                    {
                        217350, 217351, 0,
                        217008, 217009, 217007, 0,
                        215377, 215379, 215378, 213281, 0,
                        213283, 213282, 213284, 215461, 213347, 213348, 213350, 213349, 213417, 0,
                        213409, 213416, 213356, 0,
                        216608, 13325, 0,
                        213427, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Set Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        213311, 213329, 213336, 0,
                        213310, 213328, 213337, 0,
                        213313, 213332, 213341, 0,
                        213312, 213331, 213342, 0,
                        213314, 213333, 213339, 0,
                        213315, 213334, 213338, 0,
                        213316, 213330, 213335, 0,
                        216485, 216486, 216484, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        213345, 213346, 213344, 213343, 0,
                    },
                },
            },
        }),
        [925] = Ternary(IS_SOD, {
            Name = "Temple of Atal'Hakkar",
            ButtonName = "[20] Temple of Atal'Hakkar",
            NameShort = "ST",
            Color = LootReserve.Constants.Colors.Size20,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Tokens",
                    Loot =
                    {
                        220637, 220636, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Atal'alarion",
                    Loot =
                    {
                        220537, 220527, 220529, 220511, 220554, 220539, 220561, 0,
                        220615, 0,
                        220580, 220602, 220567, 220568, 0,
                        220635, 0,
                        221312, 0,
                    },
                },
                {
                    Name = "Festering Rotslime",
                    Loot =
                    {
                        220565, 220546, 220518, 220550, 220545, 220538, 220552, 220542, 220540, 220541, 0,
                        220569, 220571, 0,
                        221484, 0,
                        221312, 0,
                    },
                },
                {
                    Name = "Atal'ai Defenders",
                    Loot =
                    {
                        220548, 220522, 220558, 220532, 220516, 220528, 220533, 220560, 220555, 0,
                        220611, 0,
                        220591, 220674, 220572, 0,
                        220638, 0,
                        221312, 0,
                    },
                },
                {
                    Name = "Dreamscythe and Weaver",
                    Loot =
                    {
                        220549, 220536, 220521, 220544, 220519, 220551, 0,
                        220609, 0,
                        220587, 220584, 220581, 220594, 220566, 0,
                        221312, 0,
                    },
                },
                {
                    Name = "Jammal'an and Ogom",
                    Loot =
                    {
                        220535, 220556, 220547, 220515, 0,
                        220623, 220624, 220625, 220605, 0,
                        220601, 220586, 220575, 220583, 220576, 220578, 0,
                        221312, 0,
                    },
                },
                {
                    Name = "Morphaz and Hazzas",
                    Loot =
                    {
                        220563, 220543, 220514, 220559, 220553, 220512, 0,
                        220606, 220607, 0,
                        220598, 220597, 220599, 220589, 220596, 220965, 0,
                        221312, 0,
                    },
                },
                {
                    Name = "Shade of Eranikus",
                    Loot =
                    {
                        220523, 220564, 0,
                        220622, 0,
                        220604, 220603, 220595, 220579, 220574, 220585, 220582, 220573, 220600, 0,
                        221312, 0,
                    },
                },
                {
                    Name = "Avatar of Hakkar",
                    Loot =
                    {
                        221346, 221363, 0,
                        220534, 220557, 220562, 220530, 0,
                        220608, 220634, 220632, 220633, 0,
                        220590, 220588, 220577, 220686, 0,
                        220620, 0,
                        221312, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Set Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        220783, 220781, 220784, 0, -- Nightmare Prophet's Garb
                        220680, 220679, 220681, 0, -- Malevolent Prophet's Vestments
                        220683, 220684, 220685, 0, -- Benevolent Prophet's Vestments
                        220672, 220673, 220675, 0, -- Lost Worshipper's Armor
                        220669, 220671, 220670, 0, -- Exiled Prophet's Raiment
                        220779, 220778, 220780, 0, -- Coagulate Bloodguard's Leathers
                        220676, 220678, 220677, 0, -- Blood Corrupted Leathers
                        220666, 220667, 220668, 0, -- Dread Hunter's Chain
                        220657, 220658, 220659, 0, -- Ostracized Berserk's Battlemail
                        220665, 220663, 220664, 0, -- Corrupted Spiritweaver's Mail
                        220660, 220661, 220662, 0, -- Shunned Devotee's Chainmail
                        220650, 220651, 220652, 0, -- Obsessed Prophet's Plate
                        220653, 220654, 220656, 0, -- Wailing Berserker's Plate Armor
                        220642, 220643, 220648, 0, -- Banished Martyr's Full Plate
                    },
                },
                { Separator = true },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        220628, 220626, 220627, 220629, 220630, 0,
                    },
                },
            },
        }),
        
        [930] = Ternary(IS_SOD, {
            Name = "Storm Cliffs",
            ButtonName = "[20] Storm Cliffs",
            NameShort = "Azuregos",
            Color = LootReserve.Constants.Colors.Size20Tiny,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Azuregos",
                    Loot =
                    {
                        228384, 228345, 228385, 228340, 0,
                        228389, 228383, 0,
                        228381, 228382, 228349, 228347, 0,
                        18704, 0,
                        11938, 0,
                    },
                },
            },
        }),
        [935] = Ternary(IS_SOD, {
            Name = "The Tainted Scar",
            ButtonName = "[20] The Tainted Scar",
            NameShort = "Kazzak",
            Color = LootReserve.Constants.Colors.Size20Tiny,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Lord Kazzak",
                    Loot =
                    {
                        228352, 228357, 228355, 228351, 228353, 0,
                        228359, 228354, 228360, 0,
                        228356, 228397, 0,
                        18665, 0,
                        11938, 0,
                    },
                },
            },
        }),
        [936] = Ternary(IS_SOD, {
            Name = "The Crystal Vale",
            ButtonName = "[20] The Crystal Vale",
            NameShort = "Thunderaan",
            Color = LootReserve.Constants.Colors.Size20Tiny,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Prince Thunderaan",
                    Loot =
                    {
                        231708, 231716, 231725, 0,
                        231782, 0,
                        231784, 231785, 231779, 231781, 231783, 0,
                        231387, 231753, 231777, 231817, 231815, 231823, 0,
                        232018, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 2 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        231078, 231097, 0,
                        231100, 231108, 0,
                        231171, 231161, 0,
                        231252, 231236, 231260, 231244, 0,
                        231045, 231053, 0,
                        231056, 231065, 0,
                        231216, 231200, 231224, 231208, 0,
                        231191, 231175, 231183, 0,
                        231032, 231024, 0,
                    },
                },
                {
                    Name = "Core Forged",
                    IndentType = 2,
                    Loot =
                    {
                        232232, 232240, 0,
                        232128, 232136, 0,
                        232168, 232176, 0,
                        232080, 232088, 232096, 232104, 0,
                        232184, 232192, 0,
                        232120, 232112, 0,
                        232200, 232208, 232216, 232224, 0,
                        232152, 232144, 232160, 0,
                        232248, 232256, 0,
                    },
                },
            },
        }),
        
        [938] = Ternary(IS_SOD, {
            Name = "Onyxia",
            ButtonName = "[20] Onyxia",
            NameShort = "Ony",
            Color = LootReserve.Constants.Colors.Size20Tiny,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Onyxia",
                    Loot =
                    ConcatenateIf({
                        18423, 18422, 0,
                        18705, 0,
                        17078, 228759, 228188, 228298, 228163, 18813, 0,
                        228955, 228166, 17068, 17075, 228162, 228165, 0,
                        228992, 0,
                        11938, 0,
                        15410, 0,
                    }, EXPANSION_PHASE >= 1.5, {21108, 0,}),
                },
                { Separator = true },
                {
                    Name = "Tokens",
                    Loot =
                    {
                        227532, 227537, 227535, 227531, 227533, 227530, 227534, 227536, 0,
                        227764, 227762, 227766, 227760, 227759, 227761, 227763, 227765, 0,
                        227755, 227752, 227758, 227750, 227756, 227751, 227754, 227757, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 1 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        226549, 226550, 226548, 226553, 226552, 226551, 226547, 226554, 0,
                        216922, 216925, 216924, 216920, 216921, 216919, 216923, 216918, 0,
                        -- Mage
                        226562, 226560, 226559, 226558, 226556, 226555, 226561, 226557, 0,
                        226564, 226566, 226563, 226567, 226569, 226570, 226565, 226568, 0,
                        -- Priest
                        226584, 226581, 226582, 226579, 226585, 226580, 226583, 226586, 0,
                        226573, 226576, 226575, 226578, 226572, 226577, 226574, 226571, 0,
                        -- Druid
                        226658, 226653, 226656, 226655, 226654, 226657, 226651, 226652, 0,
                        226647, 226644, 221785, 226649, 226648, 226650, 226646, 226645, 0,
                        226659, 226665, 226661, 226662, 226664, 226660, 226666, 226663, 0,
                        226670, 226674, 226675, 226668, 226669, 226667, 226671, 226673, 0,
                        -- Rogue
                        226446, 226444, 226447, 226442, 226441, 226440, 226445, 226443, 0,
                        226480, 226478, 226473, 226476, 226475, 226474, 226479, 226477, 0,
                        -- Hunter
                        226533, 226527, 226534, 226530, 226528, 226529, 226532, 226531, 0,
                        226536, 226543, 226535, 226541, 226540, 226542, 226537, 226538, 0,
                        -- Shaman
                        226622, 226624, 226619, 226626, 226621, 226625, 226623, 226620, 0,
                        226612, 226611, 226617, 226618, 226615, 226616, 226614, 226613, 0,
                        226638, 226640, 226635, 226642, 226637, 226641, 226639, 226636, 0,
                        226630, 226632, 226627, 226634, 226629, 226633, 226631, 226628, 0,
                        -- Paladin
                        226590, 226588, 226610, 226589, 226591, 226592, 226594, 226593, 0,
                        226599, 221783, 226602, 226596, 226600, 226597, 226598, 226601, 0,
                        226607, 226605, 226595, 226603, 226608, 226604, 226606, 226609, 0,
                        -- Warrior
                        226495, 226492, 226494, 226499, 226497, 226498, 226493, 226496, 0,
                        226488, 226491, 226489, 226484, 226486, 226485, 226490, 226487, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        228685, 228687, 228686, 0,
                    },
                },
            },
        }),
        [940] = Ternary(IS_SOD, {
            Name = "Molten Core",
            ButtonName = "[20] Molten Core",
            NameShort = "MC",
            Color = LootReserve.Constants.Colors.Size20,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Lucifron",
                    Loot =
                    {
                        227533, 227759, 227756, 0,
                        228239, 228244, 228245, 228246, 228285, 228127, 228240, 0,
                        228247, 228243, 228242, 0,
                        228262, 228263, 0,
                        16665, 0,
                    },
                },
                {
                    Name = "Magmadar",
                    Loot =
                    {
                        227534, 227763, 227754, 0,
                        228256, 228257, 228101, 228253, 228258, 228254, 228260, 228240, 0,
                        228255, 228261, 228249, 0,
                        228259, 228350, 228146, 228229, 228248, 228252, 0,
                    },
                },
                {
                    Name = "Gehennas",
                    Loot =
                    {
                        227536, 227765, 227757, 0,
                        228239, 228244, 228245, 228246, 228285, 228127, 228240, 0,
                        228243, 228242, 0,
                        228262, 228263, 0,
                    },
                },
                {
                    Name = "Garr",
                    Loot =
                    {
                        227532, 227764, 227755, 0,
                        228256, 228257, 228253, 228258, 228254, 228260, 228240, 0,
                        228255, 228261, 0,
                        228259, 228142, 228264, 228267, 228160, 228265, 228229, 228139, 228266, 0,
                        18564, 0,
                    },
                },
                {
                    Name = "Baron Geddon",
                    Loot =
                    {
                        227530, 227761, 227751, 0,
                        228256, 228257, 228253, 228258, 228254, 228260, 228240, 0,
                        228255, 228261, 228268, 0,
                        228259, 228142, 228160, 228229, 228139, 0,
                        18563, 0,
                    },
                },
                {
                    Name = "Shazzrah",
                    Loot =
                    {
                        227531, 227760, 227750, 0,
                        228239, 228244, 228245, 228246, 228285, 228127, 228240, 0,
                        228243, 228242, 0,
                        228262, 228263, 0,
                    },
                },
                {
                    Name = "Golemagg the Incinerator",
                    Loot =
                    {
                        227537, 227535, 227531, 227533, 227536, 0,
                        227762, 227766, 227760, 227759, 227765, 0,
                        227752, 227758, 227750, 227756, 227757, 0,
                        228256, 228257, 228253, 228258, 228254, 228260, 228240, 0,
                        228255, 228137, 228261, 228147, 0,
                        228259, 228269, 228271, 228270, 228229, 0,
                        17203, 0,
                    },
                },
                {
                    Name = "Sulfuron Harbinger",
                    Loot =
                    {
                        227537, 227535, 227531, 227533, 227530, 0,
                        227762, 227766, 227760, 227759, 227761, 0,
                        227752, 227758, 227750, 227756, 227751, 0,
                        228239, 228244, 228245, 228246, 228285, 228127, 228240, 0,
                        228242, 228243, 0,
                        228262, 228263, 228128, 228272, 228273, 0,
                    },
                },
                {
                    Name = "Majordomo Executus",
                    Loot =
                    {
                        18646, 18703, 228129, 0,
                        228282, 228281, 228283, 228279, 228284, 228275, 0,
                        228274, 228280, 228102, 0,
                        228277, 228278, 0,
                    },
                },
                {
                    Name = "Ragnaros",
                    Loot =
                    ConcatenateIf({
                        227728, 0,
                        228291, 228295, 0,
                        228289, 228287, 228100, 228290, 228292, 228286, 228297, 228293, 0,
                        228294, 228296, 228145, 228299, 228288, 0,
                        19017, 0,
                    }, EXPANSION_PHASE >= 1.5, {21110, 0,}),
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    ConcatenateIf({
                        17011, 17010, 11382, 17012, 0,
                    }, EXPANSION_PHASE >= 1.5, {20951, 0,}),
                },
                { Separator = true },
                {
                    Name = "Molten Heat",
                    Loot =
                    {
                        229376, 228517, 228922, 0,
                        228462, 229382, 0,
                        228506, 229372, 228511, 228701, 228508, 229374, 0,
                        229379, 229378, 229377, 0,
                        229380, 229381, 229373, 228463, 228459, 228461, 228460, 0,
                        228519, 0,
                        228702, 0,
                        
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        18265, 21371, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        18252, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        18264, 0,
                    },
                },
                {
                    Name = "Engineering",
                    IndentType = 1,
                    Loot =
                    {
                        228304, 18290, 0,
                        18291, 0,
                    },
                },
                {
                    Name = "Alchemy",
                    IndentType = 1,
                    Loot =
                    {
                        18257, 0,
                    },
                },
                {
                    Name = "Enchanting",
                    IndentType = 1,
                    Loot =
                    {
                        18259, 18260, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tokens",
                    IndentType = 2,
                    Loot =
                    {
                        227532, 227537, 227535, 227531, 227533, 227530, 227534, 227536, 0,
                        227764, 227762, 227766, 227760, 227759, 227761, 227763, 227765, 0,
                        227755, 227752, 227758, 227750, 227756, 227751, 227754, 227757, 0,
                    },
                },
                {
                    Name = "Tier 1 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        226549, 226550, 226548, 226553, 226552, 226551, 226547, 226554, 0,
                        216922, 216925, 216924, 216920, 216921, 216919, 216923, 216918, 0,
                        -- Mage
                        226562, 226560, 226559, 226558, 226556, 226555, 226561, 226557, 0,
                        226564, 226566, 226563, 226567, 226569, 226570, 226565, 226568, 0,
                        -- Priest
                        226584, 226581, 226582, 226579, 226585, 226580, 226583, 226586, 0,
                        226573, 226576, 226575, 226578, 226572, 226577, 226574, 226571, 0,
                        -- Druid
                        226658, 226653, 226656, 226655, 226654, 226657, 226651, 226652, 0,
                        226647, 226644, 221785, 226649, 226648, 226650, 226646, 226645, 0,
                        226659, 226665, 226661, 226662, 226664, 226660, 226666, 226663, 0,
                        226670, 226674, 226675, 226668, 226669, 226667, 226671, 226673, 0,
                        -- Rogue
                        226446, 226444, 226447, 226442, 226441, 226440, 226445, 226443, 0,
                        226480, 226478, 226473, 226476, 226475, 226474, 226479, 226477, 0,
                        -- Hunter
                        226533, 226527, 226534, 226530, 226528, 226529, 226532, 226531, 0,
                        226536, 226543, 226535, 226541, 226540, 226542, 226537, 226538, 0,
                        -- Shaman
                        226622, 226624, 226619, 226626, 226621, 226625, 226623, 226620, 0,
                        226612, 226611, 226617, 226618, 226615, 226616, 226614, 226613, 0,
                        226638, 226640, 226635, 226642, 226637, 226641, 226639, 226636, 0,
                        226630, 226632, 226627, 226634, 226629, 226633, 226631, 226628, 0,
                        -- Paladin
                        226590, 226588, 226610, 226589, 226591, 226592, 226594, 226593, 0,
                        226599, 221783, 226602, 226596, 226600, 226597, 226598, 226601, 0,
                        226607, 226605, 226595, 226603, 226608, 226604, 226606, 226609, 0,
                        -- Warrior
                        226495, 226492, 226494, 226499, 226497, 226498, 226493, 226496, 0,
                        226488, 226491, 226489, 226484, 226486, 226485, 226490, 226487, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        227683, 0,
                        228335, 228336, 0,
                        18714, 228334, 228332, 0,
                        228143, 0,
                    },
                },
            },
        }),
        
        [942] = Ternary(IS_SOD, {
            Name = "Blackwing Lair",
            ButtonName = "[20] Blackwing Lair",
            NameShort = "BWL",
            Color = LootReserve.Constants.Colors.Size20,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Razorgore the Untamed",
                    Loot =
                    {
                        231712, 231720, 231729, 0,
                        231722, 229352, 0,
                        230238, 230237, 0,
                        230240, 230239, 0,
                        230242, 230241, 0,
                    },
                },
                {
                    Name = "Vaelastrasz the Corrupt",
                    Loot =
                    {
                        231710, 231718, 231727, 0,
                        230904, 231378, 0,
                        230243, 230244, 0,
                        230849, 230843, 230848, 230246, 0,
                        230846, 230245, 0,
                        230248, 230247, 230845, 232357, 0,
                    },
                },
                {
                    Name = "Broodlord Lashlayer",
                    Loot =
                    ConcatenateIf({
                        231713, 231721, 231730, 0,
                        231882, 231995, 231452, 0,
                        230250, 230249, 0,
                        230252, 230251, 0,
                        230253, 230254, 0,
                    }, EXPANSION_PHASE >= 1.5, {20383, 0,}),
                },
                {
                    Name = "Firemaw",
                    Loot =
                    {
                        231710, 231718, 231727, 0,
                        230273, 230272, 0,
                        230275, 230274, 230279, 230255, 230278, 230256, 0,
                        230257, 230269, 230282, 230736, 230842, 230277, 0,
                        230270, 230847, 230276, 230844, 230271, 0,
                    },
                },
                {
                    Name = "Ebonroc",
                    Loot =
                    {
                        231711, 231719, 231728, 0,
                        230280, 0,
                        230723, 230725, 0,
                        230281, 0,
                        230271, 230726, 0,
                    },
                },
                {
                    Name = "Flamegor",
                    Loot =
                    {
                        230255, 230735, 230256, 0,
                        230257, 230733, 230269, 230282, 230734, 230842, 230736, 0,
                        230270, 230737, 230847, 230844, 230738, 0,
                    },
                },
                {
                    Name = "Chromaggus",
                    Loot =
                    {
                        231709, 231717, 231726, 0,
                        229906, 231814, 0,
                        230743, 230739, 230746, 230742, 230740, 230800, 230745, 230741, 0,
                        230744, 0,
                        230794, 230747, 230801, 230802, 0,
                    },
                },
                {
                    Name = "Nefarian",
                    Loot =
                    ConcatenateIf({
                        231714, 231723, 231731, 0,
                        19003, 19002, 0,
                        230812, 230805, 230806, 0,
                        230810, 230804, 230811, 231803, 230808, 0,
                        230813, 230838, 230818, 230837, 0,
                        11938, 0,
                    }, EXPANSION_PHASE >= 1.5, {21138, 0,}),
                },
                { Separator = true },
                {
                    Name = "Shared",
                    Loot =
                    {
                        231707, 231715, 231724, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        18562, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Shadowflame",
                    Loot =
                    {
                        232557, 232563, 232556, 0,
                        232552, 0,
                        232565, 232564, 232558, 232577, 232555, 232561, 232567, 0,
                        232559, 232551, 232550, 232566, 232576, 232562, 0,
                        232606, 232607, 232608, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tokens",
                    IndentType = 2,
                    Loot =
                    {
                        231711, 231709, 231714, 231707, 231712, 231710, 231713, 0,
                        231719, 231717, 231723, 231715, 231720, 231718, 231721, 0,
                        231728, 231726, 231731, 231724, 231729, 231727, 231730, 0,
                        231722, 230904, 229906, 231814, 229352, 231882, 231995, 231452, 231378, 0,
                    },
                },
                {
                    Name = "Tier 2 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        231074, 231077, 231076, 231079, 231073, 231075, 231072, 0,
                        231092, 231096, 231095, 231098, 231091, 231093, 231090, 0,
                        -- Mage
                        231103, 231106, 231105, 231107, 231102, 231104, 231101, 0,
                        231111, 231114, 231113, 231115, 231110, 231112, 231109, 0,
                        -- Priest
                        231167, 231170, 231169, 231172, 231166, 231168, 231165, 0,
                        231157, 231160, 231159, 231162, 231156, 231158, 231155, 0,
                        -- Druid
                        231249, 231251, 231246, 231253, 231248, 231250, 231247, 0,
                        231233, 231235, 231230, 231237, 231232, 231234, 231231, 0,
                        231257, 231259, 231254, 231261, 231256, 231258, 231255, 0,
                        231241, 231243, 231238, 231245, 231240, 231242, 231239, 0,
                        -- Rogue
                        231043, 231039, 231040, 231046, 231042, 231044, 231041, 0,
                        231051, 231047, 231048, 231054, 231050, 231052, 231049, 0,
                        -- Hunter
                        231059, 231057, 231062, 231055, 231060, 231058, 231061, 0,
                        231068, 231066, 231071, 231063, 231069, 231067, 231070, 0,
                        -- Shaman
                        231219, 231217, 231221, 231215, 231214, 231218, 231220, 0,
                        231203, 231201, 231205, 231199, 231198, 231202, 231204, 0,
                        231227, 231225, 231229, 231223, 231222, 231226, 231228, 0,
                        231211, 231209, 231213, 231207, 231206, 231210, 231212, 0,
                        -- Paladin
                        231194, 231192, 231197, 231190, 231195, 231193, 231196, 0,
                        231178, 231176, 231181, 231174, 231179, 231177, 231180, 0,
                        231186, 231184, 231187, 231182, 231188, 231185, 231189, 0,
                        -- Warrior
                        231035, 231033, 231038, 231031, 231036, 231034, 231037, 0,
                        231027, 231025, 231030, 231023, 231028, 231026, 231029, 0,
                    },
                },
                {
                    Name = "Core Forged",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        232235, 232233, 232238, 232231, 232236, 232234, 232237, 0,
                        232243, 232241, 232246, 232239, 232244, 232242, 232245, 0,
                        -- Mage
                        232131, 232129, 232134, 232127, 232132, 232130, 232133, 0,
                        232139, 232137, 232142, 232135, 232140, 232138, 232141, 0,
                        -- Priest
                        232171, 232169, 232174, 232167, 232172, 232170, 232173, 0,
                        232179, 232177, 232182, 232175, 232180, 232178, 232181, 0,
                        -- Druid
                        232083, 232081, 232086, 232079, 232084, 232082, 232085, 0,
                        232091, 232089, 232094, 232087, 232092, 232090, 232093, 0,
                        232099, 232097, 232102, 232095, 232100, 232098, 232101, 0,
                        232107, 232105, 232110, 232103, 232108, 232106, 232109, 0,
                        -- Rogue
                        232187, 232185, 232190, 232183, 232188, 232186, 232189, 0,
                        232195, 232193, 232198, 232191, 232196, 232194, 232197, 0,
                        -- Hunter
                        232123, 232121, 232126, 232119, 232124, 232122, 232125, 0,
                        232115, 232113, 232118, 232111, 232116, 232114, 232117, 0,
                        -- Shaman
                        232203, 232201, 232206, 232199, 232204, 232202, 232205, 0,
                        232211, 232209, 232214, 232207, 232212, 232210, 232213, 0,
                        232219, 232217, 232222, 232215, 232220, 232218, 232221, 0,
                        232227, 232225, 232230, 232223, 232228, 232226, 232229, 0,
                        -- Paladin
                        232155, 232153, 232158, 232151, 232156, 232154, 232157, 0,
                        232147, 232145, 232150, 232143, 232148, 232146, 232149, 0,
                        232163, 232161, 232166, 232159, 232164, 232162, 232165, 0,
                        -- Warrior
                        232251, 232249, 232254, 232247, 232252, 232250, 232253, 0,
                        232259, 232257, 232262, 232255, 232260, 232258, 232261, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        230840, 230839, 230841, 0,
                        229910, 0,
                        229971, 229972, 229909, 0,
                        231509, 0,
                        224281, 224282, 0,
                        224122, 0,
                        231754, 231755, 0,
                        231890, 224279, 0,
                        229806, 229749, 0,
                        224280, 0,
                    },
                },
            },
        }),
        [944] = Ternary(IS_SOD, {
            Name = "Zul'Gurub",
            ButtonName = "[10] Zul'Gurub",
            NameShort = "ZG",
            Color = LootReserve.Constants.Colors.Size10,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Tokens",
                    Loot =
                    {
                        19721, 19724, 19723, 19722, 19717, 19716, 19718, 19719, 19720, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "High Priestess Jeklik",
                    Loot =
                    {
                        230856, 230862, 230912, 230857, 230916, 230859, 230914, 230861, 0,
                        230854, 230913, 230915, 230855, 0,
                        230863, 230911, 232299, 0,
                    },
                },
                {
                    Name = "High Priest Venoxis",
                    Loot =
                    {
                        230856, 230862, 230866, 230857, 230864, 230859, 230861, 0,
                        230854, 230867, 232311, 230855, 0,
                        230865, 230863, 230868, 0,
                    },
                },
                {
                    Name = "High Priestess Mar'li",
                    Loot =
                    {
                        230917, 230856, 230862, 230857, 230919, 230859, 230861, 0,
                        230854, 230920, 230855, 230921, 230922, 0,
                        230863, 230918, 0,
                    },
                },
                {
                    Name = "Bloodlord Mandokir",
                    Loot =
                    {
                        231512, 0,
                        230997, 230994, 230995, 230996, 0,
                        231001, 231000, 230998, 230999, 0,
                        230993, 230992, 230991, 230989, 0,
                        19872, 0,
                    },
                },
                { Name = "Edge of Madness", Header = true },
                {
                    Name = "Gri'lek",
                    IndentType = 1,
                    Loot =
                    {
                        231513, 0,
                        231274, 231273, 0,
                    },
                },
                {
                    Name = "Hazza'rah",
                    IndentType = 1,
                    Loot =
                    {
                        231516, 0,
                        231276, 231275, 0,
                    },
                },
                {
                    Name = "Renataki",
                    IndentType = 1,
                    Loot =
                    {
                        231514, 0,
                        232309, 231277, 0,
                    },
                },
                {
                    Name = "Wushoolay",
                    IndentType = 1,
                    Loot =
                    {
                        231515, 0,
                        231279, 231278, 0,
                    },
                },
                {
                    Name = "High Priest Thekal",
                    Loot =
                    {
                        230923, 230856, 230927, 230862, 230857, 230928, 230859, 230926, 230861, 0,
                        230854, 230929, 230855, 0,
                        230863, 230930, 230925, 0,
                        19902, 0,
                    },
                },
                {
                    Name = "High Priestess Arlokk",
                    Loot =
                    {
                        230856, 230862, 230857, 230859, 230861, 230942, 0,
                        230854, 230855, 230943, 0,
                        230941, 230939, 230863, 230934, 0,
                        230944, 0,
                    },
                },
                {
                    Name = "Jin'do the Hexxer",
                    Loot =
                    {
                        231512, 0,
                        231013, 231011, 231006, 231009, 231008, 231007, 231010, 0,
                        231003, 231012, 0,
                        231005, 231004, 231002, 0,
                    },
                },
                {
                    Name = "Hakkar",
                    Loot =
                    {
                        19802, 0,
                        231305, 231303, 231299, 0,
                        231300, 231306, 231307, 0,
                        231308, 231296, 231301, 231309, 231293, 231315, 231302, 231289, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Gahz'ranka",
                    Loot =
                    {
                        231014, 0,
                        231271, 0,
                        231016, 231272, 0,
                        22739, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        20259, 20261, 20263, 0,
                        230858, 230860, 0,
                        20258, 19921, 19908, 0,
                        19707, 19708, 19709, 19710, 19711, 19712, 19713, 19714, 19715, 0,
                        19698, 19699, 19700, 19701, 19702, 19703, 19704, 19705, 19706, 0,
                        19727, 0,
                        19819, 19818, 19820, 19821, 19814, 19816, 19817, 19815, 19813, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Bloodied",
                    Loot =
                    {
                        231874, 232310, 231862, 231858, 231860, 231857, 0,
                        231871, 231865, 231859, 231850, 231863, 231866, 0,
                        231855, 231847, 231856, 231867, 0,
                        231876, 0,
                        231853, 231869, 0,
                        231875, 231851, 0,
                        231873, 231854, 231848, 231861, 231870, 231849, 231864, 231846, 0,
                        231872, 231868, 231852, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Set Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        231349, 231348, 231347, 0,
                        231325, 231327, 231326, 0,
                        231333, 231335, 231334, 0,
                        231317, 231319, 231318, 0,
                        231338, 231337, 231339, 0,
                        231321, 231323, 231322, 0,
                        231341, 231343, 231342, 0,
                        231329, 231331, 231330, 0,
                        231353, 231351, 231352, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        19950, 19949, 19948, 0,
                        231376, 231377, 0,
                        231383, 0,
                        231367, 231366, 0,
                        231355, 231354, 231357, 231358, 0,
                        231370, 231368, 0,
                        231359, 231384, 0,
                        231372, 231373, 231371, 231375, 0,
                        231364, 231363, 231362, 231361, 0,
                        231379, 231381, 0,
                    },
                },
            },
        }),
        
        [946] = Ternary(IS_SOD, {
            Name = "Nightmare Grove",
            ButtonName = "[20] Nightmare Grove",
            NameShort = "Dragons",
            Color = LootReserve.Constants.Colors.Size20Tiny,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Tokens",
                    Loot =
                    {
                        233371, 233368, 0,
                        233370, 233367, 0,
                        233369, 233365, 0,
                        231711, 231709, 231714, 231710, 0,
                        231719, 231717, 231723, 231718, 0,
                        231728, 231726, 231731, 231727, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Class trinkets",
                    Loot =
                    {
                        230238, 230243, 230280, 230244, 230250, 230237, 230273, 230272, 230249, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Shared",
                    Loot =
                    {
                        235049, 0,
                        234150, 234149, 234147, 234148, 234146, 0,
                        234151, 0,
                        234154, 234153, 234152, 0,
                        20381, 11938, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Emeriss (Duskwood)",
                    Loot =
                    {
                        234157, 234156, 0,
                        234158, 234160, 0,
                        234159, 0,
                    },
                },
                {
                    Name = "Lethon (Feralas)",
                    Loot =
                    {
                        234162, 234161, 234164, 234163, 234166, 234165, 0,
                    },
                },
                {
                    Name = "Taerar (Ashenvale)",
                    Loot =
                    {
                        234168, 234167, 234171, 0,
                        234169, 0,
                        234170, 0,
                    },
                },
                {
                    Name = "Ysondre (The Hinterlands)",
                    Loot =
                    {
                        234962, 234173, 234963, 234174, 0,
                        234175, 0,
                        234172, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        234250, 234251, 234249, 234244, 0,
                        234240, 234241, 234242, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        18252, 0,
                        234235, 0,
                        234236, 0,
                        234237, 234238, 234239, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        18264, 0,
                        235039, 0,
                        234429, 234227, 234224, 234226, 234225, 234223, 234228, 0,
                        234220, 234221, 234222, 0,
                    },
                },
                {
                    Name = "Engineering",
                    IndentType = 1,
                    Loot =
                    {
                        18291, 0,
                        234435, 235530, 234265, 0,
                        234264, 0,
                    },
                },
                {
                    Name = "Alchemy",
                    IndentType = 1,
                    Loot =
                    {
                        234253, 234252, 234256, 234255, 0,
                    },
                },
                {
                    Name = "Enchanting",
                    IndentType = 1,
                    Loot =
                    {
                        18259, 18260, 0,
                        20727, 20729, 20728, 233998, 233999, 20730, 20731, 20726, 0,
                        235526, 235528, 0,
                        233997, 0,
                        20735, 20734, 20736, 0,
                        234269, 234267, 234270, 234266, 234268, 0,
                        235139, 234277, 235140, 235141, 0,
                        235136, 235138, 234276, 235137, 0,
                        235135, 234275, 235134, 235133, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 2.5 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        233381, 233379, 233378, 233377, 0,
                        233669, 233671, 233672, 233673, 0,
                        -- Mage
                        233404, 233403, 233406, 233405, 0,
                        233676, 233677, 233674, 233675, 0,
                        -- Priest
                        233393, 233394, 233396, 233392, 0,
                        233682, 233681, 233679, 233683, 0,
                        -- Druid
                        233718, 233717, 233714, 233716, 0,
                        233709, 233713, 233710, 233712, 0,
                        233723, 233722, 233719, 233721, 0,
                        233412, 233413, 233416, 233414, 0,
                        -- Rogue
                        233388, 233387, 233390, 233391, 0,
                        233661, 233663, 233662, 233660, 0,
                        -- Hunter
                        233666, 233668, 233667, 233665, 0,
                        233410, 233409, 233408, 233407, 0,
                        -- Shaman
                        233705, 233707, 233708, 233706, 0,
                        233700, 233702, 233703, 233701, 0,
                        233385, 233383, 233382, 233384, 0,
                        233695, 233697, 233698, 233696, 0,
                        -- Paladin
                        233398, 233401, 233400, 233399, 0,
                        233687, 233684, 233685, 233686, 0,
                        233692, 233689, 233690, 233691, 0,
                        -- Warrior
                        233653, 233658, 233654, 233652, 0,
                        233375, 233376, 233374, 233372, 0,
                    },
                },
                {
                    Name = "Tier 2 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        231074, 231077, 231076, 231075, 0,
                        231092, 231096, 231095, 231093, 0,
                        -- Mage
                        231103, 231106, 231105, 231104, 0,
                        231111, 231114, 231113, 231112, 0,
                        -- Priest
                        231167, 231170, 231169, 231168, 0,
                        231157, 231160, 231159, 231158, 0,
                        -- Druid
                        231249, 231251, 231246, 231250, 0,
                        231233, 231235, 231230, 231234, 0,
                        231257, 231259, 231254, 231258, 0,
                        231241, 231243, 231238, 231242, 0,
                        -- Rogue
                        231043, 231039, 231040, 231044, 0,
                        231051, 231047, 231048, 231052, 0,
                        -- Hunter
                        231059, 231057, 231062, 231058, 0,
                        231068, 231066, 231071, 231067, 0,
                        -- Shaman
                        231219, 231217, 231221, 231218, 0,
                        231203, 231201, 231205, 231202, 0,
                        231227, 231225, 231229, 231226, 0,
                        231211, 231209, 231213, 231210, 0,
                        -- Paladin
                        231194, 231192, 231197, 231193, 0,
                        231178, 231176, 231181, 231177, 0,
                        231186, 231184, 231187, 231185, 0,
                        -- Warrior
                        231035, 231033, 231038, 231034, 0,
                        231027, 231025, 231030, 231026, 0,
                    },
                },
                {
                    Name = "Core Forged",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        232235, 232233, 232238, 232234, 0,
                        232243, 232241, 232246, 232242, 0,
                        -- Mage
                        232131, 232129, 232134, 232130, 0,
                        232139, 232137, 232142, 232138, 0,
                        -- Priest
                        232171, 232169, 232174, 232170, 0,
                        232179, 232177, 232182, 232178, 0,
                        -- Druid
                        232083, 232081, 232086, 232082, 0,
                        232091, 232089, 232094, 232090, 0,
                        232099, 232097, 232102, 232098, 0,
                        232107, 232105, 232110, 232106, 0,
                        -- Rogue
                        232187, 232185, 232190, 232186, 0,
                        232195, 232193, 232198, 232194, 0,
                        -- Hunter
                        232123, 232121, 232126, 232122, 0,
                        232115, 232113, 232118, 232114, 0,
                        -- Shaman
                        232203, 232201, 232206, 232202, 0,
                        232211, 232209, 232214, 232210, 0,
                        232219, 232217, 232222, 232218, 0,
                        232227, 232225, 232230, 232226, 0,
                        -- Paladin
                        232155, 232153, 232158, 232154, 0,
                        232147, 232145, 232150, 232146, 0,
                        232163, 232161, 232166, 232162, 0,
                        -- Warrior
                        232251, 232249, 232254, 232250, 0,
                        232259, 232257, 232262, 232258, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        234155, 0,
                    },
                },
            },
        }),
        
        [950] = Ternary(IS_SOD, {
            Name = "Ruins of Ahn'Qiraj",
            ButtonName = "[10] Ruins of Ahn'Qiraj",
            NameShort = "AQ10",
            Color = LootReserve.Constants.Colors.Size10,
            Expansion = 0,
            Children =
            Squish{
                { Separator = true },
                {
                    Name = "Kurinnaxx",
                    Loot =
                    {
                        20889, 20885, 20888, 20884, 0,
                        234062, 234064, 234066, 234065, 234063, 0,
                        234061, 234121, 0,
                    },
                },
                {
                    Name = "General Rajaxx",
                    Loot =
                    {
                        20889, 20885, 20888, 20884, 0,
                        234070, 234117, 234068, 234072, 234069, 234071, 0,
                        234116, 0,
                        234119, 234118, 234067, 0,
                    },
                },
                {
                    Name = "Moam",
                    Loot =
                    {
                        20884, 20888, 20890, 20886, 0,
                        234073, 234082, 234081, 234084, 234078, 234077, 234123, 234087, 234120, 234088, 234075, 0,
                        234080, 234079, 234083, 0,
                        234122, 234076, 0,
                    },
                },
                {
                    Name = "Buru the Gorger",
                    Loot =
                    {
                        20890, 20886, 20889, 20885, 20888, 20884, 0,
                        234093, 234094, 234091, 234090, 234095, 0,
                        234092, 0,
                        234089, 0,
                    },
                },
                {
                    Name = "Ayamiss the Hunter",
                    Loot =
                    {
                        20890, 20886, 20889, 20885, 20888, 20884, 0,
                        234100, 234099, 234102, 234098, 234075, 0,
                        234101, 0,
                        234097, 234096, 0,
                    },
                },
                {
                    Name = "Ossirian the Unscarred",
                    Loot =
                    {
                        20890, 20886, 20888, 20884, 0,
                        235048, 0,
                        234108, 234114, 234106, 234105, 234111, 234110, 234109, 234103, 234107, 0,
                        234113, 0,
                        234115, 234104, 234112, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Madness items",
                    Loot =
                    {
                        234614, 0,
                        235513, 235511, 235512, 235514, 0,
                    },
                },
                {
                    Name = "Void-Touched items",
                    IndentType = 2,
                    Loot =
                    {
                        235008, 0,
                        235013, 0,
                        235010, 0,
                        235012, 0,
                        235006, 0,
                        235007, 0,
                        235009, 0,
                        235011, 0,
                        235005, 0,
                        234998, 234992, 234995, 0,
                        235282, 0,
                        234996, 234994, 234989, 0,
                        234990, 0,
                        234993, 234991, 234997, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        22203, 22202, 0,
                    },
                },
                {
                    Name = "Scarabs",
                    IndentType = 1,
                    Loot =
                    {
                        20873, 20869, 20866, 20870, 20868, 20871, 20867, 20872, 0,
                        20864, 20861, 20863, 20862, 20859, 20865, 20860, 20858, 0,
                        21761, 21156, 0,
                    },
                },
                {
                    Name = "Class books",
                    Loot =
                    {
                        21281, 21283, 21282, 0,
                        21279, 21214, 21280, 0,
                        21284, 21287, 21285, 0,
                        21294, 21296, 21295, 0,
                        21300, 21303, 21302, 0,
                        21306, 21304, 21307, 0,
                        21291, 21292, 21293, 0,
                        21288, 21289, 21290, 0,
                        21298, 21299, 21297, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Enchanting",
                    IndentType = 1,
                    Loot =
                    {
                        233997, 0,
                        20727, 20729, 20728, 233998, 233999, 20730, 20731, 20726, 0,
                        235526, 235528, 0,
                        20735, 20734, 20736, 0,
                        234269, 234267, 234270, 234266, 234268, 0,
                        235139, 234277, 235140, 235141, 0,
                        235136, 235138, 234276, 235137, 0,
                        235135, 234275, 235134, 235133, 0,
                    },
                },
                {
                    Name = "Alchemy",
                    IndentType = 1,
                    Loot =
                    {
                        234253, 234252, 234256, 234255, 0,
                    },
                },
                {
                    Name = "Engineering",
                    IndentType = 1,
                    Loot =
                    {
                        234264, 0,
                        234435, 235530, 0,
                        234265, 0,
                    },
                },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        234250, 234251, 234249, 234244, 0,
                        234240, 234241, 234242, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        234235, 0,
                        234236, 0,
                        234237, 234238, 234239, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        234085, 0,
                        234429, 234227, 234224, 234226, 234225, 234223, 234228, 0,
                        234220, 234221, 234222, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tokens",
                    IndentType = 2,
                    Loot =
                    {
                        20890, 20886, 0,
                        20889, 20885, 0,
                        20888, 20884, 0,
                    },
                },
                {
                    Name = "Set Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        233438, 233440, 233439, 0,
                        233424, 233425, 233423, 0,
                        233430, 233431, 233429, 0,
                        233418, 233419, 233417, 0,
                        233432, 233434, 233433, 0,
                        233420, 233422, 233421, 0,
                        233436, 233437, 233435, 0,
                        233427, 233428, 233426, 0,
                        233441, 233443, 233442, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        234811, 234812, 234813, 234814, 0,
                    },
                },
            },
        }),
        [952] = Ternary(IS_SOD, {
            Name = "Temple of Ahn'Qiraj",
            ButtonName = "[20] Temple of Ahn'Qiraj",
            NameShort = "AQ40",
            Color = LootReserve.Constants.Colors.Size20,
            Expansion = 0,
            Children =
            Squish{
                { Separator = true },
                {
                    Name = "The Prophet Skeram",
                    Loot =
                    {
                        233644, 233645, 233505, 233506, 233518, 233496, 233517, 233516, 233514, 0,
                        233648, 233507, 233502, 233504, 233503, 0,
                        233515, 233509, 233643, 233647, 0,
                        235045, 235046, 0,
                    },
                },
                {
                    Name = "Bug Trio",
                    Loot =
                    {
                        233563, 233520, 233521, 233559, 233564, 233568, 233522, 233566, 233567, 233561, 233523, 233560, 0,
                        233519, 233562, 233569, 233524, 233565, 233570, 0,
                        233571, 0,
                        235045, 235046, 0,
                    },
                },
                {
                    Name = "Battleguard Sartura",
                    Loot =
                    {
                        233574, 233573, 233575, 233644, 233645, 233578, 233579, 233577, 233584, 235047, 233583, 233582, 0,
                        233648, 233572, 233580, 233649, 0,
                        233581, 233643, 233576, 233647, 0,
                        235045, 235046, 0,
                    },
                },
                {
                    Name = "Fankriss the Unyielding",
                    Loot =
                    {
                        233594, 233592, 233590, 233595, 233646, 233591, 233593, 0,
                        233589, 233587, 233588, 0,
                        233585, 233586, 233597, 233596, 0,
                        235045, 235046, 0,
                    },
                },
                {
                    Name = "Viscidus",
                    Loot =
                    {
                        233371, 233370, 233369, 0,
                        233604, 233598, 233603, 0,
                        233601, 233600, 0,
                        233599, 233602, 0,
                        235045, 235046, 0,
                    },
                },
                {
                    Name = "Princess Huhuran",
                    Loot =
                    {
                        233371, 233370, 233369, 0,
                        233607, 233608, 233610, 0,
                        233609, 233606, 0,
                        233605, 0,
                        235045, 235046, 0,
                    },
                },
                {
                    Name = "Twin Emperors",
                    Loot =
                    {
                        233368, 233367, 233365, 0,
                        233611, 233617, 233619, 233612, 233618, 233622, 233613, 233623, 233614, 0,
                        233620, 233615, 0,
                        233616, 233621, 0,
                        235045, 235046, 0,
                    },
                },
                {
                    Name = "Ouro",
                    Loot =
                    {
                        233368, 233367, 233365, 0,
                        233625, 233624, 0,
                        233628, 233627, 0,
                        233626, 233629, 0,
                        235045, 235046, 0,
                    },
                },
                {
                    Name = "C'Thun",
                    Loot =
                    {
                        233364, 233363, 233362, 0,
                        21221, 0,
                        233633, 233631, 233632, 233635, 233637, 0,
                        233630, 233641, 233638, 233639, 233642, 0,
                        233636, 233634, 233640, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Madness items",
                    Loot =
                    {
                        234614, 0,
                        233352, 233351, 233353, 233356, 233357, 0,
                    },
                },
                {
                    Name = "Void-Touched items",
                    IndentType = 2,
                    Loot =
                    {
                        234979, 234975, 235001, 234974, 234976, 0,
                        235014, 235000, 0,
                        234984, 235002, 234650, 234977, 235003, 234999, 0,
                        234978, 234986, 234985, 234981, 234987, 0,
                        234980, 235004, 234983, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        21218, 21324, 21323, 21321, 0,
                        22203, 22202, 0,
                    },
                },
                {
                    Name = "Scarabs",
                    IndentType = 1,
                    Loot =
                    {
                        20876, 20879, 20875, 20878, 20881, 20877, 20874, 20882, 0,
                        20864, 20861, 20863, 20862, 20859, 20865, 20860, 20858, 0,
                        21762, 21156, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        234250, 234251, 234249, 234244, 0,
                        234240, 234241, 234242, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        234235, 0,
                        234236, 0,
                        234237, 234238, 234239, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        235039, 0,
                        234429, 234227, 234224, 234226, 234225, 234223, 234228, 0,
                        234220, 234221, 234222, 0,
                    },
                },
                {
                    Name = "Engineering",
                    IndentType = 1,
                    Loot =
                    {
                        234264, 0,
                        234435, 235530, 0,
                        234265, 0,
                    },
                },
                {
                    Name = "Alchemy",
                    IndentType = 1,
                    Loot =
                    {
                        234253, 234252, 234256, 234255, 0,
                    },
                },
                {
                    Name = "Enchanting",
                    IndentType = 1,
                    Loot =
                    {
                        20727, 20729, 20728, 233998, 233999, 20730, 20731, 20726, 0,
                        235526, 235528, 0,
                        233997, 0,
                        20735, 20734, 20736, 0,
                        234269, 234267, 234270, 234266, 234268, 0,
                        235139, 234277, 235140, 235141, 0,
                        235136, 235138, 234276, 235137, 0,
                        235135, 234275, 235134, 235133, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tokens",
                    IndentType = 2,
                    Loot =
                    {
                        233371, 233368, 233364, 0,
                        233370, 233367, 233363, 0,
                        233369, 233365, 233362, 0,
                    },
                },
                {
                    Name = "Tier 2.5 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        233381, 233379, 233380, 233378, 233377, 0,
                        233669, 233671, 233670, 233672, 233673, 0,
                        -- Mage
                        233404, 233403, 233402, 233406, 233405, 0,
                        233676, 233677, 233678, 233674, 233675, 0,
                        -- Priest
                        233393, 233394, 233395, 233396, 233392, 0,
                        233682, 233681, 233680, 233679, 233683, 0,
                        -- Druid
                        233718, 233717, 233715, 233714, 233716, 0,
                        233709, 233713, 233711, 233710, 233712, 0,
                        233723, 233722, 233720, 233719, 233721, 0,
                        233412, 233413, 233415, 233416, 233414, 0,
                        -- Rogue
                        233388, 233387, 233389, 233390, 233391, 0,
                        233661, 233663, 233659, 233662, 233660, 0,
                        -- Hunter
                        233666, 233668, 233664, 233667, 233665, 0,
                        233410, 233409, 233411, 233408, 233407, 0,
                        -- Shaman
                        233705, 233707, 233704, 233708, 233706, 0,
                        233700, 233702, 233699, 233703, 233701, 0,
                        233385, 233383, 233386, 233382, 233384, 0,
                        233695, 233697, 233694, 233698, 233696, 0,
                        -- Paladin
                        233398, 233401, 233397, 233400, 233399, 0,
                        233687, 233684, 233688, 233685, 233686, 0,
                        233692, 233689, 233693, 233690, 233691, 0,
                        -- Warrior
                        233653, 233658, 233651, 233654, 233652, 0,
                        233375, 233376, 233373, 233374, 233372, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        234803, 234801, 234802, 0,
                        234808, 234809, 234810, 0,
                        234805, 234806, 234804, 234807, 0,
                    },
                },
            },
        }),
        
        [954] = Ternary(IS_SOD and EXPANSION_PHASE < 3.0, {
            Name = "Naxxramas",
            ButtonName = "[20] Naxxramas",
            NameShort = "Naxx",
            Color = LootReserve.Constants.Colors.Size20,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Anub'Rekhan",
                    Loot =
                    {
                        236245, 236235, 236247, 0,
                        236226, 236228, 236255, 0,
                        236259, 236256, 236258, 0,
                        236257, 0,
                        22726, 0,
                    },
                },
                {
                    Name = "Grand Widow Faerlina",
                    Loot =
                    {
                        236245, 236235, 236247, 0,
                        236262, 236260, 0,
                        236261, 236223, 0,
                        236264, 236263, 0,
                        22726, 0,
                    },
                },
                {
                    Name = "Maexxna",
                    Loot =
                    {
                        236243, 236233, 236250, 0,
                        236267, 0,
                        236266, 236268, 0,
                        236265, 236269, 0,
                        22726, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Noth the Plaguebringer",
                    Loot =
                    {
                        236244, 236232, 236252, 0,
                        236230, 236229, 0,
                        236273, 236272, 236274, 0,
                        236275, 236276, 236271, 236270, 0,
                        22726, 0,
                    },
                },
                {
                    Name = "Heigan the Unclean",
                    Loot =
                    {
                        236244, 236232, 236252, 0,
                        236279, 236281, 236280, 237275, 0,
                        236277, 0,
                        236219, 0,
                        22726, 0,
                    },
                },
                {
                    Name = "Loatheb",
                    Loot =
                    {
                        236246, 236238, 236253, 0,
                        236283, 236286, 236282, 0,
                        236284, 236285, 0,
                        22726, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Instructor Razuvious",
                    Loot =
                    {
                        236239, 236234, 236248, 0,
                        236220, 236309, 0,
                        236307, 236311, 0,
                        236310, 23004, 236312, 0,
                        22726, 0,
                    },
                },
                {
                    Name = "Gothik the Harvester",
                    Loot =
                    {
                        236239, 236234, 236248, 0,
                        236278, 236313, 236315, 236314, 236225, 236227, 0,
                        236316, 0,
                        22726, 0,
                    },
                },
                {
                    Name = "The Four Horsemen",
                    Loot =
                    {
                        236242, 236231, 236251, 0,
                        236319, 0,
                        236318, 236320, 0,
                        236321, 237512, 236322, 0,
                        22726, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Patchwerk",
                    Loot =
                    {
                        236240, 236237, 236254, 0,
                        236222, 0,
                        236289, 236291, 0,
                        236290, 236287, 236288, 0,
                        22726, 0,
                    },
                },
                {
                    Name = "Grobbulus",
                    Loot =
                    {
                        236240, 236237, 236254, 0,
                        236295, 236294, 0,
                        236292, 236297, 236221, 236293, 0,
                        22726, 0,
                    },
                },
                {
                    Name = "Gluth",
                    Loot =
                    {
                        236240, 236245, 236244, 236239, 0,
                        236237, 236235, 236232, 236234, 0,
                        236254, 236247, 236252, 236248, 0,
                        236298, 0,
                        236300, 0,
                        236301, 236299, 237577, 236296, 236224, 0,
                        22726, 0,
                    },
                },
                {
                    Name = "Thaddius",
                    Loot =
                    {
                        236241, 236236, 236249, 0,
                        236303, 236304, 0,
                        236302, 0,
                        236305, 236306, 0,
                        22726, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Sapphiron",
                    Loot =
                    {
                        236325, 236326, 236324, 236323, 0,
                        236327, 236331, 236329, 236333, 236334, 236337, 0,
                        236328, 236330, 236336, 236338, 236335, 0,
                    },
                },
                {
                    Name = "Kel'Thuzad",
                    Loot =
                    {
                        237381, 0,
                        236350, 0,
                        236345, 236342, 0,
                        236349, 236346, 236347, 236348, 236343, 236339, 236340, 236341, 236344, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        22376, 22373, 22374, 22375, 0,
                        237773, 236656, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Hard Mode 4",
                    Loot =
                    {
                        236663, 236664, 236665, 236662, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tokens",
                    IndentType = 2,
                    Loot =
                    {
                        237381, 0,
                        236241, 236240, 236242, 236245, 236243, 236244, 236246, 236239, 0,
                        236236, 236237, 236231, 236235, 236233, 236232, 236238, 236234, 0,
                        236249, 236254, 236251, 236247, 236250, 236252, 236253, 236248, 0,
                    },
                },
                {
                    Name = "Tier 3 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        236064, 236065, 236062, 236061, 236063, 236066, 236060, 236059, 236067, 0,
                        236072, 236070, 236076, 236068, 236073, 236069, 236071, 236075, 236074, 0,
                        -- Mage
                        236083, 236084, 236081, 236077, 236082, 236078, 236079, 236080, 236085, 0,
                        236091, 236089, 236095, 236087, 236092, 236088, 236090, 236094, 236093, 0,
                        -- Priest
                        236110, 236108, 236114, 236106, 236111, 236107, 236109, 236113, 236112, 0,
                        236103, 236102, 236097, 236100, 236104, 236098, 236101, 236099, 236105, 0,
                        -- Druid
                        236196, 236194, 236200, 236192, 236197, 236193, 236195, 236199, 236198, 0,
                        236182, 236189, 236186, 236183, 236184, 236187, 236188, 236185, 236190, 0,
                        236214, 236212, 236218, 236210, 236215, 236211, 236213, 236217, 236216, 0,
                        236205, 236203, 236209, 236201, 236206, 236202, 236204, 236208, 236207, 0,
                        -- Rogue
                        236025, 236026, 236023, 236030, 236028, 236029, 236024, 236027, 236031, 0,
                        236037, 236035, 236039, 236040, 236038, 236032, 236036, 236033, 236034, 0,
                        -- Hunter
                        236046, 236044, 236043, 236042, 236047, 236048, 236045, 236049, 236041, 0,
                        236054, 236052, 236058, 236050, 236055, 236051, 236053, 236057, 236056, 0,
                        -- Shaman
                        236155, 236153, 236159, 236151, 236156, 236152, 236154, 236158, 236157, 0,
                        236144, 236145, 236147, 236149, 236142, 236148, 236143, 236146, 236150, 0,
                        236174, 236172, 236179, 236170, 236175, 236171, 236173, 236177, 236176, 0,
                        236165, 236163, 236169, 236160, 236166, 236162, 236164, 236168, 236167, 0,
                        -- Paladin
                        236117, 236122, 236115, 236119, 236118, 236120, 236121, 236123, 236116, 0,
                        236128, 236126, 236132, 236124, 236129, 236125, 236127, 236131, 236130, 0,
                        236137, 236135, 236141, 236133, 236138, 236134, 236136, 236140, 236139, 0,
                        -- Warrior
                        236016, 236017, 236014, 236021, 236019, 236020, 236015, 236018, 236022, 0,
                        236007, 236008, 236005, 236012, 236010, 236011, 236006, 236009, 236013, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        236351, 236352, 0,
                    },
                },
            },
        }),
        
        [956] = Ternary(IS_SOD, {
            Name = "Scarlet Enclave",
            ButtonName = "[20] Scarlet Enclave",
            NameShort = "SE",
            Color = LootReserve.Constants.Colors.Size20,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Balnazzar",
                    Loot =
                    {
                        239719, 239759, 239722, 0,
                        242365, 0,
                        241176, 241171, 241184, 241152, 241179, 241157, 241178, 0,
                        241028, 0,
                        240839, 241017, 241018, 240922, 0,
                        239216, 0,
                    },
                },
                {
                    Name = "High Commander Beatrix",
                    Loot =
                    {
                        239718, 239760, 239756, 0,
                        241159, 241173, 241177, 241077, 241076, 241074, 241170, 0,
                        241068, 241026, 241027, 0,
                        240997, 0,
                        239694, 0,
                        239196, 239216, 0,
                    },
                },
                {
                    Name = "Solistrazsa",
                    Loot =
                    {
                        239714, 239707, 239729, 0,
                        242364, 0,
                        241168, 241180, 241163, 241186, 241166, 0,
                        241073, 241022, 241034, 0,
                        241002, 240174, 240850, 236317, 0,
                        239216, 0,
                    },
                },
                {
                    Name = "Alexei the Beast Lord",
                    Loot =
                    {
                        239710, 239706, 239726, 0,
                        241167, 241165, 241154, 241164, 241185, 241079, 241162, 241158, 0,
                        241038, 241069, 0,
                        240849, 240924, 0,
                        239216, 0,
                    },
                },
                {
                    Name = "Mason the Echo",
                    Loot =
                    {
                        239716, 239762, 239730, 0,
                        241183, 241181, 241182, 241187, 0,
                        241241, 242793, 241025, 241023, 241071, 241030, 0,
                        241011, 239060, 240925, 240843, 0,
                        239216, 0,
                    },
                },
                {
                    Name = "Reborn Council",
                    Loot =
                    {
                        239712, 239708, 239758, 239117, 0,
                        241153, 241175, 241075, 241174, 241080, 0,
                        241070, 0,
                        240998, 241003, 241008, 240853, 240854, 240919, 241015, 0,
                        237302, 0,
                        239216, 0,
                    },
                },
                {
                    Name = "Lilian Voss",
                    Loot =
                    {
                        239721, 239709, 239757, 239117, 0,
                        241078, 241156, 241160, 241161, 0,
                        241072, 241031, 241037, 0,
                        242436, 241004, 241012, 240844, 240923, 240842, 0,
                        239216, 0,
                    },
                },
                {
                    Name = "Caldoran",
                    Loot =
                    {
                        239715, 239761, 239731, 239117, 0,
                        239215, 0,
                        241172, 0,
                        241039, 241032, 241029, 241024, 0,
                        241001, 241006, 241021, 240852, 240851, 240921, 240920, 240841, 0,
                        239695, 0,
                        239216, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        238945, 0,
                        242425, 242426, 242428, 242430, 242431, 242433, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        238298, 238299, 238300, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        238306, 238307, 238308, 0,
                        238314, 238315, 238316, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        238322, 238323, 238324, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tokens",
                    IndentType = 2,
                    Loot =
                    {
                        239117, 0,
                        239714, 239712, 239715, 239719, 239716, 239718, 239721, 239710, 0,
                        239707, 239708, 239761, 239759, 239762, 239760, 239709, 239706, 0,
                        239729, 239758, 239731, 239722, 239730, 239756, 239757, 239726, 0,
                    },
                },
                {
                    Name = "Tier 3.5 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        240141, 240143, 240138, 240145, 240140, 240144, 240142, 240139, 0,
                        240148, 240150, 240146, 240152, 240147, 240151, 240149, 240153, 0,
                        -- Mage
                        240056, 240054, 240059, 240052, 240057, 240053, 240055, 240058, 0,
                        240048, 240046, 240051, 240044, 240049, 240045, 240047, 240050, 0,
                        -- Priest
                        239575, 239581, 239565, 239583, 239574, 239582, 239577, 239572, 0,
                        239585, 239586, 239591, 239588, 239584, 239590, 239587, 239589, 0,
                        -- Druid
                        240072, 240070, 240075, 240068, 240073, 240069, 240071, 240074, 0,
                        240088, 240086, 240091, 240084, 240089, 240085, 240087, 240090, 0,
                        240064, 240062, 240067, 240060, 240065, 240061, 240063, 240066, 0,
                        240080, 240078, 240083, 240076, 240081, 240077, 240079, 240082, 0,
                        -- Rogue
                        239560, 239559, 239562, 239555, 239557, 239556, 239561, 239558, 0,
                        239550, 239552, 239548, 239547, 239549, 239554, 239551, 239553, 0,
                        -- Hunter
                        239540, 239542, 239543, 239544, 239539, 239538, 239541, 239537, 0,
                        239532, 239534, 239529, 239536, 239531, 239535, 239533, 239530, 0,
                        -- Shaman
                        240123, 240125, 240109, 240127, 240122, 240126, 240124, 240110, 0,
                        240096, 240098, 240092, 240100, 240095, 240099, 240097, 240093, 0,
                        240131, 240135, 240128, 240137, 240130, 240136, 240134, 240129, 0,
                        240104, 240106, 240101, 240108, 240103, 240107, 240105, 240102, 0,
                        -- Paladin
                        240040, 240021, 240039, 240042, 240041, 240043, 240020, 240022, 0,
                        240027, 240025, 240030, 240023, 240028, 240024, 240026, 240029, 0,
                        240035, 240033, 240038, 240031, 240036, 240032, 240034, 240037, 0,
                        -- Warrior
                        239517, 239516, 239519, 239512, 239514, 239513, 239518, 239515, 0,
                        239525, 239524, 239527, 239520, 239522, 239521, 239526, 239523, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        239301, 0,
                        240837, 0,
                        241020, 0,
                        238961, 244460, 0,
                        242315, 242314, 242317, 242316, 0,
                    },
                },
            },
        }),
        
        
        -- Classic
        
        [1005] = Ternary(not IS_FOREVER and not IS_SOD, {
            Name = "World Bosses",
            ButtonName = "[40] World Bosses",
            NameShort = "Wboss",
            Color = LootReserve.Constants.Colors.Size40Tiny,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Azuregos",
                    Loot =
                    {
                        18545, 19131, 19132, 18547, 0,
                        18208, 18541, 0,
                        19130, 17070, 18202, 18542, 0,
                        18704, 0,
                        11938, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Lord Kazzak",
                    Loot =
                    {
                        19133, 19135, 19134, 18544, 18546, 0,
                        18543, 17111, 18204, 0,
                        17113, 17112, 0,
                        18665, 0,
                        11938, 0,
                    },
                },
                { Separator = true },
                { Name = "Dragons of Nightmare", Header = true },
                {
                    Name = "Emeriss",
                    IndentType = 1,
                    Loot =
                    {
                        20644, 0,
                        20618, 20623, 20615, 20621, 20617, 20616, 20619, 0,
                        20622, 20624, 20579, 0,
                        20582, 20581, 20580, 20599, 0,
                        11938, 0,
                    },
                },
                {
                    Name = "Lethon",
                    IndentType = 1,
                    Loot =
                    {
                        20644, 0,
                        20618, 20625, 20626, 20628, 20627, 20615, 20617, 20630, 20616, 20619, 0,
                        20579, 0,
                        20582, 20581, 20580, 0,
                        11938, 0,
                    },
                },
                {
                    Name = "Taerar",
                    IndentType = 1,
                    Loot =
                    {
                        20644, 0,
                        20618, 20631, 20634, 20633, 20615, 20617, 20616, 20619, 0,
                        20632, 20579, 0,
                        20582, 20581, 20580, 20577, 0,
                        11938, 0,
                    },
                },
                {
                    Name = "Ysondre",
                    IndentType = 1,
                    Loot =
                    {
                        20644, 0,
                        20618, 20635, 20615, 20638, 20617, 20639, 20637, 20616, 20619, 0,
                        20636, 20579, 0,
                        20582, 20581, 20580, 20578, 0,
                        11938, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        20600, 0,
                    },
                },
            },
        }),
        [1020] = Ternary(not IS_FOREVER and not IS_SOD, {
            Sort = 1009,
            Name = "Onyxia",
            ButtonName = "[40] Onyxia",
            NameShort = Ternary(EXPANSION_PHASE >= 3.3, "Ony 40", "Ony"),
            Color = LootReserve.Constants.Colors.Size40Tiny,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Onyxia",
                    Loot =
                    ConcatenateIf({
                        16914, 16929, 16921, 16908, 16900, 16939, 16947, 16955, 16963, 0,
                        18705, 0,
                        18423, 18422, 0,
                        17078, 17064, 18813, 18205, 0,
                        17067, 17068, 17075, 0,
                        17966, 11938, 0,
                        15410, 0,
                    }, EXPANSION_PHASE >= 1.5, {21108, 0,}),
                },
                { Separator = true },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        18404, 18403, 18406, 0,
                    },
                },
            },
        }),
        [1010] = Ternary(not IS_FOREVER and not IS_SOD, {
            Name = "Molten Core",
            ButtonName = "[40] Molten Core",
            NameShort = "MC",
            Color = LootReserve.Constants.Colors.Size40,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Lucifron",
                    Loot =
                    {
                        16800, 16805, 16829, 16837, 16859, 16863, 0,
                        19145, 18872, 18875, 19146, 18870, 18861, 0,
                        17109, 19147, 18879, 0,
                        18878, 17077, 0,
                        16665, 0,
                    },
                },
                {
                    Name = "Magmadar",
                    Loot =
                    {
                        16796, 16810, 16814, 16822, 16835, 16847, 16843, 16855, 16867, 0,
                        19136, 18823, 19144, 18829, 18824, 19143, 18861, 0,
                        18820, 18821, 17065, 0,
                        19142, 18203, 18822, 17073, 17069, 0,
                    },
                },
                {
                    Name = "Gehennas",
                    Loot =
                    {
                        16812, 16826, 16849, 16839, 16860, 16862, 0,
                        19145, 18872, 18875, 19146, 18870, 18861, 0,
                        19147, 18879, 0,
                        18878, 17077, 0,
                    },
                },
                {
                    Name = "Garr",
                    Loot =
                    {
                        18564, 0,
                        16795, 16808, 16813, 16821, 16834, 16846, 16842, 16854, 16866, 0,
                        19136, 18823, 19144, 18829, 18824, 19143, 18861, 0,
                        18820, 18821, 0,
                        19142, 17105, 17071, 18832, 18822, 17066, 0,
                    },
                },
                {
                    Name = "Baron Geddon",
                    Loot =
                    {
                        18563, 0,
                        16797, 16807, 16836, 16844, 16856, 0,
                        19136, 18823, 19144, 18829, 18824, 19143, 18861, 0,
                        18820, 18821, 17110, 0,
                        19142, 18822, 0,
                    },
                },
                {
                    Name = "Shazzrah",
                    Loot =
                    {
                        16801, 16803, 16811, 16824, 16831, 16852, 0,
                        19145, 18872, 18875, 19146, 18870, 18861, 0,
                        19147, 18879, 0,
                        18878, 17077, 0,
                    },
                },
                {
                    Name = "Golemagg the Incinerator",
                    Loot =
                    {
                        16798, 16809, 16815, 16820, 16833, 16845, 16841, 16853, 16865, 0,
                        19136, 18823, 19144, 18829, 18824, 19143, 18861, 0,
                        18820, 18821, 0,
                        19142, 17103, 18842, 17072, 18822, 0,
                        17203, 0,
                    },
                },
                {
                    Name = "Sulfuron Harbinger",
                    Loot =
                    {
                        16816, 16823, 16848, 16868, 0,
                        19145, 18872, 18875, 19146, 18870, 18861, 0,
                        18879, 19147, 0,
                        18878, 17077, 17074, 17223, 0,
                    },
                },
                {
                    Name = "Majordomo Executus",
                    Loot =
                    {
                        18646, 18703, 0,
                        18809, 18808, 18810, 19139, 18812, 18806, 0,
                        18811, 19140, 0,
                        18805, 18803, 0,
                    },
                },
                {
                    Name = "Ragnaros",
                    Loot =
                    ConcatenateIf({
                        17204, 0,
                        16915, 16930, 16922, 16909, 16901, 16938, 16946, 16954, 16962, 0,
                        18817, 19137, 0,
                        18814, 19138, 17102, 17107, 17063, 17082, 18815, 0,
                        17106, 18816, 17104, 17076, 0,
                        19017, 0,
                    }, EXPANSION_PHASE >= 1.5, {21110, 0,}),
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    ConcatenateIf({
                        16802, 16806, 16817, 16827, 16828, 16851, 16838, 16858, 16864, 0,
                        16799, 16804, 16819, 16825, 16830, 16850, 16840, 16857, 16861, 0,
                        17011, 17010, 11382, 17012, 0,
                    }, EXPANSION_PHASE >= 1.5, {20951, 0,}),
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        18265, 21371, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        18252, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        18264, 0,
                    },
                },
                {
                    Name = "Engineering",
                    IndentType = 1,
                    Loot =
                    {
                        18292, 18291, 18290, 0,
                    },
                },
                {
                    Name = "Alchemy",
                    IndentType = 1,
                    Loot =
                    {
                        18257, 0,
                    },
                },
                {
                    Name = "Enchanting",
                    IndentType = 1,
                    Loot =
                    {
                        18259, 18260, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 1 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        16808, 16807, 16809, 16804, 16805, 16806, 16810, 16803, 0,
                        16795, 16797, 16798, 16799, 16801, 16802, 16796, 16800, 0,
                        16813, 16816, 16815, 16819, 16812, 16817, 16814, 16811, 0,
                        16821, 16823, 16820, 16825, 16826, 16827, 16822, 16824, 0,
                        16834, 16836, 16833, 16830, 16831, 16828, 16835, 16829, 0,
                        16846, 16848, 16845, 16850, 16852, 16851, 16847, 16849, 0,
                        16842, 16844, 16841, 16840, 16839, 16838, 16843, 16837, 0,
                        16866, 16868, 16865, 16861, 16863, 16864, 16867, 16862, 0,
                        16854, 16856, 16853, 16857, 16860, 16858, 16855, 16859, 0,
                    },
                },
                {
                    Name = "Tier 2 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        16915, 16930, 16922, 16909, 16901, 16938, 16946, 16954, 16962, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        17182, 0,
                        18608, 18609, 0,
                        18714, 18713, 18715, 0,
                    },
                },
            },
        }),
        [1030] = Ternary(not IS_FOREVER and not IS_SOD, {
            Name = "Blackwing Lair",
            ButtonName = "[40] Blackwing Lair",
            NameShort = "BWL",
            Color = LootReserve.Constants.Colors.Size40,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Razorgore the Untamed",
                    Loot =
                    {
                        16918, 16934, 16926, 16911, 16904, 16935, 16943, 16951, 16959, 0,
                        19337, 19336, 0,
                        19370, 19369, 0,
                        19334, 19335, 0,
                    },
                },
                {
                    Name = "Vaelastrasz the Corrupt",
                    Loot =
                    {
                        16818, 16933, 16925, 16910, 16903, 16936, 16944, 16952, 16960, 0,
                        19339, 19340, 0,
                        19372, 0,
                        19371, 0,
                        19348, 19346, 0,
                    },
                },
                {
                    Name = "Broodlord Lashlayer",
                    Loot =
                    ConcatenateIf({
                        16912, 16927, 16919, 16906, 16898, 16941, 16949, 16957, 16965, 0,
                        19342, 19341, 0,
                        19374, 19373, 0,
                        19350, 19351, 0,
                    }, EXPANSION_PHASE >= 1.5, {20383, 0,}),
                },
                {
                    Name = "Firemaw",
                    Loot =
                    {
                        16913, 16928, 16920, 16907, 16899, 16940, 16948, 16956, 16964, 0,
                        19344, 19343, 0,
                        19400, 19399, 19401, 19396, 19402, 19394, 0,
                        19397, 19395, 19398, 0,
                        19355, 19365, 19353, 0,
                    },
                },
                {
                    Name = "Ebonroc",
                    Loot =
                    {
                        16913, 16928, 16920, 16907, 16899, 16940, 16948, 16956, 16964, 0,
                        19345, 0,
                        19407, 19405, 19396, 19394, 0,
                        19403, 19397, 19395, 19406, 0,
                        19355, 19353, 19368, 0,
                    },
                },
                {
                    Name = "Flamegor",
                    Loot =
                    {
                        16913, 16928, 16920, 16907, 16899, 16940, 16948, 16956, 16964, 0,
                        19430, 19396, 19433, 19394, 0,
                        19397, 19432, 19395, 19431, 0,
                        19355, 19367, 19357, 19353, 0,
                    },
                },
                {
                    Name = "Chromaggus",
                    Loot =
                    {
                        16932, 16924, 16917, 16832, 16902, 16937, 16945, 16953, 16961, 0,
                        19391, 19388, 19385, 19390, 19389, 19393, 19392, 19387, 0,
                        19386, 0,
                        19347, 19352, 19361, 19349, 0,
                    },
                },
                {
                    Name = "Nefarian",
                    Loot =
                    ConcatenateIf(Squish({
                        Ternary(EXPANSION_PHASE >= 3.0, 16914),
                        Ternary(EXPANSION_PHASE >= 3.0, 16929),
                        Ternary(EXPANSION_PHASE >= 3.0, 16921),
                        Ternary(EXPANSION_PHASE >= 3.0, 16908),
                        Ternary(EXPANSION_PHASE >= 3.0, 16900),
                        Ternary(EXPANSION_PHASE >= 3.0, 16939),
                        Ternary(EXPANSION_PHASE >= 3.0, 16947),
                        Ternary(EXPANSION_PHASE >= 3.0, 16955),
                        Ternary(EXPANSION_PHASE >= 3.0, 16963),
                        Ternary(EXPANSION_PHASE >= 3.0,     0),
                        16916, 16931, 16923, 16905, 16897, 16942, 16950, 16958, 16966, 0,
                        19003, 19002, 0,
                        19375, 19381, 19380, 0,
                        19379, 19378, 19382, 19377, 19376, 0,
                        19356, 19360, 19364, 19363, 0,
                        11938, 0,
                    }), EXPANSION_PHASE >= 1.5, {21138, 0,}),
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        19438, 19437, 19439, 0,
                        19434, 19436, 0,
                        19435, 19362, 19358, 19354, 0,
                        18562, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 2 Pieces",
                    IndentType = 2,
                    Loot =
                    Squish{
                        Ternary(EXPANSION_PHASE >= 3.0, 16929), 16932, 16931, 16934, 16928, 16933, 16927, 0,
                        Ternary(EXPANSION_PHASE >= 3.0, 16914), 16917, 16916, 16918, 16913, 16818, 16912, 0,
                        Ternary(EXPANSION_PHASE >= 3.0, 16921), 16924, 16923, 16926, 16920, 16925, 16919, 0,
                        Ternary(EXPANSION_PHASE >= 3.0, 16908), 16832, 16905, 16911, 16907, 16910, 16906, 0,
                        Ternary(EXPANSION_PHASE >= 3.0, 16900), 16902, 16897, 16904, 16899, 16903, 16898, 0,
                        Ternary(EXPANSION_PHASE >= 3.0, 16939), 16937, 16942, 16935, 16940, 16936, 16941, 0,
                        Ternary(EXPANSION_PHASE >= 3.0, 16947), 16945, 16950, 16943, 16948, 16944, 16949, 0,
                        Ternary(EXPANSION_PHASE >= 3.0, 16963), 16961, 16966, 16959, 16964, 16960, 16965, 0,
                        Ternary(EXPANSION_PHASE >= 3.0, 16955), 16953, 16958, 16951, 16956, 16952, 16957, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        19383, 19384, 19366, 0,
                    },
                },
            },
        }),
        [1040] = Ternary(not IS_FOREVER and EXPANSION_PHASE < 4.0 and not IS_SOD, {
            Name = "Zul'Gurub",
            ButtonName = "[20] Zul'Gurub",
            NameShort = "ZG",
            Color = LootReserve.Constants.Colors.Size20,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "High Priestess Jeklik",
                    Loot =
                    {
                        19721, 19724, 19723, 19722, 19717, 19716, 19718, 19719, 19720, 0,
                        22716, 22720, 19928, 22718, 20262, 22715, 20265, 22714, 0,
                        22721, 19923, 19920, 22722, 0,
                        22713, 19918, 19915, 0,
                    },
                },
                {
                    Name = "High Priest Venoxis",
                    Loot =
                    {
                        19721, 19724, 19723, 19722, 19717, 19716, 19718, 19719, 19720, 0,
                        22716, 22720, 19906, 22718, 19904, 22715, 22714, 0,
                        22721, 19905, 19907, 22722, 0,
                        19903, 22713, 19900, 0,
                    },
                },
                {
                    Name = "High Priestess Mar'li",
                    Loot =
                    {
                        19721, 19724, 19723, 19722, 19717, 19716, 19718, 19719, 19720, 0,
                        20032, 22716, 22720, 22718, 19919, 22715, 22714, 0,
                        22721, 19930, 22722, 19925, 19871, 0,
                        22713, 19927, 0,
                    },
                },
                {
                    Name = "Bloodlord Mandokir",
                    Loot =
                    {
                        19721, 19724, 19723, 19722, 19717, 19716, 19718, 19719, 19720, 0,
                        22637, 0,
                        19895, 19877, 19869, 19878, 0,
                        19893, 19863, 19870, 19873, 0,
                        20038, 19866, 19874, 19867, 0,
                        19872, 0,
                    },
                },
                { Name = "Edge of Madness", Header = true },
                {
                    Name = "Gri'lek",
                    IndentType = 1,
                    Loot =
                    {
                        19939, 0,
                        19961, 19962, 0,
                    },
                },
                {
                    Name = "Hazza'rah",
                    IndentType = 1,
                    Loot =
                    {
                        19942, 0,
                        19967, 19968, 0,
                    },
                },
                {
                    Name = "Renataki",
                    IndentType = 1,
                    Loot =
                    {
                        19940, 0,
                        19964, 19963, 0,
                    },
                },
                {
                    Name = "Wushoolay",
                    IndentType = 1,
                    Loot =
                    {
                        19941, 0,
                        19965, 19993, 0,
                    },
                },
                {
                    Name = "High Priest Thekal",
                    Loot =
                    {
                        19721, 19724, 19723, 19722, 19717, 19716, 19718, 19719, 19720, 0,
                        19897, 22716, 19899, 22720, 22718, 20260, 22715, 20266, 22714, 0,
                        22721, 19898, 22722, 0,
                        22713, 19901, 19896, 0,
                        19902, 0,
                    },
                },
                {
                    Name = "High Priestess Arlokk",
                    Loot =
                    {
                        19721, 19724, 19723, 19722, 19717, 19716, 19718, 19719, 19720, 0,
                        22716, 22720, 22718, 22715, 22714, 19913, 0,
                        22721, 22722, 19912, 0,
                        19922, 19909, 22713, 19910, 0,
                        19914, 0,
                    },
                },
                {
                    Name = "Jin'do the Hexxer",
                    Loot =
                    {
                        19721, 19724, 19723, 19722, 19717, 19716, 19718, 19719, 19720, 0,
                        22637, 0,
                        19886, 19929, 19892, 19889, 19887, 19875, 19894, 0,
                        19885, 19888, 0,
                        19891, 19884, 19890, 0,
                    },
                },
                {
                    Name = "Hakkar",
                    Loot =
                    {
                        19802, 0,
                        20257, 20264, 19855, 0,
                        19857, 19876, 19856, 0,
                        19861, 19864, 19859, 19865, 19866, 19852, 19854, 19853, 19862, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Gahz'ranka",
                    Loot =
                    {
                        19945, 0,
                        19947, 0,
                        19944, 19946, 0,
                        22739, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        20259, 20261, 20263, 0,
                        22711, 22712, 0,
                        20258, 19921, 19908, 0,
                        19707, 19708, 19709, 19710, 19711, 19712, 19713, 19714, 19715, 0,
                        19698, 19699, 19700, 19701, 19702, 19703, 19704, 19705, 19706, 0,
                        19727, 0,
                        19819, 19818, 19820, 19821, 19814, 19816, 19817, 19815, 19813, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Set Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        19849, 20033, 19848, 0,
                        19845, 20034, 19846, 0,
                        19841, 19843, 19842, 0,
                        19838, 19840, 19839, 0,
                        19835, 19834, 19836, 0,
                        19831, 19833, 19832, 0,
                        19828, 19830, 19829, 0,
                        19825, 19827, 19826, 0,
                        19822, 19824, 19823, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        19950, 19949, 19948, 0,
                        19788, 19787, 19789, 19790, 19784, 19785, 19786, 19783, 19782, 0,
                    },
                },
            },
        }),
        [1050] = Ternary(not IS_FOREVER and not IS_SOD, {
            Name = "Ruins of Ahn'Qiraj",
            ButtonName = "[20] Ruins of Ahn'Qiraj",
            NameShort = "AQ20",
            Color = LootReserve.Constants.Colors.Size20,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Kurinnaxx",
                    Loot =
                    {
                        20889, 20885, 20888, 20884, 0,
                        21499, 21500, 21501, 21502, 21503, 0,
                        21498, 0,
                    },
                },
                {
                    Name = "General Rajaxx",
                    Loot =
                    {
                        20889, 20885, 20888, 20884, 0,
                        21496, 21810, 21493, 21494, 21497, 21495, 0,
                        21809, 0,
                        21806, 21492, 0,
                    },
                },
                {
                    Name = "Moam",
                    Loot =
                    {
                        20884, 20888, 20890, 20886, 0,
                        21472, 21468, 21469, 21455, 21474, 21467, 21476, 21475, 21479, 0,
                        21473, 21470, 21477, 0,
                        21471, 0,
                    },
                },
                {
                    Name = "Buru the Gorger",
                    Loot =
                    {
                        20890, 20886, 20889, 20885, 20888, 20884, 0,
                        21489, 21491, 21487, 21486, 21490, 0,
                        21488, 0,
                        21485, 0,
                    },
                },
                {
                    Name = "Ayamiss the Hunter",
                    Loot =
                    {
                        20890, 20886, 20889, 20885, 20888, 20884, 0,
                        21484, 21482, 21480, 21481, 21479, 0,
                        21483, 0,
                        21466, 21478, 0,
                    },
                },
                {
                    Name = "Ossirian the Unscarred",
                    Loot =
                    {
                        20890, 20886, 20888, 20884, 0,
                        21220, 0,
                        21461, 21464, 21462, 21458, 21454, 21463, 21453, 21457, 21460, 0,
                        21456, 0,
                        21452, 21459, 21715, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        21804, 21803, 21805, 0,
                        21802, 21801, 21800, 0,
                        22203, 22202, 0,
                    },
                },
                {
                    Name = "Scarabs",
                    IndentType = 1,
                    Loot =
                    {
                        20873, 20869, 20866, 20870, 20868, 20871, 20867, 20872, 0,
                        20864, 20861, 20863, 20862, 20859, 20865, 20860, 20858, 0,
                        21761, 21156, 0,
                    },
                },
                {
                    Name = "Class books",
                    Loot =
                    {
                        21281, 21283, 21282, 0,
                        21279, 21214, 21280, 0,
                        21284, 21287, 21285, 0,
                        21294, 21296, 21295, 0,
                        21300, 21303, 21302, 0,
                        21306, 21304, 21307, 0,
                        21291, 21292, 21293, 0,
                        21288, 21289, 21290, 0,
                        21298, 21299, 21297, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Enchanting",
                    IndentType = 1,
                    Loot =
                    {
                        20727, 20729, 20728, 20730, 20731, 20734, 20736, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        22220, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Set Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        21418, 21417, 21416, 0,
                        21415, 21414, 21413, 0,
                        21412, 21411, 21410, 0,
                        21409, 21408, 21407, 0,
                        21406, 21405, 21404, 0,
                        21403, 21402, 21401, 0,
                        21400, 21399, 21398, 0,
                        21397, 21396, 21395, 0,
                        21394, 21393, 21392, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        21504, 21507, 21505, 21506, 0,
                    },
                },
            },
        }),
        [1060] = Ternary(not IS_FOREVER and not IS_SOD, {
            Name = "Temple of Ahn'Qiraj",
            ButtonName = "[40] Temple of Ahn'Qiraj",
            NameShort = "AQ40",
            Color = LootReserve.Constants.Colors.Size40,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "The Prophet Skeram",
                    Loot =
                    {
                        21698, 21708, 21705, 21699, 21704, 21814, 21706, 0,
                        21707, 21702, 21701, 21700, 0,
                        21703, 21128, 0,
                        21237, 21232, 0,
                    },
                },
                {
                    Name = "Bug Trio",
                    Loot =
                    {
                        21696, 21694, 21693, 21692, 0,
                        21697, 21695, 0,
                        21237, 21232, 0,
                    },
                },
                {
                    Name = "Vem Killed Last",
                    IndentType = 1,
                    Loot =
                    {
                        21689, 21691, 21688, 0,
                        21690, 0,
                    },
                },
                {
                    Name = "Yauj Killed Last",
                    IndentType = 1,
                    Loot =
                    {
                        21686, 21682, 21684, 21683, 0,
                        21687, 0,
                    },
                },
                {
                    Name = "Kri Killed Last",
                    IndentType = 1,
                    Loot =
                    {
                        21680, 0,
                        21681, 21685, 0,
                        21603, 0,
                    },
                },
                {
                    Name = "Battleguard Sartura",
                    Loot =
                    {
                        21676, 21648, 21671, 21669, 21672, 21675, 21668, 21667, 21674, 0,
                        21678, 21670, 0,
                        21666, 21673, 0,
                        21237, 21232, 0,
                    },
                },
                {
                    Name = "Fankriss the Unyielding",
                    Loot =
                    {
                        21663, 21665, 21645, 21651, 21652, 21639, 0,
                        21647, 21664, 21627, 0,
                        21650, 21635, 22396, 22402, 0,
                        21237, 21232, 0,
                    },
                },
                {
                    Name = "Viscidus",
                    Loot =
                    {
                        20932, 20928, 0,
                        21624, 21626, 21623, 0,
                        21625, 21677, 0,
                        21622, 22399, 0,
                        21237, 21232, 0,
                    },
                },
                {
                    Name = "Princess Huhuran",
                    Loot =
                    {
                        20932, 20928, 0,
                        21619, 21617, 21618, 0,
                        21620, 21621, 0,
                        21616, 0,
                        21237, 21232, 0,
                    },
                },
                {
                    Name = "Twin Emperors",
                    Loot =
                    {
                        20926, 20930, 0,
                        21600, 21604, 21609, 21602, 21605, 21607, 21599, 21606, 21598, 0,
                        21608, 21601, 0,
                        21597, 21679, 0,
                        21237, 21232, 0,
                    },
                },
                {
                    Name = "Ouro",
                    Loot =
                    {
                        20931, 20927, 0,
                        21611, 21615, 0,
                        23558, 23570, 0,
                        23557, 21610, 0,
                        21237, 21232, 0,
                    },
                },
                {
                    Name = "C'Thun",
                    Loot =
                    {
                        20933, 20929, 0,
                        21221, 0,
                        22730, 21585, 21582, 21586, 21581, 0,
                        22731, 21583, 21596, 21579, 22732, 0,
                        21839, 21126, 21134, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        21838, 21888, 21890, 21889, 0,
                        21836, 21891, 0,
                        21856, 21837, 0,
                        21218, 21324, 21323, 21321, 0,
                        22203, 22202, 0,
                    },
                },
                {
                    Name = "Scarabs",
                    IndentType = 1,
                    Loot =
                    {
                        20876, 20879, 20875, 20878, 20881, 20877, 20874, 20882, 0,
                        20864, 20861, 20863, 20862, 20859, 20865, 20860, 20858, 0,
                        21762, 21156, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Enchanting",
                    IndentType = 1,
                    Loot =
                    {
                        20727, 20729, 20728, 20730, 20731, 20734, 20736, 20735, 20726, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        22222, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 2.5 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        21337, 21335, 21334, 21336, 21338, 0,
                        21347, 21345, 21343, 21346, 21344, 0,
                        21348, 21350, 21351, 21352, 21349, 0,
                        21353, 21354, 21357, 21356, 21355, 0,
                        21360, 21361, 21364, 21362, 21359, 0,
                        21366, 21367, 21370, 21368, 21365, 0,
                        21372, 21376, 21374, 21375, 21373, 0,
                        21387, 21391, 21389, 21390, 21388, 0,
                        21329, 21330, 21331, 21332, 21333, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        21709, 21712, 21710, 0,
                        21273, 21275, 21268, 0,
                        21272, 21244, 21242, 21269, 0,
                    },
                },
            },
        }),
        [1070] = Ternary(not IS_FOREVER and not IS_SOD and EXPANSION_PHASE < 3.0, {
            Name = "Naxxramas",
            ButtonName = "[40] Naxxramas",
            NameShort = "Naxx 40",
            Color = Ternary(IS_SOD, LootReserve.Constants.Colors.SizeDeprecated, LootReserve.Constants.Colors.Size40),
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Anub'Rekhan",
                    Loot =
                    {
                        22369, 22362, 22355, 0,
                        22936, 0,
                        22939, 22935, 22938, 0,
                        22937, 0,
                        22726, 0,
                    },
                },
                {
                    Name = "Grand Widow Faerlina",
                    Loot =
                    {
                        22369, 22362, 22355, 0,
                        22941, 22940, 0,
                        22943, 0,
                        22942, 22806, 0,
                        22726, 0,
                    },
                },
                {
                    Name = "Maexxna",
                    Loot =
                    {
                        22371, 22364, 22357, 0,
                        23220, 0,
                        22947, 22954, 0,
                        22807, 22804, 0,
                        22726, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Noth the Plaguebringer",
                    Loot =
                    {
                        22370, 22363, 22356, 0,
                        23031, 23030, 23028, 0,
                        23029, 23005, 23006, 22816, 0,
                        22726, 0,
                    },
                },
                {
                    Name = "Heigan the Unclean",
                    Loot =
                    {
                        22370, 22363, 22356, 0,
                        23035, 23033, 23068, 23019, 0,
                        23036, 0,
                        22726, 0,
                    },
                },
                {
                    Name = "Loatheb",
                    Loot =
                    {
                        22366, 22359, 22352, 0,
                        23037, 23038, 23042, 0,
                        22800, 23039, 0,
                        22726, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Instructor Razuvious",
                    Loot =
                    {
                        22372, 22365, 22358, 0,
                        23219, 0,
                        23017, 23018, 0,
                        23009, 23004, 23014, 0,
                        22726, 0,
                    },
                },
                {
                    Name = "Gothik the Harvester",
                    Loot =
                    {
                        22372, 22365, 22358, 0,
                        23032, 23021, 23020, 23073, 0,
                        23023, 0,
                        22726, 0,
                    },
                },
                {
                    Name = "The Four Horsemen",
                    Loot =
                    {
                        22351, 22350, 22349, 0,
                        23071, 0,
                        23025, 23027, 0,
                        22811, 22809, 22691, 0,
                        22726, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Patchwerk",
                    Loot =
                    {
                        22368, 22361, 22354, 0,
                        22960, 22961, 0,
                        22820, 22815, 22818, 0,
                        22726, 0,
                    },
                },
                {
                    Name = "Grobbulus",
                    Loot =
                    {
                        22368, 22361, 22354, 0,
                        22968, 22967, 0,
                        22803, 22988, 22810, 0,
                        22726, 0,
                    },
                },
                {
                    Name = "Gluth",
                    Loot =
                    {
                        22368, 22369, 22370, 22372, 22361, 22362, 22363, 22365, 22354, 22355, 22356, 22358, 0,
                        22983, 0,
                        22981, 0,
                        23075, 22994, 22813, 0,
                        22726, 0,
                    },
                },
                {
                    Name = "Thaddius",
                    Loot =
                    {
                        22367, 22360, 22353, 0,
                        23070, 23000, 0,
                        23001, 0,
                        22801, 22808, 0,
                        22726, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Sapphiron",
                    Loot =
                    ConcatenateIf(Squish({
                        23549, 23548, 23545, 23547, 0,
                        Ternary(EXPANSION_PHASE >= 2.0, 23072),
                        Ternary(EXPANSION_PHASE >= 2.0, 0),
                        23050, 23046, 23047, 23045, 23041, 23040, 0,
                        23049, 23048, 23043, 23242, 0,
                    })),
                },
                {
                    Name = "Kel'Thuzad",
                    Loot =
                    {
                        23061, 23062, 23063, 23060, 23064, 23067, 23065, 23066, 23059, 0,
                        22520, 0,
                        23057, 23053, 0,
                        22821, 22799, 22819, 23056, 22802, 23054, 22798, 23577, 22812, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        23069, 23226, 23663, 23664, 23665, 23667, 23666, 23668, 0,
                        23237, 0,
                        23238, 23044, 23221, 0,
                        22376, 22373, 22374, 22375, 0,
                        23055, 22682, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 3 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        22506, 22507, 22504, 22511, 22509, 22510, 22505, 22508, 23063, 0,
                        22498, 22499, 22496, 22503, 22501, 22502, 22497, 22500, 23062, 0,
                        22514, 22515, 22512, 22519, 22517, 22518, 22513, 22516, 23061, 0,
                        22478, 22479, 22476, 22483, 22481, 22482, 22477, 22480, 23060, 0,
                        22490, 22491, 22488, 22495, 22493, 22494, 22489, 22492, 23064, 0,
                        22438, 22439, 22436, 22443, 22441, 22442, 22437, 22440, 23067, 0,
                        22466, 22467, 22464, 22471, 22469, 22470, 22465, 22468, 23065, 0,
                        22418, 22419, 22416, 22423, 22421, 22422, 22417, 22420, 23059, 0,
                        22428, 22429, 22425, 22424, 22426, 22431, 22427, 22430, 23066, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        23207, 23206, 0,
                    },
                },
            },
        }),
        
        
        [1085] = Ternary(false, {
            Name = "Nightmare Grove",
            ButtonName = "[40] Nightmare Grove",
            NameShort = "Dragons",
            Color = LootReserve.Constants.Colors.Size40Tiny,
            Expansion = 0,
            Children =
            Squish{
                {
                    Name = "Shared",
                    Loot =
                    {
                        20644, 0,
                        20618, 20615, 20617, 20616, 20619, 0,
                        20579, 0,
                        20582, 20581, 20580, 0,
                        20381, 11938, 0,
                    },
                },
                {
                    Name = "Emeriss",
                    IndentType = 1,
                    Loot =
                    {
                        20623, 20621, 0,
                        20622, 20624, 0,
                        20599, 0,
                    },
                },
                {
                    Name = "Lethon",
                    IndentType = 1,
                    Loot =
                    {
                        20626, 20625, 20628, 20627, 20629, 20630, 0,
                    },
                },
                {
                    Name = "Taerar",
                    IndentType = 1,
                    Loot =
                    {
                        20631, 20634, 20633, 0,
                        20632, 0,
                        20577, 0,
                    },
                },
                {
                    Name = "Ysondre",
                    IndentType = 1,
                    Loot =
                    {
                        20635, 20638, 20639, 20637, 0,
                        20636, 0,
                        20578, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        20600, 0,
                    },
                },
            },
        }),
        
        
        -- The Burning Crusade
        
        [2005] = {
            Name = "World Bosses",
            ButtonName = "[40] World Bosses",
            NameShort = "Wboss",
            Color = LootReserve.Constants.Colors.Size40Tiny,
            Expansion = 1,
            Children =
            Squish{
                {
                    Name = "Doomwalker",
                    Loot =
                    {
                        30725, 30727, 30730, 30728, 30731, 0,
                        30726, 30729, 0,
                        30723, 30724, 30722, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Doom Lord Kazzak",
                    Loot =
                    {
                        30734, 30737, 30739, 30740, 30741, 0,
                        30735, 30736, 30738, 0,
                        30732, 30733, 0,
                    },
                },
            },
        },
        [2010] = {
            Name = "Karazhan",
            ButtonName = "[10] Karazhan",
            NameShort = "Kara",
            Color = LootReserve.Constants.Colors.Size10,
            Expansion = 1,
            Children =
            Squish{
                {
                    Name = "Attumen the Huntsman",
                    Loot =
                    {
                        28477, 28507, 28508, 28453, 28506, 28503, 28454, 28502, 28505, 0,
                        28510, 28509, 0,
                        28504, 0,
                        30480, 0,
                        23809, 0,
                    },
                },
                { Name = "Servant Quarters", Header = true },
                {
                    Name = "Rokad the Ravager",
                    IndentType = 1,
                    Loot =
                    {
                        30684, 30685, 30686, 30687, 0,
                    },
                },
                {
                    Name = "Shadikith the Glider",
                    IndentType = 1,
                    Loot =
                    {
                        30680, 30681, 30682, 30683, 0,
                    },
                },
                {
                    Name = "Hyakiss the Lurker",
                    IndentType = 1,
                    Loot =
                    {
                        30675, 30676, 30677, 30678, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Moroes",
                    Loot =
                    {
                        28565, 28545, 28567, 28569, 28566, 0,
                        28530, 28570, 28529, 28528, 0,
                        28568, 28525, 28524, 0,
                        22559, 0,
                    },
                },
                {
                    Name = "Maiden of Virtue",
                    Loot =
                    {
                        28515, 28517, 28511, 28521, 28514, 28520, 28519, 28512, 28518, 0,
                        28516, 0,
                        28523, 28522, 0,
                    },
                },
                {
                    Name = "Opera Event",
                    Loot =
                    {
                        28594, 28591, 28589, 28593, 0,
                        28590, 0,
                        28592, 0,
                    },
                },
                {
                    Name = "The Wizard of Oz",
                    IndentType = 1,
                    Loot =
                    {
                        28586, 28585, 0,
                        28588, 28587, 0,
                    },
                },
                {
                    Name = "The Big Bad Wolf",
                    IndentType = 1,
                    Loot =
                    {
                        28583, 0,
                        28582, 0,
                        28581, 28584, 0,
                    },
                },
                {
                    Name = "Romulo and Julianne",
                    IndentType = 1,
                    Loot =
                    {
                        28578, 0,
                        28579, 0,
                        28572, 28573, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Nightbane",
                    Loot =
                    {
                        28602, 28600, 28601, 28599, 28610, 28608, 28597, 0,
                        28609, 0,
                        28603, 28604, 28611, 28606, 0,
                    },
                },
                {
                    Name = "The Curator",
                    Loot =
                    {
                        29757, 29758, 29756, 0,
                        28612, 28647, 28631, 28621, 0,
                        28649, 0,
                        28633, 0,
                    },
                },
                {
                    Name = "Terestian Illhoof",
                    Loot =
                    {
                        28654, 28652, 28655, 28656, 28662, 0,
                        28785, 28661, 28653, 28660, 0,
                        28658, 28657, 28659, 0,
                        22561, 0,
                    },
                },
                {
                    Name = "Shade of Aran",
                    Loot =
                    {
                        28726, 28670, 28663, 28669, 28671, 28666, 0,
                        28727, 28674, 28672, 28675, 0,
                        28673, 28728, 0,
                        22560, 0,
                    },
                },
                {
                    Name = "Netherspite",
                    Loot =
                    {
                        28744, 28742, 28732, 28741, 28735, 28740, 28733, 28743, 0,
                        28731, 28730, 0,
                        28734, 28729, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Chess Event",
                    Loot =
                    {
                        28756, 28752, 28755, 28750, 28751, 28746, 28748, 28747, 0,
                        28753, 28745, 0,
                        28754, 28749, 0,
                    },
                },
                {
                    Name = "Prince Malchezaar",
                    Loot =
                    {
                        29760, 29761, 29759, 0,
                        28762, 28766, 28765, 28763, 28764, 28757, 0,
                        28770, 28771, 28767, 28773, 28768, 28772, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        30642, 30668, 30673, 30644, 30674, 30643, 30641, 0,
                        30666, 30667, 0,
                        -- 23857, 23864, 23862, 23865, 0,
                        21882, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        21903, 21904, 0,
                    },
                },
                {
                    Name = "Engineering",
                    IndentType = 1,
                    Loot =
                    {
                        23809, 0,
                    },
                },
                {
                    Name = "Enchanting",
                    IndentType = 1,
                    Loot =
                    {
                        22559, 22561, 22560, 0,
                        22545, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 4 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        28963, 28968, 0,
                        29076, 29080, 0,
                        29058, 29057, 0,
                        29049, 29055, 0,
                        29093, 29092, 0,
                        29086, 29090, 0,
                        29098, 29097, 0,
                        29044, 29048, 0,
                        29081, 29085, 0,
                        29035, 29034, 0,
                        29028, 29032, 0,
                        29040, 29039, 0,
                        29021, 29020, 0,
                        29011, 29017, 0,
                        29061, 29065, 0,
                        29073, 29072, 0,
                        29068, 29067, 0,
                    },
                },
                Ternary(EXPANSION_PHASE >= 2.2, {
                    Name = "Season 1 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        24553, 24556, 0,
                        30187, 30188, 0,
                        25855, 25857, 0,
                        27708, 27707, 0,
                        31410, 31409, 0,
                        28137, 28136, 0,
                        31376, 31375, 0,
                        28127, 28126, 0,
                        25830, 25834, 0,
                        28331, 28335, 0,
                        27471, 27470, 0,
                        31400, 31397, 0,
                        25998, 26000, 0,
                        24545, 24549, 0,
                        31616, 31614, 0,
                        27881, 27880, 0,
                        27704, 27703, 0,
                    },
                }),
            },
        },
        [2020] = {
            Name = "Gruul's Lair",
            ButtonName = "[25] Gruul's Lair",
            NameShort = "Gruul",
            Color = LootReserve.Constants.Colors.Size25Tiny,
            Expansion = 1,
            Children =
            Squish{
                {
                    Name = "High King Maulgar",
                    Loot =
                    {
                        29763, 29764, 29762, 0,
                        28799, 28796, 28801, 28795, 0,
                        28797, 0,
                        28800, 0,
                    },
                },
                {
                    Name = "Gruul the Dragonkiller",
                    Loot =
                    {
                        29766, 29767, 29765, 0,
                        28804, 28803, 28828, 28810, 28827, 28824, 0,
                        28822, 28823, 28830, 0,
                        28802, 28826, 28794, 28825, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 4 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        28967, 28966, 0,
                        29079, 29078, 0,
                        29060, 29059, 0,
                        29054, 29053, 0,
                        29095, 29094, 0,
                        29089, 29088, 0,
                        29100, 29099, 0,
                        29047, 29046, 0,
                        29084, 29083, 0,
                        29037, 29036, 0,
                        29031, 29030, 0,
                        29043, 29042, 0,
                        29023, 29022, 0,
                        29016, 29015, 0,
                        29064, 29063, 0,
                        29075, 29074, 0,
                        29070, 29069, 0,
                    },
                },
                Ternary(EXPANSION_PHASE >= 2.2, {
                    Name = "Season 1 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        24554, 24555, 0,
                        30186, 30201, 0,
                        25854, 25858, 0,
                        27710, 27709, 0,
                        31412, 31411, 0,
                        28139, 28138, 0,
                        31378, 31377, 0,
                        28129, 28128, 0,
                        25832, 25833, 0,
                        28333, 28332, 0,
                        27473, 27472, 0,
                        31407, 31406, 0,
                        25999, 26001, 0,
                        24546, 24547, 0,
                        31619, 31618, 0,
                        27883, 27882, 0,
                        27706, 27705, 0,
                    },
                }),
            },
        },
        [2030] = {
            Name = "Magtheridon's Lair",
            ButtonName = "[25] Magtheridon's Lair",
            NameShort = "Mag",
            Color = LootReserve.Constants.Colors.Size25Tiny,
            Expansion = 1,
            Children =
            Squish{
                {
                    Name = "Magtheridon",
                    Loot =
                    {
                        29754, 29753, 29755, 0,
                        32385, 32386, 0,
                        28780, 28777, 28776, 28778, 28779, 28775, 0,
                        28789, 0,
                        28783, 28781, 28782, 29458, 28774, 0,
                        34845, 0,
                        34846, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 4 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        28964, 0,
                        29077, 0,
                        29056, 29050, 0,
                        29091, 29087, 29096, 0,
                        29045, 0,
                        29082, 0,
                        29033, 29029, 29038, 0,
                        29019, 29012, 0,
                        29062, 29071, 29066, 0,
                    },
                },
                Ternary(EXPANSION_PHASE >= 2.2, {
                    Name = "Season 1 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        24552, 30200, 0,
                        25856, 0,
                        27711, 31413, 0,
                        28140, 31379, 28130, 0,
                        25831, 0,
                        28334, 0,
                        27469, 31396, 25997, 0,
                        24544, 0,
                        31613, 27879, 27702, 0,
                    },
                }),
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        28791, 28790, 28793, 28792, 0,
                    },
                },
            },
        },
        [2040] = {
            Name = "Serpentshrine Cavern",
            ButtonName = "[25] Serpentshrine Cavern",
            NameShort = "SSC",
            Color = LootReserve.Constants.Colors.Size25,
            Expansion = 1,
            Children =
            Squish{
                {
                    Name = "Hydross the Unstable",
                    Loot =
                    {
                        30664, 0,
                        30050, 30056, 32516, 30055, 30047, 30054, 30048, 30053, 0,
                        30052, 33055, 30629, 0,
                        30049, 30051, 0,
                    },
                },
                {
                    Name = "The Lurker Below",
                    Loot =
                    {
                        30665, 0,
                        30064, 30067, 30062, 30060, 30066, 30065, 30057, 0,
                        30059, 30061, 33054, 0,
                        30063, 30058, 0,
                    },
                },
                {
                    Name = "Leotheras the Blind",
                    Loot =
                    {
                        30239, 30240, 30241, 0,
                        30092, 30097, 30091, 30096, 0,
                        30627, 0,
                        30095, 0,
                    },
                },
                {
                    Name = "Fathom-Lord Karathress",
                    Loot =
                    {
                        30663, 0,
                        30245, 30246, 30247, 0,
                        30100, 30101, 0,
                        30626, 30099, 0,
                        30090, 0,
                    },
                },
                {
                    Name = "Morogrim Tidewalker",
                    Loot =
                    {
                        30720, 0,
                        30079, 30075, 30085, 30068, 30084, 30081, 0,
                        30008, 33058, 30098, 30083, 0,
                        30080, 30082, 0,
                    },
                },
                {
                    Name = "Lady Vashj",
                    Loot =
                    {
                        30242, 30243, 30244, 0,
                        30107, 30111, 30106, 30104, 30112, 30102, 0,
                        30109, 30110, 30621, 0,
                        30108, 30103, 30105, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        30027, 0,
                        30022, 30620, 0,
                        30023, 30025, 30021, 0,
                        30183, 0,
                        32897, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        30280, 30282, 30283, 30281, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        30308, 30304, 30305, 30307, 30306, 30301, 30303, 30302, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        30322, 30323, 30321, 30324, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 5 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        30212, 30211, 30213, 0,
                        30206, 30205, 30207, 0,
                        30161, 30160, 30162, 0,
                        30152, 30151, 30153, 0,
                        30233, 30232, 30234, 0,
                        30219, 30217, 30220, 0,
                        30228, 30223, 30229, 0,
                        30146, 30145, 30148, 0,
                        30141, 30140, 30142, 0,
                        30171, 30170, 30172, 0,
                        30166, 30165, 30167, 0,
                        30190, 30189, 30192, 0,
                        30120, 30119, 30121, 0,
                        30115, 30114, 30116, 0,
                        30136, 30135, 30137, 0,
                        30131, 30130, 30132, 0,
                        30125, 30124, 30126, 0,
                    },
                },
                Ternary(EXPANSION_PHASE >= 2.3, {
                    Name = "Season 2 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        31974, 31973, 31975, 0,
                        31980, 31981, 31983, 0,
                        32048, 32049, 32051, 0,
                        32035, 32034, 32036, 0,
                        32016, 32015, 32017, 0,
                        32057, 32056, 32058, 0,
                        31988, 31987, 31989, 0,
                        31968, 31967, 31969, 0,
                        31999, 31998, 32000, 0,
                        31962, 31961, 31963, 0,
                        32011, 32010, 32012, 0,
                        32031, 32030, 32032, 0,
                        32006, 32005, 32007, 0,
                        30488, 30487, 30489, 0,
                        32022, 32021, 32023, 0,
                        32041, 32040, 32042, 0,
                        31997, 31993, 31995, 0,
                    },
                }),
            },
        },
        [2050] = {
            Name = "The Eye",
            ButtonName = "[25] The Eye",
            NameShort = "TK",
            Color = LootReserve.Constants.Colors.Size25,
            Expansion = 1,
            Children =
            Squish{
                {
                    Name = "Al'ar",
                    Loot =
                    {
                        30448, 30447, 0,
                        29918, 29947, 29921, 0,
                        29922, 29920, 29925, 0,
                        29923, 32944, 29948, 29924, 29949, 0,
                    },
                },
                {
                    Name = "Void Reaver",
                    Loot =
                    {
                        30450, 0,
                        30248, 30249, 30250, 0,
                        29986, 29984, 29985, 29983, 32515, 0,
                        30619, 0,
                    },
                },
                {
                    Name = "High Astromancer Solarian",
                    Loot =
                    {
                        30449, 30446, 0,
                        29972, 29977, 29966, 29976, 29951, 29965, 29950, 32267, 0,
                        29982, 29981, 29962, 0,
                    },
                },
                {
                    Name = "Kael'thas Sunstrider",
                    Loot =
                    {
                        30236, 30237, 30238, 0,
                        32405, 0,
                        29987, 29990, 29995, 29991, 29998, 0,
                        29992, 29989, 29994, 29997, 0,
                        29988, 29996, 29993, 0,
                        32458, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        30020, 30024, 30029, 30030, 30026, 0,
                        30028, 0,
                        30183, 0,
                        32897,
                    }
                },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        30280, 30282, 30283, 30281, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        30308, 30304, 30305, 30307, 30306, 30301, 30303, 30302, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        30322, 30323, 30321, 30324, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 5 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        30215, 30214, 0,
                        30210, 30196, 0,
                        30163, 30159, 0,
                        30154, 30150, 0,
                        30235, 30231, 0,
                        30221, 30216, 0,
                        30230, 30222, 0,
                        30149, 30144, 0,
                        30143, 30139, 0,
                        30173, 30169, 0,
                        30168, 30164, 0,
                        30194, 30185, 0,
                        30122, 30118, 0,
                        30117, 30113, 0,
                        30138, 30134, 0,
                        30133, 30129, 0,
                        30127, 30123, 0,
                    },
                },
                Ternary(EXPANSION_PHASE >= 2.3, {
                    Name = "Season 2 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        31976, 31977, 0,
                        31979, 31982, 0,
                        32047, 32050, 0,
                        32037, 32038, 0,
                        32018, 32019, 0,
                        32059, 32060, 0,
                        31990, 31991, 0,
                        31971, 31972, 0,
                        32001, 32002, 0,
                        31964, 31960, 0,
                        32013, 32009, 0,
                        32033, 32029, 0,
                        32008, 32004, 0,
                        30490, 30486, 0,
                        32024, 32020, 0,
                        32043, 32039, 0,
                        31996, 31992, 0,
                    },
                }),
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        30015, 30018, 30017, 30007, 0,
                    },
                },
            },
        },
        [2060] = {
            Name = "Battle for Mount Hyjal",
            ButtonName = "[25] Battle for Mount Hyjal",
            NameShort = "Hyjal",
            Color = LootReserve.Constants.Colors.Size25,
            Expansion = 1,
            Children =
            Squish{
                {
                    Name = "Rage Winterchill",
                    Loot =
                    {
                        30870, 30871, 30868, 30863, 30873, 30869, 30864, 30862, 30866, 30861, 0,
                        30872, 30865, 0,
                    },
                },
                {
                    Name = "Anetheron",
                    Loot =
                    {
                        30884, 30888, 30885, 30886, 30879, 30887, 30880, 30878, 0,
                        30882, 30883, 30881, 30874, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Kaz'rogal",
                    Loot =
                    {
                        30894, 30916, 30895, 30914, 30917, 30891, 30893, 30892, 30919, 30915, 0,
                        30918, 30889, 0,
                    },
                },
                {
                    Name = "Azgalor",
                    Loot =
                    {
                        31092, 31094, 31093, 0,
                        30899, 30898, 30900, 30897, 30896, 0,
                        30901, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Archimonde",
                    Loot =
                    {
                        31097, 31095, 31096, 0,
                        30913, 30912, 30905, 30907, 30904, 30903, 0,
                        30910, 30908, 30911, 30902, 30906, 30909, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        32609, 32592, 0,
                        32589, 32590, 32591, 34010, 0,
                        34009, 32946, 32945, 0,
                        32428, 32897, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        32754, 32755, 32753, 32752, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        32744, 32745, 32746, 32747, 32750, 32751, 32748, 32749, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        32738, 32739, 32736, 32737, 0,
                    },
                },
                {
                    Name = "Jewelcrafting",
                    IndentType = 1,
                    Loot =
                    {
                        32296, 32307, 32289, 32285, 32303, 32297, 32298, 32295, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 6 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        31051, 31050, 0,
                        31056, 31055, 0,
                        31064, 31061, 0,
                        31063, 31060, 0,
                        31040, 31035, 0,
                        31037, 31032, 0,
                        31039, 31034, 0,
                        31027, 31026, 0,
                        31003, 31001, 0,
                        31014, 31008, 0,
                        31012, 31007, 0,
                        31015, 31011, 0,
                        30972, 30969, 0,
                        30974, 30970, 0,
                        30988, 30983, 0,
                        30989, 30982, 0,
                        30987, 30985, 0,
                    },
                },
                Ternary(EXPANSION_PHASE >= 2.5, {
                    Name = "Season 3 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        33677, 33676, 0,
                        33683, 33684, 0,
                        33758, 33759, 0,
                        33745, 33744, 0,
                        33718, 33717, 0,
                        33768, 33767, 0,
                        33691, 33690, 0,
                        33672, 33671, 0,
                        33701, 33700, 0,
                        33666, 33665, 0,
                        33713, 33712, 0,
                        33740, 33739, 0,
                        33708, 33707, 0,
                        33730, 33729, 0,
                        33724, 33723, 0,
                        33751, 33750, 0,
                        33697, 33696, 0,
                    },
                }),
            },
        },
        [2070] = {
            Name = "Black Temple",
            ButtonName = "[25] Black Temple",
            NameShort = "BT",
            Color = LootReserve.Constants.Colors.Size25,
            Expansion = 1,
            Children =
            Squish{
                {
                    Name = "High Warlord Naj'entus",
                    Loot =
                    {
                        32239, 32240, 32377, 32242, 32241, 32234, 32243, 32245, 32232, 0,
                        32247, 32238, 0,
                        32237, 32236, 32248, 0,
                    },
                },
                {
                    Name = "Supremus",
                    Loot =
                    {
                        32256, 32252, 32259, 32258, 32251, 32250, 0,
                        32260, 32261, 0,
                        32255, 32257, 32262, 32253, 32254, 0,
                    },
                },
                {
                    Name = "Shade of Akama",
                    Loot =
                    {
                        32270, 32513, 32273, 32271, 32265, 32276, 32275, 32264, 32278, 32279, 32268, 32263, 0,
                        32266, 0,
                        32361, 0,
                    },
                },
                {
                    Name = "Teron Gorefiend",
                    Loot =
                    {
                        32327, 32329, 32328, 32324, 32510, 32512, 32280, 0,
                        32323, 0,
                        32330, 32348, 32326, 32325, 0,
                    },
                },
                {
                    Name = "Gurtogg Bloodboil",
                    Loot =
                    {
                        32340, 32338, 32339, 32334, 32341, 32342, 32333, 0,
                        32337, 32335, 32501, 0,
                        32343, 32344, 32269, 0,
                    },
                },
                {
                    Name = "Reliquary of the Lost",
                    Loot =
                    {
                        32353, 32352, 32351, 32347, 32517, 32346, 32354, 32345, 0,
                        32349, 32362, 0,
                        32350, 32363, 32332, 0,
                    },
                },
                {
                    Name = "Mother Shahraz",
                    Loot =
                    {
                        31101, 31103, 31102, 0,
                        32367, 32366, 32365, 0,
                        32370, 32369, 32368, 0,
                    },
                },
                {
                    Name = "The Illidari Council",
                    Loot =
                    {
                        31098, 31100, 31099, 0,
                        32519, 32518, 32376, 32373, 0,
                        32331, 32505, 0,
                    },
                },
                {
                    Name = "Illidan Stormrage",
                    Loot =
                    {
                        32837, 32838, 0,
                        31089, 31091, 31090, 0,
                        32525, 32235, 32521, 0,
                        32483, 32496, 32524, 32497, 0,
                        32374, 32500, 32471, 32336, 32375, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        32609, 32593, 32592, 32606, 32608, 0,
                        32589, 32590, 32527, 32528, 34012, 32526, 32591, 0,
                        34009, 32943, 34011, 0,
                        32228, 32231, 32229, 32249, 32230, 32227, 0,
                        32428, 32897, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        32754, 32755, 32753, 32752, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        32744, 32745, 32746, 32747, 32750, 32751, 32748, 32749, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        32738, 32739, 32736, 32737, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 6 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        31054, 31052, 31053, 0,
                        31059, 31057, 31058, 0,
                        31070, 31065, 31067, 0,
                        31069, 31066, 31068, 0,
                        31049, 31043, 31046, 0,
                        31047, 31041, 31045, 0,
                        31048, 31042, 31044, 0,
                        31030, 31028, 31029, 0,
                        31006, 31004, 31005, 0,
                        31023, 31017, 31020, 0,
                        31022, 31016, 31019, 0,
                        31024, 31018, 31021, 0,
                        30979, 30975, 30977, 0,
                        30980, 30976, 30978, 0,
                        30996, 30992, 30994, 0,
                        30997, 30990, 30993, 0,
                        30998, 30991, 30995, 0,
                    },
                },
                Ternary(EXPANSION_PHASE >= 2.5, {
                    Name = "Season 3 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        33679, 33680, 33678, 0,
                        33682, 33685, 33686, 0,
                        33757, 33760, 33761, 0,
                        33747, 33748, 33746, 0,
                        33720, 33721, 33719, 0,
                        33770, 33771, 33769, 0,
                        33693, 33694, 33692, 0,
                        33674, 33675, 33673, 0,
                        33703, 33704, 33702, 0,
                        33668, 33664, 33667, 0,
                        33715, 33711, 33714, 0,
                        33742, 33738, 33741, 0,
                        33710, 33706, 33709, 0,
                        33732, 33728, 33731, 0,
                        33726, 33722, 33725, 0,
                        33753, 33749, 33752, 0,
                        33699, 33695, 33698, 0,
                    },
                }),
            },
        },
        [2080] = Ternary(EXPANSION_PHASE < 4.0, {
            Name = "Zul'Aman",
            ButtonName = "[10] Zul'Aman",
            NameShort = "ZA",
            Color = LootReserve.Constants.Colors.Size10,
            Expansion = 1,
            Children =
            Squish{
                {
                    Name = "Akil'zon",
                    Loot =
                    {
                        33286, 33216, 33215, 0,
                        33293, 33281, 0,
                        33283, 33214, 0,
                        33307, 0,
                    },
                },
                {
                    Name = "Nalorakk",
                    Loot =
                    {
                        33285, 33203, 33211, 33206, 33327, 33191, 0,
                        33640, 0,
                        33307, 0,
                    },
                },
                {
                    Name = "Jan'alai",
                    Loot =
                    {
                        33357, 33356, 33329, 33328, 0,
                        33354, 33332, 33326, 0,
                        33307, 0,
                    },
                },
                {
                    Name = "Halazzi",
                    Loot =
                    {
                        33317, 33322, 33300, 33533, 33299, 33303, 0,
                        33297, 0,
                        33307, 0,
                    },
                },
                {
                    Name = "Hex Lord Malacrass",
                    Loot =
                    {
                        33453, 33463, 33432, 33464, 33421, 33446, 0,
                        33829, 33828, 33592, 34029, 0,
                        33465, 33389, 33298, 33388, 0,
                        33307, 0,
                    },
                },
                {
                    Name = "Zul'jin",
                    Loot =
                    {
                        33102, 0,
                        33471, 33479, 33469, 33473, 0,
                        33466, 33831, 33830, 0,
                        33467, 33468, 33474, 33478, 33476, 0,
                        33307, 0,
                    },
                },
                { Separator = true },
                { Name = "Timed Chests", Header = true },
                {
                    Name = "First Prisoner Saved",
                    IndentType = 1,
                    Loot =
                    {
                        33489, 33480, 33971, 33483, 33805, 33481, 0,
                        33591, 33590, 0,
                    },
                },
                {
                    Name = "Second Prisoner Saved",
                    IndentType = 1,
                    Loot =
                    {
                        33494, 33490, 33495, 33493, 33492, 33491, 0,
                    },
                },
                {
                    Name = "Third Prisoner Saved",
                    IndentType = 1,
                    Loot =
                    {
                        33497, 33498, 33496, 33500, 33499, 0,
                    },
                },
                Ternary(EXPANSION_PHASE < 3.0, {
                    Name = " - Fourth Prisoner Saved",
                    Loot =
                    {
                        33809, 0,
                    },
                }),
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        33865, 0,
                        -- 33930, 33932, 33931, 33933, 0,
                        33993, 0,
                    },
                },
            },
        }),
        [2090] = {
            Name = "Sunwell Plateau",
            ButtonName = "[25] Sunwell Plateau",
            NameShort = "SWP",
            Color = LootReserve.Constants.Colors.Size25,
            Expansion = 1,
            Children =
            Squish{
                {
                    Name = "Kalecgos",
                    Loot =
                    {
                        34848, 34851, 34852, 0,
                        34170, 34169, 34168, 34167, 0,
                        34166, 0,
                        34165, 34164, 0,
                    },
                },
                {
                    Name = "Brutallus",
                    Loot =
                    {
                        34853, 34854, 34855, 0,
                        34181, 34180, 0,
                        34177, 34178, 0,
                        34179, 34176, 0,
                    },
                },
                {
                    Name = "Felmyst",
                    Loot =
                    {
                        34856, 34857, 34858, 0,
                        34188, 34186, 34352, 0,
                        34184, 0,
                        34182, 34185, 0,
                    },
                },
                {
                    Name = "Eredar Twins",
                    Loot =
                    {
                        34210, 34202, 34209, 34195, 34208, 34194, 34193, 34192, 0,
                        35290, 34204, 35291, 34205, 34189, 35292, 34190, 0,
                        34206, 34199, 34198, 34197, 34203, 34196, 0,
                    },
                },
                {
                    Name = "M'uru",
                    Loot =
                    {
                        34232, 34233, 34212, 34211, 34234, 34229, 34228, 34240, 34215, 34216, 0,
                        34230, 35282, 34429, 34430, 35283, 35284, 34427, 34428, 34213, 0,
                        34231, 34214, 0,
                    },
                },
                {
                    Name = "Kil'jaeden",
                    Loot =
                    {
                        34334, 0,
                        34340, 34344, 34339, 34342, 34245, 34244, 34332, 34333, 34343, 34243, 34345, 34341, 0,
                        34242, 34241, 0,
                        34336, 34335, 34337, 34329, 34247, 34331, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        34351, 34350, 0,
                        35733, 0,
                        34347, 34348, 34349, 34183, 34346, 0,
                        32228, 32231, 32229, 32249, 32230, 32227, 0,
                        34664, 32897, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        35204, 35206, 35205, 35207, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        35212, 35216, 35213, 35217, 35214, 35218, 35215, 35219, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        35208, 35210, 35209, 35211, 0,
                    },
                },
                {
                    Name = "Engineering",
                    IndentType = 1,
                    Loot =
                    {
                        35186, 35189, 35197, 35190, 35191, 35192, 35193, 35194, 35187, 35195, 35196, 0,
                    },
                },
                {
                    Name = "Jewelcrafting",
                    IndentType = 1,
                    Loot =
                    {
                        35198, 35201, 35199, 35202, 35200, 35203, 0,
                    },
                },
                {
                    Name = "Mining",
                    IndentType = 1,
                    Loot =
                    {
                        35273, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 6 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        34436, 34541, 34564, 0,
                        34447, 34557, 34574, 0,
                        34434, 34528, 34563, 0,
                        34435, 34527, 34562, 0,
                        34446, 34555, 34572, 0,
                        34445, 34554, 34571, 0,
                        34444, 34556, 34573, 0,
                        34448, 34558, 34575, 0,
                        34443, 34549, 34570, 0,
                        34437, 34542, 34566, 0,
                        34438, 34543, 34565, 0,
                        34439, 34545, 34567, 0,
                        34441, 34546, 34569, 0,
                        34442, 34547, 34568, 0,
                        34432, 34487, 34559, 0,
                        34431, 34485, 34561, 0,
                        34433, 34488, 34560, 0,
                    },
                },
                {
                    Name = "Sunmote Exchanges",
                    IndentType = 2,
                    Loot =
                    {
                        34405, 34393, 34399, 34406, 34386, 0,
                        34403, 34391, 34398, 34407, 34384, 34404, 34397, 34392, 34408, 34385, 0,
                        34402, 34396, 34390, 34409, 34383, 0,
                        34401, 34389, 34395, 34382, 34400, 34388, 34394, 34381, 0,
                    },
                },
            },
        },
        
        
        -- Wrath of the Lich King
        
        -- Naxxramas
        [3010] = Ternary(EXPANSION_PHASE <= 3.1, {
            Name = "Naxxramas 10",
            ButtonName = "[10] Naxxramas",
            NameShort = "Naxx 10",
            Color = LootReserve.Constants.Colors.Size10,
            Expansion = 2,
            Children =
            Squish{
                {
                    Name = "Anub'Rekhan",
                    Loot =
                    {
                        39192, 39190, 39191, 39189, 39188, 39139, 0,
                        39193, 39146, 39141, 0,
                        39140, 0,
                    },
                },
                {
                    Name = "Grand Widow Faerlina",
                    Loot =
                    {
                        39216, 39215, 39196, 39217, 39194, 39198, 39195, 39197, 0,
                        39199, 39200, 0,
                    },
                },
                {
                    Name = "Maexxna",
                    Loot =
                    {
                        39230, 39224, 39228, 0,
                        39232, 39231, 39229, 39225, 0,
                        39226, 39221, 39233, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Noth the Plaguebringer",
                    Loot =
                    {
                        39242, 39240, 39237, 39243, 39236, 39239, 39235, 39234, 0,
                        39241, 39244, 0,
                    },
                },
                {
                    Name = "Heigan the Unclean",
                    Loot =
                    {
                        39252, 39254, 39247, 39248, 39251, 39249, 0,
                        39246, 39250, 0,
                        39245, 39255, 0,
                    },
                },
                {
                    Name = "Loatheb",
                    Loot =
                    {
                        40622, 40623, 40624, 0,
                        39259, 39260, 39258, 0,
                        39257, 0,
                        39256, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Instructor Razuvious",
                    Loot =
                    {
                        39309, 39310, 39308, 39299, 39307, 39306, 39298, 0,
                        39297, 0,
                        39311, 39296, 0,
                    },
                },
                {
                    Name = "Gothik the Harvester",
                    Loot =
                    {
                        39390, 39386, 39391, 39379, 39345, 39369, 0,
                        39392, 39389, 39388, 0,
                        39344, 0,
                    },
                },
                {
                    Name = "The Four Horsemen",
                    Loot =
                    {
                        40610, 40611, 40612, 0,
                        39396, 39397, 39395, 0,
                        39394, 39393, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Patchwerk",
                    Loot =
                    {
                        39273, 39275, 39274, 39267, 39262, 39261, 0,
                        39272, 0,
                        39271, 39270, 0,
                    },
                },
                {
                    Name = "Grobbulus",
                    Loot =
                    {
                        39284, 39285, 39283, 39279, 39278, 39280, 0,
                        39282, 39277, 0,
                        39281, 39276, 0,
                    },
                },
                {
                    Name = "Gluth",
                    Loot =
                    {
                        40622, 40623, 40624, 0,
                        40610, 40611, 40612, 0,
                        40619, 40620, 40621, 0,
                        39284, 39396, 39309, 39237, 39279, 39191, 39215, 39294, 39248, 39194, 39251, 39379, 39188, 39345, 0,
                        39272, 39146, 39232, 39193, 39388, 0,
                        39394, 39200, 39344, 39281, 0,
                    },
                },
                {
                    Name = "Thaddius",
                    Loot =
                    {
                        40619, 40620, 40621, 0,
                        39295, 39294, 39293, 0,
                        39292, 39291, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Sapphiron",
                    Loot =
                    {
                        39409, 39408, 39399, 39405, 39403, 39398, 0,
                        39415, 39404, 39401, 39407, 0,
                        44569, 0,
                    },
                },
                {
                    Name = "Kel'Thuzad",
                    Loot =
                    {
                        40616, 40617, 40618, 0,
                        39425, 39421, 0,
                        39416, 39424, 39420, 39417, 39423, 39422, 39426, 39419, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        39467, 0,
                        39472, 39470, 0,
                        39427, 39468, 39473, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 7 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        39496, 39499, 39497, 39498, 0,
                        39491, 39494, 39492, 39493, 0,
                        39521, 39529, 39523, 39528, 0,
                        39514, 39518, 39515, 39517, 0,
                        39545, 39548, 39547, 39546, 0,
                        39531, 39542, 39538, 39539, 0,
                        39553, 39556, 39554, 39555, 0,
                        39561, 39565, 39558, 39564, 0,
                        39578, 39581, 39579, 39580, 0,
                        39594, 39596, 39592, 39595, 0,
                        39583, 39590, 39588, 39589, 0,
                        39602, 39604, 39597, 39603, 0,
                        39605, 39608, 39606, 39607, 0,
                        39610, 39613, 39611, 39612, 0,
                        39619, 39621, 39617, 39620, 0,
                        39625, 39627, 39623, 39626, 0,
                        39628, 39631, 39629, 39630, 0,
                        39635, 39637, 39633, 39636, 0,
                        39640, 39642, 39638, 39641, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        44658, 44657, 44659, 44660, 0,
                    },
                },
            },
        }),
        [3011] = {
            Name = Ternary(EXPANSION_PHASE <= 3.1, "Naxxramas 25", "Naxxramas"),
            ButtonName = Ternary(EXPANSION_PHASE <= 3.1, "[25] Naxxramas", "Naxxramas"),
            NameShort = Ternary(EXPANSION_PHASE <= 3.1, "Naxx 25", "Naxx"),
            Color = Ternary(EXPANSION_PHASE <= 3.1, LootReserve.Constants.Colors.Size25, LootReserve.Constants.Colors.Size10or25),
            Expansion = 2,
            Children =
            Squish{
                {
                    Name = "Anub'Rekhan",
                    Loot =
                    {
                        39719, 39721, 39720, 39722, 39701, 39702, 39718, 39704, 39703, 39717, 39706, 0,
                        40071, 40065, 40069, 40064, 40080, 40075, 40107, 40074, 0,
                        39714, 40208, 39716, 39712, 0,
                    },
                },
                {
                    Name = "Grand Widow Faerlina",
                    Loot =
                    {
                        39732, 39731, 39733, 39735, 39756, 39727, 39724, 39734, 39723, 39725, 39729, 39726, 0,
                        40071, 40065, 40069, 40064, 40080, 40075, 40107, 40108, 40074, 0,
                        39730, 39757, 39728, 0,
                    },
                },
                {
                    Name = "Maexxna",
                    Loot =
                    {
                        40062, 40060, 39768, 40063, 39765, 39761, 40061, 39762, 39760, 39767, 39764, 39759, 0,
                        40250, 40254, 40252, 40253, 40251, 40257, 40255, 40258, 40256, 0,
                        39766, 39763, 39758, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Noth the Plaguebringer",
                    Loot =
                    {
                        40602, 40198, 40197, 40186, 40200, 40193, 40196, 40184, 40185, 40188, 40187, 0,
                        40071, 40065, 40069, 40064, 40080, 40075, 40107, 40074, 0,
                        40192, 40189, 40190, 40191, 0,
                    },
                },
                {
                    Name = "Heigan the Unclean",
                    Loot =
                    {
                        40234, 40236, 40238, 40205, 40235, 40209, 40201, 40237, 40203, 40210, 40204, 40206, 0,
                        40250, 40254, 40252, 40253, 40251, 40257, 40255, 40258, 40256, 0,
                        40207, 40208, 40233, 0,
                    },
                },
                {
                    Name = "Loatheb",
                    Loot =
                    {
                        40637, 40638, 40639, 0,
                        40247, 40246, 40249, 40243, 40242, 40241, 40240, 0,
                        40239, 40244, 40245, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Instructor Razuvious",
                    Loot =
                    {
                        40325, 40326, 40305, 40319, 40323, 40315, 40324, 40327, 40306, 40316, 40317, 40318, 40320, 0,
                        40071, 40065, 40069, 40064, 40080, 40075, 40107, 40074, 0,
                        40321, 40322, 0,
                    },
                },
                {
                    Name = "Gothik the Harvester",
                    Loot =
                    {
                        40339, 40338, 40329, 40341, 40333, 40340, 40331, 40328, 40334, 40332, 40330, 0,
                        40250, 40254, 40252, 40253, 40251, 40257, 40255, 40258, 40256, 0,
                        40342, 40337, 40336, 40335, 0,
                    },
                },
                {
                    Name = "The Four Horsemen",
                    Loot =
                    {
                        40625, 40626, 40627, 0,
                        40349, 40344, 40352, 40347, 0,
                        40350, 40348, 40345, 40343, 40346, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Patchwerk",
                    Loot =
                    {
                        40271, 40269, 40260, 40270, 40262, 40272, 40261, 40263, 40259, 0,
                        40071, 40065, 40069, 40064, 40080, 40075, 40107, 40074, 0,
                        40267, 40268, 40273, 40264, 40266, 40265, 0,
                    },
                },
                {
                    Name = "Grobbulus",
                    Loot =
                    {
                        40287, 40286, 40351, 40289, 40277, 40285, 40288, 40283, 40282, 40275, 40279, 40274, 40278, 0,
                        40250, 40254, 40252, 40253, 40251, 40257, 40255, 40258, 40256, 0,
                        40280, 40281, 40284, 0,
                    },
                },
                {
                    Name = "Gluth",
                    Loot =
                    {
                        40637, 40638, 40639, 0,
                        40625, 40626, 40627, 0,
                        40634, 40635, 40636, 0,
                        40247, 40289, 40602, 39733, 40303, 40326, 40296, 39768, 40319, 40260, 40205, 40270, 40193, 40209, 40302, 39718, 40242, 39760, 40185, 40203, 40332, 40188, 40259, 40204, 39717, 40206, 40297, 0,
                        40191, 40350, 40281, 39714, 39730, 40343, 40239, 40280, 39716, 40265, 40346, 0,
                    },
                },
                {
                    Name = "Thaddius",
                    Loot =
                    {
                        40634, 40635, 40636, 0,
                        40303, 40301, 40296, 40304, 40299, 40302, 40298, 40294, 40297, 0,
                        40300, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Sapphiron",
                    Loot =
                    {
                        40381, 40380, 40376, 40362, 40379, 40367, 40366, 40377, 40365, 40363, 0,
                        40378, 40374, 40369, 40370, 40375, 40371, 40373, 40372, 40382, 0,
                        40368, 0,
                        44577, 0,
                    },
                },
                {
                    Name = "Kel'Thuzad",
                    Loot =
                    {
                        40631, 40632, 40633, 0,
                        40398, 0,
                        40405, 40403, 40387, 40399, 0,
                        40388, 40383, 40386, 40396, 40402, 40384, 40395, 40401, 40400, 40385, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        40409, 40414, 0,
                        40410, 40412, 0,
                        40408, 40407, 40406, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 7 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        40421, 40424, 40423, 40422, 0,
                        40416, 40419, 40418, 40417, 0,
                        40456, 40459, 40458, 40457, 0,
                        40447, 40450, 40449, 40448, 0,
                        40467, 40470, 40469, 40468, 0,
                        40461, 40465, 40463, 40462, 0,
                        40473, 40494, 40471, 40493, 0,
                        40499, 40502, 40495, 40500, 0,
                        40505, 40507, 40503, 40506, 0,
                        40516, 40518, 40514, 40517, 0,
                        40510, 40513, 40508, 40512, 0,
                        40521, 40524, 40523, 40522, 0,
                        40528, 40530, 40525, 40529, 0,
                        40546, 40548, 40544, 40547, 0,
                        40554, 40557, 40550, 40556, 0,
                        40565, 40568, 40559, 40567, 0,
                        40571, 40573, 40569, 40572, 0,
                        40576, 40578, 40574, 40577, 0,
                        40581, 40584, 40579, 40583, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        44661, 44662, 44664, 44665, 0,
                    },
                },
            },
        },
        
        -- Eye of Eternity
        [3020] = Ternary(EXPANSION_PHASE <= 3.1, {
            Name = "Eye of Eternity 10",
            ButtonName = "[10] Eye of Eternity",
            NameShort = "EoE 10",
            Color = LootReserve.Constants.Colors.Size10Tiny,
            Expansion = 2,
            Children =
            Squish{
                {
                    Name = "Malygos",
                    Loot =
                    {
                        40526, 40519, 40511, 0,
                        40486, 40474, 0,
                        40489, 40491, 40488, 40497, 40475, 0,
                        43952, 0,
                    },
                },
            },
        }),
        [3021] = {
            Name = Ternary(EXPANSION_PHASE <= 3.1, "Eye of Eternity 25", "Eye of Eternity"),
            ButtonName = Ternary(EXPANSION_PHASE <= 3.1, "[25] Eye of Eternity", "Eye of Eternity"),
            NameShort = Ternary(EXPANSION_PHASE <= 3.1, "EoE 25", "EoE"),
            Color = Ternary(EXPANSION_PHASE <= 3.1, LootReserve.Constants.Colors.Size25Tiny, LootReserve.Constants.Colors.Size10or25Tiny),
            Expansion = 2,
            Children =
            Squish{
                {
                    Name = "Malygos",
                    Loot =
                    {
                        40562, 40555, 40194, 40561, 40560, 40558, 40594, 40539, 40541, 40566, 40543, 40588, 40564, 40549, 40590, 40589, 40592, 40591, 0,
                        40532, 40531, 0,
                        43952, 0,
                    },
                },
            },
        },
        
        -- The Obsidian Sanctum
        [3030] = Ternary(EXPANSION_PHASE <= 3.1, {
            Name = "The Obsidian Sanctum 10",
            ButtonName = "[10] The Obsidian Sanctum",
            NameShort = "OS 10",
            Color = LootReserve.Constants.Colors.Size10Tiny,
            Expansion = 2,
            Children =
            Squish{
                {
                    Name = "Sartharion",
                    Loot =
                    {
                        40613, 40614, 40615, 0,
                        40428, 0,
                        40427, 40426, 40433, 40430, 0,
                        40429, 0,
                        43345, 43347, 0,
                    },
                },
                {
                    Name = "One Drake Left",
                    IndentType = 1,
                    Loot =
                    {
                        43990, 43991, 43989, 0,
                        43988, 43992, 0,
                    },
                },
                {
                    Name = "Two Drakes Left",
                    IndentType = 1,
                    Loot =
                    {
                        43995, 43998, 43996, 43994, 0,
                        43993, 0,
                    },
                },
                {
                    Name = "Three Drakes Left",
                    IndentType = 1,
                    Loot =
                    {
                        43986, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 7 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        39500, 0,
                        39495, 0,
                        39530, 39519, 0,
                        39544, 39543, 39557, 0,
                        39560, 0,
                        39582, 0,
                        39593, 39591, 39601, 0,
                        39609, 39622, 0,
                        39618, 39624, 0,
                        39632, 39634, 39639, 0,
                    },
                },
            },
        }),
        [3029] = Ternary(EXPANSION_PHASE > 3.1, {
            Name = "The Obsidian Sanctum 10",
            ButtonName = "[10] The Obsidian Sanctum",
            NameShort = "OS 10",
            Color = LootReserve.Constants.Colors.Size10Tiny,
            Expansion = 2,
            Children =
            Squish{
                {
                    Name = "Sartharion",
                    Loot =
                    {
                        40628, 40629, 40630, 0,
                        40437, 40439, 40451, 40438, 40453, 40446, 0,
                        40433, 40431, 40432, 0,
                        40455, 0,
                        43345, 43346, 0,
                    },
                },
                {
                    Name = "One Drake Left",
                    IndentType = 1,
                    Loot =
                    {
                        44002, 44003, 44004, 44000, 0,
                    },
                },
                {
                    Name = "Two Drakes Left",
                    IndentType = 1,
                    Loot =
                    {
                        44008, 44007, 44011, 44006, 0,
                        44005, 0,
                    },
                },
                {
                    Name = "Three Drakes Left",
                    IndentType = 1,
                    Loot =
                    {
                        43986, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 7 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        40420, 0,
                        40415, 0,
                        40454, 40445, 0,
                        40466, 40460, 40472, 0,
                        40496, 0,
                        40504, 0,
                        40515, 40509, 40520, 0,
                        40527, 40545, 0,
                        40552, 40563, 0,
                        40570, 40575, 40580, 0,
                    },
                },
            },
        }),
        [3031] = {
            Name = "The Obsidian Sanctum 25",
            ButtonName = "[25] The Obsidian Sanctum",
            NameShort = "OS 25",
            Color = LootReserve.Constants.Colors.Size25Tiny,
            Expansion = 2,
            Children =
            Squish{
                {
                    Name = "Sartharion",
                    Loot =
                    {
                        40628, 40629, 40630, 0,
                        40437, 40439, 40451, 40438, 40453, 40446, 0,
                        40433, 40431, 40432, 0,
                        40455, 0,
                        43345, 43346, 0,
                    },
                },
                {
                    Name = "One Drake Left",
                    IndentType = 1,
                    Loot =
                    {
                        44002, 44003, 44004, 44000, 0,
                    },
                },
                {
                    Name = "Two Drakes Left",
                    IndentType = 1,
                    Loot =
                    {
                        44008, 44007, 44011, 44006, 0,
                        44005, 0,
                    },
                },
                {
                    Name = "Three Drakes Left",
                    IndentType = 1,
                    Loot =
                    {
                        43954, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 7 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        40420, 0,
                        40415, 0,
                        40454, 40445, 0,
                        40466, 40460, 40472, 0,
                        40496, 0,
                        40504, 0,
                        40515, 40509, 40520, 0,
                        40527, 40545, 0,
                        40552, 40563, 0,
                        40570, 40575, 40580, 0,
                    },
                },
            },
        },
        
        -- Ulduar
        [3040] = Ternary(EXPANSION_PHASE <= 3.2, {
            Name = "Ulduar 10",
            ButtonName = "[10] Ulduar",
            NameShort = "Uld 10",
            Color = LootReserve.Constants.Colors.Size10,
            Expansion = 2,
            Children =
            Squish{
                {
                    Name = "Flame Leviathan",
                    Loot =
                    {
                        45289, 45291, 45288, 45283, 0,
                        45285, 45292, 45286, 0,
                        45284, 45287, 45282, 0,
                    },
                },
                {
                    Name = "All Defences Active",
                    IndentType = 1,
                    Loot =
                    {
                        45293, 45300, 45295, 0,
                        45297, 0,
                        45296, 0,
                    },
                },
                {
                    Name = "Ignis the Furnace Master",
                    Loot =
                    {
                        45312, 45316, 45321, 45310, 0,
                        45317, 45318, 45313, 0,
                        45314, 45311, 45309, 0,
                    },
                },
                {
                    Name = "Razorscale",
                    Loot =
                    {
                        45306, 45302, 45301, 45307, 45299, 45305, 45304, 0,
                        45303, 45308, 0,
                        45298, 0,
                    },
                },
                {
                    Name = "XT-002 Deconstructor",
                    Loot =
                    {
                        45694, 45677, 45686, 45687, 45679, 45676, 45680, 0,
                        45675, 0,
                        45685, 45682, 0,
                    },
                },
                {
                    Name = "Heart Broken",
                    IndentType = 1,
                    Loot =
                    {
                        45869, 45867, 0,
                        45871, 0,
                        45868, 45870, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "The Iron Council",
                    Loot =
                    {
                        45423, 45324, 45378, 45329, 45333, 45330, 0,
                        45322, 45418, 0,
                        45332, 45331, 0,
                    },
                },
                {
                    Name = "Steelbreaker Last",
                    IndentType = 1,
                    Loot =
                    {
                        45455, 0,
                        45447, 45456, 0,
                        45449, 45448, 0,
                    },
                },
                {
                    Name = "Kologarn",
                    Loot =
                    {
                        45701, 45697, 45698, 0,
                        45704, 45696, 45699, 45702, 45703, 0,
                        45700, 45695, 0,
                    },
                },
                {
                    Name = "Algalon the Observer",
                    Loot =
                    {
                        46045, 46050, 46043, 46049, 46044, 46037, 46039, 46041, 0,
                        46042, 46047, 46040, 46048, 46046, 46038, 46051, 0,
                        46052, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Auriaya",
                    Loot =
                    {
                        45832, 45865, 45864, 45709, 45711, 45712, 45708, 0,
                        45866, 0,
                        45707, 45713, 0,
                    },
                },
                {
                    Name = "Hodir",
                    Loot =
                    {
                        45650, 45651, 45652, 0,
                        45464, 0,
                        45873, 45874, 0,
                        45458, 45872, 0,
                    },
                },
                {
                    Name = "Unbroken Cache",
                    IndentType = 1,
                    Loot =
                    {
                        45888, 0,
                        45876, 45886, 45887, 45877, 0,
                    },
                },
                {
                    Name = "Thorim",
                    Loot =
                    {
                        45659, 45660, 45661, 0,
                        45927, 45894, 45893, 45895, 0,
                        45892, 0,
                    },
                },
                {
                    Name = "Sif Present",
                    IndentType = 1,
                    Loot =
                    {
                        45928, 0,
                        45933, 45931, 45929, 0,
                        45930, 0,
                    },
                },
                {
                    Name = "Freya",
                    Loot =
                    {
                        45644, 45645, 45646, 0,
                        45940, 45941, 45935, 45936, 0,
                        45934, 0,
                        46110, 0,
                    },
                },
                {
                    Name = "All Elders Alive",
                    IndentType = 1,
                    Loot =
                    {
                        45943, 0,
                        45945, 45946, 0,
                        45947, 45294, 0,
                    },
                },
                {
                    Name = "Mimiron",
                    Loot =
                    {
                        45647, 45648, 45649, 0,
                        45976, 45974, 45975, 0,
                        45973, 0,
                        45972, 0,
                    },
                },
                {
                    Name = "Self Destruct Activated",
                    IndentType = 1,
                    Loot =
                    {
                        45993, 45989, 45982, 45988, 0,
                        45990, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "General Vezax",
                    Loot =
                    {
                        46013, 46012, 46009, 46346, 45997, 0,
                        46014, 46008, 46015, 46010, 0,
                        46011, 45996, 0,
                    },
                },
                {
                    Name = "Saronite Animus Defeated",
                    IndentType = 1,
                    Loot =
                    {
                        46034, 0,
                        46032, 0,
                        46036, 46035, 46033, 0,
                    },
                },
                {
                    Name = "Yogg-Saron",
                    Loot =
                    {
                        45635, 45636, 45637, 0,
                        46030, 46019, 46028, 0,
                        46022, 46021, 0,
                        46024, 46016, 46031, 46025, 46018, 0,
                    },
                },
                {
                    Name = "One or Fewer Keepers",
                    IndentType = 1,
                    Loot =
                    {
                        46068, 46095, 0,
                        46096, 0,
                        46097, 46067, 0,
                    },
                },
                {
                    Name = "No Keepers",
                    IndentType = 1,
                    Loot =
                    {
                        46312, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        46344, 46346, 46345, 46340, 0,
                        46341, 46347, 46343, 0,
                        46351, 46350, 46342, 46339, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        45104, 45102, 45105, 45103, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        45100, 45094, 45096, 45095, 45101, 45098, 45099, 45097, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        45089, 45088, 45092, 45090, 45093, 45091, 0,
                    },
                },
                {
                    Name = "Enchanting",
                    IndentType = 1,
                    Loot =
                    {
                        46027, 46348, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 8 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        45417, 45422, 45421, 45419, 45420, 0,
                        45365, 45369, 45368, 46131, 45367, 0,
                        45391, 45393, 45395, 45392, 45394, 0,
                        45386, 45390, 45389, 45387, 45388, 0,
                        46313, 45352, 45354, 45351, 45353, 0,
                        45346, 45349, 45348, 45345, 45347, 0,
                        45356, 45359, 45358, 45355, 45357, 0,
                        45398, 45400, 45396, 45397, 45399, 0,
                        45361, 45363, 45364, 45360, 45362, 0,
                        45408, 45410, 45411, 45406, 45409, 0,
                        45402, 45404, 45405, 45401, 45403, 0,
                        45412, 45415, 45413, 45414, 45416, 0,
                        45431, 45433, 45429, 45430, 45432, 0,
                        45425, 45428, 45424, 45426, 45427, 0,
                        45342, 45344, 45340, 45341, 45343, 0,
                        45336, 45339, 45335, 45337, 45338, 0,
                        45372, 45373, 45374, 45370, 45371, 0,
                        45377, 45380, 45375, 45376, 45379, 0,
                        45382, 45385, 45381, 45383, 45384, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        46321, 46320, 46323, 46322, 0,
                    },
                },
            },
        }),
        [3039] = Ternary(EXPANSION_PHASE > 3.2, {
            Name = "Ulduar 10",
            ButtonName = "[10] Ulduar",
            NameShort = "Uld 10",
            Color = LootReserve.Constants.Colors.Size10,
            Expansion = 2,
            Children =
            Squish{
                {
                    Name = "Flame Leviathan",
                    Loot =
                    {
                        45117, 45119, 45108, 45118, 45109, 45107, 45111, 0,
                        45116, 45113, 45106, 45112, 0,
                        45114, 45115, 45110, 45086, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "All Defences Active",
                    IndentType = 1,
                    Loot =
                    {
                        45293, 45300, 45295, 0,
                        45297, 0,
                        45296, 0,
                    },
                },
                {
                    Name = "Ignis the Furnace Master",
                    Loot =
                    {
                        45186, 45185, 45162, 45164, 45187, 45167, 45161, 45166, 0,
                        45157, 45168, 45158, 0,
                        45169, 45165, 45171, 45170, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "Razorscale",
                    Loot =
                    {
                        45150, 45146, 45149, 45141, 45151, 45143, 45140, 45139, 0,
                        45138, 45148, 0,
                        45510, 45144, 45142, 45147, 45137, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "XT-002 Deconstructor",
                    Loot =
                    {
                        45253, 45258, 45260, 45259, 45249, 45251, 45252, 45248, 0,
                        45250, 45247, 0,
                        45254, 45255, 45246, 45256, 45257, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "Heart Broken",
                    IndentType = 1,
                    Loot =
                    {
                        45869, 45867, 0,
                        45871, 0,
                        45868, 45870, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "The Iron Council",
                    Loot =
                    {
                        45240, 45238, 45237, 45232, 45227, 45239, 45226, 45225, 45228, 0,
                        45224, 45193, 45236, 45235, 0,
                        45233, 45234, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "Steelbreaker Last",
                    IndentType = 1,
                    Loot =
                    {
                        45455, 0,
                        45447, 45456, 0,
                        45449, 45448, 0,
                    },
                },
                {
                    Name = "Kologarn",
                    Loot =
                    {
                        45272, 45275, 45273, 45265, 45274, 45264, 45269, 45268, 45267, 0,
                        45262, 45263, 0,
                        45270, 45271, 45266, 45261, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "Algalon the Observer",
                    Loot =
                    {
                        46045, 46050, 46043, 46049, 46044, 46037, 46039, 46041, 0,
                        46042, 46047, 46040, 46048, 46046, 46038, 46051, 0,
                        46052, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Auriaya",
                    Loot =
                    {
                        45435, 45441, 45439, 45325, 45440, 45320, 45334, 45434, 0,
                        45319, 45326, 45438, 0,
                        45436, 45437, 45315, 45327, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "Hodir",
                    Loot =
                    {
                        45632, 45633, 45634, 0,
                        45453, 45454, 45452, 0,
                        45451, 0,
                        45450, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "Unbroken Cache",
                    IndentType = 1,
                    Loot =
                    {
                        45888, 0,
                        45876, 45886, 45887, 45877, 0,
                    },
                },
                {
                    Name = "Thorim",
                    Loot =
                    {
                        45638, 45639, 45640, 0,
                        45468, 45467, 0,
                        45469, 45466, 0,
                        45463, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "Sif Present",
                    IndentType = 1,
                    Loot =
                    {
                        45928, 0,
                        45933, 45931, 45929, 0,
                        45930, 0,
                    },
                },
                {
                    Name = "Freya",
                    Loot =
                    {
                        45653, 45654, 45655, 0,
                        45483, 45482, 45481, 0,
                        45480, 45479, 0,
                        46110, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "All Elders Alive",
                    IndentType = 1,
                    Loot =
                    {
                        45943, 0,
                        45945, 45946, 0,
                        45947, 45294, 0,
                    },
                },
                {
                    Name = "Mimiron",
                    Loot =
                    {
                        45641, 45642, 45643, 0,
                        45492, 45491, 0,
                        45493, 45490, 0,
                        45489, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "Self Destruct Activated",
                    IndentType = 1,
                    Loot =
                    {
                        45993, 45989, 45982, 45988, 0,
                        45990, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "General Vezax",
                    Loot =
                    {
                        45514, 45508, 45512, 45504, 45513, 45502, 45505, 45501, 0,
                        45503, 45515, 45507, 0,
                        45509, 45145, 45498, 45511, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "Saronite Animus Defeated",
                    IndentType = 1,
                    Loot =
                    {
                        46034, 0,
                        46032, 0,
                        46036, 46035, 46033, 0,
                    },
                },
                {
                    Name = "Yogg-Saron",
                    Loot =
                    {
                        45656, 45657, 45658, 0,
                        45532, 45523, 45524, 45531, 0,
                        45529, 45525, 45530, 45522, 0,
                        45527, 45521, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "One or Fewer Keepers",
                    IndentType = 1,
                    Loot =
                    {
                        46068, 46095, 0,
                        46096, 0,
                        46097, 46067, 0,
                    },
                },
                {
                    Name = "No Keepers",
                    IndentType = 1,
                    Loot =
                    {
                        46312, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        45549, 45547, 45548, 45543, 45544, 45542, 0,
                        45541, 45540, 45539, 45538, 0,
                        45605, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        45104, 45102, 45105, 45103, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        45100, 45094, 45096, 45095, 45101, 45098, 45099, 45097, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        45089, 45088, 45092, 45090, 45093, 45091, 0,
                    },
                },
                {
                    Name = "Enchanting",
                    IndentType = 1,
                    Loot =
                    {
                        46027, 46348, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 8 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        46140, 46136, 46137, 46135, 46139, 0,
                        46129, 46134, 46130, 46132, 46133, 0,
                        46172, 46165, 46168, 46163, 46170, 0,
                        46197, 46190, 46193, 46188, 46195, 0,
                        46191, 46196, 46194, 46189, 46192, 0,
                        46184, 46187, 46186, 46183, 46185, 0,
                        46161, 46157, 46159, 46158, 46160, 0,
                        46125, 46127, 46123, 46124, 46126, 0,
                        46143, 46145, 46141, 46142, 46144, 0,
                        46209, 46211, 46206, 46207, 46210, 0,
                        46201, 46204, 46198, 46199, 46202, 0,
                        46212, 46203, 46205, 46200, 46208, 0,
                        46151, 46149, 46146, 46148, 46150, 0,
                        46166, 46167, 46162, 46164, 46169, 0,
                        46115, 46117, 46111, 46113, 46116, 0,
                        46120, 46122, 46118, 46119, 46121, 0,
                        46180, 46182, 46178, 46179, 46181, 0,
                        46156, 46152, 46154, 46155, 46153, 0,
                        46175, 46177, 46173, 46174, 46176, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        46321, 46320, 46323, 46322, 0,
                    },
                },
            },
        }),
        [3041] = {
            Name = "Ulduar 25",
            ButtonName = "[25] Ulduar",
            NameShort = "Uld 25",
            Color = LootReserve.Constants.Colors.Size25,
            Expansion = 2,
            Children =
            Squish{
                {
                    Name = "Flame Leviathan",
                    Loot =
                    {
                        45117, 45119, 45108, 45118, 45109, 45107, 45111, 0,
                        45116, 45113, 45106, 45112, 0,
                        45114, 45115, 45110, 45086, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "All Defences Active",
                    IndentType = 1,
                    Loot =
                    {
                        45135, 45136, 45134, 0,
                        45133, 0,
                        45132, 0,
                    },
                },
                {
                    Name = "Ignis the Furnace Master",
                    Loot =
                    {
                        45186, 45185, 45162, 45164, 45187, 45167, 45161, 45166, 0,
                        45157, 45168, 45158, 0,
                        45169, 45165, 45171, 45170, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "Razorscale",
                    Loot =
                    {
                        45150, 45146, 45149, 45141, 45151, 45143, 45140, 45139, 0,
                        45138, 45148, 0,
                        45510, 45144, 45142, 45147, 45137, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "XT-002 Deconstructor",
                    Loot =
                    {
                        45253, 45258, 45260, 45259, 45249, 45251, 45252, 45248, 0,
                        45250, 45247, 0,
                        45254, 45255, 45246, 45256, 45257, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "Heart Broken",
                    IndentType = 1,
                    Loot =
                    {
                        45446, 45444, 45445, 0,
                        45443, 0,
                        45442, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "The Iron Council",
                    Loot =
                    {
                        45240, 45238, 45237, 45232, 45227, 45239, 45226, 45225, 45228, 0,
                        45224, 45193, 45236, 45235, 0,
                        45233, 45234, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "Steelbreaker Last",
                    IndentType = 1,
                    Loot =
                    {
                        45245, 45244, 45241, 0,
                        45242, 45243, 0,
                        45607, 0,
                    },
                },
                {
                    Name = "Kologarn",
                    Loot =
                    {
                        45272, 45275, 45273, 45265, 45274, 45264, 45269, 45268, 45267, 0,
                        45262, 45263, 0,
                        45270, 45271, 45266, 45261, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "Algalon the Observer",
                    Loot =
                    {
                        45665, 45619, 45611, 45616, 45610, 45615, 45594, 45599, 0,
                        45609, 0,
                        45617, 45620, 45607, 45612, 45613, 45587, 45570, 0,
                        46053, 0,
                        45038, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Auriaya",
                    Loot =
                    {
                        45435, 45441, 45439, 45325, 45440, 45320, 45334, 45434, 0,
                        45319, 45326, 45438, 0,
                        45436, 45437, 45315, 45327, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "Hodir",
                    Loot =
                    {
                        45632, 45633, 45634, 0,
                        45453, 45454, 45452, 0,
                        45451, 0,
                        45450, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "Unbroken Cache",
                    IndentType = 1,
                    Loot =
                    {
                        45462, 45460, 0,
                        45461, 45459, 0,
                        45612, 45457, 0,
                    },
                },
                {
                    Name = "Thorim",
                    Loot =
                    {
                        45638, 45639, 45640, 0,
                        45468, 45467, 0,
                        45469, 45466, 0,
                        45463, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "Sif Present",
                    IndentType = 1,
                    Loot =
                    {
                        45473, 45474, 45472, 0,
                        45471, 0,
                        45570, 45470, 0,
                    },
                },
                {
                    Name = "Freya",
                    Loot =
                    {
                        45653, 45654, 45655, 0,
                        45483, 45482, 45481, 0,
                        45480, 45479, 0,
                        46110, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "All Elders Alive",
                    IndentType = 1,
                    Loot =
                    {
                        45488, 45487, 0,
                        45486, 45485, 0,
                        45484, 45613, 0,
                    },
                },
                {
                    Name = "Mimiron",
                    Loot =
                    {
                        45641, 45642, 45643, 0,
                        45492, 45491, 0,
                        45493, 45490, 0,
                        45489, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "Self Destruct Activated",
                    IndentType = 1,
                    Loot =
                    {
                        45497, 45663, 0,
                        45496, 45495, 0,
                        45494, 45620, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "General Vezax",
                    Loot =
                    {
                        45514, 45508, 45512, 45504, 45513, 45502, 45505, 45501, 0,
                        45503, 45515, 45507, 0,
                        45509, 45145, 45498, 45511, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "Saronite Animus Defeated",
                    IndentType = 1,
                    Loot =
                    {
                        45520, 45519, 0,
                        45517, 45518, 0,
                        45516, 0,
                    },
                },
                {
                    Name = "Yogg-Saron",
                    Loot =
                    {
                        45656, 45657, 45658, 0,
                        45532, 45523, 45524, 45531, 0,
                        45529, 45525, 45530, 45522, 0,
                        45527, 45521, 0,
                        45038, 0,
                    },
                },
                {
                    Name = "One or Fewer Keepers",
                    IndentType = 1,
                    Loot =
                    ConcatenateIf({
                        45537, 45536, 0,
                        45534, 45535, 0,
                        45533, 0,
                    }, EXPANSION_PHASE <= 3.2, {45038, 0,}),
                },
                {
                    Name = "No Keepers",
                    IndentType = 1,
                    Loot =
                    ConcatenateIf({
                        45693, 0,
                    }, EXPANSION_PHASE <= 3.2, {45038, 0,}),
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        45549, 45547, 45548, 45543, 45544, 45542, 0,
                        45541, 45540, 45539, 45538, 0,
                        45605, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        45104, 45102, 45105, 45103, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        45100, 45094, 45096, 45095, 45101, 45098, 45099, 45097, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        45089, 45088, 45092, 45090, 45093, 45091, 0,
                    },
                },
                {
                    Name = "Enchanting",
                    IndentType = 1,
                    Loot =
                    {
                        46027, 46348, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 8 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        46140, 46136, 46137, 46135, 46139, 0,
                        46129, 46134, 46130, 46132, 46133, 0,
                        46172, 46165, 46168, 46163, 46170, 0,
                        46197, 46190, 46193, 46188, 46195, 0,
                        46191, 46196, 46194, 46189, 46192, 0,
                        46184, 46187, 46186, 46183, 46185, 0,
                        46161, 46157, 46159, 46158, 46160, 0,
                        46125, 46127, 46123, 46124, 46126, 0,
                        46143, 46145, 46141, 46142, 46144, 0,
                        46209, 46211, 46206, 46207, 46210, 0,
                        46201, 46204, 46198, 46199, 46202, 0,
                        46212, 46203, 46205, 46200, 46208, 0,
                        46151, 46149, 46146, 46148, 46150, 0,
                        46166, 46167, 46162, 46164, 46169, 0,
                        46115, 46117, 46111, 46113, 46116, 0,
                        46120, 46122, 46118, 46119, 46121, 0,
                        46180, 46182, 46178, 46179, 46181, 0,
                        46156, 46152, 46154, 46155, 46153, 0,
                        46175, 46177, 46173, 46174, 46176, 0,
                    },
                },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        45618, 45614, 45588, 45608, 0,
                        46017, 0,
                    },
                },
            },
        },
        
        -- Trial of the Crusader
        [3051] = {
            Name = "Trial of the Crusader 10",
            ButtonName = "[10] Trial of the Crusader",
            NameShort = "ToC 10",
            Color = LootReserve.Constants.Colors.Size10,
            Expansion = 2,
            Children =
            Squish{
                { Name = "The Beasts of Northrend", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47617, 47613, 47608, 47616, 47610, 47611, 47609, 47615, 47614, 0,
                        47607, 47578, 0,
                        47612, 0,
                        
                        -- Horde
                        47855, 47857, 47853, 47860, 47850, 47852, 47851, 47859, 47858, 0,
                        47849, 47854, 0,
                        47856, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47921, 47923, 47919, 47926, 47916, 47918, 47917, 47924, 47925, 0,
                        47915, 47920, 0,
                        47922, 0,
                        
                        -- Horde
                        47994, 47996, 47992, 47999, 47989, 47991, 47990, 47998, 47997, 0,
                        47988, 47993, 0,
                        47995, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47617, 47921, 47613, 47923, 47608, 47919, 47616, 47926, 47610, 47916, 47611, 47918, 47609, 47917, 47615, 47924, 47614, 47925, 0,
                        47607, 47915, 47578, 47920, 0,
                        47612, 47922, 0,
                        
                        -- Horde
                        47855, 47994, 47857, 47996, 47853, 47992, 47860, 47999, 47850, 47989, 47852, 47991, 47851, 47990, 47859, 47998, 47858, 47997, 0,
                        47849, 47988, 47854, 47993, 0,
                        47856, 47995, 0,
                    },
                },
                { Name = "Lord Jaraxxus", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47663, 47620, 47669, 47621, 49235, 47683, 47680, 47711, 0,
                        47619, 47679, 47618, 47703, 0,
                        47676, 0,
                        
                        -- Horde
                        47861, 47865, 47863, 47866, 49236, 47867, 47869, 47870, 0,
                        47872, 47864, 47862, 47868, 0,
                        47871, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47927, 47931, 47929, 47932, 49238, 47933, 47935, 47937, 0,
                        47930, 47939, 47928, 47934, 0,
                        47938, 0,
                        
                        -- Horde
                        48000, 48004, 48002, 48005, 49237, 48006, 48008, 48009, 0,
                        48011, 48003, 48001, 48007, 0,
                        48010, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47663, 47927, 47620, 47931, 47669, 47929, 47621, 47932, 49235, 49238, 47683, 47933, 47680, 47935, 47711, 47937, 0,
                        47619, 47930, 47679, 47939, 47618, 47928, 47703, 47934, 0,
                        47676, 47938, 0,
                        
                        -- Horde
                        47861, 48000, 47865, 48004, 47863, 48002, 47866, 48005, 49236, 49237, 47867, 48006, 47869, 48008, 47870, 48009, 0,
                        47872, 48011, 47864, 48003, 47862, 48001, 47868, 48007, 0,
                        47871, 48010, 0,
                    },
                },
                { Name = "Faction Champions", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47721, 47719, 47718, 47717, 47720, 0,
                        47728, 47727, 47726, 47725, 0,
                        47724, 0,
                        
                        -- Horde
                        47873, 47878, 47875, 47876, 47877, 0,
                        47880, 47882, 47879, 47881, 0,
                        47874, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47940, 47945, 47942, 47943, 47944, 0,
                        47947, 47949, 47946, 47948, 0,
                        47941, 0,
                        
                        -- Horde
                        48012, 48017, 48014, 48015, 48016, 0,
                        48019, 48021, 48018, 48020, 0,
                        48013, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47721, 47940, 47719, 47945, 47718, 47942, 47717, 47943, 47720, 47944, 0,
                        47728, 47947, 47727, 47949, 47726, 47946, 47725, 47948, 0,
                        47724, 47941, 0,
                        
                        -- Horde
                        47873, 48012, 47878, 48017, 47875, 48014, 47876, 48015, 47877, 48016, 0,
                        47880, 48019, 47882, 48021, 47879, 48018, 47881, 48020, 0,
                        47874, 48013, 0,
                    },
                },
                { Name = "The Twin Val'kyr", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47745, 49231, 47746, 47739, 47744, 47738, 0,
                        47747, 47700, 0,
                        47742, 47736, 47737, 47743, 47740, 0,
                        
                        -- Horde
                        47889, 49232, 47891, 47887, 47893, 47885, 0,
                        47890, 47888, 0,
                        47913, 47886, 47884, 47892, 47883, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47956, 49234, 47959, 47954, 47961, 47952, 0,
                        47957, 47955, 0,
                        47958, 47953, 47951, 47960, 47950, 0,
                        
                        -- Horde
                        48028, 49233, 48034, 48026, 48038, 48024, 0,
                        48030, 48027, 0,
                        48032, 48025, 48023, 48036, 48022, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47745, 47956, 49231, 49234, 47746, 47959, 47739, 47954, 47744, 47961, 47738, 47952, 0,
                        47747, 47957, 47700, 47955, 0,
                        47742, 47958, 47736, 47953, 47737, 47951, 47743, 47960, 47740, 47950, 0,
                        
                        -- Horde
                        47889, 48028, 49232, 49233, 47891, 48034, 47887, 48026, 47893, 48038, 47885, 48024, 0,
                        47890, 48030, 47888, 48027, 0,
                        47913, 48032, 47886, 48025, 47884, 48023, 47892, 48036, 47883, 48022, 0,
                    },
                },
                { Name = "Anub'arak", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47838, 47837, 47832, 47813, 47829, 47811, 47836, 47830, 0,
                        47810, 47814, 47808, 47809, 47816, 47834, 47815, 47835, 47812, 47741, 0,
                        
                        -- Horde
                        47906, 47909, 47904, 47897, 47901, 47896, 47902, 47908, 0,
                        47899, 47903, 47898, 47894, 47905, 47911, 47900, 47910, 47895, 47907, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47974, 47977, 47972, 47965, 47969, 47964, 47976, 47970, 0,
                        47967, 47971, 47966, 47962, 47973, 47979, 47968, 47978, 47963, 47975, 0,
                        
                        -- Horde
                        48051, 48054, 48049, 48042, 48046, 48041, 48047, 48053, 0,
                        48044, 48048, 48043, 48039, 48050, 48056, 48045, 48055, 48040, 48052, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47838, 47974, 47837, 47977, 47832, 47972, 47813, 47965, 47829, 47969, 47811, 47964, 47836, 47976, 47830, 47970, 0,
                        47810, 47967, 47814, 47971, 47808, 47966, 47809, 47962, 47816, 47973, 47834, 47979, 47815, 47968, 47835, 47978, 47812, 47963, 47741, 47975, 0,
                        
                        -- Horde
                        47906, 48051, 47909, 48054, 47904, 48049, 47897, 48042, 47901, 48046, 47896, 48041, 47902, 48047, 47908, 48053, 0,
                        47899, 48044, 47903, 48048, 47898, 48043, 47894, 48039, 47905, 48050, 47911, 48056, 47900, 48045, 47910, 48055, 47895, 48040, 47907, 48052, 0,
                    },
                },
                { Separator = true },
                { Name = "Tribute Chest (Heroic only)", Header = true },
                {
                    Name = "1-24 Attempts left",
                    IndentType = 1,
                    Loot =
                    {
                        47242, 0,
                        47556, 0,
                    },
                },
                {
                    Name = "25-44 Attempts left",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        48708, 48709, 48712, 48713, 48710, 48714, 48711, 0,
                        
                        -- Horde
                        48701, 48693, 48703, 48695, 48705, 48699, 48697, 0,
                    },
                },
                {
                    Name = "45-49 Attempts left",
                    IndentType = 1,
                    Loot =
                    {
                        47242, 0,
                    },
                },
                {
                    Name = "50 Attempts left",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        49044, 0,
                        48672, 48671, 48674, 48673, 48675, 0,
                        
                        -- Horde
                        49046, 0,
                        48667, 48666, 48669, 48668, 48670, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47654, 47655, 47656, 47657, 0,
                        
                        -- Horde
                        47639, 47638, 47637, 47636, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47629, 47635, 47631, 47630, 47628, 47634, 47632, 47633, 0,
                        
                        -- Horde
                        47646, 47647, 47648, 47649, 47650, 47651, 47652, 47653, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47622, 47623, 47627, 47626, 47624, 47625, 0,
                        
                        -- Horde
                        47640, 47641, 47642, 47643, 47644, 47645, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 9 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        -- Alliance
                        47778, 47781, 47779, 47782, 47780, 0,
                        47754, 47757, 47756, 47753, 47755, 0,
                        48078, 48081, 48080, 48077, 48079, 0,
                        47984, 47987, 47986, 47983, 47985, 0,
                        48164, 48167, 48166, 48163, 48165, 0,
                        48134, 48137, 48136, 48133, 48135, 0,
                        48211, 48208, 48209, 48212, 48210, 0,
                        48225, 48227, 48223, 48224, 48226, 0,
                        48257, 48259, 48255, 48256, 48258, 0,
                        48318, 48320, 48316, 48317, 48319, 0,
                        48287, 48289, 48285, 48286, 48288, 0,
                        48348, 48350, 48346, 48347, 48349, 0,
                        48378, 48380, 48376, 48377, 48379, 0,
                        48430, 48454, 48450, 48452, 48446, 0,
                        48483, 48485, 48481, 48482, 48484, 0,
                        48540, 48542, 48538, 48539, 48541, 0,
                        48577, 48579, 48575, 48576, 48578, 0,
                        48609, 48611, 48607, 48608, 48610, 0,
                        48639, 48637, 48641, 48640, 48638, 0,
                        
                        -- Horde
                        47804, 47807, 47806, 47803, 47805, 0,
                        47771, 47768, 47769, 47772, 47770, 0,
                        48095, 48092, 48093, 48096, 48094, 0,
                        48065, 48062, 48063, 48066, 48064, 0,
                        48181, 48178, 48179, 48182, 48180, 0,
                        48151, 48148, 48149, 48152, 48150, 0,
                        48194, 48197, 48196, 48193, 48195, 0,
                        48240, 48238, 48242, 48241, 48239, 0,
                        48272, 48270, 48274, 48273, 48271, 0,
                        48333, 48331, 48335, 48334, 48332, 0,
                        48302, 48304, 48300, 48301, 48303, 0,
                        48363, 48361, 48365, 48364, 48362, 0,
                        48393, 48395, 48391, 48392, 48394, 0,
                        48463, 48465, 48461, 48462, 48464, 0,
                        48498, 48496, 48500, 48499, 48497, 0,
                        48555, 48553, 48557, 48556, 48554, 0,
                        48592, 48590, 48594, 48593, 48591, 0,
                        48624, 48622, 48626, 48625, 48623, 0,
                        48659, 48661, 48657, 48658, 48660, 0,
                    },
                },
            },
        },
        [3053] = {
            Name = "Trial of the Crusader 25",
            ButtonName = "[25] Trial of the Crusader",
            NameShort = "ToC 25",
            Color = LootReserve.Constants.Colors.Size25,
            Expansion = 2,
            Children =
            Squish{
                { Name = "The Beasts of Northrend", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        47242, 0,
                        
                        -- Alliance
                        46992, 46972, 46974, 46988, 46960, 46990, 46962, 46961, 46985, 0,
                        46970, 46976, 46959, 0,
                        46979, 46958, 46963, 0,
                        
                        -- Horde
                        47264, 47258, 47259, 47262, 47251, 47265, 47254, 47253, 47263, 0,
                        47257, 47256, 47252, 0,
                        47261, 47255, 47260, 0,
                        
                        -- Crusader Orb
                        47556,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        47242, 0,
                        
                        -- Alliance
                        46993, 46973, 46975, 46989, 46965, 46991, 46968, 46967, 46986, 0,
                        46971, 46977, 46966, 0,
                        46980, 46969, 46964, 0,
                        
                        -- Horde
                        47425, 47419, 47420, 47423, 47412, 47426, 47415, 47414, 47424, 0,
                        47418, 47417, 47413, 0,
                        47422, 47416, 47421, 0,
                        
                        -- Crusader Orb
                        47556,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        47242, 0,
                        
                        -- Alliance
                        46992, 46993, 46972, 46973, 46974, 46975, 46988, 46989, 46960, 46965, 46990, 46991, 46962, 46968, 46961, 46967, 46985, 46986, 0,
                        46970, 46971, 46976, 46977, 46959, 46966, 0,
                        46979, 46980, 46958, 46969, 46963, 46964, 0,
                        
                        -- Horde
                        47264, 47425, 47258, 47419, 47259, 47420, 47262, 47423, 47251, 47412, 47265, 47426, 47254, 47415, 47253, 47414, 47263, 47424, 0,
                        47257, 47418, 47256, 47417, 47252, 47413, 0,
                        47261, 47422, 47255, 47416, 47260, 47421, 0,
                        
                        -- Crusader Orb
                        47556,
                    },
                },
                { Name = "Lord Jaraxxus", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        47242, 0,
                        
                        -- Alliance
                        47051, 47000, 47055, 47056, 46999, 47057, 47052, 46997, 0,
                        47042, 47043, 47223, 47041, 0,
                        47053, 46996, 46994, 0,
                        
                        -- Horde
                        47274, 47270, 47277, 47280, 47268, 47279, 47273, 47269, 0,
                        47275, 47272, 47278, 47271, 0,
                        47276, 47266, 47267, 0,
                        
                        -- Crusader Orb
                        47556,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        47242, 0,
                        
                        -- Alliance
                        47062, 47004, 47066, 47068, 47002, 47067, 47061, 47003, 0,
                        47063, 47060, 47224, 47059, 0,
                        47064, 47001, 46995, 0,
                        
                        -- Horde
                        47435, 47431, 47438, 47441, 47429, 47440, 47434, 47430, 0,
                        47436, 47433, 47439, 47432, 0,
                        47437, 47427, 47428, 0,
                        
                        -- Crusader Orb
                        47556,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        47242, 0,
                        
                        -- Alliance
                        47051, 47062, 47000, 47004, 47055, 47066, 47056, 47068, 46999, 47002, 47057, 47067, 47052, 47061, 46997, 47003, 0,
                        47042, 47063, 47043, 47060, 47223, 47224, 47041, 47059, 0,
                        47053, 47064, 46996, 47001, 46994, 46995, 0,
                        
                        -- Horde
                        47274, 47435, 47270, 47431, 47277, 47438, 47280, 47441, 47268, 47429, 47279, 47440, 47273, 47434, 47269, 47430, 0,
                        47275, 47436, 47272, 47433, 47278, 47439, 47271, 47432, 0,
                        47276, 47437, 47266, 47427, 47267, 47428, 0,
                        
                        -- Crusader Orb
                        47556,
                    },
                },
                { Name = "Faction Champions", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        47242, 0,
                        
                        -- Alliance
                        47081, 47092, 47094, 47071, 47073, 47083, 47090, 47082, 47093, 47072, 0,
                        47089, 47070, 47080, 0,
                        47069, 47079, 0,
                        
                        -- Horde
                        47286, 47293, 47292, 47284, 47281, 47289, 47295, 47288, 47294, 47283, 0,
                        47291, 47282, 47290, 0,
                        47285, 47287, 0,
                        
                        -- Crusader Orb
                        47556,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        47242, 0,
                        
                        -- Alliance
                        47084, 47097, 47096, 47077, 47074, 47087, 47099, 47086, 47098, 47076, 0,
                        47095, 47075, 47088, 0,
                        47078, 47085, 0,
                        
                        -- Horde
                        47447, 47454, 47453, 47445, 47442, 47450, 47456, 47449, 47455, 47444, 0,
                        47452, 47443, 47451, 0,
                        47446, 47448, 0,
                        
                        -- Crusader Orb
                        47556,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        47242, 0,
                        
                        -- Alliance
                        47081, 47084, 47092, 47097, 47094, 47096, 47071, 47077, 47073, 47074, 47083, 47087, 47090, 47099, 47082, 47086, 47093, 47098, 47072, 47076, 0,
                        47089, 47095, 47070, 47075, 47080, 47088, 0,
                        47069, 47078, 47079, 47085, 0,
                        
                        -- Horde
                        47286, 47447, 47293, 47454, 47292, 47453, 47284, 47445, 47281, 47442, 47289, 47450, 47295, 47456, 47288, 47449, 47294, 47455, 47283, 47444, 0,
                        47291, 47452, 47282, 47443, 47290, 47451, 0,
                        47285, 47446, 47287, 47448, 0,
                        
                        -- Crusader Orb
                        47556,
                    },
                },
                { Name = "The Twin Val'kyr", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        47242, 0,
                        
                        -- Alliance
                        47126, 47141, 47107, 47140, 47106, 47142, 47108, 47121, 0,
                        47116, 47105, 47139, 47115, 0,
                        47138, 47104, 47114, 0,
                        
                        -- Horde
                        47301, 47306, 47308, 47299, 47296, 47310, 47298, 47304, 0,
                        47307, 47305, 47297, 47303, 0,
                        47309, 47300, 47302, 0,
                        
                        -- Crusader Orb
                        47556,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        47242, 0,
                        
                        -- Alliance
                        47129, 47143, 47112, 47145, 47109, 47147, 47111, 47132, 0,
                        47133, 47110, 47144, 47131, 0,
                        47146, 47113, 47130, 0,
                        
                        -- Horde
                        47462, 47467, 47469, 47460, 47457, 47471, 47459, 47465, 0,
                        47468, 47466, 47458, 47464, 0,
                        47470, 47461, 47463, 0,
                        
                        -- Crusader Orb
                        47556,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        47242, 0,
                        
                        -- Alliance
                        47126, 47129, 47141, 47143, 47107, 47112, 47140, 47145, 47106, 47109, 47142, 47147, 47108, 47111, 47121, 47132, 0,
                        47116, 47133, 47105, 47110, 47139, 47144, 47115, 47131, 0,
                        47138, 47146, 47104, 47113, 47114, 47130, 0,
                        
                        -- Horde
                        47301, 47462, 47306, 47467, 47308, 47469, 47299, 47460, 47296, 47457, 47310, 47471, 47298, 47459, 47304, 47465, 0,
                        47307, 47468, 47305, 47466, 47297, 47458, 47303, 47464, 0,
                        47309, 47470, 47300, 47461, 47302, 47463, 0,
                        
                        -- Crusader Orb
                        47556,
                    },
                },
                { Name = "Anub'arak", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        47242, 0,
                        
                        -- Alliance
                        47203, 47235, 47187, 47194, 47151, 47186, 47204, 47152, 47184, 47234, 47195, 47150, 0,
                        47225, 47183, 47054, 47149, 47182, 0,
                        47148, 47193, 47233, 0,
                        
                        -- Horde
                        47324, 47326, 47317, 47321, 47313, 47318, 47325, 47311, 47319, 47330, 47323, 47312, 0,
                        47328, 47320, 47315, 47327, 47316, 0,
                        47314, 47322, 47329, 0,
                        
                        -- Crusader Orb
                        47556,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        47242, 0,
                        
                        -- Alliance
                        47208, 47236, 47189, 47205, 47155, 47190, 47209, 47153, 47191, 47240, 47207, 47154, 0,
                        47238, 47192, 47237, 47157, 47188, 0,
                        47156, 47206, 47239, 0,
                        
                        -- Horde
                        47485, 47487, 47478, 47482, 47474, 47479, 47486, 47472, 47480, 47492, 47484, 47473, 0,
                        47490, 47481, 47476, 47489, 47477, 0,
                        47475, 47483, 47491, 0,
                        
                        -- Crusader Orb
                        47556,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        47242, 0,
                        
                        -- Alliance
                        47203, 47208, 47235, 47236, 47187, 47189, 47194, 47205, 47151, 47155, 47186, 47190, 47204, 47209, 47152, 47153, 47184, 47191, 47234, 47240, 47195, 47207, 47150, 47154, 0,
                        47225, 47238, 47183, 47192, 47054, 47237, 47149, 47157, 47182, 47188, 0,
                        47148, 47156, 47193, 47206, 47233, 47239, 0,
                        
                        -- Horde
                        47324, 47485, 47326, 47487, 47317, 47478, 47321, 47482, 47313, 47474, 47318, 47479, 47325, 47486, 47311, 47472, 47319, 47480, 47330, 47492, 47323, 47484, 47312, 47473, 0,
                        47328, 47490, 47320, 47481, 47315, 47476, 47327, 47489, 47316, 47477, 0,
                        47314, 47475, 47322, 47483, 47329, 47491, 0,
                        
                        -- Crusader Orb
                        47556,
                    },
                },
                { Separator = true },
                { Name = "Tribute Chest (Heroic only)", Header = true },
                {
                    Name = "1-24 Attempts left",
                    IndentType = 1,
                    Loot =
                    {
                        47557, 47558, 47559, 0,
                    },
                },
                {
                    Name = "25-44 Attempts left",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47517, 47524, 47526, 47519, 47515, 47506, 47521, 0,
                        
                        -- Horde
                        47518, 47525, 47528, 47520, 47516, 47513, 47523, 0,
                    },
                },
                {
                    Name = "45-49 Attempts left",
                    IndentType = 1,
                    Loot =
                    {
                        47557, 47558, 47559, 0,
                    },
                },
                {
                    Name = "50 Attempts left",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        49096, 0,
                        47553, 47552, 47547, 47545, 47549, 0,
                        
                        -- Horde
                        49098, 0,
                        47554, 47551, 47548, 47546, 47550, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47654, 47655, 47656, 47657, 0,
                        
                        -- Horde
                        47639, 47638, 47637, 47636, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47629, 47635, 47631, 47630, 47628, 47634, 47632, 47633, 0,
                        
                        -- Horde
                        47646, 47647, 47648, 47649, 47650, 47651, 47652, 47653, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47622, 47623, 47627, 47626, 47624, 47625, 0,
                        
                        -- Horde
                        47640, 47641, 47642, 47643, 47644, 47645, 0,
                    },
                },
                { Separator = true },
                { Name = "Tier 9 Pieces", Header = true },
                {
                    Name = "Normal",
                    IndentType = 2,
                    Loot =
                    {
                        -- Alliance
                        47778, 47781, 47779, 47782, 47780, 0,
                        47754, 47757, 47756, 47753, 47755, 0,
                        48078, 48081, 48080, 48077, 48079, 0,
                        47984, 47987, 47986, 47983, 47985, 0,
                        48164, 48167, 48166, 48163, 48165, 0,
                        48134, 48137, 48136, 48133, 48135, 0,
                        48211, 48208, 48209, 48212, 48210, 0,
                        48225, 48227, 48223, 48224, 48226, 0,
                        48257, 48259, 48255, 48256, 48258, 0,
                        48318, 48320, 48316, 48317, 48319, 0,
                        48287, 48289, 48285, 48286, 48288, 0,
                        48348, 48350, 48346, 48347, 48349, 0,
                        48378, 48380, 48376, 48377, 48379, 0,
                        48430, 48454, 48450, 48452, 48446, 0,
                        48483, 48485, 48481, 48482, 48484, 0,
                        48540, 48542, 48538, 48539, 48541, 0,
                        48577, 48579, 48575, 48576, 48578, 0,
                        48609, 48611, 48607, 48608, 48610, 0,
                        48639, 48637, 48641, 48640, 48638, 0,
                        
                        -- Horde
                        47804, 47807, 47806, 47803, 47805, 0,
                        47771, 47768, 47769, 47772, 47770, 0,
                        48095, 48092, 48093, 48096, 48094, 0,
                        48065, 48062, 48063, 48066, 48064, 0,
                        48181, 48178, 48179, 48182, 48180, 0,
                        48151, 48148, 48149, 48152, 48150, 0,
                        48194, 48197, 48196, 48193, 48195, 0,
                        48240, 48238, 48242, 48241, 48239, 0,
                        48272, 48270, 48274, 48273, 48271, 0,
                        48333, 48331, 48335, 48334, 48332, 0,
                        48302, 48304, 48300, 48301, 48303, 0,
                        48363, 48361, 48365, 48364, 48362, 0,
                        48393, 48395, 48391, 48392, 48394, 0,
                        48463, 48465, 48461, 48462, 48464, 0,
                        48498, 48496, 48500, 48499, 48497, 0,
                        48555, 48553, 48557, 48556, 48554, 0,
                        48592, 48590, 48594, 48593, 48591, 0,
                        48624, 48622, 48626, 48625, 48623, 0,
                        48659, 48661, 48657, 48658, 48660, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 2,
                    Loot =
                    {
                        -- Alliance
                        47789, 47792, 47791, 47788, 47790, 0,
                        47761, 47758, 47759, 47762, 47760, 0,
                        48085, 48082, 48083, 48086, 48084, 0,
                        48035, 48029, 48031, 48037, 48033, 0,
                        48171, 48168, 48169, 48172, 48170, 0,
                        48141, 48138, 48139, 48142, 48140, 0,
                        48204, 48207, 48206, 48203, 48205, 0,
                        48230, 48228, 48232, 48231, 48229, 0,
                        48262, 48260, 48264, 48263, 48261, 0,
                        48323, 48321, 48325, 48324, 48322, 0,
                        48292, 48290, 48294, 48293, 48291, 0,
                        48353, 48351, 48355, 48354, 48352, 0,
                        48383, 48381, 48385, 48384, 48382, 0,
                        48433, 48455, 48451, 48453, 48447, 0,
                        48488, 48486, 48490, 48489, 48487, 0,
                        48545, 48543, 48547, 48546, 48544, 0,
                        48582, 48580, 48584, 48583, 48581, 0,
                        48614, 48612, 48616, 48615, 48613, 0,
                        48644, 48646, 48642, 48643, 48645, 0,
                        
                        -- Horde
                        47796, 47793, 47794, 47797, 47795, 0,
                        47764, 47767, 47766, 47763, 47765, 0,
                        48088, 48091, 48090, 48087, 48089, 0,
                        48058, 48061, 48060, 48057, 48059, 0,
                        48174, 48177, 48176, 48173, 48175, 0,
                        48144, 48147, 48146, 48143, 48145, 0,
                        48201, 48198, 48199, 48202, 48200, 0,
                        48235, 48237, 48233, 48234, 48236, 0,
                        48267, 48269, 48265, 48266, 48268, 0,
                        48328, 48330, 48326, 48327, 48329, 0,
                        48307, 48309, 48305, 48306, 48308, 0,
                        48358, 48360, 48356, 48357, 48359, 0,
                        48398, 48400, 48396, 48397, 48399, 0,
                        48468, 48470, 48466, 48467, 48469, 0,
                        48493, 48495, 48491, 48492, 48494, 0,
                        48550, 48552, 48548, 48549, 48551, 0,
                        48587, 48585, 48589, 48588, 48586, 0,
                        48619, 48621, 48617, 48618, 48620, 0,
                        48649, 48647, 48651, 48650, 48648, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 2,
                    Loot =
                    {
                        -- Alliance
                        47778, 47789, 47781, 47792, 47779, 47791, 47782, 47788, 47780, 47790, 0,
                        47754, 47761, 47757, 47758, 47756, 47759, 47753, 47762, 47755, 47760, 0,
                        48078, 48085, 48081, 48082, 48080, 48083, 48077, 48086, 48079, 48084, 0,
                        47984, 48035, 47987, 48029, 47986, 48031, 47983, 48037, 47985, 48033, 0,
                        48164, 48171, 48167, 48168, 48166, 48169, 48163, 48172, 48165, 48170, 0,
                        48134, 48141, 48137, 48138, 48136, 48139, 48133, 48142, 48135, 48140, 0,
                        48211, 48204, 48208, 48207, 48209, 48206, 48212, 48203, 48210, 48205, 0,
                        48225, 48230, 48227, 48228, 48223, 48232, 48224, 48231, 48226, 48229, 0,
                        48257, 48262, 48259, 48260, 48255, 48264, 48256, 48263, 48258, 48261, 0,
                        48318, 48323, 48320, 48321, 48316, 48325, 48317, 48324, 48319, 48322, 0,
                        48287, 48292, 48289, 48290, 48285, 48294, 48286, 48293, 48288, 48291, 0,
                        48348, 48353, 48350, 48351, 48346, 48355, 48347, 48354, 48349, 48352, 0,
                        48378, 48383, 48380, 48381, 48376, 48385, 48377, 48384, 48379, 48382, 0,
                        48430, 48433, 48454, 48455, 48450, 48451, 48452, 48453, 48446, 48447, 0,
                        48483, 48488, 48485, 48486, 48481, 48490, 48482, 48489, 48484, 48487, 0,
                        48540, 48545, 48542, 48543, 48538, 48547, 48539, 48546, 48541, 48544, 0,
                        48577, 48582, 48579, 48580, 48575, 48584, 48576, 48583, 48578, 48581, 0,
                        48609, 48614, 48611, 48612, 48607, 48616, 48608, 48615, 48610, 48613, 0,
                        48639, 48644, 48637, 48646, 48641, 48642, 48640, 48643, 48638, 48645, 0,
                        
                        -- Horde
                        47804, 47796, 47807, 47793, 47806, 47794, 47803, 47797, 47805, 47795, 0,
                        47771, 47764, 47768, 47767, 47769, 47766, 47772, 47763, 47770, 47765, 0,
                        48095, 48088, 48092, 48091, 48093, 48090, 48096, 48087, 48094, 48089, 0,
                        48065, 48058, 48062, 48061, 48063, 48060, 48066, 48057, 48064, 48059, 0,
                        48181, 48174, 48178, 48177, 48179, 48176, 48182, 48173, 48180, 48175, 0,
                        48151, 48144, 48148, 48147, 48149, 48146, 48152, 48143, 48150, 48145, 0,
                        48194, 48201, 48197, 48198, 48196, 48199, 48193, 48202, 48195, 48200, 0,
                        48240, 48235, 48238, 48237, 48242, 48233, 48241, 48234, 48239, 48236, 0,
                        48272, 48267, 48270, 48269, 48274, 48265, 48273, 48266, 48271, 48268, 0,
                        48333, 48328, 48331, 48330, 48335, 48326, 48334, 48327, 48332, 48329, 0,
                        48302, 48307, 48304, 48309, 48300, 48305, 48301, 48306, 48303, 48308, 0,
                        48363, 48358, 48361, 48360, 48365, 48356, 48364, 48357, 48362, 48359, 0,
                        48393, 48398, 48395, 48400, 48391, 48396, 48392, 48397, 48394, 48399, 0,
                        48463, 48468, 48465, 48470, 48461, 48466, 48462, 48467, 48464, 48469, 0,
                        48498, 48493, 48496, 48495, 48500, 48491, 48499, 48492, 48497, 48494, 0,
                        48555, 48550, 48553, 48552, 48557, 48548, 48556, 48549, 48554, 48551, 0,
                        48592, 48587, 48590, 48585, 48594, 48589, 48593, 48588, 48591, 48586, 0,
                        48624, 48619, 48622, 48621, 48626, 48617, 48625, 48618, 48623, 48620, 0,
                        48659, 48649, 48661, 48647, 48657, 48651, 48658, 48650, 48660, 48648, 0,
                    },
                },
            },
        },
        
        -- Onyxia's Lair
        [3060] = {
            Name = "Onyxia's Lair 10",
            ButtonName = "[10] Onyxia's Lair",
            NameShort = "Ony 10",
            Color = LootReserve.Constants.Colors.Size10Tiny,
            Expansion = 2,
            Children =
            Squish{
                {
                    Name = "Onyxia",
                    Loot =
                    {
                        49315, 0,
                        49318, 0,
                        49317, 49316, 0,
                        49327, 49326, 49328, 0,
                        49322, 0,
                        49319, 0,
                        49330, 49329, 49331, 0,
                        49321, 49320, 0,
                        49333, 49332, 0,
                        49323, 49325, 49324, 0,
                        
                        49307, 49306, 49309, 49463, 49310, 0,
                        49308, 49304, 49437, 49298, 49303, 49296, 49299, 49297, 49302, 49301, 49305, 0,
                        49644, 0,
                        49295, 49294, 0,
                        49636, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        49486, 49485, 49487, 0,
                    },
                },
            },
        },
        [3061] = {
            Name = "Onyxia's Lair 25",
            ButtonName = "[25] Onyxia's Lair",
            NameShort = "Ony 25",
            Color = LootReserve.Constants.Colors.Size25Tiny,
            Expansion = 2,
            Children =
            Squish{
                {
                    Name = "Onyxia",
                    Loot =
                    {
                        49484, 0,
                        49481, 0,
                        49482, 49483, 0,
                        49472, 49473, 49471, 0,
                        49477, 0,
                        49480, 0,
                        49468, 49470, 49469, 0,
                        49478, 49479, 0,
                        49466, 49467, 0,
                        49476, 49474, 49475, 0,
                        
                        49491, 49492, 49489, 49464, 49488, 0,
                        49490, 49494, 49465, 49499, 49495, 49501, 49498, 49500, 49496, 49497, 49493, 0,
                        49644, 0,
                        49295, 49294, 0,
                        49636, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        49486, 49485, 49487, 0,
                    },
                },
            },
        },
        
        -- Icecrown Citadel
        [3071] = {
            Name = "Icecrown Citadel 10",
            ButtonName = "[10] Icecrown Citadel",
            NameShort = "ICC 10",
            Color = LootReserve.Constants.Colors.Size10,
            Expansion = 2,
            Children =
            Squish{
                { Name = "Lord Marrowgar", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        50773, 50774, 50762, 50775, 50772, 0,
                        50764, 50763, 50339, 0,
                        50771, 50761, 50759, 50760, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        51930, 51929, 51935, 51928, 51931, 0,
                        51933, 51934, 50346, 0,
                        51932, 51936, 51938, 51937, 0,
                        49908, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        50773, 51930, 50774, 51929, 50762, 51935, 50775, 51928, 50772, 51931, 0,
                        50764, 51933, 50763, 51934, 50339, 50346, 0,
                        50771, 51932, 50761, 51936, 50759, 51938, 50760, 51937, 0,
                        49908, 0,
                    },
                },
                { Name = "Lady Deathwhisper", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        50785, 50782, 50780, 50778, 50783, 50777, 50784, 50779, 50786, 0,
                        50342, 0,
                        50781, 50776, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        51918, 51921, 51923, 51925, 51920, 51926, 51919, 51924, 51917, 0,
                        50343, 0,
                        51922, 51927, 0,
                        49908, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        50785, 51918, 50782, 51921, 50780, 51923, 50778, 51925, 50783, 51920, 50777, 51926, 50784, 51919, 50779, 51924, 50786, 51917, 0,
                        50342, 50343, 0,
                        50781, 51922, 50776, 51927, 0,
                        49908, 0,
                    },
                },
                { Name = "Icecrown Gunship Battle", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        50795, 50797, 50792, 50789, 50796, 50788, 0,
                        50791, 50790, 50340, 0,
                        50793, 50787, 50794, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        51908, 51906, 51911, 51914, 51907, 51915, 0,
                        51912, 51913, 50345, 0,
                        51910, 51916, 51909, 0,
                        49908, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        50795, 51908, 50797, 51906, 50792, 51911, 50789, 51914, 50796, 51907, 50788, 51915, 0,
                        50791, 51912, 50790, 51913, 50340, 50345, 0,
                        50793, 51910, 50787, 51916, 50794, 51909, 0,
                        49908, 0,
                    },
                },
                { Name = "Deathbringer Saurfang", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        50807, 50804, 50799, 50806, 50800, 50801, 50802, 50808, 0,
                        50809, 50803, 0,
                        50798, 50805, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        51896, 51899, 51904, 51897, 51903, 51902, 51901, 51895, 0,
                        51894, 51900, 0,
                        51905, 51898, 0,
                        49908, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        50807, 51896, 50804, 51899, 50799, 51904, 50806, 51897, 50800, 51903, 50801, 51902, 50802, 51901, 50808, 51895, 0,
                        50809, 51894, 50803, 51900, 0,
                        50798, 51905, 50805, 51898, 0,
                        49908, 0,
                    },
                },
                { Name = "Festergut", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        50988, 50990, 50985, 50858, 50812, 50967, 50811, 0,
                        50859, 50852, 50986, 0,
                        50810, 50966, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        51883, 51882, 51885, 51889, 51891, 51886, 51892, 0,
                        51888, 51890, 51884, 0,
                        51893, 51887, 0,
                        49908, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        50988, 51883, 50990, 51882, 50985, 51885, 50858, 51889, 50812, 51891, 50967, 51886, 50811, 51892, 0,
                        50859, 51888, 50852, 51890, 50986, 51884, 0,
                        50810, 51893, 50966, 51887, 0,
                        49908, 0,
                    },
                },
                { Name = "Rotface", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        51007, 51005, 51009, 51002, 51006, 51000, 0,
                        51008, 51001, 0,
                        51003, 51004, 50998, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        51872, 51874, 51870, 51877, 51873, 51879, 0,
                        51871, 51878, 0,
                        51876, 51875, 51881, 0,
                        49908, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        51007, 51872, 51005, 51874, 51009, 51870, 51002, 51877, 51006, 51873, 51000, 51879, 0,
                        51008, 51871, 51001, 51878, 0,
                        51003, 51876, 51004, 51875, 50998, 51881, 0,
                        49908, 0,
                    },
                },
                { Name = "Professor Putricide", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        51020, 51017, 51013, 51015, 51019, 51014, 51018, 0,
                        51012, 51016, 50341, 0,
                        51011, 51010, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        51859, 51862, 51866, 51864, 51860, 51865, 51861, 0,
                        51867, 51863, 50344, 0,
                        51868, 51869, 0,
                        49908, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        51020, 51859, 51017, 51862, 51013, 51866, 51015, 51864, 51019, 51860, 51014, 51865, 51018, 51861, 0,
                        51012, 51867, 51016, 51863, 50341, 50344, 0,
                        51011, 51868, 51010, 51869, 0,
                        49908, 0,
                    },
                },
                { Name = "Blood Prince Council", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        51379, 51380, 51023, 51325, 51383, 51025, 0,
                        51382, 51381, 51024, 0,
                        51021, 51022, 51326, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        51851, 51850, 51856, 51853, 51847, 51854, 0,
                        51848, 51849, 51855, 0,
                        51858, 51857, 51852, 0,
                        49908, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        51379, 51851, 51380, 51850, 51023, 51856, 51325, 51853, 51383, 51847, 51025, 51854, 0,
                        51382, 51848, 51381, 51849, 51024, 51855, 0,
                        51021, 51858, 51022, 51857, 51326, 51852, 0,
                        49908, 0,
                    },
                },
                { Name = "Blood-Queen Lana'thel", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        51554, 51552, 51550, 51551, 51386, 51556, 51555, 0,
                        51548, 51387, 0,
                        51384, 51385, 51553, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        51837, 51839, 51841, 51840, 51844, 51835, 51836, 0,
                        51842, 51843, 0,
                        51846, 51845, 51838, 0,
                        49908, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        51554, 51837, 51552, 51839, 51550, 51841, 51551, 51840, 51386, 51844, 51556, 51835, 51555, 51836, 0,
                        51548, 51842, 51387, 51843, 0,
                        51384, 51846, 51385, 51845, 51553, 51838, 0,
                        49908, 0,
                    },
                },
                { Name = "Valithria Dreamwalker", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        51777, 51585, 51565, 51583, 51566, 51586, 51563, 51564, 0,
                        51584, 0,
                        51562, 51582, 51561, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        51823, 51825, 51830, 51827, 51829, 51824, 51832, 51831, 0,
                        51826, 0,
                        51833, 51828, 51834, 0,
                        49908, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        51777, 51823, 51585, 51825, 51565, 51830, 51583, 51827, 51566, 51829, 51586, 51824, 51563, 51832, 51564, 51831, 0,
                        51584, 51826, 0,
                        51562, 51833, 51582, 51828, 51561, 51834, 0,
                        49908, 0,
                    },
                },
                { Name = "Sindragosa", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        51790, 51783, 51789, 51792, 51785, 51782, 51786, 51787, 0,
                        51779, 0,
                        51784, 51788, 51791, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        51813, 51820, 51814, 51811, 51818, 51821, 51817, 51816, 0,
                        51822, 0,
                        51819, 51815, 51812, 0,
                        49908, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        51790, 51813, 51783, 51820, 51789, 51814, 51792, 51811, 51785, 51818, 51782, 51821, 51786, 51817, 51787, 51816, 0,
                        51779, 51822, 0,
                        51784, 51819, 51788, 51815, 51791, 51812, 0,
                        49908, 0,
                    },
                },
                { Name = "The Lich King", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        51801, 51803, 51800, 51795, 51798, 51796, 51799, 51797, 51802, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        51941, 51939, 51942, 51947, 51944, 51946, 51943, 51945, 51940, 0,
                        49908, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        51801, 51941, 51803, 51939, 51800, 51942, 51795, 51947, 51798, 51944, 51796, 51946, 51799, 51943, 51797, 51945, 51802, 51940, 0,
                        49908, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        50449, 50450, 50451, 0,
                        50452, 50447, 50453, 0,
                        50444, 0,
                        52019, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Tier 10 Pieces",
                    IndentType = 2,
                    Loot =
                    {
                        51208, 51205, 51206, 51209, 51207, 0,
                        51158, 51155, 51156, 51159, 51157, 0,
                        51184, 51182, 51180, 51183, 51181, 0,
                        51178, 51175, 51176, 51179, 51177, 0,
                        51149, 51147, 51145, 51148, 51146, 0,
                        51137, 51135, 51139, 51138, 51136, 0,
                        51143, 51140, 51141, 51144, 51142, 0,
                        51187, 51185, 51189, 51188, 51186, 0,
                        51153, 51151, 51150, 51154, 51152, 0,
                        51202, 51204, 51200, 51201, 51203, 0,
                        51192, 51194, 51190, 51191, 51193, 0,
                        51197, 51199, 51195, 51196, 51198, 0,
                        51212, 51210, 51214, 51213, 51211, 0,
                        51218, 51215, 51219, 51217, 51216, 0,
                        51127, 51125, 51129, 51128, 51126, 0,
                        51133, 51130, 51134, 51132, 51131, 0,
                        51167, 51166, 51165, 51169, 51168, 0,
                        51162, 51160, 51164, 51163, 51161, 0,
                        51173, 51170, 51174, 51172, 51171, 0,
                    },
                },
            },
        },
        [3073] = {
            Name = "Icecrown Citadel 25",
            ButtonName = "[25] Icecrown Citadel",
            NameShort = "ICC 25",
            Color = LootReserve.Constants.Colors.Size25,
            Expansion = 2,
            Children =
            Squish{
                { Name = "Lord Marrowgar", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        49978, 49979, 49950, 49952, 49980, 49951, 49960, 49964, 0,
                        49975, 49949, 49977, 49967, 0,
                        49968, 50415, 49976, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        50613, 50615, 50607, 50605, 50617, 50606, 50611, 50612, 0,
                        50609, 50604, 50614, 50610, 0,
                        50608, 50709, 50616, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        49978, 50613, 49979, 50615, 49950, 50607, 49952, 50605, 49980, 50617, 49951, 50606, 49960, 50611, 49964, 50612, 0,
                        49975, 50609, 49949, 50604, 49977, 50614, 49967, 50610, 0,
                        49968, 50608, 50415, 50709, 49976, 50616, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                { Name = "Lady Deathwhisper", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        49991, 49994, 49987, 49996, 49988, 49993, 49986, 49995, 49983, 0,
                        49989, 49985, 49990, 0,
                        49982, 49992, 50034, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        50643, 50651, 50646, 50649, 50645, 50652, 50640, 50650, 50639, 0,
                        50647, 50642, 50644, 0,
                        50641, 50648, 50638, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        49991, 50643, 49994, 50651, 49987, 50646, 49996, 50649, 49988, 50645, 49993, 50652, 49986, 50640, 49995, 50650, 49983, 50639, 0,
                        49989, 50647, 49985, 50642, 49990, 50644, 0,
                        49982, 50641, 49992, 50648, 50034, 50638, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                { Name = "Icecrown Gunship Battle", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        50006, 50011, 50001, 50009, 50000, 50003, 50002, 50010, 0,
                        49998, 50005, 50008, 49999, 50359, 50352, 0,
                        50411, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        50661, 50663, 50656, 50665, 50655, 50660, 50659, 50667, 0,
                        50653, 50658, 50664, 50657, 50366, 50349, 0,
                        50654, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        50006, 50661, 50011, 50663, 50001, 50656, 50009, 50665, 50000, 50655, 50003, 50660, 50002, 50659, 50010, 50667, 0,
                        49998, 50653, 50005, 50658, 50008, 50664, 49999, 50657, 50359, 50366, 50352, 50349, 0,
                        50411, 50654, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                { Name = "Deathbringer Saurfang", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        50333, 50015, 0,
                        50014, 50362, 0,
                        50412, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        52030, 52029, 52028, 0,
                        50670, 50671, 0,
                        50668, 50363, 0,
                        50672, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        52030, 52029, 52028, 0,
                        50333, 50670, 50015, 50671, 0,
                        50014, 50668, 50362, 50363, 0,
                        50412, 50672, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                { Name = "Festergut", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        50063, 50056, 50062, 50042, 50041, 50059, 50038, 50064, 50413, 50060, 50037, 50036, 0,
                        50061, 50414, 0,
                        50035, 50040, 0,
                        49908, 0,
                        50274, 50226, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        50702, 50694, 50699, 50697, 50696, 50698, 50689, 50703, 50688, 50701, 50690, 50691, 0,
                        50700, 50693, 0,
                        50692, 50695, 0,
                        49908, 0,
                        50274, 50226, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        50063, 50702, 50056, 50694, 50062, 50699, 50042, 50697, 50041, 50696, 50059, 50698, 50038, 50689, 50064, 50703, 50413, 50688, 50060, 50701, 50037, 50690, 50036, 50691, 0,
                        50061, 50700, 50414, 50693, 0,
                        50035, 50692, 50040, 50695, 0,
                        49908, 0,
                        50274, 50226, 0,
                    },
                },
                { Name = "Rotface", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        50032, 50026, 50021, 50022, 50030, 50020, 50024, 50027, 0,
                        50019, 50023, 50025, 50353, 0,
                        50028, 50016, 50033, 0,
                        49908, 0,
                        50274, 50231, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        50686, 50679, 50675, 50673, 50687, 50674, 50681, 50680, 0,
                        50677, 50682, 50678, 50348, 0,
                        50685, 50676, 50684, 0,
                        49908, 0,
                        50274, 50231, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        50032, 50686, 50026, 50679, 50021, 50675, 50022, 50673, 50030, 50687, 50020, 50674, 50024, 50681, 50027, 50680, 0,
                        50019, 50677, 50023, 50682, 50025, 50678, 50353, 50348, 0,
                        50028, 50685, 50016, 50676, 50033, 50684, 0,
                        50274, 50231, 0,
                    },
                },
                { Name = "Professor Putricide", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        50067, 50069, 0,
                        50351, 0,
                        50179, 50068, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        52030, 52029, 52028, 0,
                        50707, 50705, 0,
                        50706, 0,
                        50708, 50704, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        52030, 52029, 52028, 0,
                        50067, 50707, 50069, 50705, 0,
                        50351, 50706, 0,
                        50179, 50708, 50068, 50704, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                { Name = "Blood Prince Council", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        50172, 50176, 50073, 50171, 50177, 50071, 50072, 50175, 50075, 0,
                        50074, 50174, 50170, 0,
                        50173, 50184, 49919, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        50717, 50722, 50713, 50715, 50723, 50711, 50712, 50721, 50716, 0,
                        50718, 50720, 50714, 0,
                        50719, 50710, 50603, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        50172, 50717, 50176, 50722, 50073, 50713, 50171, 50715, 50177, 50723, 50071, 50711, 50072, 50712, 50175, 50721, 50075, 50716, 0,
                        50074, 50718, 50174, 50720, 50170, 50714, 0,
                        50173, 50719, 50184, 50710, 49919, 50603, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                { Name = "Blood-Queen Lana'thel", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        50182, 50180, 50354, 0,
                        50178, 50181, 50065, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        52030, 52029, 52028, 0,
                        50724, 50728, 50726, 0,
                        50727, 50725, 50729, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        52030, 52029, 52028, 0,
                        50182, 50724, 50180, 50728, 50354, 50726, 0,
                        50178, 50727, 50181, 50725, 50065, 50729, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                { Name = "Valithria Dreamwalker", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        50418, 50417, 50202, 50188, 50187, 50199, 50192, 50416, 50190, 0,
                        50205, 50195, 50185, 50186, 0,
                        50183, 50472, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        50629, 50630, 50626, 50619, 50620, 50623, 50624, 50632, 50625, 0,
                        50628, 50627, 50622, 50618, 0,
                        50621, 50631, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        50418, 50629, 50417, 50630, 50202, 50626, 50188, 50619, 50187, 50620, 50199, 50623, 50192, 50624, 50416, 50632, 50190, 50625, 0,
                        50205, 50628, 50195, 50627, 50185, 50622, 50186, 50618, 0,
                        50183, 50621, 50472, 50631, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                { Name = "Sindragosa", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        50421, 50424, 50360, 50361, 0,
                        50423, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        52030, 52029, 52028, 0,
                        50633, 50636, 50365, 50364, 0,
                        50635, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        52030, 52029, 52028, 0,
                        50421, 50633, 50424, 50636, 50360, 50365, 50361, 50364, 0,
                        50423, 50635, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                { Name = "The Lich King", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        50426, 50427, 50070, 50012, 50428, 49997, 50425, 50429, 49981, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        52030, 52029, 52028, 0,
                        50736, 50732, 50730, 50737, 50734, 50738, 50735, 50731, 50733, 0,
                        50818, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        52027, 52026, 52025, 0,
                        52030, 52029, 52028, 0,
                        50426, 50736, 50427, 50732, 50070, 50730, 50012, 50737, 50428, 50734, 49997, 50738, 50425, 50735, 50429, 50731, 49981, 50733, 0,
                        50818, 0,
                        49908, 0,
                        50274, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        50449, 50450, 50451, 0,
                        50452, 50447, 50453, 0,
                        50444, 0,
                        52019, 0,
                    },
                },
                { Separator = true },
                { Name = "Tier 10 Pieces", Header = true },
                {
                    Name = "Normal",
                    IndentType = 2,
                    Loot =
                    {
                        51208, 51205, 51206, 51209, 51207, 0,
                        51158, 51155, 51156, 51159, 51157, 0,
                        51184, 51182, 51180, 51183, 51181, 0,
                        51178, 51175, 51176, 51179, 51177, 0,
                        51149, 51147, 51145, 51148, 51146, 0,
                        51137, 51135, 51139, 51138, 51136, 0,
                        51143, 51140, 51141, 51144, 51142, 0,
                        51187, 51185, 51189, 51188, 51186, 0,
                        51153, 51151, 51150, 51154, 51152, 0,
                        51202, 51204, 51200, 51201, 51203, 0,
                        51192, 51194, 51190, 51191, 51193, 0,
                        51197, 51199, 51195, 51196, 51198, 0,
                        51212, 51210, 51214, 51213, 51211, 0,
                        51218, 51215, 51219, 51217, 51216, 0,
                        51127, 51125, 51129, 51128, 51126, 0,
                        51133, 51130, 51134, 51132, 51131, 0,
                        51167, 51166, 51165, 51169, 51168, 0,
                        51162, 51160, 51164, 51163, 51161, 0,
                        51173, 51170, 51174, 51172, 51171, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 2,
                    Loot =
                    {
                        51231, 51234, 51233, 51230, 51232, 0,
                        51281, 51284, 51283, 51280, 51282, 0,
                        51255, 51257, 51259, 51256, 51258, 0,
                        51261, 51264, 51263, 51260, 51262, 0,
                        51290, 51292, 51294, 51291, 51293, 0,
                        51302, 51304, 51300, 51301, 51303, 0,
                        51296, 51299, 51298, 51295, 51297, 0,
                        51252, 51254, 51250, 51251, 51253, 0,
                        51286, 51288, 51289, 51285, 51287, 0,
                        51237, 51235, 51239, 51238, 51236, 0,
                        51247, 51245, 51249, 51248, 51246, 0,
                        51242, 51240, 51244, 51243, 51241, 0,
                        51227, 51229, 51225, 51226, 51228, 0,
                        51221, 51224, 51220, 51222, 51223, 0,
                        51312, 51314, 51310, 51311, 51313, 0,
                        51306, 51309, 51305, 51307, 51308, 0,
                        51272, 51273, 51274, 51270, 51271, 0,
                        51277, 51279, 51275, 51276, 51278, 0,
                        51266, 51269, 51265, 51267, 51268, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 2,
                    Loot =
                    {
                        51208, 51231, 51205, 51234, 51206, 51233, 51209, 51230, 51207, 51232, 0,
                        51158, 51281, 51155, 51284, 51156, 51283, 51159, 51280, 51157, 51282, 0,
                        51184, 51255, 51182, 51257, 51180, 51259, 51183, 51256, 51181, 51258, 0,
                        51178, 51261, 51175, 51264, 51176, 51263, 51179, 51260, 51177, 51262, 0,
                        51149, 51290, 51147, 51292, 51145, 51294, 51148, 51291, 51146, 51293, 0,
                        51137, 51302, 51135, 51304, 51139, 51300, 51138, 51301, 51136, 51303, 0,
                        51143, 51296, 51140, 51299, 51141, 51298, 51144, 51295, 51142, 51297, 0,
                        51187, 51252, 51185, 51254, 51189, 51250, 51188, 51251, 51186, 51253, 0,
                        51153, 51286, 51151, 51288, 51150, 51289, 51154, 51285, 51152, 51287, 0,
                        51202, 51237, 51204, 51235, 51200, 51239, 51201, 51238, 51203, 51236, 0,
                        51192, 51247, 51194, 51245, 51190, 51249, 51191, 51248, 51193, 51246, 0,
                        51197, 51242, 51199, 51240, 51195, 51244, 51196, 51243, 51198, 51241, 0,
                        51212, 51227, 51210, 51229, 51214, 51225, 51213, 51226, 51211, 51228, 0,
                        51218, 51221, 51215, 51224, 51219, 51220, 51217, 51222, 51216, 51223, 0,
                        51127, 51312, 51125, 51314, 51129, 51310, 51128, 51311, 51126, 51313, 0,
                        51133, 51306, 51130, 51309, 51134, 51305, 51132, 51307, 51131, 51308, 0,
                        51167, 51272, 51166, 51273, 51165, 51274, 51169, 51270, 51168, 51271, 0,
                        51162, 51277, 51160, 51279, 51164, 51275, 51163, 51276, 51161, 51278, 0,
                        51173, 51266, 51170, 51269, 51174, 51265, 51172, 51267, 51171, 51268, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        49623, 0,
                    },
                },
            },
        },
        
        -- The Ruby Sanctum
        [3081] = {
            Name = "The Ruby Sanctum 10",
            ButtonName = "[10] The Ruby Sanctum",
            NameShort = "RS 10",
            Color = LootReserve.Constants.Colors.Size10Tiny,
            Expansion = 2,
            Children =
            Squish{
                { Name = "Halion", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        53118, 53114, 53117, 53113, 53119, 53112, 53121, 53111, 0,
                        53115, 53103, 53116, 53110, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        54562, 54561, 54560, 54566, 54558, 54559, 54565, 54564, 0,
                        54556, 54557, 54563, 54567, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        53118, 54562, 53114, 54561, 53117, 54560, 53113, 54566, 53119, 54558, 53112, 54559, 53121, 54565, 53111, 54564, 0,
                        53115, 54556, 53103, 54557, 53116, 54563, 53110, 54567, 0,
                    },
                },
            },
        },
        [3083] = {
            Name = "The Ruby Sanctum 25",
            ButtonName = "[25] The Ruby Sanctum",
            NameShort = "RS 25",
            Color = LootReserve.Constants.Colors.Size25Tiny,
            Expansion = 2,
            Children =
            Squish{
                { Name = "Halion", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        53486, 53134, 53126, 53488, 53127, 53125, 53487, 53129, 0,
                        53489, 53132, 53490, 53133, 54572, 54573, 54571, 54569, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        54582, 54584, 54580, 54587, 54577, 54578, 54586, 54579, 0,
                        54583, 54581, 54585, 54576, 54588, 54589, 54591, 54590, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        53486, 54582, 53134, 54584, 53126, 54580, 53488, 54587, 53127, 54577, 53125, 54578, 53487, 54586, 53129, 54579, 0,
                        53489, 54583, 53132, 54581, 53490, 54585, 53133, 54576, 54572, 54588, 54573, 54589, 54571, 54591, 54569, 54590, 0,
                    },
                },
            },
        },
        
        -- Vault of Archavon
        [3090] = {
            Name = "Vault of Archavon 10",
            ButtonName = "[10] Vault of Archavon",
            NameShort = "VoA 10",
            Color = LootReserve.Constants.Colors.Size10Tiny,
            Expansion = 2,
            Children =
            Squish{
                { Name = "Archavon the Stone Watcher", Header = true },
                {
                    Name = "PvE Sets",
                    IndentType = 1,
                    Loot =
                    {
                        39497, 39498, 39500, 0,
                        39492, 39493, 39495, 0,
                        39523, 39528, 39530, 0,
                        39515, 39517, 39519, 0,
                        39547, 39546, 39544, 0,
                        39538, 39539, 39543, 0,
                        39554, 39555, 39557, 0,
                        39558, 39564, 39560, 0,
                        39579, 39580, 39582, 0,
                        39592, 39595, 39593, 0,
                        39588, 39589, 39591, 0,
                        39597, 39603, 39601, 0,
                        39606, 39607, 39609, 0,
                        39611, 39612, 39622, 0,
                        39617, 39620, 39618, 0,
                        39623, 39626, 39624, 0,
                        39629, 39630, 39632, 0,
                        39633, 39636, 39634, 0,
                        39638, 39641, 39639, 0,
                    },
                },
                {
                    Name = "PvP Sets",
                    IndentType = 1,
                    Loot =
                    {
                        42001, 42015, 42003, 0,
                        41950, 41969, 41957, 0,
                        41919, 41938, 41925, 0,
                        41857, 41872, 41862, 0,
                        41314, 41291, 41302, 0,
                        41308, 41284, 41296, 0,
                        41659, 41771, 41665, 0,
                        41648, 41765, 41653, 0,
                        41085, 41141, 41203, 0,
                        40989, 41005, 41031, 0,
                        40988, 40999, 41025, 0,
                        41079, 41135, 41162, 0,
                        40783, 40801, 40840, 0,
                        40781, 40803, 40841, 0,
                        40904, 40925, 40937, 0,
                        40782, 40802, 40842, 0,
                    },
                },
                Ternary(EXPANSION_PHASE >= 3.2, { Separator = true }),
                Ternary(EXPANSION_PHASE >= 3.2, { Name = "Emalon the Storm Watcher", Header = true }),
                Ternary(EXPANSION_PHASE >= 3.2, {
                    Name = "PvE Sets",
                    IndentType = 1,
                    Loot =
                    {
                        45419, 45420, 0,
                        46131, 45367, 0,
                        45392, 45394, 0,
                        45387, 45388, 0,
                        45351, 45353, 0,
                        45345, 45347, 0,
                        45355, 45357, 0,
                        45397, 45399, 0,
                        45360, 45362, 0,
                        45406, 45409, 0,
                        45401, 45403, 0,
                        45414, 45416, 0,
                        45430, 45432, 0,
                        45426, 45427, 0,
                        45341, 45343, 0,
                        45337, 45338, 0,
                        45370, 45371, 0,
                        45376, 45379, 0,
                        45383, 45384, 0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 3.2, {
                    Name = "PvP Sets",
                    IndentType = 1,
                    Loot =
                    {
                        42016, 42004, 0,
                        41970, 41958, 0,
                        41939, 41926, 0,
                        41873, 41863, 0,
                        41315, 41292, 0,
                        41309, 41286, 0,
                        41660, 41772, 0,
                        41766, 41654, 0,
                        41142, 41204, 0,
                        41006, 41032, 0,
                        41000, 41026, 0,
                        41136, 41198, 0,
                        40804, 40844, 0,
                        40806, 40845, 0,
                        40926, 40938, 0,
                        40805, 40846, 0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 3.3, { Separator = true }),
                Ternary(EXPANSION_PHASE >= 3.3, {
                    Name = "Koralon the Flame Watcher",
                    Loot =
                    {
                        -- Alliance
                        43959, 0,
                        
                        -- Horde
                        44083, 0,
                        
                        41909, 41898, 41903, 41893, 41881, 41885, 0,
                        41640, 41630, 41635, 41625, 41617, 41621, 41840, 41832, 41836, 0,
                        41065, 41070, 41075, 41060, 41051, 41055, 41225, 41235, 41230, 0,
                        40983, 40976, 40977, 40889, 40881, 40882, 0,
                        42071, 42073, 42069, 42072, 42070, 42074, 42075, 0,
                        42037, 42039, 42036, 42040, 42038, 46373, 42034, 42035, 0,
                        42116, 42117, 0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 3.3, {
                    Name = "PvE Sets",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47783, 47785, 0,
                        47752, 47750, 0,
                        48072, 48074, 0,
                        47982, 47980, 0,
                        48162, 48160, 0,
                        48132, 48130, 0,
                        48213, 48215, 0,
                        48222, 48220, 0,
                        48254, 48252, 0,
                        48312, 48314, 0,
                        48284, 48282, 0,
                        48342, 48344, 0,
                        48375, 48373, 0,
                        48449, 48445, 0,
                        48480, 48476, 0,
                        48537, 48533, 0,
                        48574, 48568, 0,
                        48603, 48605, 0,
                        48633, 48635, 0,
                        
                        -- Horde
                        47802, 47800, 0,
                        47773, 47775, 0,
                        48097, 48099, 0,
                        48067, 48069, 0,
                        48183, 48185, 0,
                        48153, 48155, 0,
                        48192, 48190, 0,
                        48244, 48246, 0,
                        48276, 48278, 0,
                        48337, 48339, 0,
                        48296, 48298, 0,
                        48367, 48369, 0,
                        48387, 48389, 0,
                        48457, 48459, 0,
                        48502, 48504, 0,
                        48559, 48561, 0,
                        48598, 48596, 0,
                        48630, 48628, 0,
                        48653, 48655, 0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 3.3, {
                    Name = "PvP Sets",
                    IndentType = 1,
                    Loot =
                    {
                        42017, 42005, 0,
                        41971, 41959, 0,
                        41940, 41927, 0,
                        41874, 41864, 0,
                        41293, 41304, 0,
                        41287, 41298, 0,
                        41773, 41667, 0,
                        41767, 41655, 0,
                        41143, 41205, 0,
                        41007, 41033, 0,
                        41001, 41027, 0,
                        41137, 41199, 0,
                        40807, 40847, 0,
                        40809, 40848, 0,
                        40927, 40939, 0,
                        40808, 40849, 0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 3.4, { Separator = true }),
                Ternary(EXPANSION_PHASE >= 3.4, {
                    Name = "Toravon the Ice Watcher",
                    Loot =
                    {
                        -- Alliance
                        43959, 0,
                        
                        -- Horde
                        44083, 0,
                        
                        41910, 41899, 41904, 41894, 41882, 41886, 49181, 49179, 49183, 0,
                        41641, 41631, 41636, 41626, 41618, 41622, 41841, 41833, 41837, 0,
                        41066, 41071, 41076, 41061, 41052, 41056, 41226, 41236, 41231, 0,
                        40984, 40978, 40979, 40890, 40883, 40884, 0,
                        42078, 42080, 42076, 42079, 42077, 42081, 42082, 0,
                        42044, 42046, 42043, 42047, 42045, 46374, 42041, 42042, 0,
                        42118, 42119, 0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 3.4, {
                    Name = "PvE Sets",
                    IndentType = 1,
                    Loot =
                    {
                        50240, 50242, 0,
                        50275, 50277, 0,
                        50391, 50393, 0,
                        50766, 50769, 0,
                        50822, 50820, 0,
                        50107, 50109, 0,
                        50827, 50825, 0,
                        50088, 50090, 0,
                        50114, 50116, 0,
                        50842, 50844, 0,
                        50836, 50838, 0,
                        50831, 50833, 0,
                        50079, 50081, 0,
                        50849, 50847, 0,
                        50095, 50097, 0,
                        50856, 50854, 0,
                        50868, 50866, 0,
                        50327, 50325, 0,
                        50863, 50861, 0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 3.4, {
                    Name = "PvP Sets",
                    IndentType = 1,
                    Loot =
                    {
                        42018, 42006, 0,
                        41972, 41960, 0,
                        41941, 41928, 0,
                        41875, 41865, 0,
                        41294, 41305, 0,
                        41288, 41299, 0,
                        41774, 41668, 0,
                        41768, 41656, 0,
                        41144, 41206, 0,
                        41008, 41034, 0,
                        41002, 41028, 0,
                        41138, 41200, 0,
                        40810, 40850, 0,
                        40811, 40851, 0,
                        40928, 40940, 0,
                        40812, 40852, 0,
                    },
                }),
            },
        },
        [3091] = {
            Name = "Vault of Archavon 25",
            ButtonName = "[25] Vault of Archavon",
            NameShort = "VoA 25",
            Color = LootReserve.Constants.Colors.Size25Tiny,
            Expansion = 2,
            Children =
            Squish{
                { Name = "Archavon the Stone Watcher", Header = true },
                {
                    Name = "PvE Sets",
                    IndentType = 1,
                    Loot =
                    {
                        40423, 40420, 40422, 0,
                        40418, 40415, 40417, 0,
                        40458, 40454, 40457, 0,
                        40449, 40445, 40448, 0,
                        40469, 40466, 40468, 0,
                        40463, 40460, 40462, 0,
                        40471, 40472, 40493, 0,
                        40495, 40496, 40500, 0,
                        40503, 40504, 40506, 0,
                        40514, 40515, 40517, 0,
                        40508, 40509, 40512, 0,
                        40523, 40520, 40522, 0,
                        40525, 40527, 40529, 0,
                        40544, 40545, 40547, 0,
                        40550, 40552, 40556, 0,
                        40559, 40563, 40567, 0,
                        40569, 40570, 40572, 0,
                        40574, 40575, 40577, 0,
                        40579, 40580, 40583, 0,
                    },
                },
                {
                    Name = "PvP Sets",
                    IndentType = 1,
                    Loot =
                    {
                        41997, 42016, 42004, 0,
                        41951, 41970, 41958, 0,
                        41920, 41939, 41926, 0,
                        41858, 41873, 41863, 0,
                        41315, 41292, 41303, 0,
                        41309, 41286, 41297, 0,
                        41660, 41772, 41666, 0,
                        41649, 41766, 41654, 0,
                        41086, 41142, 41204, 0,
                        40991, 41006, 41032, 0,
                        40990, 41000, 41026, 0,
                        41080, 41136, 41198, 0,
                        40786, 40804, 40844, 0,
                        40784, 40806, 40845, 0,
                        40905, 40926, 40938, 0,
                        40785, 40805, 40846, 0,
                    },
                },
                Ternary(EXPANSION_PHASE >= 3.2, { Separator = true }),
                Ternary(EXPANSION_PHASE >= 3.2, { Name = "Emalon the Storm Watcher", Header = true }),
                Ternary(EXPANSION_PHASE >= 3.2, {
                    Name = "PvE Sets",
                    IndentType = 1,
                    Loot =
                    {
                        46135, 46139, 0,
                        46188, 46195, 46163, 46170, 0,
                        46124, 46126, 0,
                        46142, 46144, 0,
                        46164, 46169, 46148, 46150, 0,
                        40809, 40848, 46113, 46116, 0,
                        46132, 46133, 0,
                        46183, 46185, 46189, 46192, 46158, 46160, 0,
                        46199, 46202, 46207, 46210, 46200, 46208, 0,
                        46174, 46176, 46179, 46181, 46155, 46153, 0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 3.2, {
                    Name = "PvP Sets",
                    IndentType = 1,
                    Loot =
                    {
                        42017, 42005, 0,
                        41971, 41959, 0,
                        41940, 41927, 0,
                        41874, 41864, 0,
                        41293, 41304, 0,
                        41287, 41298, 0,
                        41773, 41667, 0,
                        41767, 41655, 0,
                        41143, 41205, 0,
                        41007, 41033, 0,
                        41001, 41027, 0,
                        41137, 41199, 0,
                        40807, 40847, 0,
                        40809, 40848, 0,
                        40927, 40939, 0,
                        40808, 40849, 0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 3.3, { Separator = true }),
                Ternary(EXPANSION_PHASE >= 3.3, {
                    Name = "Koralon the Flame Watcher",
                    Loot =
                    {
                        -- Alliance
                        43959, 0,
                        -- Horde
                        44083, 0,
                        
                        41910, 41899, 41904, 41894, 41882, 41886, 49181, 49179, 49183, 0,
                        41641, 41631, 41636, 41626, 41618, 41622, 41841, 41833, 41837, 0,
                        41066, 41071, 41076, 41061, 41052, 41056, 41226, 41236, 41231, 0,
                        40984, 40978, 40979, 40890, 40883, 40884, 0,
                        42078, 42080, 42076, 42079, 42077, 42081, 42082, 0,
                        42044, 42046, 42043, 42047, 42045, 46374, 42041, 42042, 0,
                        42118, 42119, 0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 3.3, {
                    Name = "PvE Sets",
                    IndentType = 1,
                    Loot =
                    {
                        -- Alliance
                        47782, 47780, 0,
                        47753, 47755, 0,
                        48077, 48079, 0,
                        47983, 47985, 0,
                        48163, 48165, 0,
                        48133, 48135, 0,
                        48212, 48210, 0,
                        48224, 48226, 0,
                        48256, 48258, 0,
                        48317, 48319, 0,
                        48286, 48288, 0,
                        48347, 48349, 0,
                        48377, 48379, 0,
                        48452, 48446, 0,
                        48482, 48484, 0,
                        48539, 48541, 0,
                        48576, 48578, 0,
                        48608, 48610, 0,
                        48640, 48638, 0,
                        
                        -- Horde
                        47803, 47805, 0,
                        47772, 47770, 0,
                        48096, 48094, 0,
                        48066, 48064, 0,
                        48182, 48180, 0,
                        48152, 48150, 0,
                        48193, 48195, 0,
                        48241, 48239, 0,
                        48273, 48271, 0,
                        48334, 48332, 0,
                        48301, 48303, 0,
                        48364, 48362, 0,
                        48392, 48394, 0,
                        48462, 48464, 0,
                        48499, 48497, 0,
                        48556, 48554, 0,
                        48593, 48591, 0,
                        48625, 48623, 0,
                        48658, 48660, 0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 3.3, {
                    Name = "PvP Sets",
                    IndentType = 1,
                    Loot =
                    {
                        42018, 42006, 0,
                        41972, 41960, 0,
                        41941, 41928, 0,
                        41875, 41865, 0,
                        41294, 41305, 0,
                        41288, 41299, 0,
                        41774, 41668, 0,
                        41768, 41656, 0,
                        41144, 41206, 0,
                        41008, 41034, 0,
                        41002, 41028, 0,
                        41138, 41200, 0,
                        40810, 40850, 0,
                        40811, 40851, 0,
                        40928, 40940, 0,
                        40812, 40852, 0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 3.4, { Separator = true }),
                Ternary(EXPANSION_PHASE >= 3.4, {
                    Name = "Toravon the Ice Watcher",
                    Loot =
                    {
                        -- Alliance
                        43959, 0,
                        -- Horde
                        44083, 0,
                        
                        51329, 51327, 51328, 51367, 51365, 51366, 51339, 51337, 51338, 0,
                        51345, 51343, 51344, 51342, 51340, 51341, 51370, 51368, 51369, 0,
                        51376, 51374, 51375, 51373, 51371, 51372, 51352, 51350, 51351, 0,
                        51361, 51359, 51360, 51364, 51362, 51363, 0,
                        51334, 51348, 51330, 51346, 51332, 51354, 51356, 0,
                        51335, 51349, 51331, 51347, 51333, 51353, 51355, 51357, 0,
                        51336, 51358, 0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 3.4, {
                    Name = "PvE Sets",
                    IndentType = 1,
                    Loot =
                    {
                        51209, 51207, 0,
                        51159, 51157, 0,
                        51183, 51181, 0,
                        51179, 51177, 0,
                        51148, 51146, 0,
                        51138, 51136, 0,
                        51144, 51142, 0,
                        51188, 51186, 0,
                        51154, 51152, 0,
                        51201, 51203, 0,
                        51191, 51193, 0,
                        51196, 51198, 0,
                        51213, 51211, 0,
                        51217, 51216, 0,
                        51128, 51126, 0,
                        51132, 51131, 0,
                        51169, 51168, 0,
                        51163, 51161, 0,
                        51172, 51171, 0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 3.4, {
                    Name = "PvP Sets",
                    IndentType = 1,
                    Loot =
                    {
                        51537, 51539, 0,
                        51464, 51466, 0,
                        51488, 51490, 0,
                        51483, 51485, 0,
                        51434, 51436, 0,
                        51420, 51422, 0,
                        51426, 51428, 0,
                        51493, 51495, 0,
                        51459, 51461, 0,
                        51510, 51512, 0,
                        51498, 51500, 0,
                        51504, 51506, 0,
                        51542, 51544, 0,
                        51414, 51416, 0,
                        51469, 51471, 0,
                        51475, 51477, 0,
                    },
                }),
            },
        },
        
        
        -- Cataclysm
        
        -- World Bosses
        [4005] = {
            Name = "World Bosses",
            ButtonName = "[40] World Bosses",
            NameShort = "Wboss",
            Color = LootReserve.Constants.Colors.Size10or25Tiny,
            Expansion = 3,
            Children =
            Squish{
                {
                    Name = "Shared",
                    Loot =
                    {
                        67147, 67133, 67146, 67132, 67135, 67148, 67150, 67141, 67143, 67144, 0,
                        67130, 67129, 67131, 67137, 67136, 67134, 67138, 67139, 67140, 67142, 0,
                        67149, 67145, 0,
                    },
                },
                {
                    Name = "Akma’hat",
                    IndentType = 1,
                    Loot =
                    Ternary(EXPANSION_PHASE < 4.2, {67240, 0,}, {69877, 0,}),
                },
                {
                    Name = "Garr",
                    IndentType = 1,
                    Loot =
                    Ternary(EXPANSION_PHASE < 4.2, {67235, 0,}, {69842, 0,}),
                },
                {
                    Name = "Julak-Doom",
                    IndentType = 1,
                    Loot =
                    Ternary(EXPANSION_PHASE < 4.2, {67246, 0,}, {69844, 0,}),
                },
                {
                    Name = "Mobus",
                    IndentType = 1,
                    Loot =
                    Ternary(EXPANSION_PHASE < 4.2, {67153, 0,}, {69843, 0,}),
                },
                {
                    Name = "Xariona",
                    IndentType = 1,
                    Loot =
                    Ternary(EXPANSION_PHASE < 4.2, {67239, 0,}, {69876, 0,}),
                },
                {
                    Name = "Poseidus",
                    IndentType = 1,
                    Loot =
                    {
                        67151, 0,
                    },
                },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        67541, 0,
                    },
                },
                {
                    Name = "Enchanting",
                    IndentType = 1,
                    Loot =
                    {
                        68789, 68787, 68788, 0,
                    },
                },
                {
                    Name = "Jewelcrafting",
                    IndentType = 1,
                    Loot =
                    {
                        68783, 68781, 68782, 0,
                        52496, 52494, 52495, 0,
                        71965, 0,
                    },
                },
            },
        },
        
        -- Blackwing Descent
        [4010] = {
            Name = "Blackwing Descent",
            NameShort = "BWD",
            Color = LootReserve.Constants.Colors.Size10or25,
            Expansion = 3,
            Children =
            Squish{
                { Name = "Omnotron Defense System", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        59219, 59217, 59218, 59120, 63540, 59119, 59216, 59118, 59117, 0,
                        59220, 59121, 0,
                        59122, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        65077, 65079, 65078, 65083, 65004, 65084, 65080, 65085, 65086, 0,
                        65076, 65082, 0,
                        65081, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        59219, 65077, 59217, 65079, 59218, 65078, 59120, 65083, 63540, 65004, 59119, 65084, 59216, 65080, 59118, 65085, 59117, 65086, 0,
                        59220, 65076, 59121, 65082, 0,
                        59122, 65081, 0,
                    },
                },
                { Name = "Magmaw", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        59336, 59452, 59335, 59329, 59334, 59331, 59340, 59328, 0,
                        59332, 0,
                        59341, 59333, 59492, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        67429, 67430, 67431, 0,
                        65044, 65020, 65045, 65050, 65046, 65049, 65042, 65051, 0,
                        65048, 0,
                        65041, 65047, 65007, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        67429, 67430, 67431, 0,
                        59336, 65044, 59452, 65020, 59335, 65045, 59329, 65050, 59334, 65046, 59331, 65049, 59340, 65042, 59328, 65051, 0,
                        59332, 65048, 0,
                        59341, 65041, 59333, 65047, 59492, 65007, 0,
                    },
                },
                { Name = "Atramedes", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        59325, 59322, 59312, 59318, 59324, 59315, 59316, 59317, 0,
                        59326, 59319, 0,
                        59327, 59320, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        65054, 65056, 65066, 65060, 65055, 65063, 65062, 65061, 0,
                        65053, 65059, 0,
                        65052, 65058, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        59325, 65054, 59322, 65056, 59312, 65066, 59318, 65060, 59324, 65055, 59315, 65063, 59316, 65062, 59317, 65061, 0,
                        59326, 65053, 59319, 65059, 0,
                        59327, 65052, 59320, 65058, 0,
                    },
                },
                { Name = "Chimaeron", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        59234, 59313, 59451, 59223, 59310, 59355, 59311, 59225, 59221, 0,
                        59224, 59233, 0,
                        59314, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        65069, 65065, 65021, 65073, 65068, 65028, 65067, 65071, 65075, 0,
                        65072, 65070, 0,
                        65064, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        59234, 65069, 59313, 65065, 59451, 65021, 59223, 65073, 59310, 65068, 59355, 65028, 59311, 65067, 59225, 65071, 59221, 65075, 0,
                        59224, 65072, 59233, 65070, 0,
                        59314, 65064, 0,
                    },
                },
                { Name = "Maloriak", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        59349, 59351, 59353, 59343, 59350, 59346, 59352, 59342, 59344, 0,
                        59348, 59354, 0,
                        59347, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        67428, 67427, 67426, 0,
                        65034, 65032, 65030, 65039, 65033, 65037, 65031, 65040, 65038, 0,
                        65035, 65029, 0,
                        65036, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        67428, 67427, 67426, 0,
                        59349, 65034, 59351, 65032, 59353, 65030, 59343, 65039, 59350, 65033, 59346, 65037, 59352, 65031, 59342, 65040, 59344, 65038, 0,
                        59348, 65035, 59354, 65029, 0,
                        59347, 65036, 0,
                    },
                },
                { Name = "Nefarian's End", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        63683, 63684, 63682, 0,
                        59454, 59337, 59321, 59222, 59450, 59356, 0,
                        59457, 59442, 59441, 0,
                        59459, 59443, 63679, 59444, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        65001, 65000, 65002, 0,
                        65019, 65043, 65057, 65074, 65022, 65027, 0,
                        65018, 65025, 65026, 0,
                        65017, 65024, 65003, 65023, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        63683, 63684, 63682, 0,
                        65001, 65000, 65002, 0,
                        59454, 65019, 59337, 65043, 59321, 65057, 59222, 65074, 59450, 65022, 59356, 65027, 0,
                        59457, 65018, 59442, 65025, 59441, 65026, 0,
                        59459, 65017, 59443, 65024, 63679, 65003, 59444, 65023, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        59468, 59467, 59465, 59464, 0,
                        59466, 59461, 0,
                        59460, 59463, 68601, 63537, 63538, 59462, 0,
                    },
                },
                { Separator = true },
                { Name = "Tier 11 Pieces", Header = true },
                {
                    Name = "Normal",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        60249, 0,
                        -- Mage
                        60243, 0,
                        -- Priest
                        60256, 60258, 0,
                        -- Druid
                        60282, 60277, 60286, 0,
                        -- Rogue
                        60299, 0,
                        -- Hunter
                        60303, 0,
                        -- Shaman
                        60315, 60308, 60320, 0,
                        -- Paladin
                        60359, 60346, 60356, 0,
                        -- Warrior
                        60325, 60328, 0,
                        -- Death Knight
                        60341, 60351, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        65260, 65259, 65261, 0,
                        -- Mage
                        65210, 65209, 65211, 0,
                        -- Priest
                        65235, 65234, 65236, 0,
                        65230, 65229, 65231, 0,
                        -- Druid
                        65200, 65199, 65201, 0,
                        65195, 65194, 65196, 0,
                        65190, 65189, 65191, 0,
                        -- Rogue
                        65241, 65240, 65242, 0,
                        -- Hunter
                        65206, 65205, 65207, 0,
                        -- Shaman
                        65256, 65255, 65257, 0,
                        65246, 65245, 65247, 0,
                        65251, 65250, 65252, 0,
                        -- Paladin
                        65221, 65220, 65222, 0,
                        65216, 65215, 65217, 0,
                        65226, 65225, 65227, 0,
                        -- Warrior
                        65266, 65265, 65267, 0,
                        65271, 65270, 65272, 0,
                        -- Death Knight
                        65181, 65180, 65182, 0,
                        65186, 65185, 65187, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        60249, 65260, 65259, 65261, 0,
                        -- Mage
                        60243, 65210, 65209, 65211, 0,
                        -- Priest
                        60256, 65235, 65234, 65236, 0,
                        60258, 65230, 65229, 65231, 0,
                        -- Druid
                        60282, 65200, 65199, 65201, 0,
                        60277, 65195, 65194, 65196, 0,
                        60286, 65190, 65189, 65191, 0,
                        -- Rogue
                        60299, 65241, 65240, 65242, 0,
                        -- Hunter
                        60303, 65206, 65205, 65207, 0,
                        -- Shaman
                        60315, 65256, 65255, 65257, 0,
                        60308, 65246, 65245, 65247, 0,
                        60320, 65251, 65250, 65252, 0,
                        -- Paladin
                        60359, 65221, 65220, 65222, 0,
                        60346, 65216, 65215, 65217, 0,
                        60356, 65226, 65225, 65227, 0,
                        -- Warrior
                        60325, 65266, 65265, 65267, 0,
                        60328, 65271, 65270, 65272, 0,
                        -- Death Knight
                        60341, 65181, 65180, 65182, 0,
                        60351, 65186, 65185, 65187, 0,
                    },
                },
            },
        },
        
        -- The Bastion of Twilight
        [4020] = {
            Name = "The Bastion of Twilight",
            NameShort = "BoT",
            Color = LootReserve.Constants.Colors.Size10or25,
            Expansion = 3,
            Children =
            Squish{
                { Name = "Halfus Wyrmbreaker", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        59475, 59482, 59469, 59481, 59472, 59476, 59471, 59470, 0,
                        59483, 59473, 0,
                        59484, 59474, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        67423, 67424, 67425, 0,
                        65138, 65135, 65144, 65136, 65141, 65137, 65142, 65143, 0,
                        65134, 65140, 0,
                        65133, 65139, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        67423, 67424, 67425, 0,
                        59475, 65138, 59482, 65135, 59469, 65144, 59481, 65136, 59472, 65141, 59476, 65137, 59471, 65142, 59470, 65143, 0,
                        59483, 65134, 59473, 65140, 0,
                        59484, 65133, 59474, 65139, 0,
                    },
                },
                { Name = "Theralion and Valiona", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        63534, 63535, 63531, 0,
                        59516, 59512, 59517, 59518, 59519, 59515, 0,
                        63536, 63533, 63532, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        65093, 65092, 65096, 0,
                        65108, 65112, 65107, 65106, 65105, 65109, 0,
                        65091, 65094, 65095, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        63534, 65093, 63535, 65092, 63531, 65096, 0,
                        59516, 65108, 59512, 65112, 59517, 65107, 59518, 65106, 59519, 65105, 59515, 65109, 0,
                        63536, 65091, 63533, 65094, 63532, 65095, 0,
                    },
                },
                { Name = "Ascendant Council", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        59508, 59511, 59502, 59510, 59504, 59509, 59503, 59505, 0,
                        59507, 59514, 59506, 0,
                        59513, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        65116, 65113, 65122, 65114, 65120, 65115, 65121, 65119, 0,
                        65117, 65110, 65118, 0,
                        65111, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        59508, 65116, 59511, 65113, 59502, 65122, 59510, 65114, 59504, 65120, 59509, 65115, 59503, 65121, 59505, 65119, 0,
                        59507, 65117, 59514, 65110, 59506, 65118, 0,
                        59513, 65111, 0,
                    },
                },
                { Name = "Cho'gall", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        64315, 64316, 64314, 0,
                        59498, 59495, 59490, 59499, 59485, 59497, 59487, 59486, 0,
                        59501, 59500, 0,
                        63680, 59494, 59330, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        65088, 65087, 65089, 0,
                        65126, 65128, 65129, 65125, 65132, 65127, 65130, 65131, 0,
                        65123, 65124, 0,
                        65090, 68600, 65145, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        64315, 64316, 64314, 0,
                        65088, 65087, 65089, 0,
                        59498, 65126, 59495, 65128, 59490, 65129, 59499, 65125, 59485, 65132, 59497, 65127, 59487, 65130, 59486, 65131, 0,
                        59501, 65123, 59500, 65124, 0,
                        63680, 65090, 59494, 68600, 59330, 65145, 0,
                    },
                },
                { Name = "Sinestra", Header = true },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        60237, 60238, 60236, 60231, 60235, 60230, 60234, 60228, 60229, 0,
                        60232, 60227, 60226, 60233, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        60211, 60202, 60201, 59901, 0,
                        59520, 0,
                        59525, 59521, 60210, 0,
                    },
                },
                { Name = "Tier 11 Pieces", Header = true },
                {
                    Name = "Normal",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        60252, 0,
                        -- Mage
                        60246, 0,
                        -- Priest
                        60253, 0,
                        60262, 0,
                        -- Druid
                        60284, 0,
                        60279, 0,
                        60289, 0,
                        -- Rogue
                        60302, 0,
                        -- Hunter
                        60306, 0,
                        -- Shaman
                        60317, 0,
                        60311, 0,
                        60322, 0,
                        -- Paladin
                        60362, 0,
                        60348, 0,
                        60358, 0,
                        -- Warrior
                        60327, 0,
                        60331, 0,
                        -- Death Knight
                        60343, 0,
                        60353, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        65263, 65262, 0,
                        -- Mage
                        65213, 65212, 0,
                        -- Priest
                        65238, 65237, 0,
                        65233, 65232, 0,
                        -- Druid
                        65203, 65202, 0,
                        65198, 65197, 0,
                        65193, 65192, 0,
                        -- Rogue
                        65243, 65239, 0,
                        -- Hunter
                        65208, 65204, 0,
                        -- Shaman
                        65258, 65254, 0,
                        65248, 65244, 0,
                        65253, 65249, 0,
                        -- Paladin
                        65223, 65219, 0,
                        65218, 65214, 0,
                        65228, 65224, 0,
                        -- Warrior
                        65268, 65264, 0,
                        65273, 65269, 0,
                        -- Death Knight
                        65183, 65179, 0,
                        65188, 65184, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        60252, 65263, 65262, 0,
                        -- Mage
                        60246, 65213, 65212, 0,
                        -- Priest
                        60253, 65238, 65237, 0,
                        60262, 65233, 65232, 0,
                        -- Druid
                        60284, 65203, 65202, 0,
                        60279, 65198, 65197, 0,
                        60289, 65193, 65192, 0,
                        -- Rogue
                        60302, 65243, 65239, 0,
                        -- Hunter
                        60306, 65208, 65204, 0,
                        -- Shaman
                        60317, 65258, 65254, 0,
                        60311, 65248, 65244, 0,
                        60322, 65253, 65249, 0,
                        -- Paladin
                        60362, 65223, 65219, 0,
                        60348, 65218, 65214, 0,
                        60358, 65228, 65224, 0,
                        -- Warrior
                        60327, 65268, 65264, 0,
                        60331, 65273, 65269, 0,
                        -- Death Knight
                        60343, 65183, 65179, 0,
                        60353, 65188, 65184, 0,
                    },
                },
            },
        },
        
        -- Throne of the Four Winds
        [4030] = {
            Name = "Throne of the Four Winds",
            NameShort = "ToFW",
            Color = LootReserve.Constants.Colors.Size10or25,
            Expansion = 3,
            Children =
            Squish{
                { Name = "The Conclave of Wind", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        {63498, -214, 482}, {63498, -212, 482}, {63498, -213, 482}, {63498, -215, 482}, 0,
                        {63497, -214, 482}, {63497, -212, 482}, {63497, -213, 482}, {63497, -215, 482}, 0,
                        {63493, -219, 482}, {63493, -218, 482}, {63493, -216, 482}, {63493, -217, 482}, 0,
                        {63496, -214, 482}, {63496, -212, 482}, {63496, -213, 482}, {63496, -215, 482}, 0,
                        {63492, -219, 482}, {63492, -218, 482}, {63492, -216, 482}, {63492, -217, 482}, 0,
                        {63495, -214, 482}, {63495, -212, 482}, {63495, -213, 482}, {63495, -215, 482}, 0,
                        {63490, -204, 482}, {63490, -205, 482}, {63490, -203, 482}, {63490, -206, 482}, 0,
                        {63491, -209, 482}, {63491, -207, 482}, {63491, -208, 482}, 0,
                        
                        {63494, -131, 362}, {63494, -129, 362}, {63494, -114, 362}, {63494, -130, 362}, {63494, -138, 362}, {63494, -132, 362}, 0,
                        {63488, -136, 362}, {63488, -137, 362}, {63488, -133, 362}, {63488, -135, 362}, 0,
                        {63489, -128, 362}, {63489, -125, 362}, {63489, -127, 362}, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        {65376, -231, 544}, {65376, -229, 544}, {65376, -230, 544}, {65376, -232, 544}, 0,
                        {65374, -231, 544}, {65374, -229, 544}, {65374, -230, 544}, {65374, -232, 544}, 0,
                        {65371, -236, 544}, {65371, -235, 544}, {65371, -233, 544}, {65371, -234, 544}, 0,
                        {65377, -231, 544}, {65377, -229, 544}, {65377, -230, 544}, {65377, -232, 544}, 0,
                        {65368, -236, 544}, {65368, -235, 544}, {65368, -233, 544}, {65368, -234, 544}, 0,
                        {65375, -231, 544}, {65375, -229, 544}, {65375, -230, 544}, {65375, -232, 544}, 0,
                        {65369, -221, 544}, {65369, -222, 544}, {65369, -220, 544}, {65369, -223, 544}, 0,
                        {65370, -226, 544}, {65370, -224, 544}, {65370, -225, 544}, 0,
                        
                        {65373, -131, 408}, {65373, -129, 408}, {65373, -114, 408}, {65373, -130, 408}, {65373, -138, 408}, {65373, -132, 408}, 0,
                        {65367, -136, 408}, {65367, -137, 408}, {65367, -133, 408}, {65367, -135, 408}, 0,
                        {65372, -128, 408}, {65372, -125, 408}, {65372, -127, 408}, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        {63498, -214, 482}, {65376, -231, 544}, {63498, -212, 482}, {65376, -229, 544}, {63498, -213, 482}, {65376, -230, 544}, {63498, -215, 482}, {65376, -232, 544}, 0,
                        {63497, -214, 482}, {65374, -231, 544}, {63497, -212, 482}, {65374, -229, 544}, {63497, -213, 482}, {65374, -230, 544}, {63497, -215, 482}, {65374, -232, 544}, 0,
                        {63493, -219, 482}, {65371, -236, 544}, {63493, -218, 482}, {65371, -235, 544}, {63493, -216, 482}, {65371, -233, 544}, {63493, -217, 482}, {65371, -234, 544}, 0,
                        {63496, -214, 482}, {65377, -231, 544}, {63496, -212, 482}, {65377, -229, 544}, {63496, -213, 482}, {65377, -230, 544}, {63496, -215, 482}, {65377, -232, 544}, 0,
                        {63492, -219, 482}, {65368, -236, 544}, {63492, -218, 482}, {65368, -235, 544}, {63492, -216, 482}, {65368, -233, 544}, {63492, -217, 482}, {65368, -234, 544}, 0,
                        {63495, -214, 482}, {65375, -231, 544}, {63495, -212, 482}, {65375, -229, 544}, {63495, -213, 482}, {65375, -230, 544}, {63495, -215, 482}, {65375, -232, 544}, 0,
                        {63490, -204, 482}, {65369, -221, 544}, {63490, -205, 482}, {65369, -222, 544}, {63490, -203, 482}, {65369, -220, 544}, {63490, -206, 482}, {65369, -223, 544}, 0,
                        {63491, -209, 482}, {65370, -226, 544}, {63491, -207, 482}, {65370, -224, 544}, {63491, -208, 482}, {65370, -225, 544}, 0,
                        
                        {63494, -131, 362}, {65373, -131, 408}, {63494, -129, 362}, {65373, -129, 408}, {63494, -114, 362}, {65373, -114, 408}, {63494, -130, 362}, {65373, -130, 408}, {63494, -138, 362}, {65373, -138, 408}, {63494, -132, 362}, {65373, -132, 408}, 0,
                        {63488, -136, 362}, {65367, -136, 408}, {63488, -137, 362}, {65367, -137, 408}, {63488, -133, 362}, {65367, -133, 408}, {63488, -135, 362}, {65367, -135, 408}, 0,
                        {63489, -128, 362}, {65372, -128, 408}, {63489, -125, 362}, {65372, -125, 408}, {63489, -127, 362}, {65372, -127, 408}, 0,
                    },
                },
                { Name = "Al'Akir", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        63041, 0,
                        63683, 63684, 63682, 0,
                        64315, 64316, 64314, 0,
                        
                        {63507, -187, 649}, {63507, -183, 649}, {63507, -184, 649}, {63507, -185, 649}, {63507, -186, 649}, {63507, -188, 649}, 0,
                        {63506, -187, 649}, {63506, -185, 649}, {63506, -186, 649}, {63506, -188, 649}, 0,
                        {63503, -198, 649}, {63503, -197, 649}, {63503, -195, 649}, {63503, -196, 649}, 0,
                        {63505, -187, 649}, {63505, -185, 649}, {63505, -186, 649}, {63505, -188, 649}, 0,
                        {63502, -198, 649}, {63502, -197, 649}, {63502, -195, 649}, {63502, -196, 649}, 0,
                        {63500, -169, 649}, {63500, -171, 649}, {63500, -170, 649}, {63500, -172, 649}, 0,
                        {63504, -187, 649}, {63504, -185, 649}, {63504, -186, 649}, {63504, -188, 649}, 0,
                        {63501, -179, 649}, {63501, -177, 649}, {63501, -178, 649}, 0,
                        
                        {69835, -131, 362}, {69835, -129, 362}, {69835, -114, 362}, {69835, -130, 362}, {69835, -138, 362}, {69835, -132, 362}, 0,
                        {69831, -136, 362}, {69831, -137, 362}, {69831, -133, 362}, {69831, -135, 362}, 0,
                        {69834, -121, 362}, {69834, -122, 362}, {69834, -120, 362}, {69834, -118, 362}, 0,
                        {69833, -128, 362}, {69833, -125, 362}, {69833, -127, 362}, 0,
                        {69830, -131, 362}, {69830, -129, 362}, {69830, -114, 362}, {69830, -130, 362}, {69830, -138, 362}, {69830, -132, 362}, 0,
                        {69827, -136, 362}, {69827, -137, 362}, {69827, -133, 362}, {69827, -135, 362}, 0,
                        {69829, -121, 362}, {69829, -122, 362}, {69829, -120, 362}, {69829, -118, 362}, 0,
                        {69828, -128, 362}, {69828, -125, 362}, {69828, -127, 362}, 0,
                        {63499, -121, 362}, {63499, -122, 362}, {63499, -120, 362}, {63499, -118, 362}, 0,
                        
                        {68127, -131, 278}, {68127, -129, 278}, {68127, -114, 278}, {68127, -130, 278}, {68127, -138, 278}, {68127, -132, 278}, 0,
                        {68129, -136, 278}, {68129, -137, 278}, {68129, -133, 278}, {68129, -135, 278}, 0,
                        {68128, -121, 278}, {68128, -122, 278}, {68128, -120, 278}, {68128, -118, 278}, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        63041, 0,
                        66998, 0,
                        65001, 65000, 65002, 0,
                        65088, 65087, 65089, 0,
                        
                        {65383, -193, 733}, {65383, -189, 733}, {65383, -190, 733}, {65383, -191, 733}, {65383, -192, 733}, {65383, -194, 733}, 0,
                        {65384, -193, 733}, {65384, -191, 733}, {65384, -192, 733}, {65384, -194, 733}, 0,
                        {65381, -202, 733}, {65381, -201, 733}, {65381, -199, 733}, {65381, -200, 733}, 0,
                        {65386, -193, 733}, {65386, -191, 733}, {65386, -192, 733}, {65386, -194, 733}, 0,
                        {65378, -202, 733}, {65378, -201, 733}, {65378, -199, 733}, {65378, -200, 733}, 0,
                        {65379, -174, 733}, {65379, -175, 733}, {65379, -173, 733}, {65379, -176, 733}, 0,
                        {65385, -193, 733}, {65385, -191, 733}, {65385, -192, 733}, {65385, -194, 733}, 0,
                        {65380, -182, 733}, {65380, -180, 733}, {65380, -181, 733}, 0,
                        
                        {69881, -131, 408}, {69881, -129, 408}, {69881, -114, 408}, {69881, -130, 408}, {69881, -138, 408}, {69881, -132, 408}, 0,
                        {69884, -136, 408}, {69884, -137, 408}, {69884, -133, 408}, {69884, -135, 408}, 0,
                        {69879, -121, 408}, {69879, -122, 408}, {69879, -120, 408}, {69879, -118, 408}, 0,
                        {69878, -128, 408}, {69878, -125, 408}, {69878, -127, 408}, 0,
                        {69882, -131, 408}, {69882, -129, 408}, {69882, -114, 408}, {69882, -130, 408}, {69882, -138, 408}, {69882, -132, 408}, 0,
                        {69880, -136, 408}, {69880, -137, 408}, {69880, -133, 408}, {69880, -135, 408}, 0,
                        {69885, -121, 408}, {69885, -122, 408}, {69885, -120, 408}, {69885, -118, 408}, 0,
                        {69883, -128, 408}, {69883, -125, 408}, {69883, -127, 408}, 0,
                        {65382, -121, 408}, {65382, -122, 408}, {65382, -120, 408}, {65382, -118, 408}, 0,
                        
                        {68132, -131, 314}, {68132, -129, 314}, {68132, -114, 314}, {68132, -130, 314}, {68132, -138, 314}, {68132, -132, 314}, 0,
                        {68130, -136, 314}, {68130, -137, 314}, {68130, -133, 314}, {68130, -135, 314}, 0,
                        {68131, -121, 314}, {68131, -122, 314}, {68131, -120, 314}, {68131, -118, 314}, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        63041, 0,
                        66998, 0,
                        63683, 63684, 63682, 0,
                        65001, 65000, 65002, 0,
                        64315, 64316, 64314, 0,
                        65088, 65087, 65089, 0,
                        
                        {63507, -187, 649}, {65383, -193, 733}, {63507, -183, 649}, {65383, -189, 733}, {63507, -184, 649}, {65383, -190, 733}, {63507, -185, 649}, {65383, -191, 733}, {63507, -186, 649}, {65383, -192, 733}, {63507, -188, 649}, {65383, -194, 733}, 0,
                        {63506, -187, 649}, {65384, -193, 733}, {63506, -185, 649}, {65384, -191, 733}, {63506, -186, 649}, {65384, -192, 733}, {63506, -188, 649}, {65384, -194, 733}, 0,
                        {63503, -198, 649}, {65381, -202, 733}, {63503, -197, 649}, {65381, -201, 733}, {63503, -195, 649}, {65381, -199, 733}, {63503, -196, 649}, {65381, -200, 733}, 0,
                        {63505, -187, 649}, {65386, -193, 733}, {63505, -185, 649}, {65386, -191, 733}, {63505, -186, 649}, {65386, -192, 733}, {63505, -188, 649}, {65386, -194, 733}, 0,
                        {63502, -198, 649}, {65378, -202, 733}, {63502, -197, 649}, {65378, -201, 733}, {63502, -195, 649}, {65378, -199, 733}, {63502, -196, 649}, {65378, -200, 733}, 0,
                        {63500, -169, 649}, {65379, -174, 733}, {63500, -171, 649}, {65379, -175, 733}, {63500, -170, 649}, {65379, -173, 733}, {63500, -172, 649}, {65379, -176, 733}, 0,
                        {63504, -187, 649}, {65385, -193, 733}, {63504, -185, 649}, {65385, -191, 733}, {63504, -186, 649}, {65385, -192, 733}, {63504, -188, 649}, {65385, -194, 733}, 0,
                        {63501, -179, 649}, {65380, -182, 733}, {63501, -177, 649}, {65380, -180, 733}, {63501, -178, 649}, {65380, -181, 733}, 0,
                        
                        {69835, -131, 362}, {69881, -131, 408}, {69835, -129, 362}, {69881, -129, 408}, {69835, -114, 362}, {69881, -114, 408}, {69835, -130, 362}, {69881, -130, 408}, {69835, -138, 362}, {69881, -138, 408}, {69835, -132, 362}, {69881, -132, 408}, 0,
                        {69831, -136, 362}, {69884, -136, 408}, {69831, -137, 362}, {69884, -137, 408}, {69831, -133, 362}, {69884, -133, 408}, {69831, -135, 362}, {69884, -135, 408}, 0,
                        {69834, -121, 362}, {69879, -121, 408}, {69834, -122, 362}, {69879, -122, 408}, {69834, -120, 362}, {69879, -120, 408}, {69834, -118, 362}, {69879, -118, 408}, 0,
                        {69833, -128, 362}, {69878, -128, 408}, {69833, -125, 362}, {69878, -125, 408}, {69833, -127, 362}, {69878, -127, 408}, 0,
                        {69830, -131, 362}, {69882, -131, 408}, {69830, -129, 362}, {69882, -129, 408}, {69830, -114, 362}, {69882, -114, 408}, {69830, -130, 362}, {69882, -130, 408}, {69830, -138, 362}, {69882, -138, 408}, {69830, -132, 362}, {69882, -132, 408}, 0,
                        {69827, -136, 362}, {69880, -136, 408}, {69827, -137, 362}, {69880, -137, 408}, {69827, -133, 362}, {69880, -133, 408}, {69827, -135, 362}, {69880, -135, 408}, 0,
                        {69829, -121, 362}, {69885, -121, 408}, {69829, -122, 362}, {69885, -122, 408}, {69829, -120, 362}, {69885, -120, 408}, {69829, -118, 362}, {69885, -118, 408}, 0,
                        {69828, -128, 362}, {69883, -128, 408}, {69828, -125, 362}, {69883, -125, 408}, {69828, -127, 362}, {69883, -127, 408}, 0,
                        {63499, -121, 362}, {65382, -121, 408}, {63499, -122, 362}, {65382, -122, 408}, {63499, -120, 362}, {65382, -120, 408}, {63499, -118, 362}, {65382, -118, 408}, 0,
                        
                        {68127, -131, 278}, {68132, -131, 314}, {68127, -129, 278}, {68132, -129, 314}, {68127, -114, 278}, {68132, -114, 314}, {68127, -130, 278}, {68132, -130, 314}, {68127, -138, 278}, {68132, -138, 314}, {68127, -132, 278}, {68132, -132, 314}, 0,
                        {68129, -136, 278}, {68130, -136, 314}, {68129, -137, 278}, {68130, -137, 314}, {68129, -133, 278}, {68130, -133, 314}, {68129, -135, 278}, {68130, -135, 314}, 0,
                        {68128, -121, 278}, {68131, -121, 314}, {68128, -122, 278}, {68131, -122, 314}, {68128, -120, 278}, {68131, -120, 314}, {68128, -118, 278}, {68131, -118, 314}, 0,
                    },
                },
                { Separator = true },
                { Name = "Tier 11 Pieces", Header = true },
                {
                    Name = "Normal",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        60249, 60252, 0,
                        -- Mage
                        60243, 60246, 0,
                        -- Priest
                        60256, 60253, 0,
                        60258, 60262, 0,
                        -- Druid
                        60282, 60284, 0,
                        60277, 60279, 0,
                        60286, 60289, 0,
                        -- Rogue
                        60299, 60302, 0,
                        -- Hunter
                        60303, 60306, 0,
                        -- Shaman
                        60315, 60317, 0,
                        60308, 60311, 0,
                        60320, 60322, 0,
                        -- Paladin
                        60359, 60362, 0,
                        60346, 60348, 0,
                        60356, 60358, 0,
                        -- Warrior
                        60325, 60327, 0,
                        60328, 60331, 0,
                        -- Death Knight
                        60341, 60343, 0,
                        60351, 60353, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        65260, 65263, 0,
                        -- Mage
                        65210, 65213, 0,
                        -- Priest
                        65235, 65238, 0,
                        65230, 65233, 0,
                        -- Druid
                        65200, 65203, 0,
                        65195, 65198, 0,
                        65190, 65193, 0,
                        -- Rogue
                        65241, 65243, 0,
                        -- Hunter
                        65206, 65208, 0,
                        -- Shaman
                        65256, 65258, 0,
                        65246, 65248, 0,
                        65251, 65253, 0,
                        -- Paladin
                        65221, 65223, 0,
                        65216, 65218, 0,
                        65226, 65228, 0,
                        -- Warrior
                        65266, 65268, 0,
                        65271, 65273, 0,
                        -- Death Knight
                        65181, 65183, 0,
                        65186, 65188, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        60249, 65260, 60252, 65263, 0,
                        -- Mage
                        60243, 65210, 60246, 65213, 0,
                        -- Priest
                        60256, 65235, 60253, 65238, 0,
                        60258, 65230, 60262, 65233, 0,
                        -- Druid
                        60282, 65200, 60284, 65203, 0,
                        60277, 65195, 60279, 65198, 0,
                        60286, 65190, 60289, 65193, 0,
                        -- Rogue
                        60299, 65241, 60302, 65243, 0,
                        -- Hunter
                        60303, 65206, 60306, 65208, 0,
                        -- Shaman
                        60315, 65256, 60317, 65258, 0,
                        60308, 65246, 60311, 65248, 0,
                        60320, 65251, 60322, 65253, 0,
                        -- Paladin
                        60359, 65221, 60362, 65223, 0,
                        60346, 65216, 60348, 65218, 0,
                        60356, 65226, 60358, 65228, 0,
                        -- Warrior
                        60325, 65266, 60327, 65268, 0,
                        60328, 65271, 60331, 65273, 0,
                        -- Death Knight
                        60341, 65181, 60343, 65183, 0,
                        60351, 65186, 60353, 65188, 0,
                    },
                },
            },
        },
        
        -- Firelands
        [4040] = {
            Name = "Firelands",
            NameShort = "FL",
            Color = LootReserve.Constants.Colors.Size10or25,
            Expansion = 3,
            Children =
            Squish{
                { Name = "Beth'tilac", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        71041, 71040, 71044, 71031, 71042, {71030, -291, 575}, {71030, -290, 575}, {71030, -288, 575}, {71030, -289, 575}, 71043, 71029, 70914, 0,
                        71032, 68981, 0,
                        71038, 71039, 70922, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        71407, 71411, 71410, 71402, 71412, {71403, -295, 650}, {71403, -294, 650}, {71403, -292, 650}, {71403, -293, 650}, 71413, 71404, 71405, 0,
                        71401, 69138, 0,
                        71408, 71409, 71406, 0,
                        71617, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        71041, 71407, 71040, 71411, 71044, 71410, 71031, 71402, 71042, 71412, {71030, -291, 575}, {71403, -295, 650}, {71030, -290, 575}, {71403, -294, 650}, {71030, -288, 575}, {71403, -292, 650}, {71030, -289, 575}, {71403, -293, 650}, 71043, 71413, 71029, 71404, 70914, 71405, 0,
                        71032, 71401, 68981, 69138, 0,
                        71038, 71408, 71039, 71409, 70922, 71406, 0,
                        71617, 0,
                    },
                },
                { Name = "Lord Rhyolith", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        {71011, -269, 775}, {71011, -265, 775}, {71011, -266, 775}, {71011, -267, 775}, {71011, -268, 775}, {71011, -270, 775}, 71010, 71003, 71005, 71009, 71007, 71004, 70993, 70912, 0,
                        71012, 70992, 0,
                        71006, 70991, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        {71421, -263, 874}, {71421, -260, 874}, {71421, -261, 874}, {71421, -271, 874}, {71421, -262, 874}, {71421, -264, 874}, 71424, 71416, 71417, 71425, 71426, 71418, 71419, 71420, 0,
                        71423, 71415, 0,
                        71422, 71414, 0,
                        71617, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        {71011, -269, 775}, {71421, -263, 874}, {71011, -265, 775}, {71421, -260, 874}, {71011, -266, 775}, {71421, -261, 874}, {71011, -267, 775}, {71421, -271, 874}, {71011, -268, 775}, {71421, -262, 874}, {71011, -270, 775}, {71421, -264, 874}, 71010, 71424, 71003, 71416, 71005, 71417, 71009, 71425, 71007, 71426, 71004, 71418, 70993, 71419, 70912, 71420, 0,
                        71012, 71423, 70992, 71415, 0,
                        71006, 71422, 70991, 71414, 0,
                        71617, 0,
                    },
                },
                { Name = "Alysrazor", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        70989, 70987, {70735, -136, 432}, {70735, -137, 432}, {70735, -133, 432}, {70735, -135, 432}, 70985, 70986, 70736, 70988, 70734, 70739, 70737, 0,
                        68983, 70990, 70738, 0,
                        70733, 0,
                        71665, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        71679, 71686, 71672, 0,
                        71435, 71436, {71428, -136, 487}, {71428, -137, 487}, {71428, -133, 487}, {71428, -135, 487}, 71438, 71437, 71429, 71439, 71430, 71431, 71432, 0,
                        69149, 71434, 71433, 0,
                        71427, 0,
                        71617, 0,
                        71665, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        71679, 71686, 71672, 0,
                        70989, 71435, 70987, 71436, {70735, -136, 432}, {71428, -136, 487}, {70735, -137, 432}, {71428, -137, 487}, {70735, -133, 432}, {71428, -133, 487}, {70735, -135, 432}, {71428, -135, 487}, 70985, 71438, 70986, 71437, 70736, 71429, 70988, 71439, 70734, 71430, 70739, 71431, 70737, 71432, 0,
                        68983, 69149, 70990, 71434, 70738, 71433, 0,
                        70733, 71427, 0,
                        71617, 0,
                        71665, 0,
                    },
                },
                { Name = "Shannox", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        71023, {71025, -282, 575}, {71025, -280, 575}, {71025, -281, 575}, {71025, -283, 575}, 71020, 71027, 71018, 71026, 71028, 71021, 70913, 0,
                        71024, 71019, 0,
                        71022, 71013, 71014, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        71678, 71685, 71671, 0,
                        71447, {71450, -286, 650}, {71450, -284, 650}, {71450, -285, 650}, {71450, -287, 650}, 71440, 71451, 71442, 71452, 71453, 71443, 71444, 0,
                        71449, 71446, 0,
                        71448, 71441, 71445, 0,
                        71617, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        71678, 71685, 71671, 0,
                        71023, 71447, {71025, -282, 575}, {71450, -286, 650}, {71025, -280, 575}, {71450, -284, 650}, {71025, -281, 575}, {71450, -285, 650}, {71025, -283, 575}, {71450, -287, 650}, 71020, 71440, 71027, 71451, 71018, 71442, 71026, 71452, 71028, 71453, 71021, 71443, 70913, 71444, 0,
                        71024, 71449, 71019, 71446, 0,
                        71022, 71448, 71013, 71441, 71014, 71445, 0,
                        71617, 0,
                    },
                },
                { Name = "Baleroc, the Gatekeeper", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        71343, 71341, 71345, 71314, 71340, 71315, 71342, {70917, -274, 575}, {70917, -272, 575}, {70917, -273, 575}, 70916, 0,
                        68982, 0,
                        71323, 71312, 70915, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        71676, 71683, 71669, 0,
                        71461, 71463, 71456, 71455, 71464, 71457, 71465, {71458, -277, 650}, {71458, -275, 650}, {71458, -276, 650}, 71459, 0,
                        69139, 0,
                        71462, 71454, 71460, 0,
                        71617, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        71676, 71683, 71669, 0,
                        71343, 71461, 71341, 71463, 71345, 71456, 71314, 71455, 71340, 71464, 71315, 71457, 71342, 71465, {70917, -274, 575}, {71458, -277, 650}, {70917, -272, 575}, {71458, -275, 650}, {70917, -273, 575}, {71458, -276, 650}, 70916, 71459, 0,
                        68982, 69139, 0,
                        71323, 71462, 71312, 71454, 70915, 71460, 0,
                        71617, 0,
                    },
                },
                { Name = "Majordomo Staghelm", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        71681, 71688, 71674, 0,
                        71350, 71349, 71313, 71346, 71351, 71344, 70920, 0,
                        71348, 68926, 68927, 0,
                        71347, 69897, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        71680, 71687, 71673, 0,
                        71471, 71474, 71467, 71468, 71475, 71469, 71470, 0,
                        71472, 69111, 69112, 0,
                        71473, 71466, 0,
                        71617, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        71681, 71688, 71674, 0,
                        71680, 71687, 71673, 0,
                        71350, 71471, 71349, 71474, 71313, 71467, 71346, 71468, 71351, 71475, 71344, 71469, 70920, 71470, 0,
                        71348, 71472, 68926, 69111, 68927, 69112, 0,
                        71347, 71473, 69897, 71466, 0,
                        71617, 0,
                    },
                },
                { Name = "Ragnaros", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        71675, 71682, 71668, 0,
                        71358, 71357, 71356, 70921, 0,
                        68925, 68994, 68995, 71354, 0,
                        71798, 71355, 71352, 71353, 0,
                        69224, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        71677, 71684, 71670, 0,
                        71614, 71613, 71616, 71612, 0,
                        69110, 69150, 69167, 71610, 0,
                        71797, 71615, 70723, 71611, 0,
                        71617, 0,
                        69224, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        71675, 71682, 71668, 0,
                        71677, 71684, 71670, 0,
                        71358, 71614, 71357, 71613, 71356, 71616, 70921, 71612, 0,
                        68925, 69110, 68994, 69150, 68995, 69167, 71354, 71610, 0,
                        71798, 71797, 71355, 71615, 71352, 70723, 71353, 71611, 0,
                        71617, 0,
                        69224, 0,
                    },
                },
                { Separator = true },
                { Name = "Shared", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        71775, 71785, 71776, 71779, 71787, 71782, 71780, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        71774, 71784, 71777, 71778, 71786, 71783, 71781, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        71775, 71774, 71785, 71784, 71776, 71777, 71779, 71778, 71787, 71786, 71782, 71783, 71780, 71781, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        71640, 71365, 0,
                        70929, 71367, 68972, 68915, 0,
                        71360, 71359, 71361, 71362, 71366, 0,
                        69237, 71141, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        69976, 69966, 69975, 69965, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        69974, 69972, 69961, 69963, 69962, 69960, 69971, 69973, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        69959, 69970, 69968, 69957, 69969, 69958, 0,
                    },
                },
                { Separator = true },
                { Name = "Tier 12 Pieces", Header = true },
                {
                    Name = "Normal",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        71282, 71285, 0,
                        -- Mage
                        71287, 71290, 0,
                        -- Priest
                        71277, 71280, 0,
                        71272, 71275, 0,
                        -- Druid
                        71108, 71111, 0,
                        71103, 71106, 0,
                        71098, 71101, 0,
                        -- Rogue
                        71047, 71049, 0,
                        -- Hunter
                        71051, 71053, 0,
                        -- Shaman
                        71293, 71295, 0,
                        71298, 71300, 0,
                        71303, 71305, 0,
                        -- Paladin
                        71093, 71095, 0,
                        71065, 71067, 0,
                        70948, 70946, 0,
                        -- Warrior
                        71070, 71072, 0,
                        70944, 70941, 0,
                        -- Death Knight
                        71060, 71062, 0,
                        70954, 70951, 0,
                        --[[
                        -- Warlock
                        71282, 71285, 71284, 71281, 71283, 0,
                        -- Mage
                        71287, 71290, 71289, 71286, 71288, 0,
                        -- Priest
                        71277, 71280, 71279, 71276, 71278, 0,
                        71272, 71275, 71274, 71271, 71273, 0,
                        -- Druid
                        71108, 71111, 71110, 71107, 71109, 0,
                        71103, 71106, 71105, 71102, 71104, 0,
                        71098, 71101, 71100, 71097, 71099, 0,
                        -- Rogue
                        71047, 71049, 71045, 71046, 71048, 0,
                        -- Hunter
                        71051, 71053, 71054, 71050, 71052, 0,
                        -- Shaman
                        71293, 71295, 71294, 71292, 71291, 0,
                        71298, 71300, 71296, 71297, 71299, 0,
                        71303, 71305, 71301, 71302, 71304, 0,
                        -- Paladin
                        71093, 71095, 71091, 71092, 71094, 0,
                        71065, 71067, 71063, 71064, 71066, 0,
                        70948, 70946, 70950, 70949, 70947, 0,
                        -- Warrior
                        71070, 71072, 71068, 71069, 71071, 0,
                        70944, 70941, 70945, 70943, 70942, 0,
                        -- Death Knight
                        71060, 71062, 71058, 71059, 71061, 0,
                        70954, 70951, 70955, 70953, 70952, 0,
                        ]]
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        71595, 71598, 71597, 71594, 71596, 0,
                        -- Mage
                        71508, 71511, 71510, 71507, 71509, 0,
                        -- Priest
                        71533, 71536, 71535, 71532, 71534, 0,
                        71528, 71531, 71530, 71527, 71529, 0,
                        -- Druid
                        71497, 71500, 71499, 71496, 71498, 0,
                        71492, 71495, 71494, 71491, 71493, 0,
                        71488, 71490, 71486, 71487, 71489, 0,
                        -- Rogue
                        71539, 71541, 71537, 71538, 71540, 0,
                        -- Hunter
                        71503, 71505, 71501, 71502, 71504, 0,
                        -- Shaman
                        71554, 71556, 71552, 71553, 71555, 0,
                        71544, 71543, 71546, 71542, 71545, 0,
                        71549, 71551, 71547, 71548, 71550, 0,
                        -- Paladin
                        71519, 71521, 71517, 71518, 71520, 0,
                        71514, 71516, 71512, 71513, 71515, 0,
                        71524, 71526, 71522, 71523, 71525, 0,
                        -- Warrior
                        71599, 71603, 71600, 71601, 71602, 0,
                        71606, 71608, 71604, 71605, 71607, 0,
                        -- Death Knight
                        71478, 71480, 71476, 71477, 71479, 0,
                        71483, 71485, 71481, 71482, 71484, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        71282, 71595, 71285, 71598, 71597, 71594, 71596, 0,
                        -- Mage
                        71287, 71508, 71290, 71511, 71510, 71507, 71509, 0,
                        -- Priest
                        71277, 71533, 71280, 71536, 71535, 71532, 71534, 0,
                        71272, 71528, 71275, 71531, 71530, 71527, 71529, 0,
                        -- Druid
                        71108, 71497, 71111, 71500, 71499, 71496, 71498, 0,
                        71103, 71492, 71106, 71495, 71494, 71491, 71493, 0,
                        71108, 71488, 71111, 71490, 71486, 71487, 71489, 0,
                        -- Rogue
                        71047, 71539, 71049, 71541, 71537, 71538, 71540, 0,
                        -- Hunter
                        71051, 71503, 71053, 71505, 71501, 71502, 71504, 0,
                        -- Shaman
                        71293, 71554, 71295, 71556, 71552, 71553, 71555, 0,
                        71298, 71544, 71300, 71543, 71546, 71542, 71545, 0,
                        71303, 71549, 71305, 71551, 71547, 71548, 71550, 0,
                        -- Paladin
                        71093, 71519, 71095, 71521, 71517, 71518, 71520, 0,
                        71065, 71514, 71067, 71516, 71512, 71513, 71515, 0,
                        70948, 71524, 70946, 71526, 71522, 71523, 71525, 0,
                        -- Warrior
                        71070, 71599, 71072, 71603, 71600, 71601, 71602, 0,
                        70944, 71606, 70941, 71608, 71604, 71605, 71607, 0,
                        -- Death Knight
                        71060, 71478, 71062, 71480, 71476, 71477, 71479, 0,
                        70954, 71483, 70951, 71485, 71481, 71482, 71484, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Firestone Upgrades",
                    IndentType = 2,
                    Loot =
                    {
                        71641, 71561, 0,
                        71563, 71564, 69113, 69109, 0,
                        71559, 71560, 71557, 71562, 71558, 0,
                        
                        71579, 71575, 0,
                        71590, 71587, 71577, 71567, 71580, 0,
                        71568, 71593, 71592, 0,
                    },
                },
            },
        },
        
        -- Dragon Soul
        [4050] = {
            Name = "Dragon Soul",
            NameShort = "DS",
            Color = LootReserve.Constants.Colors.Size10or25,
            Expansion = 3,
            Children =
            Squish{
                { Name = "Morchok", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        77267, 77263, 77261, 77271, 77266, 77269, 77265, 77270, 77268, 0,
                        77262, 0,
                        77214, 77212, 77213, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        78366, 78365, 78372, 78368, 78370, 78362, 78361, 78373, 78367, 0,
                        78364, 0,
                        78363, 78371, 78369, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        77267, 78366, 77263, 78365, 77261, 78372, 77271, 78368, 77266, 78370, 77269, 78362, 77265, 78361, 77270, 78373, 77268, 78367, 0,
                        77262, 78364, 0,
                        77214, 78363, 77212, 78371, 77213, 78369, 0,
                    },
                },
                { Name = "Warlord Zon'ozz", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        78183, 78178, 78173, 0,
                        77255, 77260, 77257, 77259, 77258, 0,
                        77204, 0,
                        77216, 77215, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        78853, 78854, 78855, 0,
                        78391, 78388, 78393, 78389, 78390, 0,
                        77989, 0,
                        78392, 78387, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        78183, 78178, 78173, 0, 78853, 78854, 78855, 0,
                        77255, 78391, 77260, 78388, 77257, 78393, 77259, 78389, 77258, 78390, 0,
                        77204, 77989, 0,
                        77216, 78392, 77215, 78387, 0,
                    },
                },
                { Name = "Yor'sahj the Unsleeping", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        78181, 78176, 78171, 0,
                        77254, 77252, 77253, 0,
                        77219, 77218, 77217, 0,
                        77203, 77206, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        78856, 78857, 78858, 0,
                        78402, 78405, 78406, 0,
                        78404, 78401, 78403, 0,
                        77991, 77990, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        78181, 78176, 78171, 0, 78856, 78857, 78858, 0,
                        77254, 78402, 77252, 78405, 77253, 78406, 0,
                        77219, 78404, 77218, 78401, 77217, 78403, 0,
                        77203, 77991, 77206, 77990, 0,
                    },
                },
                { Name = "Hagara the Stormbinder", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        78180, 78175, 78170, 0,
                        77249, 77248, 77251, 77250, 0,
                        78012, 78011, 0,
                        77221, 77220, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        78859, 78860, 78861, 0,
                        78417, 78420, 78415, 78416, 0,
                        78419, 78413, 0,
                        78418, 78414, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        78180, 78175, 78170, 0, 78859, 78860, 78861, 0,
                        77249, 78417, 77248, 78420, 77251, 78415, 77250, 78416, 0,
                        78012, 78419, 78011, 78413, 0,
                        77221, 78418, 77220, 78414, 0,
                    },
                },
                { Name = "Ultraxion", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        78184, 78179, 78174, 0,
                        77243, 77242, 77247, 77244, 77246, 0,
                        78013, 77205, 0,
                        77245, 77223, 0,
                        78919, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        78847, 78848, 78849, 0,
                        78434, 78435, 78430, 78436, 78431, 0,
                        78432, 77992, 0,
                        78433, 78429, 0,
                        78919, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        78184, 78179, 78174, 0, 78847, 78848, 78849, 0,
                        77243, 78434, 77242, 78435, 77247, 78430, 77244, 78436, 77246, 78431, 0,
                        78013, 78432, 77205, 77992, 0,
                        77245, 78433, 77223, 78429, 0,
                        78919, 0,
                    },
                },
                { Name = "Warmaster Blackhorn", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        78182, 78177, 78172, 0,
                        77240, 77234, 77239, 77241, 0,
                        77202, 0,
                        77224, 77225, 77226, 77227, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        78850, 78851, 78852, 0,
                        78446, 78449, 78452, 78447, 0,
                        77993, 0,
                        78445, 78451, 78448, 78450, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        78182, 78177, 78172, 0, 78850, 78851, 78852, 0,
                        77240, 78446, 77234, 78449, 77239, 78452, 77241, 78447, 0,
                        77202, 77993, 0,
                        77224, 78445, 77225, 78451, 77226, 78448, 77227, 78450, 0,
                    },
                },
                { Name = "Spine of Deathwing", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        78357, 77238, 77237, 77235, 77236, 0,
                        77198, 77199, 77197, 77200, 77201, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        78461, 78462, 78463, 78464, 78465, 0,
                        77995, 77996, 77994, 77997, 77998, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        78357, 78461, 77238, 78462, 77237, 78463, 77235, 78464, 77236, 78465, 0,
                        77198, 77995, 77199, 77996, 77197, 77994, 77200, 77997, 77201, 77998, 0,
                    },
                },
                { Name = "Madness of Deathwing", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        77195, 77190, 77196, 0,
                        77189, 77188, 77194, 77193, 77191, 0,
                        78359, 0,
                        77067, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        78475, 78477, 78476, 0,
                        78474, 78472, 78473, 78479, 78478, 0,
                        78471, 0,
                        77067, 77069, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        77195, 78475, 77190, 78477, 77196, 78476, 0,
                        77189, 78474, 77188, 78472, 77194, 78473, 77193, 78479, 77191, 78478, 0,
                        78359, 78471, 0,
                        77067, 77069, 0,
                    },
                },
                { Separator = true },
                { Name = "Shared", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        77228, 77229, 77231, 77230, 77232, 0,
                        77208, 77209, 77207, 77210, 77211, 0,
                        77952, 0,
                        71998, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        78490, 78491, 78489, 78492, 78493, 0,
                        78000, 78001, 77999, 78002, 78003, 0,
                        77952, 0,
                        71998, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        77228, 78490, 77229, 78491, 77231, 78489, 77230, 78492, 77232, 78493, 0,
                        77208, 78000, 77209, 78001, 77207, 77999, 77210, 78002, 77211, 78003, 0,
                        77952, 0,
                        71998, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        78879, 78884, 78882, 78886, 78885, 78887, 78888, 78889, 0,
                        77938, 77192, 78878, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        72002, 72004, 72003, 72000, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        72008, 71999, 72010, 72006, 0,
                        72005, 72009, 72011, 72007, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        72014, 72001, 72015, 72012, 72013, 72016, 0,
                    },
                },
                { Separator = true },
                { Name = "Tier 13 Pieces", Header = true },
                {
                    Name = "Normal",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        76342, 76339, 76340, 76343, 76341, 0,
                        -- Mage
                        76213, 76216, 76215, 76212, 76214, 0,
                        -- Priest
                        76347, 76344, 76345, 76348, 76346, 0,
                        76358, 76361, 76360, 76357, 76359, 0,
                        -- Druid
                        77019, 77022, 77021, 77018, 77020, 0,
                        76750, 76753, 76752, 76749, 76751, 0,
                        77015, 77017, 77013, 77014, 77016, 0,
                        -- Rogue
                        77025, 77027, 77023, 77024, 77026, 0,
                        -- Hunter
                        77030, 77032, 77028, 77029, 77031, 0,
                        -- Shaman
                        77037, 77035, 77039, 77038, 77036, 0,
                        76758, 76760, 76756, 76757, 76759, 0,
                        77042, 77044, 77040, 77041, 77043, 0,
                        -- Paladin
                        76767, 76769, 76765, 76766, 76768, 0,
                        76876, 76878, 76874, 76875, 76877, 0,
                        77005, 77007, 77003, 77004, 77006, 0,
                        -- Warrior
                        76983, 76987, 76984, 76985, 76986, 0,
                        76990, 76992, 76988, 76989, 76991, 0,
                        -- Death Knight
                        76976, 76978, 76974, 76975, 76977, 0,
                        77010, 77012, 77008, 77009, 77011, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        78702, 78749, 78730, 78681, 78721, 0,
                        -- Mage
                        78701, 78748, 78729, 78671, 78720, 0,
                        -- Priest
                        78703, 78750, 78731, 78682, 78722, 0,
                        78700, 78747, 78728, 78683, 78719, 0,
                        -- Druid
                        78696, 78744, 78662, 78676, 78714, 0,
                        78690, 78740, 78660, 78680, 78710, 0,
                        78694, 78743, 78665, 78684, 78713, 0,
                        -- Rogue
                        78699, 78738, 78664, 78679, 78708, 0,
                        -- Hunter
                        78698, 78737, 78661, 78674, 78709, 0,
                        -- Shaman
                        78685, 78741, 78723, 78666, 78711, 0,
                        78691, 78739, 78725, 78672, 78718, 0,
                        78686, 78733, 78724, 78667, 78704, 0,
                        -- Paladin
                        78692, 78746, 78726, 78673, 78717, 0,
                        78693, 78742, 78727, 78675, 78712, 0,
                        78695, 78745, 78732, 78677, 78715, 0,
                        -- Warrior
                        78688, 78735, 78657, 78668, 78706, 0,
                        78689, 78734, 78658, 78669, 78705, 0,
                        -- Death Knight
                        78687, 78736, 78659, 78670, 78707, 0,
                        78697, 78751, 78663, 78678, 78716, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        76342, 78702, 76339, 78749, 76340, 78730, 76343, 78681, 76341, 78721, 0,
                        -- Mage
                        76213, 78701, 76216, 78748, 76215, 78729, 76212, 78671, 76214, 78720, 0,
                        -- Priest
                        76347, 78703, 76344, 78750, 76345, 78731, 76348, 78682, 76346, 78722, 0,
                        76358, 78700, 76361, 78747, 76360, 78728, 76357, 78683, 76359, 78719, 0,
                        -- Druid
                        77019, 78696, 77022, 78744, 77021, 78662, 77018, 78676, 77020, 78714, 0,
                        76750, 78690, 76753, 78740, 76752, 78660, 76749, 78680, 76751, 78710, 0,
                        77015, 78694, 77017, 78743, 77013, 78665, 77014, 78684, 77016, 78713, 0,
                        -- Rogue
                        77025, 78699, 77027, 78738, 77023, 78664, 77024, 78679, 77026, 78708, 0,
                        -- Hunter
                        77030, 78698, 77032, 78737, 77028, 78661, 77029, 78674, 77031, 78709, 0,
                        -- Shaman
                        77037, 78685, 77035, 78741, 77039, 78723, 77038, 78666, 77036, 78711, 0,
                        76758, 78691, 76760, 78739, 76756, 78725, 76757, 78672, 76759, 78718, 0,
                        77042, 78686, 77044, 78733, 77040, 78724, 77041, 78667, 77043, 78704, 0,
                        -- Paladin
                        76767, 78692, 76769, 78746, 76765, 78726, 76766, 78673, 76768, 78717, 0,
                        76876, 78693, 76878, 78742, 76874, 78727, 76875, 78675, 76877, 78712, 0,
                        77005, 78695, 77007, 78745, 77003, 78732, 77004, 78677, 77006, 78715, 0,
                        -- Warrior
                        76983, 78688, 76987, 78735, 76984, 78657, 76985, 78668, 76986, 78706, 0,
                        76990, 78689, 76992, 78734, 76988, 78658, 76989, 78669, 76991, 78705, 0,
                        -- Death Knight
                        76976, 78687, 76978, 78736, 76974, 78659, 76975, 78670, 76977, 78707, 0,
                        77010, 78697, 77012, 78751, 77008, 78663, 77009, 78678, 77011, 78716, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Quest Rewards",
                    IndentType = 2,
                    Loot =
                    {
                        77947, 77948, 0, 77949, 77950, 0,
                    },
                },
            },
        },
        
        -- Baradin Hold
        [4510] = {
            Name = "Baradin Hold",
            NameShort = "BH",
            Color = LootReserve.Constants.Colors.Size10or25Tiny,
            Expansion = 3,
            Children =
            Squish{
                {
                    Name = "Argaloth",
                    Loot =
                    {
                        61045, 61047, 61046, 0,
                        61035, 61033, 61034, 0,
                        61026, 61031, 61032, 0,
                        60794, 60799, 60800, 0,
                        60801, 60806, 60807, 0,
                    },
                },
                {
                    Name = "Druid",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        60285, 60283, 60453, 60455, 0, 60280, 60278, 60448, 60450, 0, 60290, 60288, 60443, 60445, 0,
                        
                        -- Bracers / Belt / Boots
                        60611, 60583, 60607, 0, 60582, 60580, 60581, 0, -- Druid
                        60591, 60589, 60587, 0, 60594, 60586, 60593, 0, -- Rogue / Druid
                        
                        -- Capes
                        60787, 60786, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        60788, -- Paladin / Priest / Shaman / Druid
                        60783, 60779, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Necklaces
                        60662, 60661, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        60664, -- Paladin / Priest / Shaman / Druid
                        60669, 60668, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Rings
                        60647, 60645, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        60649, -- Paladin / Priest / Shaman / Druid
                        60658, 60659, -- Hunter / Rogue / Shaman / Druid
                        0,
                    },
                },
                {
                    Name = "Death Knight",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        60340, 60342, 0, 60350, 60352, 0, 60409, 60411, 0,
                        
                        -- Bracers / Belt / Boots
                        60523, 60521, 60513, 0, -- Warrior / Paladin / Death Knight
                        60512, 60508, 60509, 0, -- Warrior / Paladin / Death Knight
                        
                        -- Capes
                        60776, 60778, -- Warrior / Paladin / Death Knight
                        0,
                        
                        -- Necklaces
                        60673, 60670, -- Warrior / Paladin / Death Knight
                        0,
                        
                        -- Rings
                        60651, 60650, -- Warrior / Paladin / Death Knight
                        0,
                    },
                },
                {
                    Name = "Hunter",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        60307, 60305, 60424, 60426, 0,
                        
                        -- Bracers / Belt / Boots
                        60559, 60555, 60557, 0, 60565, 60564, 60554, 0, -- Hunter / Shaman
                        
                        -- Capes
                        60783, 60779, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Necklaces
                        60669, 60668, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Rings
                        60658, 60659, -- Hunter / Rogue / Shaman / Druid
                        0,
                    },
                },
                {
                    Name = "Mage",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        60247, 60245, 60463, 60465, 0,
                        
                        -- Bracers / Belt / Boots
                        60628, 60626, 60630, 0, 60635, 60637, 60636, 0, 60634, 60612, 60613, 0, -- Priest / Mage / Warlock
                        
                        -- Capes
                        60787, 60786, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        0,
                        
                        -- Necklaces
                        60662, 60661, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        0,
                        
                        -- Rings
                        60647, 60645, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        0,
                    },
                },
                {
                    Name = "Paladin",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        60363, 60361, 60602, 60604, 0, 60345, 60347, 60414, 60416, 0, 60355, 60357, 0,
                        
                        -- Bracers / Belt / Boots
                        60541, 60539, 60540, 0, -- Paladin
                        60520, 60505, 60516, 0, -- Paladin
                        60523, 60521, 60513, 0, -- Warrior / Paladin / Death Knight
                        60512, 60508, 60509, 0, -- Warrior / Paladin / Death Knight
                        
                        -- Capes
                        60787, 60786, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        60788, -- Paladin / Priest / Shaman / Druid
                        60776, 60778, -- Warrior / Paladin / Death Knight
                        0,
                        
                        -- Necklaces
                        60662, 60661, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        60664, -- Paladin / Priest / Shaman / Druid
                        60673, 60670, -- Warrior / Paladin / Death Knight
                        0,
                        
                        -- Rings
                        60647, 60645, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        60649, -- Paladin / Priest / Shaman / Druid
                        60651, 60650, -- Warrior / Paladin / Death Knight
                        0,
                    },
                },
                {
                    Name = "Priest",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        60257, 60255, 60473, 60475, 0, 60275, 60261, 60468, 60470, 0,
                        
                        -- Bracers / Belt / Boots
                        60628, 60626, 60630, 0, 60635, 60637, 60636, 0, 60634, 60612, 60613, 0, -- Priest / Mage / Warlock
                        
                        -- Capes
                        60787, 60786, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        60788, -- Paladin / Priest / Shaman / Druid
                        0,
                        
                        -- Necklaces
                        60662, 60661, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        60664, -- Paladin / Priest / Shaman / Druid
                        0,
                        
                        -- Rings
                        60647, 60645, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        60649, -- Paladin / Priest / Shaman / Druid
                        0,
                    },
                },
                {
                    Name = "Rogue",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        60298, 60300, 60459, 60461, 0,
                        
                        -- Bracers / Belt / Boots
                        60591, 60589, 60587, 0, 60594, 60586, 60593, 0, -- Rogue / Druid
                        
                        -- Capes
                        60783, 60779, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Necklaces
                        60669, 60668, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Rings
                        60658, 60659, -- Hunter / Rogue / Shaman / Druid
                        0,
                    },
                },
                {
                    Name = "Shaman",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        60314, 60316, 60439, 60441, 0, 60312, 60310, 60429, 60431, 0, 60319, 60321, 60434, 60436, 0,
                        
                        -- Bracers / Belt / Boots
                        60569, 60536, 60567, 0, 60535, 60533, 60534, 0, -- Shaman
                        60559, 60555, 60557, 0, 60565, 60564, 60554, 0, -- Hunter / Shaman
                        
                        -- Capes
                        60787, 60786, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        60788, -- Paladin / Priest / Shaman / Druid
                        60783, 60779, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Necklaces
                        60662, 60661, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        60664, -- Paladin / Priest / Shaman / Druid
                        60669, 60668, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Rings
                        60647, 60645, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        60649, -- Paladin / Priest / Shaman / Druid
                        60658, 60659, -- Hunter / Rogue / Shaman / Druid
                        0,
                    },
                },
                {
                    Name = "Warlock",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        60248, 60250, 60478, 60480, 0,
                        
                        -- Bracers / Belt / Boots
                        60628, 60626, 60630, 0, 60635, 60637, 60636, 0, 60634, 60612, 60613, 0, -- Priest / Mage / Warlock
                        
                        -- Capes
                        60787, 60786, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        0,
                        
                        -- Necklaces
                        60662, 60661, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        0,
                        
                        -- Rings
                        60647, 60645, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        0,
                    },
                },
                {
                    Name = "Warrior",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        60326, 60324, 0, 60332, 60330, 0, 60419, 60421, 0,
                        
                        -- Bracers / Belt / Boots
                        60523, 60521, 60513, 0, -- Warrior / Paladin / Death Knight
                        60512, 60508, 60509, 0, -- Warrior / Paladin / Death Knight
                        
                        -- Capes
                        60776, 60778, -- Warrior / Paladin / Death Knight
                        0,
                        
                        -- Necklaces
                        60673, 60670, -- Warrior / Paladin / Death Knight
                        0,
                        
                        -- Rings
                        60651, 60650, -- Warrior / Paladin / Death Knight
                        0,
                    },
                },
                Ternary(EXPANSION_PHASE >= 4.3, {
                    Name = "Occu'thar",
                    Loot =
                    {
                        70402, 70404, 70403, 0,
                        70401, 70399, 70400, 0,
                        70396, 70397, 70398, 0,
                        70390, 70391, 70392, 0,
                        70393, 70394, 70395, 0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.3, {
                    Name = "Druid",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        71107, 71109, 70289, 70291, 0, 71102, 71104, 70284, 70286, 0, 71097, 71099, 70279, 70281, 0,
                        
                        -- Bracers / Belt / Boots
                        70359, 70346, 70358, 0, 70345, 70343, 70344, 0, -- Druid
                        70350, 70349, 70348, 0, 70352, 70347, 70351, 0, -- Rogue / Druid
                        
                        -- Capes
                        70388, 70387, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        70389, -- Paladin / Priest / Shaman / Druid
                        70386, 70385, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Necklaces
                        70377, 70376, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        70378, -- Paladin / Priest / Shamn / Druid
                        70380, 70379, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Rings
                        70370, 70369, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        70371, -- Paladin / Priest / Shamn / Druid
                        70374, 70375, -- Hunter / Rogue / Shaman / Druid
                        0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.3, {
                    Name = "Death Knight",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        71059, 71061, 0, 70953, 70952, 0, 70245, 70247, 0,
                        
                        -- Bracers / Belt / Boots
                        70327, 70326, 70323, 0, 70322, 70320, 70321, 0, -- Warrior / Paladin / Death Knight
                        
                        -- Capes
                        70383, 70384, -- Warrior / Paladin / Death Knight
                        0,
                        
                        -- Necklaces
                        70382, 70381, -- Warrior / Paladin / Death Knight
                        0,
                        
                        -- Rings
                        70373, 70372, -- Warrior / Paladin / Death Knight
                        0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.3, {
                    Name = "Hunter",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        71050, 71052, 70260, 70262, 0,
                        
                        -- Bracers / Belt / Boots
                        70338, 70336, 70337, 0, 70340, 70339, 70335, 0, -- Hunter / Shaman
                        
                        -- Capes
                        70386, 70385, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Necklaces
                        70380, 70379, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Rings
                        70374, 70375, -- Hunter / Rogue / Shaman / Druid
                        0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.3, {
                    Name = "Mage",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        71286, 71288, 70299, 70301, 0,
                        
                        -- Bracers / Belt / Boots
                        70363, 70362, 70364, 0, 70366, 70368, 70367, 0, 70365, 70360, 70361, 0, -- Priest / Mage / Warlock
                        
                        -- Capes
                        70388, 70387, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        0,
                        
                        -- Necklaces
                        70377, 70376, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        0,
                        
                        -- Rings
                        70370, 70369, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.3, {
                    Name = "Paladin",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        71092, 71094, 70354, 70356, 0, 71064, 71066, 70250, 70252, 0, 70949, 70947, 0,
                        
                        -- Bracers / Belt / Boots
                        70334, 70332, 70333, 0, 70325, 70319, 70324, 0, -- Paladin
                        70327, 70326, 70323, 0, 70322, 70320, 70321, 0, -- Warrior / Paladin / Death Knight
                        
                        -- Capes
                        70388, 70387, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        70389, -- Paladin / Priest / Shaman / Druid
                        70383, 70384, -- Warrior / Paladin / Death Knight
                        0,
                        
                        -- Necklaces
                        70377, 70376, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        70378, -- Paladin / Priest / Shamn / Druid
                        70382, 70381, -- Warrior / Paladin / Death Knight
                        0,
                        
                        -- Rings
                        70370, 70369, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        70371, -- Paladin / Priest / Shamn / Druid
                        70373, 70372, -- Warrior / Paladin / Death Knight
                        0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.3, {
                    Name = "Priest",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        71276, 71278, 70309, 70311, 0, 71271, 71273, 70304, 70306, 0,
                        
                        -- Bracers / Belt / Boots
                        70363, 70362, 70364, 0, 70366, 70368, 70367, 0, 70365, 70360, 70361, 0, -- Priest / Mage / Warlock
                        
                        -- Capes
                        70388, 70387, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        70389, -- Paladin / Priest / Shaman / Druid
                        0,
                        
                        -- Necklaces
                        70377, 70376, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        70378, -- Paladin / Priest / Shamn / Druid
                        0,
                        
                        -- Rings
                        70370, 70369, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        70371, -- Paladin / Priest / Shamn / Druid
                        0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.3, {
                    Name = "Rogue",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        71046, 71048, 70295, 70297, 0,
                        
                        -- Bracers / Belt / Boots
                        70350, 70349, 70348, 0, 70352, 70347, 70351, 0, -- Rogue / Druid
                        
                        -- Capes
                        70386, 70385, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Necklaces
                        70380, 70379, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Rings
                        70374, 70375, -- Hunter / Rogue / Shaman / Druid
                        0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.3, {
                    Name = "Shaman",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        71292, 71294, 70275, 70277, 0, 71297, 71299, 70265, 70267, 0, 71302, 71304, 70270, 70272, 0,
                        
                        -- Bracers / Belt / Boots
                        70342, 70331, 70341, 0, 70330, 70328, 70329, 0, -- Shaman
                        70338, 70336, 70337, 0, 70340, 70339, 70335, 0, -- Hunter / Shaman
                        
                        -- Capes
                        70388, 70387, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        70389, -- Paladin / Priest / Shaman / Druid
                        70386, 70385, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Necklaces
                        70377, 70376, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        70378, -- Paladin / Priest / Shamn / Druid
                        70380, 70379, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Rings
                        70370, 70369, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        70371, -- Paladin / Priest / Shamn / Druid
                        70374, 70375, -- Hunter / Rogue / Shaman / Druid
                        0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.3, {
                    Name = "Warlock",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        71281, 71283, 70314, 70316, 0,
                        
                        -- Bracers / Belt / Boots
                        70363, 70362, 70364, 0, 70366, 70368, 70367, 0, 70365, 70360, 70361, 0, -- Priest / Mage / Warlock
                        
                        -- Capes
                        70388, 70387, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        0,
                        
                        -- Necklaces
                        70377, 70376, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        0,
                        
                        -- Rings
                        70370, 70369, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.3, {
                    Name = "Warrior",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        71069, 71071, 0, 70943, 70942, 0, 70255, 70257, 0,
                        
                        -- Bracers / Belt / Boots
                        70327, 70326, 70323, 0, 70322, 70320, 70321, 0, -- Warrior / Paladin / Death Knight
                        
                        -- Capes
                        70383, 70384, -- Warrior / Paladin / Death Knight
                        0,
                        
                        -- Necklaces
                        70382, 70381, -- Warrior / Paladin / Death Knight
                        0,
                        
                        -- Rings
                        70373, 70372, -- Warrior / Paladin / Death Knight
                        0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.4, {
                    Name = "Alizabal",
                    Loot =
                    {
                        73497, 73643, 73491, 0,
                        73498, 73648, 73496, 0,
                        73593, 73591, 73592, 0,
                        73539, 73535, 73536, 0,
                        73538, 73534, 73537, 0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.4, {
                    Name = "Druid",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        77018, 77020, 73599, 73597, 0, 76749, 76751, 73607, 73605, 0, 77014, 77016, 73615, 73613, 0,
                        
                        -- Bracers / Belt / Boots
                        73600, 73602, 73601, 0, 73608, 73610, 73609, 0, -- Druid
                        73528, 73532, 73531, 0, 73529, 73533, 73530, 0, -- Rogue / Druid
                        
                        -- Capes
                        73630, 73629, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        73628, -- Paladin / Priest / Shamn / Druid
                        73647, 73646, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Necklaces
                        73627, 73626, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        73625, -- Paladin / Priest / Shamn / Druid
                        73645, 73644, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Rings
                        73622, 73623, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        73621, -- Paladin / Priest / Shamn / Druid
                        73640, 73641, -- Hunter / Rogue / Shaman / Druid
                        0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.4, {
                    Name = "Death Knight",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        76975, 76977, 0, 77009, 77011, 0, 73619, 73617, 0,
                        
                        -- Bracers / Belt / Boots
                        73551, 73554, 73552, 0, 73550, 73555, 73553, 0, -- Warrior / Paladin / Death Knight
                        
                        -- Capes
                        73495, 73494, -- Warrior / Paladin / Death Knight
                        0,
                        
                        -- Necklaces
                        73492, 73493, -- Warrior / Paladin / Death Knight
                        0,
                        
                        -- Rings
                        73488, 73489, -- Warrior / Paladin / Death Knight
                        0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.4, {
                    Name = "Hunter",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        77029, 77031, 73583, 73581, 0,
                        
                        -- Bracers / Belt / Boots
                        73586, 73590, 73587, 0, 73585, 73589, 73588, 0, -- Hunter / Shaman
                        
                        -- Capes
                        73647, 73646, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Necklaces
                        73645, 73644, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Rings
                        73640, 73641, -- Hunter / Rogue / Shaman / Druid
                        0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.4, {
                    Name = "Mage",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        76212, 76214, 73576, 73574, 0,
                        
                        -- Bracers / Belt / Boots
                        73633, 73638, 73635, 0, 73631, 73637, 73634, 0, 73632, 73639, 73636, 0, -- Priest / Mage / Warlock
                        
                        -- Capes
                        73630, 73629, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        0,
                        
                        -- Necklaces
                        73627, 73626, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        0,
                        
                        -- Rings
                        73622, 73623, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.4, {
                    Name = "Paladin",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        76766, 76768, 73559, 73557, 0, 76875, 76877, 73570, 73568, 0, 77004, 77006, 0,
                        
                        -- Bracers / Belt / Boots
                        73561, 73565, 73563, 0, 73562, 73566, 73564, 0, -- Paladin
                        73551, 73554, 73552, 0, 73550, 73555, 73553, 0, -- Warrior / Paladin / Death Knight
                        
                        -- Capes
                        73630, 73629, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        73628, -- Paladin / Priest / Shamn / Druid
                        73495, 73494, -- Warrior / Paladin / Death Knight
                        0,
                        
                        -- Necklaces
                        73627, 73626, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        73625, -- Paladin / Priest / Shamn / Druid
                        73492, 73493, -- Warrior / Paladin / Death Knight
                        0,
                        
                        -- Rings
                        73622, 73623, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        73621, -- Paladin / Priest / Shamn / Druid
                        73488, 73489, -- Warrior / Paladin / Death Knight
                        0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.4, {
                    Name = "Priest",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        76348, 76346, 73544, 73542, 0, 76357, 76359, 73549, 73547, 0,
                        
                        -- Bracers / Belt / Boots
                        73633, 73638, 73635, 0, 73631, 73637, 73634, 0, 73632, 73639, 73636, 0, -- Priest / Mage / Warlock
                        
                        -- Capes
                        73630, 73629, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        73628, -- Paladin / Priest / Shamn / Druid
                        0,
                        
                        -- Necklaces
                        73627, 73626, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        73625, -- Paladin / Priest / Shamn / Druid
                        0,
                        
                        -- Rings
                        73622, 73623, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        73621, -- Paladin / Priest / Shamn / Druid
                        0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.4, {
                    Name = "Rogue",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        77024, 77026, 73526, 73524, 0,
                        
                        -- Bracers / Belt / Boots
                        73528, 73532, 73531, 0, 73529, 73533, 73530, 0, -- Rogue / Druid
                        
                        -- Capes
                        73647, 73646, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Necklaces
                        73645, 73644, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Rings
                        73640, 73641, -- Hunter / Rogue / Shaman / Druid
                        0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.4, {
                    Name = "Shaman",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        77038, 77036, 73505, 73503, 0, 76757, 76759, 73516, 73514, 0, 77041, 77043, 73511, 73509, 0,
                        
                        -- Bracers / Belt / Boots
                        73519, 73507, 73521, 0, 73518, 73522, 73520, 0, -- Shaman
                        73586, 73590, 73587, 0, 73585, 73589, 73588, 0, -- Hunter / Shaman
                        
                        -- Capes
                        73630, 73629, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        73628, -- Paladin / Priest / Shamn / Druid
                        0,
                        
                        -- Necklaces
                        73627, 73626, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        73625, -- Paladin / Priest / Shamn / Druid
                        73645, 73644, -- Hunter / Rogue / Shaman / Druid
                        0,
                        
                        -- Rings
                        73622, 73623, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        73621, -- Paladin / Priest / Shamn / Druid
                        73640, 73641, -- Hunter / Rogue / Shaman / Druid
                        0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.4, {
                    Name = "Warlock",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        76343, 76341, 73487, 73485, 0,
                        
                        -- Bracers / Belt / Boots
                        73633, 73638, 73635, 0, 73631, 73637, 73634, 0, 73632, 73639, 73636, 0, -- Priest / Mage / Warlock
                        
                        -- Capes
                        73630, 73629, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        0,
                        
                        -- Necklaces
                        73627, 73626, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        0,
                        
                        -- Rings
                        73622, 73623, -- Paladin / Priest / Shaman / Mage / Warlock / Druid
                        0,
                    },
                }),
                Ternary(EXPANSION_PHASE >= 4.4, {
                    Name = "Warrior",
                    IndentType = 1,
                    Loot =
                    {
                        -- Set
                        76985, 76986, 0, 76989, 76991, 0, 73481, 73479, 0,
                        
                        -- Bracers / Belt / Boots
                        73551, 73554, 73552, 0, 73550, 73555, 73553, 0, -- Warrior / Paladin / Death Knight
                        
                        -- Capes
                        73495, 73494, -- Warrior / Paladin / Death Knight
                        0,
                        
                        -- Necklaces
                        73492, 73493, -- Warrior / Paladin / Death Knight
                        0,
                        
                        -- Rings
                        73488, 73489, -- Warrior / Paladin / Death Knight
                        0,
                    },
                }),
            },
        },
        
        
        -- Mists of Pandaria
        
        -- Mogu'shan Vaults
        [5010] = {
            Name = "Mogu'shan Vaults",
            NameShort = "MSV",
            Color = LootReserve.Constants.Colors.Size10or25,
            Expansion = 4,
            Children =
            Squish{
                { Name = "The Stone Guard", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        89767, 89768, 85978, 85977, 85926, 85976, 89766, 85923, 85975, 85925, 86134, 0,
                        85979, 85922, 0,
                        85924, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        89930, 89931, 87017, 87019, 87013, 87020, 89929, 87014, 87021, 87015, 87060, 0,
                        87018, 87016, 0,
                        87012, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        89767, 89930, 89768, 89931, 85978, 87017, 85977, 87019, 85926, 87013, 85976, 87020, 89766, 89929, 85923, 87014, 85975, 87021, 85925, 87015, 86134, 87060, 0,
                        85979, 87018, 85922, 87016, 0,
                        85924, 87012, 0,
                    },
                },
                { Name = "Feng the Accused", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        85990, 85989, 85982, 85987, 85980, 85988, 85984, 85983, 0,
                        85986, 89803, 89802, 86082, 85985, 0,
                        89424, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        87027, 87029, 87022, 87030, 87023, 87031, 87024, 87025, 0,
                        87028, 89933, 89932, 87044, 87026, 0,
                        89425, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        85990, 87027, 85989, 87029, 85982, 87022, 85987, 87030, 85980, 87023, 85988, 87031, 85984, 87024, 85983, 87025, 0,
                        85986, 87028, 89803, 89933, 89802, 89932, 86082, 87044, 85985, 87026, 0,
                        89424, 89425, 0,
                    },
                },
                { Name = "Gara'jal the Spiritbinder", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        86041, 85997, 86039, 85995, 86040, 85993, 86027, 89817, 85992, 0,
                        86038, 85991, 0,
                        85996, 85994, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        87038, 87037, 87041, 87033, 87042, 87034, 87043, 89934, 87035, 0,
                        87040, 87036, 0,
                        87039, 87032, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        86041, 87038, 85997, 87037, 86039, 87041, 85995, 87033, 86040, 87042, 85993, 87034, 86027, 87043, 89817, 89934, 85992, 87035, 0,
                        86038, 87040, 85991, 87036, 0,
                        85996, 87039, 85994, 87032, 0,
                    },
                },
                { Name = "The Spirit Kings", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        86128, 86129, 86127, 89818, 86084, 86081, 86086, 86076, 86080, 0,
                        89819, 86083, 86082, 86047, 0,
                        86071, 86075, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        87052, 87051, 87054, 89935, 87055, 87047, 87056, 87048, 87049, 0,
                        89936, 87053, 87044, 87045, 0,
                        87046, 87050, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        86128, 87052, 86129, 87051, 86127, 87054, 89818, 89935, 86084, 87055, 86081, 87047, 86086, 87056, 86076, 87048, 86080, 87049, 0,
                        89819, 89936, 86083, 87053, 86082, 87044, 86047, 87045, 0,
                        86071, 87046, 86075, 87050, 0,
                    },
                },
                { Name = "Elegon", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        86139, 89822, 86138, 86136, 86141, 89821, 86135, 0,
                        86133, 86132, 86131, 89824, 0,
                        86137, 86130, 86140, 0,
                        87777, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        87064, 89938, 87067, 87058, 87068, 89939, 87059, 0,
                        87065, 87057, 87063, 89937, 0,
                        87066, 87062, 87061, 0,
                        87777, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        86139, 87064, 89822, 89938, 86138, 87067, 86136, 87058, 86141, 87068, 89821, 89939, 86135, 87059, 0,
                        86133, 87065, 86132, 87057, 86131, 87063, 89824, 89937, 0,
                        86137, 87066, 86130, 87062, 86140, 87061, 0,
                        87777, 0,
                    },
                },
                { Name = "Will of the Emperor", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        86151, 86150, 86146, 89825, 89820, 87827, 86149, 86145, 89823, 0,
                        86152, 86147, 86144, 0,
                        86148, 86142, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        87073, 87077, 87070, 89942, 89940, 87825, 87078, 87071, 89941, 0,
                        87076, 87075, 87072, 0,
                        87074, 87069, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        86151, 87073, 86150, 87077, 86146, 87070, 89825, 89942, 89820, 89940, 87827, 87825, 86149, 87078, 86145, 87071, 89823, 89941, 0,
                        86152, 87076, 86147, 87075, 86144, 87072, 0,
                        86148, 87074, 86142, 87069, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        86044, 86045, 86043, 86042, 86046, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        86379, 86380, 0,
                        86381, 86382, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        86281, 86279, 0,
                        86238, 86280, 0,
                        86297, 86272, 0,
                        86283, 86284, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        87412, 87413, 0,
                        87410, 87411, 0,
                        87408, 87409, 0,
                    },
                },
            },
        },
        
        -- Heart of Fear
        [5020] = {
            Name = "Heart of Fear",
            NameShort = "HoF",
            Color = LootReserve.Constants.Colors.Size10or25,
            Expansion = 4,
            Children =
            Squish{
                { Name = "Imperial Vizier Zor'lok", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        86157, 86161, 89829, 86159, 86153, 86160, 87824, 86158, 89826, 86203, 0,
                        86156, 89827, 86154, 86155, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        86948, 86947, 89918, 86950, 86943, 86951, 87822, 86952, 89919, 86944, 0,
                        86949, 89917, 86945, 86946, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        86157, 86948, 86161, 86947, 89829, 89918, 86159, 86950, 86153, 86943, 86160, 86951, 87824, 87822, 86158, 86952, 89826, 89919, 86203, 86944, 0,
                        86156, 86949, 89827, 89917, 86154, 86945, 86155, 86946, 0,
                    },
                },
                { Name = "Blade Lord Ta'yak", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        86170, 86167, 89831, 86163, 86168, 90738, 89830, 86164, 89828, 86165, 0,
                        86169, 86166, 86162, 0,
                        86171, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        86958, 86959, 89922, 86954, 86962, 90740, 89920, 86955, 89921, 86956, 0,
                        86961, 86953, 86957, 0,
                        86960, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        86170, 86958, 86167, 86959, 89831, 89922, 86163, 86954, 86168, 86962, 90738, 90740, 89830, 89920, 86164, 86955, 89828, 89921, 86165, 86956, 0,
                        86169, 86961, 86166, 86953, 86162, 86957, 0,
                        86171, 86960, 0,
                    },
                },
                { Name = "Garalon", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        86178, 86181, 89833, 86180, 86176, 89834, 86175, 86179, 89832, 86174, 0,
                        86182, 86173, 86177, 86172, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        86969, 86970, 89924, 86972, 86964, 89925, 86965, 86973, 89923, 86966, 0,
                        86971, 86963, 86967, 86968, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        86178, 86969, 86181, 86970, 89833, 89924, 86180, 86972, 86176, 86964, 89834, 89925, 86175, 86965, 86179, 86973, 89832, 89923, 86174, 86966, 0,
                        86182, 86971, 86173, 86963, 86177, 86967, 86172, 86968, 0,
                    },
                },
                { Name = "Wind Lord Mel'jarak", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        89240, 89242, 89241, 0,
                        86513, 86514, 86204, 86201, 0,
                        86205, 86200, 86202, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        89256, 89255, 89257, 0,
                        86975, 86977, 86978, 86979, 0,
                        86976, 86974, 86980, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        89240, 89242, 89241, 0,
                        89256, 89255, 89257, 0,
                        86513, 86975, 86514, 86977, 86204, 86978, 86201, 86979, 0,
                        86205, 86976, 86200, 86974, 86202, 86980, 0,
                    },
                },
                { Name = "Amber-Shaper Un'sok", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        89243, 89245, 89244, 0,
                        86210, 86212, 86214, 86213, 0,
                        86211, 0,
                        86217, 86219, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        89253, 89252, 89254, 0,
                        86981, 86984, 86985, 86986, 0,
                        86982, 0,
                        86983, 86987, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        89243, 89245, 89244, 0,
                        89253, 89252, 89254, 0,
                        86210, 86981, 86212, 86984, 86214, 86985, 86213, 86986, 0,
                        86211, 86982, 0,
                        86217, 86983, 86219, 86987, 0,
                    },
                },
                { Name = "Grand Empress Shek'zeer", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        89237, 89239, 89238, 0,
                        86229, 89836, 89835, 86228, 89837, 0,
                        86227, 86226, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        89250, 89249, 89251, 0,
                        86989, 89926, 89927, 86991, 89928, 0,
                        86990, 86988, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        89237, 89239, 89238, 0,
                        89250, 89249, 89251, 0,
                        86229, 86989, 89836, 89926, 89835, 89927, 86228, 86991, 89837, 89928, 0,
                        86227, 86990, 86226, 86988, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        86183, 86186, 86192, 86187, 86185, 86184, 86189, 86188, 86191, 86190, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        86379, 86380, 0,
                        86381, 86382, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        86281, 86279, 0,
                        86238, 86280, 0,
                        86297, 86272, 0,
                        86283, 86284, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        87412, 87413, 0,
                        87410, 87411, 0,
                        87408, 87409, 0,
                    },
                },
                { Separator = true },
                { Name = "Tier 14 Pieces", Header = true },
                {
                    Name = "Normal",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        85372, 85369, 85371, 0,
                        -- Mage
                        85375, 85378, 85376, 0,
                        -- Priest
                        85367, 85364, 85366, 0,
                        85360, 85363, 85361, 0,
                        -- Druid
                        85305, 85308, 85306, 0,
                        85355, 85358, 85356, 0,
                        85313, 85312, 85310, 0,
                        85379, 85380, 85382, 0,
                        -- Rogue
                        85303, 85302, 85300, 0,
                        -- Monk
                        85392, 85389, 85391, 0,
                        85394, 85395, 85397, 0,
                        85388, 85387, 85385, 0,
                        -- Hunter
                        85298, 85297, 85295, 0,
                        -- Shaman
                        85289, 85290, 85292, 0,
                        85353, 85352, 85350, 0,
                        85288, 85287, 85285, 0,
                        -- Paladin
                        85348, 85347, 85345, 0,
                        85343, 85342, 85340, 0,
                        85323, 85322, 85320, 0,
                        -- Warrior
                        85332, 85331, 85330, 0,
                        85328, 85327, 85325, 0,
                        -- Death Knight
                        85338, 85337, 85335, 0,
                        85318, 85317, 85315, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        87190, 87187, 87189, 0,
                        -- Mage
                        87010, 87007, 87009, 0,
                        -- Priest
                        87122, 87119, 87121, 0,
                        87117, 87114, 87116, 0,
                        -- Druid
                        86936, 86933, 86935, 0,
                        86931, 86928, 86930, 0,
                        86923, 86924, 86926, 0,
                        86938, 86939, 86941, 0,
                        -- Rogue
                        87124, 87125, 87127, 0,
                        -- Monk
                        87092, 87089, 87091, 0,
                        87084, 87085, 87087, 0,
                        87094, 87095, 87097, 0,
                        -- Hunter
                        87002, 87003, 87005, 0,
                        -- Shaman
                        87139, 87140, 87142, 0,
                        87129, 87130, 87132, 0,
                        87134, 87135, 87137, 0,
                        -- Paladin
                        87104, 87105, 87107, 0,
                        87099, 87100, 87102, 0,
                        87109, 87110, 87112, 0,
                        -- Warrior
                        87193, 87194, 87195, 0,
                        87197, 87198, 87200, 0,
                        -- Death Knight
                        86913, 86914, 86916, 0,
                        86918, 86919, 86921, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        85372, 87190, 85369, 87187, 85371, 87189, 0,
                        -- Mage
                        85375, 87010, 85378, 87007, 85376, 87009, 0,
                        -- Priest
                        85367, 87122, 85364, 87119, 85366, 87121, 0,
                        85360, 87117, 85363, 87114, 85361, 87116, 0,
                        -- Druid
                        85305, 86936, 85308, 86933, 85306, 86935, 0,
                        85355, 86931, 85358, 86928, 85356, 86930, 0,
                        85313, 86923, 85312, 86924, 85310, 86926, 0,
                        85379, 86938, 85380, 86939, 85382, 86941, 0,
                        -- Rogue
                        85303, 87124, 85302, 87125, 85300, 87127, 0,
                        -- Monk
                        85392, 87092, 85389, 87089, 85391, 87091, 0,
                        85394, 87084, 85395, 87085, 85397, 87087, 0,
                        85388, 87094, 85387, 87095, 85385, 87097, 0,
                        -- Hunter
                        85298, 87002, 85297, 87003, 85295, 87005, 0,
                        -- Shaman
                        85289, 87139, 85290, 87140, 85292, 87142, 0,
                        85353, 87129, 85352, 87130, 85350, 87132, 0,
                        85288, 87134, 85287, 87135, 85285, 87137, 0,
                        -- Paladin
                        85348, 87104, 85347, 87105, 85345, 87107, 0,
                        85343, 87099, 85342, 87100, 85340, 87102, 0,
                        85323, 87109, 85322, 87110, 85320, 87112, 0,
                        -- Warrior
                        85332, 87193, 85331, 87194, 85330, 87195, 0,
                        85328, 87197, 85327, 87198, 85325, 87200, 0,
                        -- Death Knight
                        85338, 86913, 85337, 86914, 85335, 86916, 0,
                        85318, 86918, 85317, 86919, 85315, 86921, 0,
                    },
                },
            },
        },
        
        -- Terrace of Endless Spring
        [5030] = {
            Name = "Terrace of Endless Spring",
            NameShort = "ToES",
            Color = LootReserve.Constants.Colors.Size10or25,
            Expansion = 4,
            Children =
            Squish{
                { Name = "Protectors of the Endless", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        86316, 86317, 86320, 89841, 86319, 89885, 86318, 86230, 86232, 0,
                        86315, 86231, 86233, 86234, 0,
                        86390, 0,
                    },
                },
                {
                    Name = "Elite",
                    IndentType = 1,
                    Loot =
                    {
                        90526, 90524, 90528, 90518, 90529, 90519, 90530, 90520, 90521, 0,
                        90525, 90517, 90522, 90523, 0,
                        90527, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        87150, 87149, 87153, 89943, 87154, 89944, 87155, 87145, 87146, 0,
                        87151, 87144, 87147, 87148, 0,
                        87152, 0,
                    },
                },
                {
                    Name = "Heroic Elite",
                    IndentType = 1,
                    Loot =
                    {
                        90512, 90510, 90514, 90504, 90515, 90505, 90516, 90506, 90507, 0,
                        90511, 90503, 90508, 90509, 0,
                        90513, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        86316, 90526, 87150, 90512, 86317, 90524, 87149, 90510, 86320, 90528, 87153, 90514, 89841, 90518, 89943, 90504, 86319, 90529, 87154, 90515, 89885, 90519, 89944, 90505, 86318, 90530, 87155, 90516, 86230, 90520, 87145, 90506, 86232, 90521, 87146, 90507, 0,
                        86315, 90525, 87151, 90511, 86231, 90517, 87144, 90503, 86233, 90522, 87147, 90508, 86234, 90523, 87148, 90509, 0,
                        86390, 90527, 87152, 90513, 0,
                    },
                },
                { Name = "Tsulong", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        86338, 89883, 86339, 86330, 86326, 86337, 89884, 86340, 86341, 89842, 86342, 86324, 86343, 86383, 86329, 86385, 89843, 86384, 0,
                        86327, 86322, 86323, 86325, 0,
                        86328, 86321, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        87177, 89947, 87179, 87162, 87161, 87178, 89948, 87181, 87180, 89945, 87183, 87157, 87182, 87184, 87165, 87186, 89946, 87185, 0,
                        87163, 87158, 87160, 87159, 0,
                        87164, 87156, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        86338, 87177, 89883, 89947, 86339, 87179, 86330, 87162, 86326, 87161, 86337, 87178, 89884, 89948, 86340, 87181, 86341, 87180, 89842, 89945, 86342, 87183, 86324, 87157, 86343, 87182, 86383, 87184, 86329, 87165, 86385, 87186, 89843, 89946, 86384, 87185, 0,
                        86327, 87163, 86322, 87158, 86323, 87160, 86325, 87159, 0,
                        86328, 87164, 86321, 87156, 0,
                    },
                },
                { Name = "Lei Shi", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        89246, 89248, 89247, 0,
                        86334, 86338, 86339, 86337, 86340, 86341, 86342, 86343, 86383, 86385, 86333, 86384, 0,
                        86332, 86336, 0,
                        86335, 86391, 86331, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        89262, 89261, 89263, 0,
                        87169, 87177, 87179, 87178, 87181, 87180, 87183, 87182, 87184, 87186, 87171, 87185, 0,
                        87167, 87172, 0,
                        87170, 87166, 87168, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        89246, 89248, 89247, 0,
                        89262, 89261, 89263, 0,
                        86334, 87169, 86338, 87177, 86339, 87179, 86337, 87178, 86340, 87181, 86341, 87180, 86342, 87183, 86343, 87182, 86383, 87184, 86385, 87186, 86333, 87171, 86384, 87185, 0,
                        86332, 87167, 86336, 87172, 0,
                        86335, 87170, 86391, 87166, 86331, 87168, 0,
                    },
                },
                { Name = "Sha of Fear", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        89235, 89234, 89236, 0,
                        86389, 89887, 89886, 89839, 0,
                        86388, 0,
                        86387, 86386, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        89259, 89258, 89260, 0,
                        87174, 89949, 89950, 89951, 0,
                        87175, 0,
                        87173, 87176, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        89235, 89234, 89236, 0,
                        89259, 89258, 89260, 0,
                        86389, 87174, 89887, 89949, 89886, 89950, 89839, 89951, 0,
                        86388, 87175, 0,
                        86387, 87173, 86386, 87176, 0,
                    },
                },
                { Separator = true },
                { Name = "Recipes", Header = true },
                {
                    Name = "Tailoring",
                    IndentType = 1,
                    Loot =
                    {
                        86379, 86380, 0,
                        86381, 86382, 0,
                    },
                },
                {
                    Name = "Leatherworking",
                    IndentType = 1,
                    Loot =
                    {
                        86281, 86279, 0,
                        86238, 86280, 0,
                        86297, 86272, 0,
                        86283, 86284, 0,
                    },
                },
                {
                    Name = "Blacksmithing",
                    IndentType = 1,
                    Loot =
                    {
                        87412, 87413, 0,
                        87410, 87411, 0,
                        87408, 87409, 0,
                    },
                },
                { Separator = true },
                { Name = "Tier 14 Pieces", Header = true },
                {
                    Name = "Normal",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        85370, 85373, 0,
                        -- Mage
                        85377, 85374, 0,
                        -- Priest
                        85365, 85368, 0,
                        85362, 85359, 0,
                        -- Druid
                        85307, 85304, 0,
                        85357, 85354, 0,
                        85311, 85309, 0,
                        85381, 85383, 0,
                        -- Rogue
                        85301, 85299, 0,
                        -- Monk
                        85390, 85393, 0,
                        85396, 85398, 0,
                        85386, 85384, 0,
                        -- Hunter
                        85296, 85294, 0,
                        -- Shaman
                        85291, 85293, 0,
                        85351, 85349, 0,
                        85286, 85284, 0,
                        -- Paladin
                        85346, 85344, 0,
                        85341, 85339, 0,
                        85321, 85319, 0,
                        -- Warrior
                        85333, 85329, 0,
                        85326, 85324, 0,
                        -- Death Knight
                        85336, 85334, 0,
                        85316, 85314, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        87188, 87191, 0,
                        -- Mage
                        87008, 87011, 0,
                        -- Priest
                        87120, 87123, 0,
                        87115, 87118, 0,
                        -- Druid
                        86934, 86937, 0,
                        86929, 86932, 0,
                        86925, 86927, 0,
                        86940, 86942, 0,
                        -- Rogue
                        87126, 87128, 0,
                        -- Monk
                        87090, 87093, 0,
                        87086, 87088, 0,
                        87096, 87098, 0,
                        -- Hunter
                        87004, 87006, 0,
                        -- Shaman
                        87141, 87143, 0,
                        87131, 87133, 0,
                        87136, 87138, 0,
                        -- Paladin
                        87106, 87108, 0,
                        87101, 87103, 0,
                        87111, 87113, 0,
                        -- Warrior
                        87192, 87196, 0,
                        87199, 87201, 0,
                        -- Death Knight
                        86915, 86917, 0,
                        86920, 86922, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        85370, 87188, 85373, 87191, 0,
                        -- Mage
                        85377, 87008, 85374, 87011, 0,
                        -- Priest
                        85365, 87120, 85368, 87123, 0,
                        85362, 87115, 85359, 87118, 0,
                        -- Druid
                        85307, 86934, 85304, 86937, 0,
                        85357, 86929, 85354, 86932, 0,
                        85311, 86925, 85309, 86927, 0,
                        85381, 86940, 85383, 86942, 0,
                        -- Rogue
                        85301, 87126, 85299, 87128, 0,
                        -- Monk
                        85390, 87090, 85393, 87093, 0,
                        85396, 87086, 85398, 87088, 0,
                        85386, 87096, 85384, 87098, 0,
                        -- Hunter
                        85296, 87004, 85294, 87006, 0,
                        -- Shaman
                        85291, 87141, 85293, 87143, 0,
                        85351, 87131, 85349, 87133, 0,
                        85286, 87136, 85284, 87138, 0,
                        -- Paladin
                        85346, 87106, 85344, 87108, 0,
                        85341, 87101, 85339, 87103, 0,
                        85321, 87111, 85319, 87113, 0,
                        -- Warrior
                        85333, 87192, 85329, 87196, 0,
                        85326, 87199, 85324, 87201, 0,
                        -- Death Knight
                        85336, 86915, 85334, 86917, 0,
                        85316, 86920, 85314, 86922, 0,
                    },
                },
            },
        },
        
        -- Throne of Thunder
        [5040] = {
            Name = "Throne of Thunder",
            NameShort = "ToT",
            Color = LootReserve.Constants.Colors.Size10or25,
            Expansion = 4,
            Children =
            Squish{
                { Name = "Jin'rokh the Breaker", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        94733, 94737, 94739, 94731, 94732, 94724, 94736, 94725, 94728, 94734, 94723, 94726, 94727, 0,
                        94738, 94735, 95510, 94512, 94729, 0,
                        94730, 94722, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        96380, 96378, 96379, 96381, 96386, 96370, 96387, 96372, 96371, 96388, 96374, 96373, 96375, 0,
                        96382, 96383, 96368, 96369, 96377, 0,
                        96384, 96376, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        94733, 96380, 94737, 96378, 94739, 96379, 94731, 96381, 94732, 96386, 94724, 96370, 94736, 96387, 94725, 96372, 94728, 96371, 94734, 96388, 94723, 96374, 94726, 96373, 94727, 96375, 0,
                        94738, 96382, 94735, 96383, 95510, 96368, 94512, 96369, 94729, 96377, 0,
                        94730, 96384, 94722, 96376, 0,
                    },
                },
                { Name = "Horridon", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        94752, 94750, 94756, 94753, 94743, 94975, 94741, 94751, 94742, 94747, 94744, 0,
                        94754, 95514, 94514, 94748, 94746, 94745, 94526, 0,
                        94749, 94755, 94740, 0,
                        93666, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        96399, 96400, 96405, 96406, 96392, 96407, 96393, 96408, 96394, 96395, 96396, 0,
                        96402, 96403, 96385, 96389, 96390, 96397, 96398, 0,
                        96401, 96404, 96391, 0,
                        93666, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        94752, 96399, 94750, 96400, 94756, 96405, 94753, 96406, 94743, 96392, 94975, 96407, 94741, 96393, 94751, 96408, 94742, 96394, 94747, 96395, 94744, 96396, 0,
                        94754, 96402, 95514, 96403, 94514, 96385, 94748, 96389, 94746, 96390, 94745, 96397, 94526, 96398, 0,
                        94749, 96401, 94755, 96404, 94740, 96391, 0,
                        93666, 0,
                    },
                },
                { Name = "Council of Elders", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        95575, 95580, 95570, 0,
                        94761, 94762, 94765, 94767, 94763, 94764, 0,
                        94513, 94523, 94766, 94516, 0,
                        94760, 94759, 94758, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        96600, 96601, 96599, 0,
                        96412, 96411, 96415, 96417, 96416, 96418, 0,
                        96413, 96409, 96420, 96421, 0,
                        96414, 96410, 96419, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        95575, 95580, 95570, 0,
                        96600, 96601, 96599, 0,
                        94761, 96412, 94762, 96411, 94765, 96415, 94767, 96417, 94763, 96416, 94764, 96418, 0,
                        94513, 96413, 94523, 96409, 94766, 96420, 94516, 96421, 0,
                        94760, 96414, 94759, 96410, 94758, 96419, 0,
                    },
                },
                { Name = "Tortos", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        94781, 94780, 94782, 94779, 94786, 94770, 94777, 94783, 94772, 94775, 94784, 94787, 94773, 94771, 0,
                        94785, 94776, 94774, 0,
                        94778, 94769, 94768, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        96432, 96434, 96433, 96438, 96437, 96423, 96424, 96439, 96426, 96425, 96440, 96441, 96427, 96428, 0,
                        96435, 96429, 96431, 0,
                        96436, 96422, 96430, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        94781, 96432, 94780, 96434, 94782, 96433, 94779, 96438, 94786, 96437, 94770, 96423, 94777, 96424, 94783, 96439, 94772, 96426, 94775, 96425, 94784, 96440, 94787, 96441, 94773, 96427, 94771, 96428, 0,
                        94785, 96435, 94776, 96429, 94774, 96431, 0,
                        94778, 96436, 94769, 96422, 94768, 96430, 0,
                    },
                },
                { Name = "Megaera", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        94799, 94804, 94801, 94800, 94791, 94797, 94802, 94790, 94798, 94789, 94792, 0,
                        94803, 94521, 94520, 94794, 94795, 94793, 0,
                        94796, 94788, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        96450, 96452, 96451, 96457, 96444, 96459, 96458, 96445, 96460, 96447, 96446, 0,
                        96453, 96455, 96456, 96443, 96448, 96449, 0,
                        96454, 96442, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        94799, 96450, 94804, 96452, 94801, 96451, 94800, 96457, 94791, 96444, 94797, 96459, 94802, 96458, 94790, 96445, 94798, 96460, 94789, 96447, 94792, 96446, 0,
                        94803, 96453, 94521, 96455, 94520, 96456, 94794, 96443, 94795, 96448, 94793, 96449, 0,
                        94796, 96454, 94788, 96442, 0,
                    },
                },
                { Name = "Ji-Kun", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        95576, 95581, 95572, 0,
                        94813, 94806, 94811, 94808, 94809, 94810, 94807, 0,
                        94812, 94515, 94527, 0,
                        94805, 0,
                        95059, 94835, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        96632, 96633, 96631, 0,
                        96462, 96463, 96465, 96466, 96467, 96468, 96469, 0,
                        96461, 96470, 96471, 0,
                        96464, 0,
                        95059, 94835, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        95576, 95581, 95572, 0,
                        96632, 96633, 96631, 0,
                        94813, 96462, 94806, 96463, 94811, 96465, 94808, 96466, 94809, 96467, 94810, 96468, 94807, 96469, 0,
                        94812, 96461, 94515, 96470, 94527, 96471, 0,
                        94805, 96464, 0,
                        95059, 94835, 0,
                    },
                },
                { Name = "Durumu the Forgotten", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        94925, 94928, 94923, 94927, 94816, 94926, 94818, 94819, 94924, 94930, 94820, 94815, 94821, 94817, 0,
                        94929, 94931, 95511, 94822, 0,
                        94922, 94814, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        96482, 96484, 96483, 96488, 96473, 96489, 96475, 96474, 96490, 96491, 96476, 96477, 96479, 96478, 0,
                        96485, 96486, 96481, 96480, 0,
                        96487, 96472, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        94925, 96482, 94928, 96484, 94923, 96483, 94927, 96488, 94816, 96473, 94926, 96489, 94818, 96475, 94819, 96474, 94924, 96490, 94930, 96491, 94820, 96476, 94815, 96477, 94821, 96479, 94817, 96478, 0,
                        94929, 96485, 94931, 96486, 95511, 96481, 94822, 96480, 0,
                        94922, 96487, 94814, 96472, 0,
                    },
                },
                { Name = "Primordius", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        94951, 94948, 94947, 94953, 94946, 94939, 94949, 94940, 94943, 94950, 94952, 94938, 94941, 94944, 0,
                        94525, 94522, 94519, 94942, 95513, 0,
                        94937, 94945, 0,
                        97960, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        96503, 96506, 96504, 96505, 96508, 96493, 96509, 96494, 96495, 96511, 96510, 96496, 96498, 96497, 0,
                        96507, 96492, 96501, 96499, 96500, 0,
                        96502, 96512, 0,
                        97960, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        94951, 96503, 94948, 96506, 94947, 96504, 94953, 96505, 94946, 96508, 94939, 96493, 94949, 96509, 94940, 96494, 94943, 96495, 94950, 96511, 94952, 96510, 94938, 96496, 94941, 96498, 94944, 96497, 0,
                        94525, 96507, 94522, 96492, 94519, 96501, 94942, 96499, 95513, 96500, 0,
                        94937, 96502, 94945, 96512, 0,
                        97960, 0,
                    },
                },
                { Name = "Dark Animus", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        95574, 95579, 95569, 0,
                        94959, 94957, 94962, 94956, 94958, 0,
                        94531, 94960, 94961, 94518, 0,
                        94955, 94954, 0,
                        94152, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        96567, 96568, 96566, 0,
                        96515, 96520, 96519, 96521, 96522, 0,
                        96516, 96517, 96513, 96523, 0,
                        96518, 96514, 0,
                        94152, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        95574, 95579, 95569, 0,
                        96567, 96568, 96566, 0,
                        94959, 96515, 94957, 96520, 94962, 96519, 94956, 96521, 94958, 96522, 0,
                        94531, 96516, 94960, 96517, 94961, 96513, 94518, 96523, 0,
                        94955, 96518, 94954, 96514, 0,
                        94152, 0,
                    },
                },
                { Name = "Iron Qon", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        95578, 95583, 95573, 0,
                        94968, 94970, 94966, 94967, 94969, 94972, 0,
                        95512, 0,
                        94965, 94963, 94971, 94964, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        96700, 96701, 96699, 0,
                        96528, 96526, 96527, 96531, 96532, 96533, 0,
                        96529, 0,
                        96530, 96525, 96524, 96534, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        95578, 95583, 95573, 0,
                        96700, 96701, 96699, 0,
                        94968, 96528, 94970, 96526, 94966, 96527, 94967, 96531, 94969, 96532, 94972, 96533, 0,
                        95512, 96529, 0,
                        94965, 96530, 94963, 96525, 94971, 96524, 94964, 96534, 0,
                    },
                },
                { Name = "Twin Empyreans", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        95577, 95582, 95571, 0,
                        94977, 94978, 94979, 94757, 94976, 0,
                        94980, 94529, 94981, 0,
                        94974, 95515, 94973, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        96624, 96625, 96623, 0,
                        96536, 96541, 96540, 96545, 96542, 0,
                        96537, 96543, 96544, 0,
                        96539, 96538, 96535, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        95577, 95582, 95571, 0,
                        96624, 96625, 96623, 0,
                        94977, 96536, 94978, 96541, 94979, 96540, 94757, 96545, 94976, 96542, 0,
                        94980, 96537, 94529, 96543, 94981, 96544, 0,
                        94974, 96539, 95515, 96538, 94973, 96535, 0,
                    },
                },
                { Name = "Lei Shen", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        94990, 94993, 94991, 94987, 94992, 94986, 94989, 94984, 95535, 94985, 0,
                        94524, 94530, 94994, 94532, 94528, 0,
                        95473, 94988, 94983, 94982, 95472, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        96556, 96557, 96563, 96548, 96564, 96549, 96565, 96550, 96551, 96552, 0,
                        96558, 96561, 96560, 96546, 96555, 0,
                        96562, 96559, 96547, 96553, 96554, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        94990, 96556, 94993, 96557, 94991, 96563, 94987, 96548, 94992, 96564, 94986, 96549, 94989, 96565, 94984, 96550, 95535, 96551, 94985, 96552, 0,
                        94524, 96558, 94530, 96561, 94994, 96560, 94532, 96546, 94528, 96555, 0,
                        95473, 96562, 94988, 96559, 94983, 96547, 94982, 96553, 95472, 96554, 0,
                    },
                },
                {
                    Name = "Ra-den",
                    Loot =
                    {
                        95040, 94996, 95039, 95030, 95004, 94995, 95031, 95005, 95032, 95006, 94997, 95029, 95033, 94998, 95028, 95007, 95035, 94999, 95027, 95008, 95034, 95000, 95026, 95009, 95036, 95001, 95024, 95010, 95038, 95012, 95003, 95023, 95037, 95002, 95025, 95011, 0,
                        95019, 95014, 95018, 95013, 95021, 95015, 95022, 95017, 95020, 95016, 0,
                    },
                },
                { Separator = true },
                { Name = "Shared", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        95061, 95067, 95066, 95062, 95065, 95064, 95060, 95069, 95063, 95068, 0,
                        95506, 95499, 95500, 95503, 95501, 97126, 95504, 95507, 95498, 95505, 95502, 95516, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        96607, 96609, 96608, 96613, 96612, 96615, 96614, 96616, 96617, 96618, 0,
                        96610, 96602, 96611, 96603, 96604, 97127, 96605, 96606, 96621, 96619, 96620, 96622, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        95061, 96607, 95067, 96609, 95066, 96608, 95062, 96613, 95065, 96612, 95064, 96615, 95060, 96614, 95069, 96616, 95063, 96617, 95068, 96618, 0,
                        95506, 96610, 95499, 96602, 95500, 96611, 95503, 96603, 95501, 96604, 97126, 97127, 95504, 96605, 95507, 96606, 95498, 96621, 95505, 96619, 95502, 96620, 95516, 96622, 0,
                    },
                },
                { Separator = true },
                {
                    Name = "Trash",
                    Loot =
                    {
                        95207, 95223, 95224, 95208, 95210, 95221, 95209, 95219, 95212, 95222, 95220, 95211, 95213, 95216, 95214, 95217, 95218, 95215, 0,
                        95203, 95204, 95202, 95205, 95206, 0,
                        94125, 0,
                    },
                },
                { Separator = true },
                { Name = "Tier 15 Pieces", Header = true },
                {
                    Name = "Normal",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        95326, 95329, 95328, 95325, 95327, 0,
                        -- Mage
                        95261, 95264, 95263, 95260, 95262, 0,
                        -- Priest
                        95301, 95304, 95303, 95300, 95302, 0,
                        95296, 95299, 95298, 95295, 95297, 0,
                        -- Druid
                        95246, 95249, 95248, 95245, 95247, 0,
                        95241, 95244, 95243, 95240, 95242, 0,
                        95237, 95239, 95235, 95236, 95238, 0,
                        95252, 95254, 95250, 95251, 95253, 0,
                        -- Rogue
                        95307, 95309, 95305, 95306, 95308, 0,
                        -- Monk
                        95271, 95274, 95273, 95270, 95272, 0,
                        95267, 95269, 95265, 95266, 95268, 0,
                        95277, 95279, 95275, 95276, 95278, 0,
                        -- Hunter
                        95257, 95259, 95255, 95256, 95258, 0,
                        -- Shaman
                        95322, 95324, 95320, 95321, 95323, 0,
                        95312, 95314, 95310, 95311, 95313, 0,
                        95317, 95319, 95315, 95316, 95318, 0,
                        -- Paladin
                        95287, 95289, 95285, 95286, 95288, 0,
                        95282, 95284, 95280, 95281, 95283, 0,
                        95292, 95294, 95290, 95291, 95293, 0,
                        -- Warrior
                        95330, 95334, 95331, 95332, 95333, 0,
                        95337, 95339, 95335, 95336, 95338, 0,
                        -- Death Knight
                        95227, 95229, 95225, 95226, 95228, 0,
                        95232, 95234, 95230, 95231, 95233, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        96726, 96729, 96728, 96725, 96727, 0,
                        -- Mage
                        96635, 96638, 96637, 96634, 96636, 0,
                        -- Priest
                        96675, 96678, 96677, 96674, 96676, 0,
                        96670, 96673, 96672, 96669, 96671, 0,
                        -- Druid
                        96590, 96593, 96592, 96589, 96591, 0,
                        96585, 96588, 96587, 96584, 96586, 0,
                        96581, 96583, 96579, 96580, 96582, 0,
                        96596, 96598, 96594, 96595, 96597, 0,
                        -- Rogue
                        96681, 96683, 96679, 96680, 96682, 0,
                        -- Monk
                        96645, 96648, 96647, 96644, 96646, 0,
                        96641, 96643, 96639, 96640, 96642, 0,
                        96651, 96653, 96649, 96650, 96652, 0,
                        -- Hunter
                        96628, 96630, 96626, 96627, 96629, 0,
                        -- Shaman
                        96696, 96698, 96694, 96695, 96697, 0,
                        96686, 96688, 96684, 96685, 96687, 0,
                        96691, 96693, 96689, 96690, 96692, 0,
                        -- Paladin
                        96661, 96663, 96659, 96660, 96662, 0,
                        96656, 96658, 96654, 96655, 96657, 0,
                        96666, 96668, 96664, 96665, 96667, 0,
                        -- Warrior
                        96730, 96734, 96731, 96732, 96733, 0,
                        96737, 96739, 96735, 96736, 96738, 0,
                        -- Death Knight
                        96571, 96573, 96569, 96570, 96572, 0,
                        96576, 96578, 96574, 96575, 96577, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        95326, 96726, 95329, 96729, 95328, 96728, 95325, 96725, 95327, 96727, 0,
                        -- Mage
                        95261, 96635, 95264, 96638, 95263, 96637, 95260, 96634, 95262, 96636, 0,
                        -- Priest
                        95301, 96675, 95304, 96678, 95303, 96677, 95300, 96674, 95302, 96676, 0,
                        95296, 96670, 95299, 96673, 95298, 96672, 95295, 96669, 95297, 96671, 0,
                        -- Druid
                        95246, 96590, 95249, 96593, 95248, 96592, 95245, 96589, 95247, 96591, 0,
                        95241, 96585, 95244, 96588, 95243, 96587, 95240, 96584, 95242, 96586, 0,
                        95237, 96581, 95239, 96583, 95235, 96579, 95236, 96580, 95238, 96582, 0,
                        95252, 96596, 95254, 96598, 95250, 96594, 95251, 96595, 95253, 96597, 0,
                        -- Rogue
                        95307, 96681, 95309, 96683, 95305, 96679, 95306, 96680, 95308, 96682, 0,
                        -- Monk
                        95271, 96645, 95274, 96648, 95273, 96647, 95270, 96644, 95272, 96646, 0,
                        95267, 96641, 95269, 96643, 95265, 96639, 95266, 96640, 95268, 96642, 0,
                        95277, 96651, 95279, 96653, 95275, 96649, 95276, 96650, 95278, 96652, 0,
                        -- Hunter
                        95257, 96628, 95259, 96630, 95255, 96626, 95256, 96627, 95258, 96629, 0,
                        -- Shaman
                        95322, 96696, 95324, 96698, 95320, 96694, 95321, 96695, 95323, 96697, 0,
                        95312, 96686, 95314, 96688, 95310, 96684, 95311, 96685, 95313, 96687, 0,
                        95317, 96691, 95319, 96693, 95315, 96689, 95316, 96690, 95318, 96692, 0,
                        -- Paladin
                        95287, 96661, 95289, 96663, 95285, 96659, 95286, 96660, 95288, 96662, 0,
                        95282, 96656, 95284, 96658, 95280, 96654, 95281, 96655, 95283, 96657, 0,
                        95292, 96666, 95294, 96668, 95290, 96664, 95291, 96665, 95293, 96667, 0,
                        -- Warrior
                        95330, 96730, 95334, 96734, 95331, 96731, 95332, 96732, 95333, 96733, 0,
                        95337, 96737, 95339, 96739, 95335, 96735, 95336, 96736, 95338, 96738, 0,
                        -- Death Knight
                        95227, 96571, 95229, 96573, 95225, 96569, 95226, 96570, 95228, 96572, 0,
                        95232, 96576, 95234, 96578, 95230, 96574, 95231, 96575, 95233, 96577, 0,
                    },
                },
            },
        },
        
        -- Siege of Orgrimmar
        [5050] = {
            Name = "Siege of Orgrimmar",
            NameShort = "SoO",
            Color = LootReserve.Constants.Colors.Size10or25,
            Expansion = 4,
            Children =
            Squish{
                { Name = "Immerseus", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        103751, 103755, 103752, 103757, 103760, 103728, 103763, 103730, 103966, 103766, 103736, 103738, 103733, 103747, 103744, 103741, 0,
                        103769, 102293, 103771, 103749, 0,
                        103726, 103727, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        104424, 104423, 104422, 104429, 104428, 104413, 104430, 104414, 104431, 104432, 104416, 104415, 104417, 104420, 104418, 104419, 0,
                        104425, 104426, 104427, 104411, 0,
                        104412, 104421, 0,
                        105856, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        103751, 104424, 103755, 104423, 103752, 104422, 103757, 104429, 103760, 104428, 103728, 104413, 103763, 104430, 103730, 104414, 103966, 104431, 103766, 104432, 103736, 104416, 103738, 104415, 103733, 104417, 103747, 104420, 103744, 104418, 103741, 104419, 0,
                        103769, 104425, 102293, 104426, 103771, 104427, 103749, 104411, 0,
                        103726, 104412, 103727, 104421, 0,
                        105856, 0,
                    },
                },
                { Name = "The Fallen Protectors", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        103807, 103802, 103804, 103809, 103924, 103777, 103815, 103812, 103780, 103820, 103817, 103783, 103787, 103790, 0,
                        103822, 103793, 103799, 102296, 0,
                        103801, 103775, 103776, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        104445, 104444, 104443, 104446, 104449, 104435, 104451, 104450, 104436, 104453, 104452, 104438, 104437, 104439, 0,
                        104447, 104440, 104441, 104442, 0,
                        104448, 104434, 104433, 0,
                        105856, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        103807, 104445, 103802, 104444, 103804, 104443, 103809, 104446, 103924, 104449, 103777, 104435, 103815, 104451, 103812, 104450, 103780, 104436, 103820, 104453, 103817, 104452, 103783, 104438, 103787, 104437, 103790, 104439, 0,
                        103822, 104447, 103793, 104440, 103799, 104441, 102296, 104442, 0,
                        103801, 104448, 103775, 104434, 103776, 104433, 0,
                        105856, 0,
                    },
                },
                { Name = "Norushen", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        103852, 103849, 103857, 103855, 103858, 103762, 103830, 103834, 103861, 103942, 103836, 103838, 103864, 103740, 103839, 0,
                        103867, 103841, 103845, 102295, 0,
                        103847, 103827, 103826, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        104466, 104465, 104468, 104467, 104472, 104471, 104457, 104456, 104473, 104474, 104459, 104458, 104475, 104460, 104461, 0,
                        104469, 104455, 104462, 104463, 0,
                        104470, 104454, 104464, 0,
                        105856, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        103852, 104466, 103849, 104465, 103857, 104468, 103855, 104467, 103858, 104472, 103762, 104471, 103830, 104457, 103834, 104456, 103861, 104473, 103942, 104474, 103836, 104459, 103838, 104458, 103864, 104475, 103740, 104460, 103839, 104461, 0,
                        103867, 104469, 103841, 104455, 103845, 104462, 102295, 104463, 0,
                        103847, 104470, 103827, 104454, 103826, 104464, 0,
                        105856, 0,
                    },
                },
                { Name = "Sha of Pride", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        99686, 99691, 99696, 0,
                        103876, 103821, 103878, 0,
                        103881, 102299, 102292, 103883, 0,
                        103873, 103869, 103870, 0,
                        104162, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        99715, 99716, 99714, 0,
                        104480, 104481, 104482, 0,
                        104477, 104478, 104476, 104484, 0,
                        104479, 104483, 104485, 0,
                        105856, 0,
                        104162, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        99686, 99691, 99696, 0,
                        99715, 99716, 99714, 0,
                        103876, 104480, 103821, 104481, 103878, 104482, 0,
                        103881, 104477, 102299, 104478, 102292, 104476, 103883, 104484, 0,
                        103873, 104479, 103869, 104483, 103870, 104485, 0,
                        105856, 0,
                        104162, 0,
                    },
                },
                { Name = "Galakras", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        103900, 103850, 103805, 103756, 103902, 103905, 103831, 103778, 103765, 103889, 103887, 103865, 103907, 103748, 103892, 103743, 0,
                        103823, 103842, 102298, 103894, 0,
                        103875, 103885, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        104499, 104498, 104497, 104501, 104500, 104504, 104489, 104488, 104505, 104491, 104490, 104506, 104507, 104494, 104492, 104493, 0,
                        104502, 104487, 104495, 104496, 0,
                        104503, 104486, 0,
                        105856, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        103900, 104499, 103850, 104498, 103805, 104497, 103756, 104501, 103902, 104500, 103905, 104504, 103831, 104489, 103778, 104488, 103765, 104505, 103889, 104491, 103887, 104490, 103865, 104506, 103907, 104507, 103748, 104494, 103892, 104492, 103743, 104493, 0,
                        103823, 104502, 103842, 104487, 102298, 104495, 103894, 104496, 0,
                        103875, 104503, 103885, 104486, 0,
                        105856, 0,
                    },
                },
                { Name = "Iron Juggernaut", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        103898, 103921, 103922, 103811, 103754, 103759, 103909, 103912, 103863, 103813, 103767, 103782, 103731, 103739, 103735, 103788, 103914, 0,
                        103773, 103916, 102297, 0,
                        103918, 103908, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        104519, 104520, 104523, 104521, 104522, 104526, 104509, 104510, 104528, 104527, 104529, 104512, 104511, 104514, 104515, 104513, 104516, 0,
                        104524, 104517, 104518, 0,
                        104525, 104508, 0,
                        105856, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        103898, 104519, 103921, 104520, 103922, 104523, 103811, 104521, 103754, 104522, 103759, 104526, 103909, 104509, 103912, 104510, 103863, 104528, 103813, 104527, 103767, 104529, 103782, 104512, 103731, 104511, 103739, 104514, 103735, 104515, 103788, 104513, 103914, 104516, 0,
                        103773, 104524, 103916, 104517, 102297, 104518, 0,
                        103918, 104525, 103908, 104508, 0,
                        105856, 0,
                    },
                },
                { Name = "Kor'kron Dark Shaman", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        103806, 103877, 103938, 103927, 103929, 103816, 103940, 103930, 103943, 103866, 103932, 103737, 103880, 0,
                        103868, 102300, 102301, 103934, 103798, 103895, 0,
                        103936, 103926, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        104541, 104546, 104542, 104532, 104533, 104548, 104547, 104534, 104550, 104549, 104537, 104536, 104535, 0,
                        104543, 104544, 104531, 104530, 104538, 104540, 0,
                        104545, 104539, 0,
                        105856, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        103806, 104541, 103877, 104546, 103938, 104542, 103927, 104532, 103929, 104533, 103816, 104548, 103940, 104547, 103930, 104534, 103943, 104550, 103866, 104549, 103932, 104537, 103737, 104536, 103880, 104535, 0,
                        103868, 104543, 102300, 104544, 102301, 104531, 103934, 104530, 103798, 104538, 103895, 104540, 0,
                        103936, 104545, 103926, 104539, 0,
                        105856, 0,
                    },
                },
                { Name = "General Nazgrim", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        99687, 99692, 99682, 0,
                        103808, 103904, 103947, 103913, 103949, 103732, 0,
                        102294, 0,
                        103946, 103829, 103945, 103872, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        99721, 99722, 99720, 0,
                        104561, 104552, 104556, 104555, 104558, 104557, 0,
                        104553, 0,
                        104554, 104551, 104559, 104560, 0,
                        105856, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        99687, 99692, 99682, 0,
                        99721, 99722, 99720, 0,
                        103808, 104561, 103904, 104552, 103947, 104556, 103913, 104555, 103949, 104558, 103732, 104557, 0,
                        102294, 104553, 0,
                        103946, 104554, 103829, 104551, 103945, 104559, 103872, 104560, 0,
                        105856, 0,
                    },
                },
                { Name = "Malkorok", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        103899, 103939, 103923, 103761, 103758, 103835, 103955, 103890, 103957, 103954, 103879, 103742, 0,
                        102303, 103959, 103772, 103843, 103917, 102306, 0,
                        103848, 103953, 103952, 103951, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        104573, 104574, 104575, 104580, 104581, 104565, 104582, 104566, 104583, 104569, 104567, 104568, 0,
                        104576, 104577, 104578, 104562, 104570, 104572, 0,
                        104579, 104563, 104564, 104571, 0,
                        105856, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        103899, 104573, 103939, 104574, 103923, 104575, 103761, 104580, 103758, 104581, 103835, 104565, 103955, 104582, 103890, 104566, 103957, 104583, 103954, 104569, 103879, 104567, 103742, 104568, 0,
                        102303, 104576, 103959, 104577, 103772, 104578, 103843, 104562, 103917, 104570, 102306, 104572, 0,
                        103848, 104579, 103953, 104563, 103952, 104564, 103951, 104571, 0,
                        105856, 0,
                    },
                },
                { Name = "Spoils of Pandaria", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        103803, 103851, 103860, 103967, 103911, 103779, 103862, 103941, 103888, 103962, 103768, 103965, 103893, 103933, 103745, 0,
                        103882, 102302, 103796, 0,
                        103964, 103961, 103871, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        104596, 104595, 104599, 104600, 104587, 104586, 104602, 104601, 104588, 104589, 104604, 104603, 104590, 104591, 104592, 0,
                        104597, 104584, 104593, 0,
                        104598, 104585, 104594, 0,
                        105856, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        103803, 104596, 103851, 104595, 103860, 104599, 103967, 104600, 103911, 104587, 103779, 104586, 103862, 104602, 103941, 104601, 103888, 104588, 103962, 104589, 103768, 104604, 103965, 104603, 103893, 104590, 103933, 104591, 103745, 104592, 0,
                        103882, 104597, 102302, 104584, 103796, 104593, 0,
                        103964, 104598, 103961, 104585, 103871, 104594, 0,
                        105856, 0,
                    },
                },
                { Name = "Thok the Bloodthirsty", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        99689, 99694, 99683, 0,
                        104308, 103853, 103915, 0,
                        103774, 102304, 103750, 103896, 102305, 0,
                        103919, 103828, 103968, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        99724, 99725, 99723, 0,
                        104608, 104607, 104612, 0,
                        104610, 104611, 104606, 104615, 104613, 0,
                        104609, 104605, 104614, 0,
                        105856, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        99689, 99694, 99683, 0,
                        99724, 99725, 99723, 0,
                        104308, 104608, 103853, 104607, 103915, 104612, 0,
                        103774, 104610, 102304, 104611, 103750, 104606, 103896, 104615, 102305, 104613, 0,
                        103919, 104609, 103828, 104605, 103968, 104614, 0,
                        105856, 0,
                    },
                },
                { Name = "Siegecrafter Blackfuse", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        99690, 99695, 99685, 0,
                        103970, 103910, 103814, 103891, 103792, 0,
                        102309, 102311, 103794, 103884, 0,
                        103874, 103969, 0,
                        104158, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        99718, 99719, 99717, 0,
                        104617, 104620, 104622, 104621, 104623, 0,
                        104619, 104616, 104624, 104626, 0,
                        104618, 104625, 0,
                        105856, 0,
                        104158, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        99690, 99695, 99685, 0,
                        99718, 99719, 99717, 0,
                        103970, 104617, 103910, 104620, 103814, 104622, 103891, 104621, 103792, 104623, 0,
                        102309, 104619, 102311, 104616, 103794, 104624, 103884, 104626, 0,
                        103874, 104618, 103969, 104625, 0,
                        105856, 0,
                        104158, 0,
                    },
                },
                { Name = "Paragons of the Klaxxi", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        99688, 99693, 99684, 0,
                        103810, 103948, 103956, 103819, 0,
                        103824, 103844, 102308, 0,
                        103973, 103886, 103971, 103972, 0,
                        104165, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        99712, 99713, 99726, 0,
                        104630, 104633, 104634, 104635, 0,
                        104632, 104628, 104636, 0,
                        104631, 104627, 104629, 104637, 0,
                        105856, 0,
                        104165, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        99688, 99693, 99684, 0,
                        99712, 99713, 99726, 0,
                        103810, 104630, 103948, 104633, 103956, 104634, 103819, 104635, 0,
                        103824, 104632, 103844, 104628, 102308, 104636, 0,
                        103973, 104631, 103886, 104627, 103971, 104629, 103972, 104637, 0,
                        105856, 0,
                        104165, 0,
                    },
                },
                { Name = "Garrosh Hellscream", Header = true },
                {
                    Name = "Normal",
                    IndentType = 1,
                    Loot =
                    {
                        105858, 105857, 105859, 0,
                        103901, 103856, 103925, 103906, 103928, 103729, 103950, 103931, 103837, 103963, 103944, 103958, 103784, 103785, 104311, 103840, 0,
                        102310, 102307, 0,
                        103920, 103937, 103974, 103649, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 1,
                    Loot =
                    {
                        105867, 105866, 105868, 0,
                        104651, 104650, 104656, 104655, 104639, 104640, 104657, 104642, 104643, 104641, 104659, 104658, 104645, 104646, 104644, 104647, 0,
                        104652, 104649, 0,
                        104654, 104653, 104638, 104648, 0,
                        105856, 0,
                        104253, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 1,
                    Loot =
                    {
                        105858, 105857, 105859, 0,
                        105867, 105866, 105868, 0,
                        103901, 104651, 103856, 104650, 103925, 104656, 103906, 104655, 103928, 104639, 103729, 104640, 103950, 104657, 103931, 104642, 103837, 104643, 103963, 104641, 103944, 104659, 103958, 104658, 103784, 104645, 103785, 104646, 104311, 104644, 103840, 104647, 0,
                        102310, 104652, 102307, 104649, 0,
                        103920, 104654, 103937, 104653, 103974, 104638, 103649, 104648, 0,
                        105856, 0,
                        104253, 0,
                    },
                },
                { Separator = true },
                { Name = "Trash", Header = true },
                {
                    Name = "Looted",
                    IndentType = 1,
                    Loot =
                    {
                        103854, 103753, 103859, 103832, 103764, 103781, 103818, 103734, 103791, 0,
                        103770, 103960, 103935, 103846, 103800, 0,
                        105745, 105747, 105743, 105748, 105744, 105741, 105746, 105742, 0,
                    },
                },
                {
                    Name = "Upgraded",
                    IndentType = 2,
                    Loot =
                    {
                        105841, 105842, 105846, 105845, 105848, 105847, 105849, 105850, 105851, 0,
                        105843, 105844, 105840, 105852, 105853, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 2,
                    Loot =
                    {
                        103854, 105841, 103753, 105842, 103859, 105846, 103832, 105845, 103764, 105848, 103781, 105847, 103818, 105849, 103734, 105850, 103791, 105851, 0,
                        103770, 105843, 103960, 105844, 103935, 105840, 103846, 105852, 103800, 105853, 0,
                        105745, 105747, 105743, 105748, 105744, 105741, 105746, 105742, 0,
                    },
                },
                { Separator = true },
                { Name = "Tier 16 Pieces", Header = true },
                {
                    Name = "Normal",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        99097, 99205, 99204, 99096, 99098, 0,
                        -- Mage
                        99161, 99153, 99152, 99160, 99162, 0,
                        -- Priest
                        99122, 99111, 99110, 99121, 99123, 0, 99117, 99120, 99119, 99131, 99118, 0,
                        -- Druid
                        99175, 99169, 99177, 99174, 99176, 0, 99178, 99173, 99172, 99185, 99171, 0, 99182, 99184, 99180, 99181, 99183, 0, 99164, 99166, 99170, 99163, 99165, 0,
                        -- Rogue
                        99114, 99116, 99112, 99113, 99115, 0,
                        -- Monk
                        99148, 99151, 99150, 99147, 99149, 0, 99156, 99146, 99154, 99155, 99145, 0, 99142, 99144, 99140, 99141, 99143, 0,
                        -- Hunter
                        99157, 99159, 99167, 99168, 99158, 0,
                        -- Shaman
                        99093, 99095, 99106, 99092, 99094, 0, 99109, 99100, 99107, 99108, 99099, 0, 99103, 99105, 99101, 99102, 99104, 0,
                        -- Paladin
                        99135, 99125, 99133, 99134, 99124, 0, 99138, 99132, 99136, 99137, 99139, 0, 99128, 99130, 99126, 99127, 99129, 0,
                        -- Warrior
                        99206, 99200, 99197, 99198, 99199, 0, 99203, 99196, 99201, 99202, 99195, 0,
                        -- Death Knight
                        99194, 99187, 99192, 99193, 99186, 0, 99190, 99179, 99188, 99189, 99191, 0,
                    },
                },
                {
                    Name = "Heroic",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        99425, 99417, 99416, 99424, 99426, 0,
                        -- Mage
                        99398, 99401, 99400, 99397, 99399, 0,
                        -- Priest
                        99360, 99363, 99362, 99359, 99361, 0, 99366, 99358, 99357, 99365, 99367, 0,
                        -- Druid
                        99433, 99428, 99427, 99432, 99434, 0, 99436, 99431, 99430, 99435, 99429, 0, 99328, 99322, 99326, 99327, 99329, 0, 99421, 99423, 99419, 99420, 99422, 0,
                        -- Rogue
                        99348, 99350, 99356, 99355, 99349, 0,
                        -- Monk
                        99389, 99381, 99391, 99388, 99390, 0, 99393, 99395, 99396, 99392, 99394, 0, 99384, 99386, 99382, 99383, 99385, 0,
                        -- Hunter
                        99402, 99404, 99405, 99406, 99403, 0,
                        -- Shaman
                        99332, 99334, 99344, 99345, 99333, 0, 99353, 99346, 99351, 99352, 99354, 0, 99341, 99343, 99347, 99340, 99342, 0,
                        -- Paladin
                        99376, 99378, 99374, 99375, 99377, 0, 99379, 99373, 99387, 99380, 99372, 0, 99370, 99364, 99368, 99369, 99371, 0,
                        -- Warrior
                        99418, 99414, 99411, 99412, 99413, 0, 99409, 99407, 99415, 99408, 99410, 0,
                        -- Death Knight
                        99337, 99339, 99335, 99336, 99338, 0, 99323, 99325, 99330, 99331, 99324, 0,
                    },
                },
                {
                    Name = "Combined",
                    IndentType = 2,
                    Loot =
                    {
                        -- Warlock
                        99097, 99425, 99205, 99417, 99204, 99416, 99096, 99424, 99098, 99426, 0,
                        -- Mage
                        99161, 99398, 99153, 99401, 99152, 99400, 99160, 99397, 99162, 99399, 0,
                        -- Priest
                        99122, 99360, 99111, 99363, 99110, 99362, 99121, 99359, 99123, 99361, 0, 99117, 99366, 99120, 99358, 99119, 99357, 99131, 99365, 99118, 99367, 0,
                        -- Druid
                        99175, 99433, 99169, 99428, 99177, 99427, 99174, 99432, 99176, 99434, 0, 99178, 99436, 99173, 99431, 99172, 99430, 99185, 99435, 99171, 99429, 0, 99182, 99328, 99184, 99322, 99180, 99326, 99181, 99327, 99183, 99329, 0, 99164, 99421, 99166, 99423, 99170, 99419, 99163, 99420, 99165, 99422, 0,
                        -- Rogue
                        99114, 99348, 99116, 99350, 99112, 99356, 99113, 99355, 99115, 99349, 0,
                        -- Monk
                        99148, 99389, 99151, 99381, 99150, 99391, 99147, 99388, 99149, 99390, 0, 99156, 99393, 99146, 99395, 99154, 99396, 99155, 99392, 99145, 99394, 0, 99142, 99384, 99144, 99386, 99140, 99382, 99141, 99383, 99143, 99385, 0,
                        -- Hunter
                        99157, 99402, 99159, 99404, 99167, 99405, 99168, 99406, 99158, 99403, 0,
                        -- Shaman
                        99093, 99332, 99095, 99334, 99106, 99344, 99092, 99345, 99094, 99333, 0, 99109, 99353, 99100, 99346, 99107, 99351, 99108, 99352, 99099, 99354, 0, 99103, 99341, 99105, 99343, 99101, 99347, 99102, 99340, 99104, 99342, 0,
                        -- Paladin
                        99135, 99376, 99125, 99378, 99133, 99374, 99134, 99375, 99124, 99377, 0, 99138, 99379, 99132, 99373, 99136, 99387, 99137, 99380, 99139, 99372, 0, 99128, 99370, 99130, 99364, 99126, 99368, 99127, 99369, 99129, 99371, 0,
                        -- Warrior
                        99206, 99418, 99200, 99414, 99197, 99411, 99198, 99412, 99199, 99413, 0, 99203, 99409, 99196, 99407, 99201, 99415, 99202, 99408, 99195, 99410, 0,
                        -- Death Knight
                        99194, 99337, 99187, 99339, 99192, 99335, 99193, 99336, 99186, 99338, 0, 99190, 99323, 99179, 99325, 99188, 99330, 99189, 99331, 99191, 99324, 0,
                    },
                },
            },
        },
    },
    ItemConditions = { },
    ItemUsableOverride = { },
    
    RecentLootBlacklist = {
        [226404] = true, -- Tarnished Undermine Real
        [21229]  = true, -- Qiraji Lord's Insignia
        [21230]  = true, -- Ancient Qiraji Artifact
        [236397] = true, -- Remnants of Valor
        [22733]  = true, -- Staff Head of Atiesh
        [22734]  = true, -- Base of Atiesh
        [242465] = true, -- Jostled Chalice Fragment
        [29434]  = true, -- Badge of Justice (when it was an item in TBC)
        [202269] = true, -- Bounty Satchel (Titan Rune Dungeon: Alpha)
        [208157] = true, -- Bounty Satchel (Titan Rune Dungeon: Beta)
        [87210]  = true, -- Chimera of Fear
        [94867]  = true, -- Heart of the Thunder King
    },
    
    -- Items which start a quest that can only be completed one time
    -- It's okay if the item doesn't technically start the quest, as long as the quest can only be started AFTER looting the item
    QuestStarters = {
        -- Unsullied Owl Statuette
        [275985] = 97267,
        
        -- Corrupted Gemstone
        [277172] = 96265,
        [277174] = 96265,
        [277179] = 96265,
        [277175] = 96265,
        [277178] = 96265,
        
        -- Quel'Shalla, the Perfect Darkness
        [269027] = 97269,
        
        -- Taldramir, the Whispering Wood
        [266151] = 94859,
        
        -- Perfect Blackfathom Pearl
        [209693] = 78916,
        [211452] = 78917,
        
        -- Thermaplugg's Engineering Notes
        [217350] = 80324,
        [217351] = 80325,
        
        -- Scapula of the Fallen Avatar
        [221346] = 82081,
        [221363] = 82083,
        
        -- Mature Blue Dragon Sinew
        -- [18704] = 7634, -- tradeable
        
        -- Nightmare Engulfed Object
        [20644] = 8446,
        
        -- Head of Onyxia
        [18422] = 7495,
        [18423] = 7490,
        
        -- Ancient Petrified Leaf
        [18703] = 7632,
        
        -- BWL class gear (Season of Discovery)
        [231722] = 85112,
        [231814] = 85501,
        [229352] = 84870,
        [231882] = 85521,
        [231995] = 85555,
        [231452] = 85455,
        [231378] = 85445,
        
        -- Head of Nefarian
        [19002] = 7781,
        [19003] = 7783,
        
        -- Heart of Hakkar
        [19802] = 8183,
        
        -- Nightmare Engulfed Object
        [20644]  = 8446,
        [235049] = 86679,
        
        -- Head of Ossirian the Unscarred
        [21220] = 8791,
        
        -- Eye of C'Thun
        [21221] = 8801,
        
        -- The Phylactery of Kel'Thuzad
        [22520]  = 9120,
        [236350] = 87360,
        
        -- Wing of Balnazzar (Season of Discovery)
        [242365] = 90625,
        -- Mature Light Dragon Sinew (Season of Discovery)
        [242364] = 90627,
        
        -- Ruined Lightforged Blade
        [239196] = 89445,
        
        -- Charred Emblem
        [239215] = 89444,
            
        -- Magtheridon's Head
        [32385] = 11002,
        [32386] = 11003,
        
        -- Verdant Sphere
        [32405] = 11007,
        
        -- Blood of Zul'jin
        [33102] = 11178,
    },
    
    -- Items that require an active quest to loot and duplicates are not useful
    QuestDrops = {
        -- Head of the Broodlord Lashlayer
        [20383] = 8288,
        
        -- Narain's Scrying Goggles
        [20951] = 8578,
        
        -- Draconic for Dummies
        [21108] = 8620,
        [21110] = 8620,
        
        -- Red Scepter Shard
        [21138] = 8730,
    },
    TokenMap = {
        Tokens        = { },
        Rewards       = { },
        HeroicMirrors = { },
    },
    -- Items that the player may want to win multiple times (for main spec)
    NonUniqueWinnings = {
        -- Sunken Temple
        [220636] = true, -- Atal'ai Blood Icon
        [220637] = true, -- Atal'ai Ritual Token
        
        -- Ony/BWL
        [11938]  = true, -- Sack of Gems
        [228992] = true, -- Onyxia Hide Backpack (Season of Discovery)
        
        -- ZG
        [22637]  = true, -- Primal Hakkari Idol
        [231512] = true, -- Primal Hakkari Idol (Season of Discovery)
        
        -- AQ40
        [20928]  = true, -- Qiraji Bindings of Command
        [20932]  = true, -- Qiraji Bindings of Dominance
        [233371] = true, -- Qiraji Bindings of Sovereignty (SoD)
        [233369] = true, -- Qiraji Bindings of Dominance (SoD)
        [233370] = true, -- Qiraji Bindings of Command (SoD)
        [233368] = true, -- Intact Entrails (SoD)
        [233365] = true, -- Intact Viscera (SoD)
        [233367] = true, -- Intact Peritoneum (SoD)
        
        [239117] = true, -- Crusader's Chalice (SoD)
        
        -- ZA
        [33865] = true, -- Amani Hex Stick
        
        -- Ony 10/25
        [49294] = true, -- Ashen Sack of Gems
        
        -- ToC
        [47242] = true, -- Trophy of the Crusade
        [47557] = true, -- Regalia of the Grand Conqueror
        [47558] = true, -- Regalia of the Grand Protector
        [47559] = true, -- Regalia of the Grand Vanquisher
        
        -- ICC
        [52027] = true, -- Conqueror's Mark of Sanctification (Normal)
        [52026] = true, -- Protector's Mark of Sanctification (Normal)
        [52025] = true, -- Vanquisher's Mark of Sanctification (Normal)
        [52030] = true, -- Conqueror's Mark of Sanctification (Heroic)
        [52029] = true, -- Protector's Mark of Sanctification (Heroic)
        [52028] = true, -- Vanquisher's Mark of Sanctification (Heroic)
        
        -- Throne of the Four Winds
        [66998] = true, -- Essence of the Forlorn
    },
    ItemLevelOverrides = {},
    IntendedItems = {},
    OtherFactionItems = {},
};


local function HideItem(itemID)
    if LootReserve.Data.ItemConditions[itemID] then
        LootReserve.Data.ItemConditions[itemID] = LootReserve:Deepcopy(LootReserve.Data.ItemConditions[itemID]);
        LootReserve.Data.ItemConditions[itemID]["Hidden"] = true;
    else
        LootReserve.Data.ItemConditions[itemID] = hidden;
    end
end

local function ApplyClassRestriction(itemID, ...)
    local t = { };
    LootReserve.Data.ItemUsableOverride[itemID] = t;
    for i, class in ipairs({...}) do
        t[class] = true;
    end
end


local CHECK_FACTION_CONVERTED_ITEMS;
--@debug@
CHECK_FACTION_CONVERTED_ITEMS = false;
local allianceItems = {};
local hordeItems    = {};
--@end-debug@
local AddFactionConversionItem;
do
    local OtherFactionItems = LootReserve.Data.OtherFactionItems;
    if CHECK_FACTION_CONVERTED_ITEMS then
        if UnitFactionGroup("player") == "Alliance" then
            AddFactionConversionItem = function(alliance, horde)
                allianceItems[#allianceItems+1] = alliance;
                hordeItems[#hordeItems+1]       = horde;
                
                OtherFactionItems[horde] = alliance;
            end;
        else
            AddFactionConversionItem = function(alliance, horde)
                allianceItems[#allianceItems+1] = alliance;
                hordeItems[#hordeItems+1]       = horde;
                
                OtherFactionItems[alliance] = horde;
            end;
        end
    else
        if UnitFactionGroup("player") == "Alliance" then
            AddFactionConversionItem = function(alliance, horde)
                OtherFactionItems[horde] = alliance;
            end;
        else
            AddFactionConversionItem = function(alliance, horde)
                OtherFactionItems[alliance] = horde;
            end;
        end
    end
end
local function ApplySingleFactionRestriction(itemID, faction)
    if LootReserve.Data.ItemConditions[itemID] then
        LootReserve.Data.ItemConditions[itemID] = LootReserve:Deepcopy(LootReserve.Data.ItemConditions[itemID]);
        LootReserve.Data.ItemConditions[itemID]["Faction"] = faction;
    else
        LootReserve.Data.ItemConditions[itemID] = faction == "Alliance" and factionAlliance or factionHorde;
    end
end
local function ApplyFactionRestriction(allianceItem, hordeItem)
    AddFactionConversionItem(allianceItem, hordeItem)
    ApplySingleFactionRestriction(allianceItem, "Alliance")
    ApplySingleFactionRestriction(hordeItem,    "Horde")
end


-- Hidden Items
do
    if IS_SOD then
        -- Gnomeregan items
        HideItem(213427); -- Grime-Encrusted Salvage
        
        -- Sunken Temple items
        HideItem(221312); -- Flask of Atal'ai Mojo
        
        -- Thunderfury items
        HideItem(232018);
        
        -- Hand of Rag items
        HideItem(227728); -- Eye of Sulfuras
        
        -- Nightmare Grove Dreamscale
        HideItem(20381);
        
        -- Naxxramas runes
        HideItem(237773);
        HideItem(236656);
        
        -- Caladboulder
        HideItem(238945);
        
        -- Corrupted Ashbringer
        HideItem(239196);
        HideItem(239216);
        
        -- Putress' Diary Pages
        HideItem(242425);
        HideItem(242426);
        HideItem(242428);
        HideItem(242430);
        HideItem(242431);
        HideItem(242433);
    end
    
    -- Scepter of the Shifting Sands quest items
    HideItem(20383);
    HideItem(20951);
    HideItem(21108);
    HideItem(21110);
    HideItem(21138);
    
    -- Molten Core trash
    HideItem(11382);
    HideItem(17010);
    HideItem(17011);
    HideItem(17012);
    
    -- Hand of Rag items
    HideItem(17204);
    HideItem(17203);
    
    -- Thunderfury items
    HideItem(18563);
    HideItem(18564);
    HideItem(18562);
    HideItem(19017);
    
    -- Scale of Onyxia
    HideItem(15410);
    
    -- ZG Coins
    HideItem(19698);
    HideItem(19699);
    HideItem(19700);
    HideItem(19701);
    HideItem(19702);
    HideItem(19703);
    HideItem(19704);
    HideItem(19705);
    HideItem(19706);
    
    -- ZG Bijous
    HideItem(19707);
    HideItem(19708);
    HideItem(19709);
    HideItem(19710);
    HideItem(19711);
    HideItem(19712);
    HideItem(19713);
    HideItem(19714);
    HideItem(19715);
    
    -- ZG Hoodoo Pile items
    HideItem(19727);
    HideItem(19819);
    HideItem(19818);
    HideItem(19820);
    HideItem(19821);
    HideItem(19814);
    HideItem(19816);
    HideItem(19817);
    HideItem(19815);
    HideItem(19813);
    
    --AQ20 idols
    HideItem(20866);
    HideItem(20867);
    HideItem(20868);
    HideItem(20869);
    HideItem(20870);
    HideItem(20871);
    HideItem(20872);
    HideItem(20873);
    
    -- AQ40 idols
    HideItem(20874);
    HideItem(20875);
    HideItem(20876);
    HideItem(20877);
    HideItem(20878);
    HideItem(20879);
    HideItem(20881);
    HideItem(20882);
    
    -- AQ scarabs
    HideItem(20858);
    HideItem(20859);
    HideItem(20860);
    HideItem(20861);
    HideItem(20862);
    HideItem(20863);
    HideItem(20864);
    HideItem(20865);
    
    -- AQ scarab coffer items
    HideItem(21156);
    HideItem(21761);
    HideItem(21762);
    
    -- AQ trash
    HideItem(22202);
    HideItem(22203);
    
    -- Naxxramas scraps
    HideItem(22376);
    HideItem(22373);
    HideItem(22374);
    HideItem(22375);
    
    -- Naxxramas runes
    HideItem(23055);
    HideItem(22682);
    
    -- Atiesh splinters
    HideItem(22726);
    
    
    
    -- Karazhan trash
    -- HideItem(23857);
    -- HideItem(23864);
    -- HideItem(23862);
    -- HideItem(23865);
    HideItem(21882);
    
    -- Magtheridon's gem bag
    -- HideItem(34846);
    
    -- Ashes of A'lar
    HideItem(32458);
    
    -- TBC Trade items
    HideItem(32897);
    HideItem(32428);
    HideItem(34664);
    
    -- Warglaives of Azzinoth
    HideItem(32837);
    HideItem(32838);
    
    -- TBC Trash gems
    HideItem(32228);
    HideItem(32231);
    HideItem(32229);
    HideItem(32249);
    HideItem(32230);
    HideItem(32227);
    
    -- Zul'Aman trash
    HideItem(33865);
    -- HideItem(33930);
    -- HideItem(33932);
    -- HideItem(33931);
    -- HideItem(33933);
    
    HideItem(34334); -- Thoridal
    
    HideItem(45038); -- Fragment of Val'anyr
    
    HideItem(47556); -- Crusader Orb
    
    -- Ashen Sack of Gems
    -- HideItem(49294);
    
    HideItem(49908); -- Primordial Saronite
    HideItem(50274); -- Shadowfrost Shard
    HideItem(52019); -- Precious's Ribbon
    
    HideItem(69237); -- Living Ember
    HideItem(71141); -- Eternal Ember
    
    HideItem(71998); -- Essence of Destruction
    HideItem(77952); -- Elementium Gem Cluster
end


-- Class Restricted Items
do
    if IS_SOD then
        ApplyClassRestriction(227728, "WARRIOR", "PALADIN", "SHAMAN", "DRUID"); -- Eye of Sulfuras
        
        ApplyClassRestriction(244460, "WARRIOR", "PALADIN"); -- Caladbolg (Sword)
        ApplyClassRestriction(244460, "SHAMAN", "DRUID");    -- Caladbolg (Mace)
    end
    
    -- Hand of Rag items
    ApplyClassRestriction(17204, "WARRIOR", "PALADIN", "SHAMAN", "DRUID");
    ApplyClassRestriction(17203, "WARRIOR", "PALADIN", "SHAMAN", "DRUID");
    
    ApplyClassRestriction(50274, "WARRIOR", "PALADIN",  "DEATHKNIGHT");
end


-- Faction Restricted Items
do
    -- SoD items
    if IS_SOD then
        -- Blackfathom Deeps
        ApplyFactionRestriction(209693, 211452); -- Perfect Blackfathom Pearl
        
        
        -- Gnomeregan
        ApplyFactionRestriction(217350, 217351); -- Thermaplugg's Engineering Notes
        
        
        -- Sunken Temple
        ApplyFactionRestriction(221346, 221363); -- Scapula of the Fallen Avatar
        
        
        -- Naxxramas
        ApplyFactionRestriction(236299, 237577); -- Claymore of Unholy Might | Totem of Unholy Might
    end
    
    
    ApplyFactionRestriction(18423, 18422); -- Head of Onyxia
    
    ApplyFactionRestriction(19003, 19002); -- Head of Nefarian
    
    ApplyFactionRestriction(32385, 32386); -- Magtheridon's Head
    
    
    -- ToC Set Pieces
    
    -- Vendor (some of it drops in VoA)
    ApplyFactionRestriction(47784, 47801);
    ApplyFactionRestriction(47787, 47798);
    ApplyFactionRestriction(47786, 47799);
    ApplyFactionRestriction(47783, 47802);
    ApplyFactionRestriction(47785, 47800);
    ApplyFactionRestriction(47748, 47774);
    ApplyFactionRestriction(47751, 47777);
    ApplyFactionRestriction(47749, 47776);
    ApplyFactionRestriction(47752, 47773);
    ApplyFactionRestriction(47750, 47775);
    ApplyFactionRestriction(48073, 48098);
    ApplyFactionRestriction(48076, 48101);
    ApplyFactionRestriction(48075, 48100);
    ApplyFactionRestriction(48072, 48097);
    ApplyFactionRestriction(48074, 48099);
    ApplyFactionRestriction(47914, 48068);
    ApplyFactionRestriction(47981, 48071);
    ApplyFactionRestriction(47936, 48070);
    ApplyFactionRestriction(47982, 48067);
    ApplyFactionRestriction(47980, 48069);
    ApplyFactionRestriction(48158, 48184);
    ApplyFactionRestriction(48161, 48187);
    ApplyFactionRestriction(48159, 48186);
    ApplyFactionRestriction(48162, 48183);
    ApplyFactionRestriction(48160, 48185);
    ApplyFactionRestriction(48102, 48154);
    ApplyFactionRestriction(48131, 48157);
    ApplyFactionRestriction(48129, 48156);
    ApplyFactionRestriction(48132, 48153);
    ApplyFactionRestriction(48130, 48155);
    ApplyFactionRestriction(48214, 48188);
    ApplyFactionRestriction(48217, 48191);
    ApplyFactionRestriction(48216, 48189);
    ApplyFactionRestriction(48213, 48192);
    ApplyFactionRestriction(48215, 48190);
    ApplyFactionRestriction(48218, 48245);
    ApplyFactionRestriction(48221, 48247);
    ApplyFactionRestriction(48219, 48243);
    ApplyFactionRestriction(48222, 48244);
    ApplyFactionRestriction(48220, 48246);
    ApplyFactionRestriction(48250, 48277);
    ApplyFactionRestriction(48253, 48279);
    ApplyFactionRestriction(48251, 48275);
    ApplyFactionRestriction(48254, 48276);
    ApplyFactionRestriction(48252, 48278);
    ApplyFactionRestriction(48313, 48338);
    ApplyFactionRestriction(48315, 48340);
    ApplyFactionRestriction(48310, 48336);
    ApplyFactionRestriction(48312, 48337);
    ApplyFactionRestriction(48314, 48339);
    ApplyFactionRestriction(48280, 48297);
    ApplyFactionRestriction(48283, 48299);
    ApplyFactionRestriction(48281, 48295);
    ApplyFactionRestriction(48284, 48296);
    ApplyFactionRestriction(48282, 48298);
    ApplyFactionRestriction(48343, 48368);
    ApplyFactionRestriction(48345, 48370);
    ApplyFactionRestriction(48341, 48366);
    ApplyFactionRestriction(48342, 48367);
    ApplyFactionRestriction(48344, 48369);
    ApplyFactionRestriction(48371, 48388);
    ApplyFactionRestriction(48374, 48390);
    ApplyFactionRestriction(48372, 48386);
    ApplyFactionRestriction(48375, 48387);
    ApplyFactionRestriction(48373, 48389);
    ApplyFactionRestriction(48429, 48458);
    ApplyFactionRestriction(48448, 48460);
    ApplyFactionRestriction(48436, 48456);
    ApplyFactionRestriction(48449, 48457);
    ApplyFactionRestriction(48445, 48459);
    ApplyFactionRestriction(48472, 48503);
    ApplyFactionRestriction(48478, 48505);
    ApplyFactionRestriction(48474, 48501);
    ApplyFactionRestriction(48480, 48502);
    ApplyFactionRestriction(48476, 48504);
    ApplyFactionRestriction(48529, 48560);
    ApplyFactionRestriction(48535, 48562);
    ApplyFactionRestriction(48531, 48558);
    ApplyFactionRestriction(48537, 48559);
    ApplyFactionRestriction(48533, 48561);
    ApplyFactionRestriction(48564, 48597);
    ApplyFactionRestriction(48572, 48595);
    ApplyFactionRestriction(48566, 48599);
    ApplyFactionRestriction(48574, 48598);
    ApplyFactionRestriction(48568, 48596);
    ApplyFactionRestriction(48604, 48629);
    ApplyFactionRestriction(48606, 48627);
    ApplyFactionRestriction(48602, 48631);
    ApplyFactionRestriction(48603, 48630);
    ApplyFactionRestriction(48605, 48628);
    ApplyFactionRestriction(48634, 48654);
    ApplyFactionRestriction(48636, 48656);
    ApplyFactionRestriction(48632, 48652);
    ApplyFactionRestriction(48633, 48653);
    ApplyFactionRestriction(48635, 48655);
    
    
    -- Normal
    ApplyFactionRestriction(47778, 47804);
    ApplyFactionRestriction(47781, 47807);
    ApplyFactionRestriction(47779, 47806);
    ApplyFactionRestriction(47782, 47803);
    ApplyFactionRestriction(47780, 47805);
    ApplyFactionRestriction(47984, 48065);
    ApplyFactionRestriction(47987, 48062);
    ApplyFactionRestriction(47986, 48063);
    ApplyFactionRestriction(47983, 48066);
    ApplyFactionRestriction(47985, 48064);
    ApplyFactionRestriction(48078, 48095);
    ApplyFactionRestriction(48081, 48092);
    ApplyFactionRestriction(48080, 48093);
    ApplyFactionRestriction(48077, 48096);
    ApplyFactionRestriction(48079, 48094);
    ApplyFactionRestriction(48225, 48240);
    ApplyFactionRestriction(48227, 48238);
    ApplyFactionRestriction(48223, 48242);
    ApplyFactionRestriction(48224, 48241);
    ApplyFactionRestriction(48226, 48239);
    ApplyFactionRestriction(48257, 48272);
    ApplyFactionRestriction(48259, 48270);
    ApplyFactionRestriction(48255, 48274);
    ApplyFactionRestriction(48256, 48273);
    ApplyFactionRestriction(48258, 48271);
    ApplyFactionRestriction(48430, 48463);
    ApplyFactionRestriction(48454, 48465);
    ApplyFactionRestriction(48450, 48461);
    ApplyFactionRestriction(48452, 48462);
    ApplyFactionRestriction(48446, 48464);
    ApplyFactionRestriction(48378, 48393);
    ApplyFactionRestriction(48380, 48395);
    ApplyFactionRestriction(48376, 48391);
    ApplyFactionRestriction(48377, 48392);
    ApplyFactionRestriction(48379, 48394);
    ApplyFactionRestriction(48540, 48555);
    ApplyFactionRestriction(48542, 48553);
    ApplyFactionRestriction(48538, 48557);
    ApplyFactionRestriction(48539, 48556);
    ApplyFactionRestriction(48541, 48554);
    ApplyFactionRestriction(48483, 48498);
    ApplyFactionRestriction(48485, 48496);
    ApplyFactionRestriction(48481, 48500);
    ApplyFactionRestriction(48482, 48499);
    ApplyFactionRestriction(48484, 48497);
    ApplyFactionRestriction(47754, 47771);
    ApplyFactionRestriction(47757, 47768);
    ApplyFactionRestriction(47756, 47769);
    ApplyFactionRestriction(47753, 47772);
    ApplyFactionRestriction(47755, 47770);
    ApplyFactionRestriction(48134, 48151);
    ApplyFactionRestriction(48137, 48148);
    ApplyFactionRestriction(48136, 48149);
    ApplyFactionRestriction(48133, 48152);
    ApplyFactionRestriction(48135, 48150);
    ApplyFactionRestriction(48164, 48181);
    ApplyFactionRestriction(48167, 48178);
    ApplyFactionRestriction(48166, 48179);
    ApplyFactionRestriction(48163, 48182);
    ApplyFactionRestriction(48165, 48180);
    ApplyFactionRestriction(48211, 48194);
    ApplyFactionRestriction(48208, 48197);
    ApplyFactionRestriction(48209, 48196);
    ApplyFactionRestriction(48212, 48193);
    ApplyFactionRestriction(48210, 48195);
    ApplyFactionRestriction(48287, 48302);
    ApplyFactionRestriction(48289, 48304);
    ApplyFactionRestriction(48285, 48300);
    ApplyFactionRestriction(48286, 48301);
    ApplyFactionRestriction(48288, 48303);
    ApplyFactionRestriction(48318, 48333);
    ApplyFactionRestriction(48320, 48331);
    ApplyFactionRestriction(48316, 48335);
    ApplyFactionRestriction(48317, 48334);
    ApplyFactionRestriction(48319, 48332);
    ApplyFactionRestriction(48348, 48363);
    ApplyFactionRestriction(48350, 48361);
    ApplyFactionRestriction(48346, 48365);
    ApplyFactionRestriction(48347, 48364);
    ApplyFactionRestriction(48349, 48362);
    ApplyFactionRestriction(48577, 48592);
    ApplyFactionRestriction(48579, 48590);
    ApplyFactionRestriction(48575, 48594);
    ApplyFactionRestriction(48576, 48593);
    ApplyFactionRestriction(48578, 48591);
    ApplyFactionRestriction(48639, 48659);
    ApplyFactionRestriction(48637, 48661);
    ApplyFactionRestriction(48641, 48657);
    ApplyFactionRestriction(48640, 48658);
    ApplyFactionRestriction(48638, 48660);
    ApplyFactionRestriction(48609, 48624);
    ApplyFactionRestriction(48611, 48622);
    ApplyFactionRestriction(48607, 48626);
    ApplyFactionRestriction(48608, 48625);
    ApplyFactionRestriction(48610, 48623);
    
    
    -- Heroic
    ApplyFactionRestriction(47789, 47796);
    ApplyFactionRestriction(47792, 47793);
    ApplyFactionRestriction(47791, 47794);
    ApplyFactionRestriction(47788, 47797);
    ApplyFactionRestriction(47790, 47795);
    ApplyFactionRestriction(48035, 48058);
    ApplyFactionRestriction(48029, 48061);
    ApplyFactionRestriction(48031, 48060);
    ApplyFactionRestriction(48037, 48057);
    ApplyFactionRestriction(48033, 48059);
    ApplyFactionRestriction(48085, 48088);
    ApplyFactionRestriction(48082, 48091);
    ApplyFactionRestriction(48083, 48090);
    ApplyFactionRestriction(48086, 48087);
    ApplyFactionRestriction(48084, 48089);
    ApplyFactionRestriction(48230, 48235);
    ApplyFactionRestriction(48228, 48237);
    ApplyFactionRestriction(48232, 48233);
    ApplyFactionRestriction(48231, 48234);
    ApplyFactionRestriction(48229, 48236);
    ApplyFactionRestriction(48262, 48267);
    ApplyFactionRestriction(48260, 48269);
    ApplyFactionRestriction(48264, 48265);
    ApplyFactionRestriction(48263, 48266);
    ApplyFactionRestriction(48261, 48268);
    ApplyFactionRestriction(48433, 48468);
    ApplyFactionRestriction(48455, 48470);
    ApplyFactionRestriction(48451, 48466);
    ApplyFactionRestriction(48453, 48467);
    ApplyFactionRestriction(48447, 48469);
    ApplyFactionRestriction(48383, 48398);
    ApplyFactionRestriction(48381, 48400);
    ApplyFactionRestriction(48385, 48396);
    ApplyFactionRestriction(48384, 48397);
    ApplyFactionRestriction(48382, 48399);
    ApplyFactionRestriction(48545, 48550);
    ApplyFactionRestriction(48543, 48552);
    ApplyFactionRestriction(48547, 48548);
    ApplyFactionRestriction(48546, 48549);
    ApplyFactionRestriction(48544, 48551);
    ApplyFactionRestriction(48488, 48493);
    ApplyFactionRestriction(48486, 48495);
    ApplyFactionRestriction(48490, 48491);
    ApplyFactionRestriction(48489, 48492);
    ApplyFactionRestriction(48487, 48494);
    ApplyFactionRestriction(47761, 47764);
    ApplyFactionRestriction(47758, 47767);
    ApplyFactionRestriction(47759, 47766);
    ApplyFactionRestriction(47762, 47763);
    ApplyFactionRestriction(47760, 47765);
    ApplyFactionRestriction(48141, 48144);
    ApplyFactionRestriction(48138, 48147);
    ApplyFactionRestriction(48139, 48146);
    ApplyFactionRestriction(48142, 48143);
    ApplyFactionRestriction(48140, 48145);
    ApplyFactionRestriction(48171, 48174);
    ApplyFactionRestriction(48168, 48177);
    ApplyFactionRestriction(48169, 48176);
    ApplyFactionRestriction(48172, 48173);
    ApplyFactionRestriction(48170, 48175);
    ApplyFactionRestriction(48204, 48201);
    ApplyFactionRestriction(48207, 48198);
    ApplyFactionRestriction(48206, 48199);
    ApplyFactionRestriction(48203, 48202);
    ApplyFactionRestriction(48205, 48200);
    ApplyFactionRestriction(48292, 48307);
    ApplyFactionRestriction(48290, 48309);
    ApplyFactionRestriction(48294, 48305);
    ApplyFactionRestriction(48293, 48306);
    ApplyFactionRestriction(48291, 48308);
    ApplyFactionRestriction(48323, 48328);
    ApplyFactionRestriction(48321, 48330);
    ApplyFactionRestriction(48325, 48326);
    ApplyFactionRestriction(48324, 48327);
    ApplyFactionRestriction(48322, 48329);
    ApplyFactionRestriction(48353, 48358);
    ApplyFactionRestriction(48351, 48360);
    ApplyFactionRestriction(48355, 48356);
    ApplyFactionRestriction(48354, 48357);
    ApplyFactionRestriction(48352, 48359);
    ApplyFactionRestriction(48582, 48587);
    ApplyFactionRestriction(48580, 48585);
    ApplyFactionRestriction(48584, 48589);
    ApplyFactionRestriction(48583, 48588);
    ApplyFactionRestriction(48581, 48586);
    ApplyFactionRestriction(48644, 48649);
    ApplyFactionRestriction(48646, 48647);
    ApplyFactionRestriction(48642, 48651);
    ApplyFactionRestriction(48643, 48650);
    ApplyFactionRestriction(48645, 48648);
    ApplyFactionRestriction(48614, 48619);
    ApplyFactionRestriction(48612, 48621);
    ApplyFactionRestriction(48616, 48617);
    ApplyFactionRestriction(48615, 48618);
    ApplyFactionRestriction(48613, 48620);
    
    
    -- ToC Patterns
    ApplyFactionRestriction(47654, 47639);
    ApplyFactionRestriction(47655, 47638);
    ApplyFactionRestriction(47656, 47637);
    ApplyFactionRestriction(47657, 47636);
    ApplyFactionRestriction(47629, 47646);
    ApplyFactionRestriction(47635, 47647);
    ApplyFactionRestriction(47631, 47648);
    ApplyFactionRestriction(47630, 47649);
    ApplyFactionRestriction(47628, 47650);
    ApplyFactionRestriction(47634, 47651);
    ApplyFactionRestriction(47632, 47652);
    ApplyFactionRestriction(47633, 47653);
    ApplyFactionRestriction(47622, 47640);
    ApplyFactionRestriction(47623, 47641);
    ApplyFactionRestriction(47627, 47642);
    ApplyFactionRestriction(47626, 47643);
    ApplyFactionRestriction(47624, 47644);
    ApplyFactionRestriction(47625, 47645);
    
    
    -- ToC 10
    
    -- The Beasts of Northrend
    
    -- Normal
    ApplyFactionRestriction(47617, 47855);
    ApplyFactionRestriction(47613, 47857);
    ApplyFactionRestriction(47608, 47853);
    ApplyFactionRestriction(47616, 47860);
    ApplyFactionRestriction(47610, 47850);
    ApplyFactionRestriction(47611, 47852);
    ApplyFactionRestriction(47609, 47851);
    ApplyFactionRestriction(47615, 47859);
    ApplyFactionRestriction(47614, 47858);
    ApplyFactionRestriction(47607, 47849);
    ApplyFactionRestriction(47578, 47854);
    ApplyFactionRestriction(47612, 47856);
    
    -- Heroic
    ApplyFactionRestriction(47921, 47994);
    ApplyFactionRestriction(47923, 47996);
    ApplyFactionRestriction(47919, 47992);
    ApplyFactionRestriction(47926, 47999);
    ApplyFactionRestriction(47916, 47989);
    ApplyFactionRestriction(47918, 47991);
    ApplyFactionRestriction(47917, 47990);
    ApplyFactionRestriction(47924, 47998);
    ApplyFactionRestriction(47925, 47997);
    ApplyFactionRestriction(47915, 47988);
    ApplyFactionRestriction(47920, 47993);
    ApplyFactionRestriction(47922, 47995);
    
    -- Lord Jaraxxus
    
    -- Normal
    ApplyFactionRestriction(47663, 47861);
    ApplyFactionRestriction(47620, 47865);
    ApplyFactionRestriction(47669, 47863);
    ApplyFactionRestriction(47621, 47866);
    ApplyFactionRestriction(49235, 49236);
    ApplyFactionRestriction(47683, 47867);
    ApplyFactionRestriction(47680, 47869);
    ApplyFactionRestriction(47711, 47870);
    ApplyFactionRestriction(47619, 47872);
    ApplyFactionRestriction(47679, 47864);
    ApplyFactionRestriction(47618, 47862);
    ApplyFactionRestriction(47703, 47868);
    ApplyFactionRestriction(47676, 47871);
    
    -- Heroic
    ApplyFactionRestriction(47927, 48000);
    ApplyFactionRestriction(47931, 48004);
    ApplyFactionRestriction(47929, 48002);
    ApplyFactionRestriction(47932, 48005);
    ApplyFactionRestriction(49238, 49237);
    ApplyFactionRestriction(47933, 48006);
    ApplyFactionRestriction(47935, 48008);
    ApplyFactionRestriction(47937, 48009);
    ApplyFactionRestriction(47930, 48011);
    ApplyFactionRestriction(47939, 48003);
    ApplyFactionRestriction(47928, 48001);
    ApplyFactionRestriction(47934, 48007);
    ApplyFactionRestriction(47938, 48010);
    
    -- Faction Champions
    
    -- Normal
    ApplyFactionRestriction(47721, 47873);
    ApplyFactionRestriction(47719, 47878);
    ApplyFactionRestriction(47718, 47875);
    ApplyFactionRestriction(47717, 47876);
    ApplyFactionRestriction(47720, 47877);
    ApplyFactionRestriction(47728, 47880);
    ApplyFactionRestriction(47727, 47882);
    ApplyFactionRestriction(47726, 47879);
    ApplyFactionRestriction(47725, 47881);
    ApplyFactionRestriction(47724, 47874);
    
    -- Heroic
    ApplyFactionRestriction(47940, 48012);
    ApplyFactionRestriction(47945, 48017);
    ApplyFactionRestriction(47942, 48014);
    ApplyFactionRestriction(47943, 48015);
    ApplyFactionRestriction(47944, 48016);
    ApplyFactionRestriction(47947, 48019);
    ApplyFactionRestriction(47949, 48021);
    ApplyFactionRestriction(47946, 48018);
    ApplyFactionRestriction(47948, 48020);
    ApplyFactionRestriction(47941, 48013);
    
    -- The Twin Val'kyr
    
    -- Normal
    ApplyFactionRestriction(47745, 47889);
    ApplyFactionRestriction(49231, 49232);
    ApplyFactionRestriction(47746, 47891);
    ApplyFactionRestriction(47739, 47887);
    ApplyFactionRestriction(47744, 47893);
    ApplyFactionRestriction(47738, 47885);
    ApplyFactionRestriction(47747, 47890);
    ApplyFactionRestriction(47700, 47888);
    ApplyFactionRestriction(47742, 47913);
    ApplyFactionRestriction(47736, 47886);
    ApplyFactionRestriction(47737, 47884);
    ApplyFactionRestriction(47743, 47892);
    ApplyFactionRestriction(47740, 47883);
    
    -- Heroic
    ApplyFactionRestriction(47956, 48028);
    ApplyFactionRestriction(49234, 49233);
    ApplyFactionRestriction(47959, 48034);
    ApplyFactionRestriction(47954, 48026);
    ApplyFactionRestriction(47961, 48038);
    ApplyFactionRestriction(47952, 48024);
    ApplyFactionRestriction(47957, 48030);
    ApplyFactionRestriction(47955, 48027);
    ApplyFactionRestriction(47958, 48032);
    ApplyFactionRestriction(47953, 48025);
    ApplyFactionRestriction(47951, 48023);
    ApplyFactionRestriction(47960, 48036);
    ApplyFactionRestriction(47950, 48022);
    
    -- Anub'arak
    
    -- Normal
    ApplyFactionRestriction(47838, 47906);
    ApplyFactionRestriction(47837, 47909);
    ApplyFactionRestriction(47832, 47904);
    ApplyFactionRestriction(47813, 47897);
    ApplyFactionRestriction(47829, 47901);
    ApplyFactionRestriction(47811, 47896);
    ApplyFactionRestriction(47836, 47902);
    ApplyFactionRestriction(47830, 47908);
    ApplyFactionRestriction(47810, 47899);
    ApplyFactionRestriction(47814, 47903);
    ApplyFactionRestriction(47808, 47898);
    ApplyFactionRestriction(47809, 47894);
    ApplyFactionRestriction(47816, 47905);
    ApplyFactionRestriction(47834, 47911);
    ApplyFactionRestriction(47815, 47900);
    ApplyFactionRestriction(47835, 47910);
    ApplyFactionRestriction(47812, 47895);
    ApplyFactionRestriction(47741, 47907);
    
    -- Heroic
    ApplyFactionRestriction(47974, 48051);
    ApplyFactionRestriction(47977, 48054);
    ApplyFactionRestriction(47972, 48049);
    ApplyFactionRestriction(47965, 48042);
    ApplyFactionRestriction(47969, 48046);
    ApplyFactionRestriction(47964, 48041);
    ApplyFactionRestriction(47976, 48047);
    ApplyFactionRestriction(47970, 48053);
    ApplyFactionRestriction(47967, 48044);
    ApplyFactionRestriction(47971, 48048);
    ApplyFactionRestriction(47966, 48043);
    ApplyFactionRestriction(47962, 48039);
    ApplyFactionRestriction(47973, 48050);
    ApplyFactionRestriction(47979, 48056);
    ApplyFactionRestriction(47968, 48045);
    ApplyFactionRestriction(47978, 48055);
    ApplyFactionRestriction(47963, 48040);
    ApplyFactionRestriction(47975, 48052);
    
    -- Tribute Chest
    ApplyFactionRestriction(48712, 48703);
    ApplyFactionRestriction(48714, 48699);
    ApplyFactionRestriction(48709, 48693);
    ApplyFactionRestriction(48708, 48701);
    ApplyFactionRestriction(48710, 48705);
    ApplyFactionRestriction(48713, 48695);
    ApplyFactionRestriction(48711, 48697);
    ApplyFactionRestriction(49044, 49046);
    ApplyFactionRestriction(48671, 48669);
    ApplyFactionRestriction(48672, 48668);
    ApplyFactionRestriction(48674, 48670);
    ApplyFactionRestriction(48673, 48666);
    ApplyFactionRestriction(48675, 48667);
    
    
    -- ToGC 25
    
    -- The Beasts of Northrend
    
    -- Normal
    ApplyFactionRestriction(46992, 47264);
    ApplyFactionRestriction(46972, 47258);
    ApplyFactionRestriction(46974, 47259);
    ApplyFactionRestriction(46988, 47262);
    ApplyFactionRestriction(46960, 47251);
    ApplyFactionRestriction(46990, 47265);
    ApplyFactionRestriction(46962, 47254);
    ApplyFactionRestriction(46961, 47253);
    ApplyFactionRestriction(46985, 47263);
    ApplyFactionRestriction(46970, 47257);
    ApplyFactionRestriction(46976, 47256);
    ApplyFactionRestriction(46959, 47252);
    ApplyFactionRestriction(46979, 47261);
    ApplyFactionRestriction(46958, 47255);
    ApplyFactionRestriction(46963, 47260);
    
    -- Heroic
    ApplyFactionRestriction(46993, 47425);
    ApplyFactionRestriction(46973, 47419);
    ApplyFactionRestriction(46975, 47420);
    ApplyFactionRestriction(46989, 47423);
    ApplyFactionRestriction(46965, 47412);
    ApplyFactionRestriction(46991, 47426);
    ApplyFactionRestriction(46968, 47415);
    ApplyFactionRestriction(46967, 47414);
    ApplyFactionRestriction(46986, 47424);
    ApplyFactionRestriction(46971, 47418);
    ApplyFactionRestriction(46977, 47417);
    ApplyFactionRestriction(46966, 47413);
    ApplyFactionRestriction(46980, 47422);
    ApplyFactionRestriction(46969, 47416);
    ApplyFactionRestriction(46964, 47421);
    
    -- Lord Jaraxxus
    
    -- Normal
    ApplyFactionRestriction(47051, 47274);
    ApplyFactionRestriction(47000, 47270);
    ApplyFactionRestriction(47055, 47277);
    ApplyFactionRestriction(47056, 47280);
    ApplyFactionRestriction(46999, 47268);
    ApplyFactionRestriction(47057, 47279);
    ApplyFactionRestriction(47052, 47273);
    ApplyFactionRestriction(46997, 47269);
    ApplyFactionRestriction(47042, 47275);
    ApplyFactionRestriction(47043, 47272);
    ApplyFactionRestriction(47223, 47278);
    ApplyFactionRestriction(47041, 47271);
    ApplyFactionRestriction(47053, 47276);
    ApplyFactionRestriction(46996, 47266);
    ApplyFactionRestriction(46994, 47267);
    
    -- Heroic
    ApplyFactionRestriction(47062, 47435);
    ApplyFactionRestriction(47004, 47431);
    ApplyFactionRestriction(47066, 47438);
    ApplyFactionRestriction(47068, 47441);
    ApplyFactionRestriction(47002, 47429);
    ApplyFactionRestriction(47067, 47440);
    ApplyFactionRestriction(47061, 47434);
    ApplyFactionRestriction(47003, 47430);
    ApplyFactionRestriction(47063, 47436);
    ApplyFactionRestriction(47060, 47433);
    ApplyFactionRestriction(47224, 47439);
    ApplyFactionRestriction(47059, 47432);
    ApplyFactionRestriction(47064, 47437);
    ApplyFactionRestriction(47001, 47427);
    ApplyFactionRestriction(46995, 47428);
    
    -- Faction Champions
    
    -- Normal
    ApplyFactionRestriction(47081, 47286);
    ApplyFactionRestriction(47092, 47293);
    ApplyFactionRestriction(47094, 47292);
    ApplyFactionRestriction(47071, 47284);
    ApplyFactionRestriction(47073, 47281);
    ApplyFactionRestriction(47083, 47289);
    ApplyFactionRestriction(47090, 47295);
    ApplyFactionRestriction(47082, 47288);
    ApplyFactionRestriction(47093, 47294);
    ApplyFactionRestriction(47072, 47283);
    ApplyFactionRestriction(47089, 47291);
    ApplyFactionRestriction(47070, 47282);
    ApplyFactionRestriction(47080, 47290);
    ApplyFactionRestriction(47069, 47285);
    ApplyFactionRestriction(47079, 47287);
    
    -- Heroic
    ApplyFactionRestriction(47084, 47447);
    ApplyFactionRestriction(47097, 47454);
    ApplyFactionRestriction(47096, 47453);
    ApplyFactionRestriction(47077, 47445);
    ApplyFactionRestriction(47074, 47442);
    ApplyFactionRestriction(47087, 47450);
    ApplyFactionRestriction(47099, 47456);
    ApplyFactionRestriction(47086, 47449);
    ApplyFactionRestriction(47098, 47455);
    ApplyFactionRestriction(47076, 47444);
    ApplyFactionRestriction(47095, 47452);
    ApplyFactionRestriction(47075, 47443);
    ApplyFactionRestriction(47088, 47451);
    ApplyFactionRestriction(47078, 47446);
    ApplyFactionRestriction(47085, 47448);
    
    -- The Twin Val'kyr
    
    -- Normal
    ApplyFactionRestriction(47126, 47301);
    ApplyFactionRestriction(47141, 47306);
    ApplyFactionRestriction(47107, 47308);
    ApplyFactionRestriction(47140, 47299);
    ApplyFactionRestriction(47106, 47296);
    ApplyFactionRestriction(47142, 47310);
    ApplyFactionRestriction(47108, 47298);
    ApplyFactionRestriction(47121, 47304);
    ApplyFactionRestriction(47116, 47307);
    ApplyFactionRestriction(47105, 47305);
    ApplyFactionRestriction(47139, 47297);
    ApplyFactionRestriction(47115, 47303);
    ApplyFactionRestriction(47138, 47309);
    ApplyFactionRestriction(47104, 47300);
    ApplyFactionRestriction(47114, 47302);
    
    -- Heroic
    ApplyFactionRestriction(47129, 47462);
    ApplyFactionRestriction(47143, 47467);
    ApplyFactionRestriction(47112, 47469);
    ApplyFactionRestriction(47145, 47460);
    ApplyFactionRestriction(47109, 47457);
    ApplyFactionRestriction(47147, 47471);
    ApplyFactionRestriction(47111, 47459);
    ApplyFactionRestriction(47132, 47465);
    ApplyFactionRestriction(47133, 47468);
    ApplyFactionRestriction(47110, 47466);
    ApplyFactionRestriction(47144, 47458);
    ApplyFactionRestriction(47131, 47464);
    ApplyFactionRestriction(47146, 47470);
    ApplyFactionRestriction(47113, 47461);
    ApplyFactionRestriction(47130, 47463);
    
    -- Anub'arak
    
    -- Normal
    ApplyFactionRestriction(47203, 47324);
    ApplyFactionRestriction(47235, 47326);
    ApplyFactionRestriction(47187, 47317);
    ApplyFactionRestriction(47194, 47321);
    ApplyFactionRestriction(47151, 47313);
    ApplyFactionRestriction(47186, 47318);
    ApplyFactionRestriction(47204, 47325);
    ApplyFactionRestriction(47152, 47311);
    ApplyFactionRestriction(47184, 47319);
    ApplyFactionRestriction(47234, 47330);
    ApplyFactionRestriction(47195, 47323);
    ApplyFactionRestriction(47150, 47312);
    ApplyFactionRestriction(47225, 47328);
    ApplyFactionRestriction(47183, 47320);
    ApplyFactionRestriction(47054, 47315);
    ApplyFactionRestriction(47149, 47327);
    ApplyFactionRestriction(47182, 47316);
    ApplyFactionRestriction(47148, 47314);
    ApplyFactionRestriction(47193, 47322);
    ApplyFactionRestriction(47233, 47329);
    
    -- Heroic
    ApplyFactionRestriction(47208, 47485);
    ApplyFactionRestriction(47236, 47487);
    ApplyFactionRestriction(47189, 47478);
    ApplyFactionRestriction(47205, 47482);
    ApplyFactionRestriction(47155, 47474);
    ApplyFactionRestriction(47190, 47479);
    ApplyFactionRestriction(47209, 47486);
    ApplyFactionRestriction(47153, 47472);
    ApplyFactionRestriction(47191, 47480);
    ApplyFactionRestriction(47240, 47492);
    ApplyFactionRestriction(47207, 47484);
    ApplyFactionRestriction(47154, 47473);
    ApplyFactionRestriction(47238, 47490);
    ApplyFactionRestriction(47192, 47481);
    ApplyFactionRestriction(47237, 47476);
    ApplyFactionRestriction(47157, 47489);
    ApplyFactionRestriction(47188, 47477);
    ApplyFactionRestriction(47156, 47475);
    ApplyFactionRestriction(47206, 47483);
    ApplyFactionRestriction(47239, 47491);
    
    -- Tribute
    ApplyFactionRestriction(47506, 47513);
    ApplyFactionRestriction(47526, 47528);
    ApplyFactionRestriction(47517, 47518);
    ApplyFactionRestriction(47519, 47520);
    ApplyFactionRestriction(47524, 47525);
    ApplyFactionRestriction(47515, 47516);
    ApplyFactionRestriction(47521, 47523);
    ApplyFactionRestriction(49096, 49098);
    ApplyFactionRestriction(47552, 47548);
    ApplyFactionRestriction(47553, 47546);
    ApplyFactionRestriction(47547, 47550);
    ApplyFactionRestriction(47545, 47551);
    ApplyFactionRestriction(47549, 47554);
    
    
    -- Baradin Hold PvP Trinkets
    ApplyFactionRestriction(60794, 60801);
    ApplyFactionRestriction(60799, 60806);
    ApplyFactionRestriction(60800, 60807);
    
    ApplyFactionRestriction(70390, 70393);
    ApplyFactionRestriction(70391, 70394);
    ApplyFactionRestriction(70392, 70395);
    
    ApplyFactionRestriction(73539, 73538);
    ApplyFactionRestriction(73535, 73534);
    ApplyFactionRestriction(73536, 73537);
end


-- Classic only restrictions
if LootReserve:GetCurrentExpansion() == 0 then
    
    -- SoD items
    if IS_SOD then
        -- Blackfathom Deeps
        ApplySingleFactionRestriction(209574, "Alliance"); -- Discarded Tenets of the Silver Hand
        ApplySingleFactionRestriction(209575, "Horde");    -- Carved Driftwood Idol
        
        
        -- Gnomeregan
        ApplySingleFactionRestriction(215435, "Alliance"); -- Libram of Benediction
        ApplySingleFactionRestriction(215436, "Horde");    -- Totem of Invigorating Flame
        
        
        -- Sunken Temple
        ApplySingleFactionRestriction(220605, "Alliance"); -- Libram of Sacrilege
        ApplySingleFactionRestriction(220607, "Horde");    -- Totem of Tormented Ancestry
        
        
        -- Molten Core
        ApplySingleFactionRestriction(228254, "Alliance"); -- Magma Tempered Boots
        ApplySingleFactionRestriction(228142, "Horde");    -- Earth and Fire
        
        
        -- T1
        ApplySingleFactionRestriction(226592, "Alliance");
        ApplySingleFactionRestriction(226593, "Alliance");
        ApplySingleFactionRestriction(226589, "Alliance");
        ApplySingleFactionRestriction(226610, "Alliance");
        ApplySingleFactionRestriction(226591, "Alliance");
        ApplySingleFactionRestriction(226590, "Alliance");
        ApplySingleFactionRestriction(226594, "Alliance");
        ApplySingleFactionRestriction(226588, "Alliance");
        ApplySingleFactionRestriction(226601, "Alliance");
        ApplySingleFactionRestriction(226602, "Alliance");
        ApplySingleFactionRestriction(226599, "Alliance");
        ApplySingleFactionRestriction(226597, "Alliance");
        ApplySingleFactionRestriction(226600, "Alliance");
        ApplySingleFactionRestriction(226598, "Alliance");
        ApplySingleFactionRestriction(221783, "Alliance");
        ApplySingleFactionRestriction(226596, "Alliance");
        ApplySingleFactionRestriction(226604, "Alliance");
        ApplySingleFactionRestriction(226595, "Alliance");
        ApplySingleFactionRestriction(226608, "Alliance");
        ApplySingleFactionRestriction(226607, "Alliance");
        ApplySingleFactionRestriction(226606, "Alliance");
        ApplySingleFactionRestriction(226605, "Alliance");
        ApplySingleFactionRestriction(226609, "Alliance");
        ApplySingleFactionRestriction(226603, "Alliance");
        ApplySingleFactionRestriction(226621, "Horde");
        ApplySingleFactionRestriction(226623, "Horde");
        ApplySingleFactionRestriction(226624, "Horde");
        ApplySingleFactionRestriction(226619, "Horde");
        ApplySingleFactionRestriction(226622, "Horde");
        ApplySingleFactionRestriction(226625, "Horde");
        ApplySingleFactionRestriction(226620, "Horde");
        ApplySingleFactionRestriction(226626, "Horde");
        ApplySingleFactionRestriction(226616, "Horde");
        ApplySingleFactionRestriction(226613, "Horde");
        ApplySingleFactionRestriction(226618, "Horde");
        ApplySingleFactionRestriction(226611, "Horde");
        ApplySingleFactionRestriction(226615, "Horde");
        ApplySingleFactionRestriction(226612, "Horde");
        ApplySingleFactionRestriction(226614, "Horde");
        ApplySingleFactionRestriction(226617, "Horde");
        ApplySingleFactionRestriction(226636, "Horde");
        ApplySingleFactionRestriction(226642, "Horde");
        ApplySingleFactionRestriction(226639, "Horde");
        ApplySingleFactionRestriction(226635, "Horde");
        ApplySingleFactionRestriction(226641, "Horde");
        ApplySingleFactionRestriction(226637, "Horde");
        ApplySingleFactionRestriction(226638, "Horde");
        ApplySingleFactionRestriction(226640, "Horde");
        ApplySingleFactionRestriction(226630, "Horde");
        ApplySingleFactionRestriction(226629, "Horde");
        ApplySingleFactionRestriction(226632, "Horde");
        ApplySingleFactionRestriction(226628, "Horde");
        ApplySingleFactionRestriction(226631, "Horde");
        ApplySingleFactionRestriction(226627, "Horde");
        ApplySingleFactionRestriction(226633, "Horde");
        ApplySingleFactionRestriction(226634, "Horde");
        
        -- T2
        ApplySingleFactionRestriction(231194, "Alliance");
        ApplySingleFactionRestriction(231192, "Alliance");
        ApplySingleFactionRestriction(231197, "Alliance");
        ApplySingleFactionRestriction(231190, "Alliance");
        ApplySingleFactionRestriction(231195, "Alliance");
        ApplySingleFactionRestriction(231191, "Alliance");
        ApplySingleFactionRestriction(231193, "Alliance");
        ApplySingleFactionRestriction(231196, "Alliance");
        ApplySingleFactionRestriction(231178, "Alliance");
        ApplySingleFactionRestriction(231176, "Alliance");
        ApplySingleFactionRestriction(231181, "Alliance");
        ApplySingleFactionRestriction(231174, "Alliance");
        ApplySingleFactionRestriction(231179, "Alliance");
        ApplySingleFactionRestriction(231175, "Alliance");
        ApplySingleFactionRestriction(231177, "Alliance");
        ApplySingleFactionRestriction(231180, "Alliance");
        ApplySingleFactionRestriction(231186, "Alliance");
        ApplySingleFactionRestriction(231184, "Alliance");
        ApplySingleFactionRestriction(231187, "Alliance");
        ApplySingleFactionRestriction(231182, "Alliance");
        ApplySingleFactionRestriction(231188, "Alliance");
        ApplySingleFactionRestriction(231183, "Alliance");
        ApplySingleFactionRestriction(231185, "Alliance");
        ApplySingleFactionRestriction(231189, "Alliance");
        ApplySingleFactionRestriction(231219, "Horde");
        ApplySingleFactionRestriction(231217, "Horde");
        ApplySingleFactionRestriction(231221, "Horde");
        ApplySingleFactionRestriction(231215, "Horde");
        ApplySingleFactionRestriction(231214, "Horde");
        ApplySingleFactionRestriction(231216, "Horde");
        ApplySingleFactionRestriction(231218, "Horde");
        ApplySingleFactionRestriction(231220, "Horde");
        ApplySingleFactionRestriction(231203, "Horde");
        ApplySingleFactionRestriction(231201, "Horde");
        ApplySingleFactionRestriction(231205, "Horde");
        ApplySingleFactionRestriction(231199, "Horde");
        ApplySingleFactionRestriction(231198, "Horde");
        ApplySingleFactionRestriction(231200, "Horde");
        ApplySingleFactionRestriction(231202, "Horde");
        ApplySingleFactionRestriction(231204, "Horde");
        ApplySingleFactionRestriction(231227, "Horde");
        ApplySingleFactionRestriction(231225, "Horde");
        ApplySingleFactionRestriction(231229, "Horde");
        ApplySingleFactionRestriction(231223, "Horde");
        ApplySingleFactionRestriction(231222, "Horde");
        ApplySingleFactionRestriction(231224, "Horde");
        ApplySingleFactionRestriction(231226, "Horde");
        ApplySingleFactionRestriction(231228, "Horde");
        ApplySingleFactionRestriction(231211, "Horde");
        ApplySingleFactionRestriction(231209, "Horde");
        ApplySingleFactionRestriction(231213, "Horde");
        ApplySingleFactionRestriction(231207, "Horde");
        ApplySingleFactionRestriction(231206, "Horde");
        ApplySingleFactionRestriction(231208, "Horde");
        ApplySingleFactionRestriction(231210, "Horde");
        ApplySingleFactionRestriction(231212, "Horde");
        
        -- T2 (Core Forged)
        ApplySingleFactionRestriction(232155, "Alliance");
        ApplySingleFactionRestriction(232153, "Alliance");
        ApplySingleFactionRestriction(232158, "Alliance");
        ApplySingleFactionRestriction(232151, "Alliance");
        ApplySingleFactionRestriction(232156, "Alliance");
        ApplySingleFactionRestriction(232152, "Alliance");
        ApplySingleFactionRestriction(232154, "Alliance");
        ApplySingleFactionRestriction(232157, "Alliance");
        ApplySingleFactionRestriction(232147, "Alliance");
        ApplySingleFactionRestriction(232145, "Alliance");
        ApplySingleFactionRestriction(232150, "Alliance");
        ApplySingleFactionRestriction(232143, "Alliance");
        ApplySingleFactionRestriction(232148, "Alliance");
        ApplySingleFactionRestriction(232144, "Alliance");
        ApplySingleFactionRestriction(232146, "Alliance");
        ApplySingleFactionRestriction(232149, "Alliance");
        ApplySingleFactionRestriction(232163, "Alliance");
        ApplySingleFactionRestriction(232161, "Alliance");
        ApplySingleFactionRestriction(232166, "Alliance");
        ApplySingleFactionRestriction(232159, "Alliance");
        ApplySingleFactionRestriction(232164, "Alliance");
        ApplySingleFactionRestriction(232160, "Alliance");
        ApplySingleFactionRestriction(232162, "Alliance");
        ApplySingleFactionRestriction(232165, "Alliance");
        ApplySingleFactionRestriction(232203, "Horde");
        ApplySingleFactionRestriction(232201, "Horde");
        ApplySingleFactionRestriction(232206, "Horde");
        ApplySingleFactionRestriction(232199, "Horde");
        ApplySingleFactionRestriction(232204, "Horde");
        ApplySingleFactionRestriction(232200, "Horde");
        ApplySingleFactionRestriction(232202, "Horde");
        ApplySingleFactionRestriction(232205, "Horde");
        ApplySingleFactionRestriction(232211, "Horde");
        ApplySingleFactionRestriction(232209, "Horde");
        ApplySingleFactionRestriction(232214, "Horde");
        ApplySingleFactionRestriction(232207, "Horde");
        ApplySingleFactionRestriction(232212, "Horde");
        ApplySingleFactionRestriction(232208, "Horde");
        ApplySingleFactionRestriction(232210, "Horde");
        ApplySingleFactionRestriction(232213, "Horde");
        ApplySingleFactionRestriction(232219, "Horde");
        ApplySingleFactionRestriction(232217, "Horde");
        ApplySingleFactionRestriction(232222, "Horde");
        ApplySingleFactionRestriction(232215, "Horde");
        ApplySingleFactionRestriction(232220, "Horde");
        ApplySingleFactionRestriction(232216, "Horde");
        ApplySingleFactionRestriction(232218, "Horde");
        ApplySingleFactionRestriction(232221, "Horde");
        ApplySingleFactionRestriction(232227, "Horde");
        ApplySingleFactionRestriction(232225, "Horde");
        ApplySingleFactionRestriction(232230, "Horde");
        ApplySingleFactionRestriction(232223, "Horde");
        ApplySingleFactionRestriction(232228, "Horde");
        ApplySingleFactionRestriction(232224, "Horde");
        ApplySingleFactionRestriction(232226, "Horde");
        ApplySingleFactionRestriction(232229, "Horde");
        
        -- BWL trinkets
        ApplySingleFactionRestriction(230272, "Alliance");
        ApplySingleFactionRestriction(230273, "Horde");
        
        -- BWL class weapons
        ApplySingleFactionRestriction(231452, "Alliance");
        ApplySingleFactionRestriction(231995, "Horde");
        
        -- BWL paladin/shaman gear
        ApplySingleFactionRestriction(230278, "Alliance");
        ApplySingleFactionRestriction(230745, "Alliance");
        ApplySingleFactionRestriction(230279, "Horde");
        ApplySingleFactionRestriction(230800, "Horde");
        
        -- ZG paladin/shaman gear
        ApplySingleFactionRestriction(231303, "Alliance");
        ApplySingleFactionRestriction(230914, "Alliance");
        ApplySingleFactionRestriction(230926, "Alliance");
        ApplySingleFactionRestriction(231305, "Horde");
        ApplySingleFactionRestriction(230928, "Horde");
        ApplySingleFactionRestriction(230916, "Horde");
        
        -- ZG set items
        ApplySingleFactionRestriction(231329, "Alliance");
        ApplySingleFactionRestriction(231331, "Alliance");
        ApplySingleFactionRestriction(231330, "Alliance");
        ApplySingleFactionRestriction(231341, "Horde");
        ApplySingleFactionRestriction(231343, "Horde");
        ApplySingleFactionRestriction(231342, "Horde");
        
        -- ZG enchants
        ApplySingleFactionRestriction(231364, "Alliance");
        ApplySingleFactionRestriction(231363, "Alliance");
        ApplySingleFactionRestriction(231362, "Alliance");
        ApplySingleFactionRestriction(231361, "Alliance");
        ApplySingleFactionRestriction(231372, "Horde");
        ApplySingleFactionRestriction(231373, "Horde");
        ApplySingleFactionRestriction(231371, "Horde");
        ApplySingleFactionRestriction(231375, "Horde");
        
        -- AQ20 set items
        ApplySingleFactionRestriction(233427, "Alliance");
        ApplySingleFactionRestriction(233428, "Alliance");
        ApplySingleFactionRestriction(233426, "Alliance");
        ApplySingleFactionRestriction(233436, "Horde");
        ApplySingleFactionRestriction(233437, "Horde");
        ApplySingleFactionRestriction(233435, "Horde");
        
        -- AQ20 equipment
        ApplySingleFactionRestriction(234109, "Alliance");
        ApplySingleFactionRestriction(234090, "Alliance");
        ApplySingleFactionRestriction(234120, "Alliance");
        ApplySingleFactionRestriction(234111, "Horde");
        ApplySingleFactionRestriction(234091, "Horde");
        ApplySingleFactionRestriction(234123, "Horde");
        
        -- AQ40 set items
        ApplySingleFactionRestriction(233398, "Alliance");
        ApplySingleFactionRestriction(233401, "Alliance");
        ApplySingleFactionRestriction(233397, "Alliance");
        ApplySingleFactionRestriction(233400, "Alliance");
        ApplySingleFactionRestriction(233399, "Alliance");
        ApplySingleFactionRestriction(233687, "Alliance");
        ApplySingleFactionRestriction(233684, "Alliance");
        ApplySingleFactionRestriction(233688, "Alliance");
        ApplySingleFactionRestriction(233685, "Alliance");
        ApplySingleFactionRestriction(233686, "Alliance");
        ApplySingleFactionRestriction(233692, "Alliance");
        ApplySingleFactionRestriction(233689, "Alliance");
        ApplySingleFactionRestriction(233693, "Alliance");
        ApplySingleFactionRestriction(233690, "Alliance");
        ApplySingleFactionRestriction(233691, "Alliance");
        ApplySingleFactionRestriction(233705, "Horde");
        ApplySingleFactionRestriction(233707, "Horde");
        ApplySingleFactionRestriction(233704, "Horde");
        ApplySingleFactionRestriction(233708, "Horde");
        ApplySingleFactionRestriction(233706, "Horde");
        ApplySingleFactionRestriction(233700, "Horde");
        ApplySingleFactionRestriction(233702, "Horde");
        ApplySingleFactionRestriction(233699, "Horde");
        ApplySingleFactionRestriction(233703, "Horde");
        ApplySingleFactionRestriction(233701, "Horde");
        ApplySingleFactionRestriction(233385, "Horde");
        ApplySingleFactionRestriction(233383, "Horde");
        ApplySingleFactionRestriction(233386, "Horde");
        ApplySingleFactionRestriction(233382, "Horde");
        ApplySingleFactionRestriction(233384, "Horde");
        ApplySingleFactionRestriction(233695, "Horde");
        ApplySingleFactionRestriction(233697, "Horde");
        ApplySingleFactionRestriction(233694, "Horde");
        ApplySingleFactionRestriction(233698, "Horde");
        ApplySingleFactionRestriction(233696, "Horde");
        
        -- AQ40 gloves
        ApplySingleFactionRestriction(233646, "Alliance");
        ApplySingleFactionRestriction(235047, "Horde");
        
        -- AQ40 legs
        ApplySingleFactionRestriction(233583, "Alliance");
        ApplySingleFactionRestriction(233584, "Horde");
        
        -- AQ40 boots
        ApplySingleFactionRestriction(233517, "Alliance");
        ApplySingleFactionRestriction(233518, "Horde");
        
        -- AQ recipes
        ApplySingleFactionRestriction(235135, "Alliance");
        ApplySingleFactionRestriction(234275, "Alliance");
        ApplySingleFactionRestriction(235134, "Alliance");
        ApplySingleFactionRestriction(235133, "Alliance");
        ApplySingleFactionRestriction(235136, "Horde");
        ApplySingleFactionRestriction(235138, "Horde");
        ApplySingleFactionRestriction(234276, "Horde");
        ApplySingleFactionRestriction(235137, "Horde");
        
        -- Naxx20 trash drops
        ApplySingleFactionRestriction(236227, "Alliance");
        ApplySingleFactionRestriction(236228, "Alliance");
        ApplySingleFactionRestriction(236229, "Alliance");
        ApplySingleFactionRestriction(236225, "Horde");
        ApplySingleFactionRestriction(236226, "Horde");
        ApplySingleFactionRestriction(236230, "Horde");
        
        -- Naxx20 librams/totems
        ApplySingleFactionRestriction(236271, "Alliance");
        ApplySingleFactionRestriction(236276, "Horde");
        
        -- Naxx20 set items
        ApplySingleFactionRestriction(236117, "Alliance");
        ApplySingleFactionRestriction(236122, "Alliance");
        ApplySingleFactionRestriction(236115, "Alliance");
        ApplySingleFactionRestriction(236119, "Alliance");
        ApplySingleFactionRestriction(236118, "Alliance");
        ApplySingleFactionRestriction(236120, "Alliance");
        ApplySingleFactionRestriction(236121, "Alliance");
        ApplySingleFactionRestriction(236123, "Alliance");
        ApplySingleFactionRestriction(236116, "Alliance");
        ApplySingleFactionRestriction(236128, "Alliance");
        ApplySingleFactionRestriction(236126, "Alliance");
        ApplySingleFactionRestriction(236132, "Alliance");
        ApplySingleFactionRestriction(236124, "Alliance");
        ApplySingleFactionRestriction(236129, "Alliance");
        ApplySingleFactionRestriction(236125, "Alliance");
        ApplySingleFactionRestriction(236127, "Alliance");
        ApplySingleFactionRestriction(236131, "Alliance");
        ApplySingleFactionRestriction(236130, "Alliance");
        ApplySingleFactionRestriction(236137, "Alliance");
        ApplySingleFactionRestriction(236135, "Alliance");
        ApplySingleFactionRestriction(236141, "Alliance");
        ApplySingleFactionRestriction(236133, "Alliance");
        ApplySingleFactionRestriction(236138, "Alliance");
        ApplySingleFactionRestriction(236134, "Alliance");
        ApplySingleFactionRestriction(236136, "Alliance");
        ApplySingleFactionRestriction(236140, "Alliance");
        ApplySingleFactionRestriction(236139, "Alliance");
        ApplySingleFactionRestriction(236155, "Horde");
        ApplySingleFactionRestriction(236153, "Horde");
        ApplySingleFactionRestriction(236159, "Horde");
        ApplySingleFactionRestriction(236151, "Horde");
        ApplySingleFactionRestriction(236156, "Horde");
        ApplySingleFactionRestriction(236152, "Horde");
        ApplySingleFactionRestriction(236154, "Horde");
        ApplySingleFactionRestriction(236158, "Horde");
        ApplySingleFactionRestriction(236157, "Horde");
        ApplySingleFactionRestriction(236144, "Horde");
        ApplySingleFactionRestriction(236145, "Horde");
        ApplySingleFactionRestriction(236147, "Horde");
        ApplySingleFactionRestriction(236149, "Horde");
        ApplySingleFactionRestriction(236142, "Horde");
        ApplySingleFactionRestriction(236148, "Horde");
        ApplySingleFactionRestriction(236143, "Horde");
        ApplySingleFactionRestriction(236146, "Horde");
        ApplySingleFactionRestriction(236150, "Horde");
        ApplySingleFactionRestriction(236174, "Horde");
        ApplySingleFactionRestriction(236172, "Horde");
        ApplySingleFactionRestriction(236179, "Horde");
        ApplySingleFactionRestriction(236170, "Horde");
        ApplySingleFactionRestriction(236175, "Horde");
        ApplySingleFactionRestriction(236171, "Horde");
        ApplySingleFactionRestriction(236173, "Horde");
        ApplySingleFactionRestriction(236177, "Horde");
        ApplySingleFactionRestriction(236176, "Horde");
        ApplySingleFactionRestriction(236165, "Horde");
        ApplySingleFactionRestriction(236163, "Horde");
        ApplySingleFactionRestriction(236169, "Horde");
        ApplySingleFactionRestriction(236160, "Horde");
        ApplySingleFactionRestriction(236166, "Horde");
        ApplySingleFactionRestriction(236162, "Horde");
        ApplySingleFactionRestriction(236164, "Horde");
        ApplySingleFactionRestriction(236168, "Horde");
        ApplySingleFactionRestriction(236167, "Horde");
        
        -- Scarlet Enclave weapons
        ApplySingleFactionRestriction(240920, "Alliance");
        ApplySingleFactionRestriction(240921, "Horde");
        
        -- Scarlet Enclave shaman/paladin gear
        ApplySingleFactionRestriction(241182, "Alliance")
        ApplySingleFactionRestriction(241161, "Alliance")
        ApplySingleFactionRestriction(241181, "Horde")
        ApplySingleFactionRestriction(241160, "Horde")
        
        -- Scarlet Enclave set items
        ApplySingleFactionRestriction(240040, "Alliance")
        ApplySingleFactionRestriction(240021, "Alliance")
        ApplySingleFactionRestriction(240039, "Alliance")
        ApplySingleFactionRestriction(240042, "Alliance")
        ApplySingleFactionRestriction(240041, "Alliance")
        ApplySingleFactionRestriction(240043, "Alliance")
        ApplySingleFactionRestriction(240020, "Alliance")
        ApplySingleFactionRestriction(240022, "Alliance")
        ApplySingleFactionRestriction(240027, "Alliance")
        ApplySingleFactionRestriction(240025, "Alliance")
        ApplySingleFactionRestriction(240030, "Alliance")
        ApplySingleFactionRestriction(240023, "Alliance")
        ApplySingleFactionRestriction(240028, "Alliance")
        ApplySingleFactionRestriction(240024, "Alliance")
        ApplySingleFactionRestriction(240026, "Alliance")
        ApplySingleFactionRestriction(240029, "Alliance")
        ApplySingleFactionRestriction(240035, "Alliance")
        ApplySingleFactionRestriction(240033, "Alliance")
        ApplySingleFactionRestriction(240038, "Alliance")
        ApplySingleFactionRestriction(240031, "Alliance")
        ApplySingleFactionRestriction(240036, "Alliance")
        ApplySingleFactionRestriction(240032, "Alliance")
        ApplySingleFactionRestriction(240034, "Alliance")
        ApplySingleFactionRestriction(240037, "Alliance")
        ApplySingleFactionRestriction(240123, "Horde")
        ApplySingleFactionRestriction(240125, "Horde")
        ApplySingleFactionRestriction(240109, "Horde")
        ApplySingleFactionRestriction(240127, "Horde")
        ApplySingleFactionRestriction(240122, "Horde")
        ApplySingleFactionRestriction(240126, "Horde")
        ApplySingleFactionRestriction(240124, "Horde")
        ApplySingleFactionRestriction(240110, "Horde")
        ApplySingleFactionRestriction(240096, "Horde")
        ApplySingleFactionRestriction(240098, "Horde")
        ApplySingleFactionRestriction(240092, "Horde")
        ApplySingleFactionRestriction(240100, "Horde")
        ApplySingleFactionRestriction(240095, "Horde")
        ApplySingleFactionRestriction(240099, "Horde")
        ApplySingleFactionRestriction(240097, "Horde")
        ApplySingleFactionRestriction(240093, "Horde")
        ApplySingleFactionRestriction(240131, "Horde")
        ApplySingleFactionRestriction(240135, "Horde")
        ApplySingleFactionRestriction(240128, "Horde")
        ApplySingleFactionRestriction(240137, "Horde")
        ApplySingleFactionRestriction(240130, "Horde")
        ApplySingleFactionRestriction(240136, "Horde")
        ApplySingleFactionRestriction(240134, "Horde")
        ApplySingleFactionRestriction(240129, "Horde")
        ApplySingleFactionRestriction(240104, "Horde")
        ApplySingleFactionRestriction(240106, "Horde")
        ApplySingleFactionRestriction(240101, "Horde")
        ApplySingleFactionRestriction(240108, "Horde")
        ApplySingleFactionRestriction(240103, "Horde")
        ApplySingleFactionRestriction(240107, "Horde")
        ApplySingleFactionRestriction(240105, "Horde")
        ApplySingleFactionRestriction(240102, "Horde")
    end
    
    -- MC items
    ApplySingleFactionRestriction(18824, "Alliance");
    
    -- T1
    ApplySingleFactionRestriction(16853, "Alliance");
    ApplySingleFactionRestriction(16854, "Alliance");
    ApplySingleFactionRestriction(16855, "Alliance");
    ApplySingleFactionRestriction(16856, "Alliance");
    ApplySingleFactionRestriction(16857, "Alliance");
    ApplySingleFactionRestriction(16858, "Alliance");
    ApplySingleFactionRestriction(16859, "Alliance");
    ApplySingleFactionRestriction(16860, "Alliance");
    ApplySingleFactionRestriction(16837, "Horde");
    ApplySingleFactionRestriction(16838, "Horde");
    ApplySingleFactionRestriction(16839, "Horde");
    ApplySingleFactionRestriction(16840, "Horde");
    ApplySingleFactionRestriction(16841, "Horde");
    ApplySingleFactionRestriction(16842, "Horde");
    ApplySingleFactionRestriction(16843, "Horde");
    ApplySingleFactionRestriction(16844, "Horde");
    
    -- T2
    ApplySingleFactionRestriction(16951, "Alliance");
    ApplySingleFactionRestriction(16952, "Alliance");
    ApplySingleFactionRestriction(16953, "Alliance");
    ApplySingleFactionRestriction(16954, "Alliance");
    ApplySingleFactionRestriction(16955, "Alliance");
    ApplySingleFactionRestriction(16956, "Alliance");
    ApplySingleFactionRestriction(16957, "Alliance");
    ApplySingleFactionRestriction(16958, "Alliance");
    ApplySingleFactionRestriction(16943, "Horde");
    ApplySingleFactionRestriction(16944, "Horde");
    ApplySingleFactionRestriction(16945, "Horde");
    ApplySingleFactionRestriction(16946, "Horde");
    ApplySingleFactionRestriction(16947, "Horde");
    ApplySingleFactionRestriction(16948, "Horde");
    ApplySingleFactionRestriction(16949, "Horde");
    ApplySingleFactionRestriction(16950, "Horde");
    
    -- BWL trinkets
    ApplySingleFactionRestriction(19343, "Alliance");
    ApplySingleFactionRestriction(19344, "Horde");
    
    -- BWL paladin/shaman gear
    ApplySingleFactionRestriction(19402, "Alliance");
    ApplySingleFactionRestriction(19392, "Alliance");
    ApplySingleFactionRestriction(19401, "Horde");
    ApplySingleFactionRestriction(19393, "Horde");
    
    -- ZG set items
    ApplySingleFactionRestriction(19825, "Alliance");
    ApplySingleFactionRestriction(19827, "Alliance");
    ApplySingleFactionRestriction(19826, "Alliance");
    ApplySingleFactionRestriction(19828, "Horde");
    ApplySingleFactionRestriction(19830, "Horde");
    ApplySingleFactionRestriction(19829, "Horde");
    
    -- ZG paladin/shaman items
    ApplySingleFactionRestriction(20264, "Alliance");
    ApplySingleFactionRestriction(20265, "Alliance");
    ApplySingleFactionRestriction(20266, "Alliance");
    ApplySingleFactionRestriction(20257, "Horde");
    ApplySingleFactionRestriction(20260, "Horde");
    ApplySingleFactionRestriction(20262, "Horde");
    
    -- ZG enchants
    ApplySingleFactionRestriction(19783, "Alliance");
    ApplySingleFactionRestriction(19786, "Horde");
    
    -- AQ20 set items
    ApplySingleFactionRestriction(21397, "Alliance");
    ApplySingleFactionRestriction(21396, "Alliance");
    ApplySingleFactionRestriction(21395, "Alliance");
    ApplySingleFactionRestriction(21400, "Horde");
    ApplySingleFactionRestriction(21399, "Horde");
    ApplySingleFactionRestriction(21398, "Horde");
    
    -- AQ20 books
    ApplySingleFactionRestriction(21288, "Alliance");
    ApplySingleFactionRestriction(21289, "Alliance");
    ApplySingleFactionRestriction(21290, "Alliance");
    ApplySingleFactionRestriction(21291, "Horde");
    ApplySingleFactionRestriction(21292, "Horde");
    ApplySingleFactionRestriction(21293, "Horde");
    
    -- AQ20 equipment
    ApplySingleFactionRestriction(21453, "Alliance");
    ApplySingleFactionRestriction(21486, "Alliance");
    ApplySingleFactionRestriction(21803, "Alliance");
    ApplySingleFactionRestriction(21454, "Horde");
    ApplySingleFactionRestriction(21487, "Horde");
    ApplySingleFactionRestriction(21804, "Horde");
    
    -- AQ40 set items
    ApplySingleFactionRestriction(21387, "Alliance");
    ApplySingleFactionRestriction(21391, "Alliance");
    ApplySingleFactionRestriction(21389, "Alliance");
    ApplySingleFactionRestriction(21390, "Alliance");
    ApplySingleFactionRestriction(21388, "Alliance");
    ApplySingleFactionRestriction(21372, "Horde");
    ApplySingleFactionRestriction(21376, "Horde");
    ApplySingleFactionRestriction(21374, "Horde");
    ApplySingleFactionRestriction(21375, "Horde");
    ApplySingleFactionRestriction(21373, "Horde");
    
    -- AQ40 gloves
    ApplySingleFactionRestriction(21889, "Alliance");
    ApplySingleFactionRestriction(21890, "Horde");
        
    -- AQ40 legs
    ApplySingleFactionRestriction(21667, "Alliance");
    ApplySingleFactionRestriction(15516, "Horde");
    
    -- AQ40 boots
    ApplySingleFactionRestriction(21704, "Alliance");
    ApplySingleFactionRestriction(21705, "Horde");
    
    -- Naxx40 set items
    ApplySingleFactionRestriction(22428, "Alliance");
    ApplySingleFactionRestriction(22429, "Alliance");
    ApplySingleFactionRestriction(22425, "Alliance");
    ApplySingleFactionRestriction(22424, "Alliance");
    ApplySingleFactionRestriction(22426, "Alliance");
    ApplySingleFactionRestriction(22431, "Alliance");
    ApplySingleFactionRestriction(22427, "Alliance");
    ApplySingleFactionRestriction(22430, "Alliance");
    ApplySingleFactionRestriction(23066, "Alliance");
    ApplySingleFactionRestriction(22466, "Horde");
    ApplySingleFactionRestriction(22467, "Horde");
    ApplySingleFactionRestriction(22464, "Horde");
    ApplySingleFactionRestriction(22471, "Horde");
    ApplySingleFactionRestriction(22469, "Horde");
    ApplySingleFactionRestriction(22470, "Horde");
    ApplySingleFactionRestriction(22465, "Horde");
    ApplySingleFactionRestriction(22468, "Horde");
    ApplySingleFactionRestriction(23065, "Horde");
    
    -- Naxx40 rings
    ApplySingleFactionRestriction(23066, "Alliance");
    ApplySingleFactionRestriction(23065, "Horde");
    
    -- Naxx40 librams/totems
    ApplySingleFactionRestriction(23006, "Alliance");
    ApplySingleFactionRestriction(23005, "Horde");
    
    -- Naxx40 trash drops
    ApplySingleFactionRestriction(23666, "Alliance");
    ApplySingleFactionRestriction(23667, "Alliance");
    ApplySingleFactionRestriction(23668, "Alliance");
    ApplySingleFactionRestriction(23663, "Horde");
    ApplySingleFactionRestriction(23664, "Horde");
    ApplySingleFactionRestriction(23665, "Horde");
end

-- Season of Discovery item updates
do
    local upgrades = {
        -- Azuregos
        [19131] = 228384, -- Snowblind Shoes
        [18545] = 228345, -- Leggings of Arcane Supremacy
        [19132] = 228385, -- Crystal Adorned Crown
        [18547] = 228340, -- Unmelting Ice Girdle
        [18208] = 228389, -- Drape of Benediction
        [18541] = 228383, -- Puissant Cape
        [19130] = 228381, -- Cold Snap
        [17070] = 228382, -- Fang of the Mystics
        [18202] = 228349, -- Eskhandar's Left Claw
        [18542] = 228347, -- Typhoon
        
        
        -- Kazzak
        [19133] = 228352, -- Fel Infused Leggings
        [19135] = 228357, -- Blacklight Bracer
        [19134] = 228355, -- Flayed Doomguard Belt
        [18544] = 228351, -- Doomhide Gauntlets
        [18546] = 228353, -- Infernal Headcage
        [18543] = 228359, -- Ring of Entropy
        [17111] = 228354, -- Blazefury Medallion
        [18204] = 228360, -- Eskhandar's Pelt
        [17113] = 228356, -- Amberseal Keeper
        [17112] = 228397, -- Empyrean Demolisher
        
        
        -- Onyxia
        [17064] = 228298, -- Shard of the Scale
        [18205] = 228759, -- Eskhandar's Collar
        [17067] = 228955, -- Ancient Cornerstone Grimoire
        [17966] = 228992, -- Onyxia Hide Backpack
        [18404] = 228685, -- Onyxia Tooth Pendant
        [18403] = 228687, -- Dragonslayer's Signet
        [18406] = 228686, -- Onyxia Blood Talisman
        
        
        -- Molten Core
        [16837] = 226613, -- Earthfury Boots
        [19145] = 228239, -- Robe of Volatile Power
        [18872] = 228244, -- Manastorm Leggings
        [18875] = 228245, -- Salamander Scale Pants
        [19146] = 228246, -- Wristguards of Stability
        [18870] = 228285, -- Helm of the Lifegiver
        [18861] = 228240, -- Flamewaker Legplates
        [17109] = 228247, -- Choker of Enlightenment
        [19147] = 228243, -- Ring of Spell Power
        [18879] = 228242, -- Heavy Dark Iron Ring
        [18878] = 228263, -- Sorcerous Dagger
        [17077] = 228262, -- Crimson Shocker
        [16843] = 226614, -- Earthfury Legguards
        [19136] = 228256, -- Mana Igniting Cord
        [18823] = 228257, -- Aged Core Leather Gloves
        [19144] = 228253, -- Sabatons of the Flamewalker
        [18829] = 228258, -- Deep Earth Spaulders
        [18824] = 228254, -- Magma Tempered Boots
        [19143] = 228260, -- Flameguard Gauntlets
        [18820] = 228255, -- Talisman of Ephemeral Power
        [18821] = 228261, -- Quick Strike Ring
        [17065] = 228249, -- Medallion of Steadfast Might
        [19142] = 228259, -- Fire Runed Grimoire
        [18203] = 228350, -- Eskhandar's Right Claw
        [18822] = 228229, -- Obsidian Edged Blade
        [17073] = 228248, -- Earthshaker
        [17069] = 228252, -- Striker's Mark
        [16839] = 226615, -- Earthfury Gauntlets
        [16842] = 226612, -- Earthfury Helmet
        [17105] = 228264, -- Aurastone Hammer
        [17071] = 228267, -- Gutgore Ripper
        [18832] = 228265, -- Brutality Blade
        [17066] = 228266, -- Drillborer Disk
        [16844] = 226611, -- Earthfury Epaulets
        [17110] = 228268, -- Seal of the Archmagus
        [16841] = 226617, -- Earthfury Vestments
        [17103] = 228269, -- Azuresong Mageblade
        [18842] = 228271, -- Staff of Dominance
        [17072] = 228270, -- Blastershot Launcher
        [17074] = 228272, -- Shadowstrike
        [18809] = 228282, -- Sash of Whispered Secrets
        [18808] = 228281, -- Gloves of the Hypnotic Flame
        [18810] = 228283, -- Wild Growth Spaulders
        [19139] = 228279, -- Fireguard Shoulders
        [18812] = 228284, -- Wristguards of True Flight
        [18806] = 228275, -- Core Forged Greaves
        [18811] = 228280, -- Fireproof Cloak
        [19140] = 228274, -- Cauterizing Band
        [18805] = 228277, -- Core Hound Tooth
        [18803] = 228278, -- Hyperthermically Insulated Lava Dredger
        [17204] = 227728, -- Eye of Sulfuras
        [18817] = 228291, -- Crown of Destruction
        [19137] = 228295, -- Onslaught Girdle
        [18814] = 228289, -- Choker of the Fire Lord
        [19138] = 228287, -- Band of Sulfuras
        [17102] = 228290, -- Cloak of the Shrouded Mists
        [17107] = 228292, -- Dragon's Blood Cape
        [17063] = 228286, -- Band of Accuria
        [17082] = 228297, -- Shard of the Flame
        [18815] = 228293, -- Essence of the Pure Flame
        [17106] = 228294, -- Malistar's Defender
        [18816] = 228296, -- Perdition's Blade
        [17104] = 228299, -- Spinal Reaper
        [17076] = 228288, -- Bonereaver's Edge
        [17182] = 227683, -- Sulfuras, Hand of Ragnaros
        
        [18608] = 228335, -- Benediction
        [18609] = 228336, -- Anathema
        [18713] = 228334, -- Rhok'delar, Longbow of the Ancient Keepers
        [18715] = 228332, -- Lok'delar, Stave of the Ancient Keepers
        
        [17223] = 228273, -- Thunderstrike
        
        [18292] = 228304, -- Schematic: Core Marksman Rifle | Schematic: Fiery Core Sharpshooter Rifle
        
        
        -- Blackwing Lair
        [19348] = 230248, -- Red Dragonscale Protector
        [19349] = 230802, -- Elementium Reinforced Bulwark
        [19350] = 230253, -- Heartstriker
        [19354] = 232357, -- Draconic Avenger
        [19361] = 230801, -- Ashjre'thul, Crossbow of Smiting
        [19362] = 230845, -- Doom's Edge
        [19366] = 230841, -- Master Dragonslayer's Orb
        [19367] = 230737, -- Dragon's Touch
        [19368] = 230726, -- Dragonbreath Hand Cannon
        [19369] = 230239, -- Gloves of Rapid Evolution
        [19370] = 230240, -- Mantle of the Blackwing Cabal
        [19371] = 230245, -- Pendant of the Fallen Dragon
        [19372] = 230246, -- Helm of Endless Rage
        [19373] = 230251, -- Black Brood Pauldrons
        [19374] = 230252, -- Bracers of Arcane Accuracy
        [19375] = 230812, -- Mish'undare, Circlet of the Mind Flayer
        [19376] = 230808, -- Archimtiros' Ring of Reckoning
        [19377] = 231803, -- Prestor's Talisman of Connivery
        [19378] = 230804, -- Cloak of the Brood Lord
        [19379] = 230810, -- Neltharion's Tear
        [19380] = 230806, -- Therazane's Link
        [19381] = 230805, -- Boots of the Shadow Flame
        [19382] = 230811, -- Pure Elementium Band
        [19383] = 230840, -- Master Dragonslayer's Medallion
        [19384] = 230839, -- Master Dragonslayer's Ring
        [19385] = 230746, -- Empowered Leggings
        [19386] = 230744, -- Elementium Threaded Cloak
        [19387] = 230741, -- Chromatic Boots
        [19388] = 230739, -- Angelista's Grasp
        [19389] = 230740, -- Taut Dragonhide Shoulderpads
        [19390] = 230742, -- Taut Dragonhide Gloves
        [19391] = 230743, -- Shimmering Geta
        [19392] = 230745, -- Girdle of the Fallen Crusader
        [19393] = 230800, -- Primalist's Linked Waistguard
        [19394] = 230256, -- Drake Talon Pauldrons
        [19395] = 230269, -- Rejuvenating Gem
        [19396] = 230255, -- Taut Dragonhide Belt
        [19397] = 230257, -- Ring of Blackrock
        [19398] = 230277, -- Cloak of Firemaw
        [19399] = 230274, -- Black Ash Robe
        [19400] = 230275, -- Firemaw's Clutch
        [19401] = 230279, -- Primalist's Linked Legguards
        [19402] = 230278, -- Legguards of the Fallen Crusader
        [19403] = 230281, -- Band of Forced Concentration
        [19405] = 230725, -- Malfurion's Blessed Bulwark
        [19406] = 230282, -- Drake Fang Talisman
        [19407] = 230723, -- Ebony Flame Gloves
        [19430] = 230733, -- Shroud of Pure Thought
        [19431] = 230736, -- Styleen's Impeding Scarab
        [19432] = 230734, -- Circle of Applied Force
        [19433] = 230735, -- Emberweave Leggings
        [19434] = 230846, -- Band of Dark Dominion
        [19435] = 230847, -- Essence Gatherer
        [19436] = 230842, -- Cloak of Draconic Might
        [19437] = 230843, -- Boots of Pure Thought
        [19438] = 230849, -- Ringo's Blizzard Boots
        [19439] = 230848, -- Interlaced Shadow Jerkin
        
        [19336] = 230237, -- Arcane Infused Gem
        [19337] = 230238, -- The Black Book
        [19339] = 230243, -- Mind Quickening Gem
        [19340] = 230244, -- Rune of Metamorphosis | Shapeshifter's Sigil
        [19341] = 230249, -- Lifegiving Gem
        [19342] = 230250, -- Venomous Totem
        [19343] = 230272, -- Scrolls of Blinding Light
        [19344] = 230273, -- Natural Alignment Crystal
        [19345] = 230280, -- Aegis of Preservation
        
        [19334] = 230242, -- The Untamed Blade
        [19335] = 230241, -- Spineshatter
        [19346] = 230247, -- Dragonfang Blade
        [19347] = 230794, -- Claw of Chromaggus
        [19351] = 230254, -- Maladath, Runed Blade of the Black Flight
        [19352] = 230747, -- Chromatically Tempered Sword
        [19353] = 230271, -- Drake Talon Cleaver
        [19355] = 230270, -- Shadow Wing Focus Staff
        [19356] = 230813, -- Staff of the Shadow Flame
        [19357] = 230738, -- Herald of Woe
        [19358] = 230844, -- Draconic Maul
        [19360] = 230838, -- Lok'amir il Romathis
        [19363] = 230837, -- Crul'shorukh, Edge of Chaos
        [19364] = 230818, -- Ashkandi, Greatsword of the Brotherhood
        [19365] = 230276, -- Claw of the Black Drake
        
        
        -- Zul'Gurub
        [19822] = 231353, -- Zandalar Vindicator's Breastplate
        [19823] = 231352, -- Zandalar Vindicator's Belt
        [19824] = 231351, -- Zandalar Vindicator's Armguards
        [19825] = 231329, -- Zandalar Freethinker's Breastplate
        [19826] = 231330, -- Zandalar Freethinker's Belt
        [19827] = 231331, -- Zandalar Freethinker's Armguards
        [19828] = 231341, -- Zandalar Augur's Hauberk
        [19829] = 231342, -- Zandalar Augur's Belt
        [19830] = 231343, -- Zandalar Augur's Bracers
        [19831] = 231321, -- Zandalar Predator's Mantle
        [19832] = 231322, -- Zandalar Predator's Belt
        [19833] = 231323, -- Zandalar Predator's Bracers
        [19834] = 231337, -- Zandalar Madcap's Tunic
        [19835] = 231338, -- Zandalar Madcap's Mantle
        [19836] = 231339, -- Zandalar Madcap's Bracers
        [19838] = 231317, -- Zandalar Haruspex's Tunic
        [19839] = 231318, -- Zandalar Haruspex's Belt
        [19840] = 231319, -- Zandalar Haruspex's Bracers
        [19841] = 231333, -- Zandalar Confessor's Mantle
        [19842] = 231334, -- Zandalar Confessor's Bindings
        [19843] = 231335, -- Zandalar Confessor's Wraps
        [19845] = 231325, -- Zandalar Illusionist's Mantle
        [19846] = 231326, -- Zandalar Illusionist's Wraps
        [20034] = 231327, -- Zandalar Illusionist's Robe
        [19848] = 231347, -- Zandalar Demoniac's Wraps
        [19849] = 231349, -- Zandalar Demoniac's Mantle
        [20033] = 231348, -- Zandalar Demoniac's Robe
        
        [19855] = 231299, -- Bloodsoaked Legplates
        [19856] = 231307, -- The Eye of Hakkar
        [19857] = 231300, -- Cloak of Consumption
        [19862] = 231289, -- Aegis of the Blood God
        [19863] = 231000, -- Primalist's Seal
        [19869] = 230995, -- Blooddrenched Grips
        [19870] = 230998, -- Hakkari Loa Cloak
        [19871] = 230922, -- Talisman of Protection
        [19873] = 230999, -- Overlord's Crimson Band
        [19875] = 231007, -- Bloodstained Coif
        [19876] = 231306, -- Soul Corrupter's Necklace
        [19877] = 230994, -- Animist's Leggings
        [19878] = 230996, -- Bloodsoaked Pauldrons
        [19885] = 231003, -- Jin'do's Evil Eye
        [19886] = 231013, -- The Hexxer's Cover
        [19887] = 231008, -- Bloodstained Legplates
        [19888] = 231012, -- Overlord's Embrace
        [19889] = 231009, -- Blooddrenched Leggings
        [19891] = 231005, -- Jin'do's Bag of Whammies
        [19892] = 231006, -- Animist's Boots
        [19893] = 231001, -- Zanzil's Seal
        [19894] = 231010, -- Bloodsoaked Gauntlets
        [19895] = 230997, -- Bloodtinged Kilt
        [19897] = 230923, -- Betrayer's Boots
        [19898] = 230929, -- Seal of Jin
        [19899] = 230927, -- Ritualistic Legguards
        [19904] = 230864, -- Runed Bloodstained Hauberk
        [19905] = 230867, -- Zanzil's Band
        [19906] = 230866, -- Blooddrenched Footpads
        [19907] = 232311, -- Zulian Tigerhide Cloak
        [19912] = 230943, -- Overlord's Onyx Band
        [19913] = 230942, -- Bloodsoaked Greaves
        [19914] = 230944, -- Panther Hide Sack
        [19915] = 232299, -- Zulian Defender
        [19919] = 230919, -- Bloodstained Greaves
        [19920] = 230915, -- Primalist's Band
        [19922] = 230941, -- Arlokk's Hoodoo Stick
        [19923] = 230913, -- Jeklik's Opaline Talisman
        [19925] = 230921, -- Band of Jin
        [19928] = 230912, -- Animist's Spaulders
        [19929] = 231011, -- Bloodtinged Gloves
        [19930] = 230920, -- Mar'li's Eye
        [19939] = 231513, -- Gri'lek's Blood
        [19940] = 231514, -- Renataki's Tooth
        [19941] = 231515, -- Wushoolay's Mane
        [19942] = 231516, -- Hazza'rah's Dream Thread
        [19945] = 231014, -- Lizardscale Eyepatch
        [19947] = 231271, -- Nat Pagle's Broken Reel
        [20032] = 230917, -- Flowing Ritual Robes
        [20257] = 231305, -- Seafury Gauntlets
        [20260] = 230928, -- Seafury Leggings
        [20262] = 230916, -- Seafury Boots
        [20264] = 231303, -- Peacekeeper Gauntlets
        [20265] = 230914, -- Peacekeeper Boots
        [20266] = 230926, -- Peacekeeper Leggings
        [22637] = 231512, -- Primal Hakkari Idol
        [22714] = 230861, -- Sacrificial Gauntlets
        [22715] = 230859, -- Gloves of the Tormented
        [22716] = 230856, -- Belt of Untapped Power
        [22718] = 230857, -- Blooddrenched Mask
        [22720] = 230862, -- Zulian Headdress
        [22721] = 230854, -- Band of Servitude
        [22722] = 230855, -- Seal of the Gurubashi Berserker
        
        [19852] = 231293, -- Ancient Hakkari Manslayer
        [19853] = 231302, -- Gurubashi Dwarf Destroyer
        [19854] = 231315, -- Zin'rokh, Destroyer of Worlds
        [19859] = 231301, -- Fang of the Faceless
        [19861] = 231308, -- Touch of Chaos
        [19864] = 231296, -- Bloodcaller
        [19865] = 231309, -- Warblade of the Hakkari
        [19866] = 230992, -- Warblade of the Hakkari
        [19867] = 230989, -- Bloodlord's Defender
        [19874] = 230991, -- Halberd of Smiting
        [19884] = 231004, -- Jin'do's Judgement
        [19890] = 231002, -- Jin'do's Hexxer
        [19896] = 230925, -- Thekal's Grasp
        [19900] = 230868, -- Zulian Stone Axe
        [19901] = 230930, -- Zulian Slicer
        [19903] = 230865, -- Fang of Venoxis
        [19909] = 230939, -- Will of Arlokk
        [19910] = 230934, -- Arlokk's Grasp
        [19918] = 230911, -- Jeklik's Crusher
        [19927] = 230918, -- Mar'li's Touch
        [19944] = 231016, -- Nat Pagle's Fish Terminator
        [19946] = 231272, -- Tigule's Harpoon
        [19961] = 231274, -- Gri'lek's Grinder
        [19962] = 231273, -- Gri'lek's Carver
        [19963] = 231277, -- Pitchfork of Madness
        [19964] = 232309, -- Renataki's Soul Conduit
        [19965] = 231279, -- Wushoolay's Poker
        [19967] = 231276, -- Thoughtblighter
        [19968] = 231275, -- Fiery Retributer | Blazefury Retributer
        [19993] = 231278, -- Hoodoo Hunting Bow
        [20038] = 230993, -- Mandokir's Sting
        [22713] = 230863, -- Zulian Scepter of Rites
        
        
        -- Nightmare Grove
        [20577] = 234170, -- Nightmare Blade
        [20578] = 234172, -- Emerald Dragonfang
        [20579] = 234151, -- Green Dragonskin Cloak
        [20580] = 234152, -- Hammer of Bestial Fury
        [20581] = 234153, -- Staff of Rampant Growth
        [20582] = 234154, -- Trance Stone
        [20599] = 234159, -- Polished Ironwood Crossbow
        [20600] = 234155, -- Malfurion's Signet Ring
        [20615] = 234149, -- Dragonspur Wraps
        [20616] = 234148, -- Dragonbone Wristguards
        [20617] = 234147, -- Ancient Corroded Leggings
        [20618] = 234150, -- Gloves of Delusional Power
        [20619] = 234146, -- Acid Inscribed Greaves
        [20621] = 234156, -- Boots of the Endless Moor
        [20622] = 234158, -- Dragonheart Necklace
        [20623] = 234157, -- Circlet of Restless Dreams
        [20624] = 234160, -- Ring of the Unliving
        [20625] = 234161, -- Belt of the Dark Bog
        [20626] = 234162, -- Black Bark Wristbands
        [20627] = 234163, -- Dark Heart Pants
        [20628] = 234164, -- Deviate Growth Cap
        [20629] = 234166, -- Malignant Footguards
        [20630] = 234165, -- Gauntlets of the Shining Light
        [20631] = 234168, -- Mendicant's Slippers
        [20632] = 234169, -- Mindtear Band
        [20633] = 234171, -- Unnatural Leather Spaulders
        [20634] = 234167, -- Boots of Fright
        [20635] = 234962, -- Jade Inlaid Vestments
        [20636] = 234175, -- Hibernation Crystal
        [20637] = 234174, -- Acid Inscribed Pauldrons
        [20638] = 234173, -- Leggings of the Demented Mind
        [20639] = 234963, -- Strangely Glyphed Legplates
        [20644] = 235049, -- Nightmare Engulfed Object
        
        
        -- AQ10
        [21220] = 235048, -- Head of Ossirian the Unscarred
        [21393] = 233443, -- Signet of Unyielding Strength
        [21394] = 233441, -- Drape of Unyielding Strength
        [21396] = 233428, -- Ring of Eternal Justice
        [21397] = 233427, -- Cape of Eternal Justice
        [21399] = 233437, -- Ring of the Gathering Storm
        [21400] = 233436, -- Cloak of the Gathering Storm
        [21402] = 233422, -- Signet of the Unseen Path
        [21403] = 233420, -- Cloak of the Unseen Path
        [21405] = 233434, -- Band of Veiled Shadows
        [21406] = 233432, -- Cloak of Veiled Shadows
        [21408] = 233419, -- Band of Unending Life
        [21409] = 233418, -- Cloak of Unending Life
        [21411] = 233431, -- Ring of Infinite Wisdom
        [21412] = 233430, -- Shroud of Infinite Wisdom
        [21414] = 233425, -- Band of Vaulted Secrets
        [21415] = 233424, -- Drape of Vaulted Secrets
        [21417] = 233440, -- Ring of Unspoken Names
        [21418] = 233438, -- Shroud of Unspoken Names
        [21453] = 234109, -- Mantle of the Horusath
        [21454] = 234111, -- Runic Stone Shoulders
        [21455] = 234084, -- Southwind Helm
        [21456] = 234113, -- Sandstorm Cloak
        [21457] = 234103, -- Bracers of Brutality
        [21458] = 234105, -- Gauntlets of New Life
        [21460] = 234107, -- Helm of Domination
        [21461] = 234108, -- Leggings of the Black Blizzard
        [21462] = 234106, -- Gloves of Dark Wisdom
        [21463] = 234110, -- Ossirian's Binding
        [21464] = 234114, -- Shackles of the Unscarred
        [21467] = 234077, -- Thick Silithid Chestguard
        [21468] = 234082, -- Mantle of Maz'Nadir
        [21469] = 234081, -- Gauntlets of Southwind
        [21470] = 234079, -- Cloak of the Savior
        [21471] = 234076, -- Talon of Furious Concentration
        [21472] = 234073, -- Dustwind Turban
        [21473] = 234080, -- Eye of Moam
        [21474] = 234078, -- Chitinous Shoulderguards
        [21475] = 234088, -- Legplates of the Destroyer
        [21476] = 234087, -- Obsidian Scaled Leggings
        [21477] = 234083, -- Ring of Fury
        [21479] = 234075, -- Gauntlets of the Immovable
        [21480] = 234102, -- Scaled Silithid Gauntlets
        [21481] = 234098, -- Boots of the Desert Protector
        [21482] = 234099, -- Boots of the Fiery Sands
        [21483] = 234101, -- Ring of the Desert Winds
        [21484] = 234100, -- Helm of Regrowth
        [21485] = 234089, -- Buru's Skull Fragment
        [21486] = 234090, -- Gloves of the Swarm
        [21487] = 234091, -- Slimy Scaled Gauntlets
        [21488] = 234092, -- Fetish of Chitinous Spikes
        [21489] = 234093, -- Quicksand Waders
        [21490] = 234095, -- Slime Kickers
        [21491] = 234094, -- Scaled Bracers of the Gorger
        [21493] = 234068, -- Boots of the Vanguard
        [21494] = 234072, -- Southwind's Grasp
        [21495] = 234071, -- Legplates of the Qiraji Command
        [21496] = 234070, -- Bracers of Qiraji Command
        [21497] = 234069, -- Boots of the Qiraji General
        [21499] = 234062, -- Vestments of the Shifting Sands
        [21500] = 234064, -- Belt of the Inquisition
        [21501] = 234066, -- Toughened Silithid Hide Gloves
        [21502] = 234065, -- Sand Reaver Wristguards
        [21503] = 234063, -- Belt of the Sand Reaver
        [21504] = 234811, -- Charm of the Shifting Sands
        [21505] = 234813, -- Choker of the Shifting Sands
        [21506] = 234814, -- Pendant of the Shifting Sands
        [21507] = 234812, -- Amulet of the Shifting Sands
        [21803] = 234120, -- Helm of the Holy Avenger
        [21804] = 234123, -- Coif of Elemental Fury
        [21809] = 234116, -- Fury of the Forgotten Swarm
        [21810] = 234117, -- Treads of the Wandering Nomad
        [22220] = 234085, -- Plans: Black Grasp of the Destroyer
        
        [21392] = 233442, -- Sickle of Unyielding Strength
        [21395] = 233426, -- Blade of Eternal Justice
        [21398] = 233435, -- Hammer of the Gathering Storm
        [21401] = 233421, -- Scythe of the Unseen Path
        [21404] = 233433, -- Dagger of Veiled Shadows
        [21407] = 233417, -- Mace of Unending Life
        [21410] = 233429, -- Gavel of Infinite Wisdom
        [21413] = 233423, -- Blade of Vaulted Secrets
        [21416] = 233439, -- Kris of Unspoken Names
        [21452] = 234115, -- Staff of the Ruins
        [21459] = 234104, -- Crossbow of Imminent Doom
        [21466] = 234097, -- Stinger of Ayamiss
        [21478] = 234096, -- Bow of Taut Sinew
        [21492] = 234067, -- Manslayer of the Qiraji
        [21498] = 234061, -- Qiraji Sacrificial Dagger
        [21715] = 234112, -- Sand Polished Hammer
        [21800] = 234121, -- Silithid Husked Launcher
        [21801] = 234119, -- Antenna of Invigoration
        [21802] = 234122, -- The Lost Kris of Zedd
        [21806] = 234118, -- Gavel of Qiraji Authority
        
        
        -- AQ40
        -- [20928] = 233370, -- Qiraji Bindings of Command
        -- [20932] = 233369, -- Qiraji Bindings of Dominance
        [21232] = 235046, -- Imperial Qiraji Armaments
        [21237] = 235045, -- Imperial Qiraji Regalia
        [21269] = 234807, -- Blessed Qiraji Bulwark
        [21329] = 233375, -- Conqueror's Crown
        [21330] = 233376, -- Conqueror's Spaulders
        [21331] = 233373, -- Conqueror's Breastplate
        [21332] = 233374, -- Conqueror's Legguards
        [21333] = 233372, -- Conqueror's Greaves
        [21334] = 233380, -- Doomcaller's Robes
        [21335] = 233379, -- Doomcaller's Mantle
        [21336] = 233378, -- Doomcaller's Trousers
        [21337] = 233381, -- Doomcaller's Circlet
        [21338] = 233377, -- Doomcaller's Footwraps
        [21343] = 233402, -- Enigma Robes
        [21344] = 233405, -- Enigma Boots
        [21345] = 233403, -- Enigma Shoulderpads
        [21346] = 233406, -- Enigma Leggings
        [21347] = 233404, -- Enigma Circlet
        [21348] = 233682, -- Tiara of the Oracle | Crown of the Oracle
        [21349] = 233683, -- Footwraps of the Oracle | Slippers of the Oracle
        [21350] = 233681, -- Mantle of the Oracle | Shoulderpads of the Oracle
        [21351] = 233680, -- Vestments of the Oracle | Robes of the Oracle
        [21352] = 233679, -- Trousers of the Oracle | Leggings of the Oracle
        [21353] = 233412, -- Genesis Helm
        [21354] = 233413, -- Genesis Shoulderpads
        [21355] = 233414, -- Genesis Boots
        [21356] = 233416, -- Genesis Trousers
        [21357] = 233415, -- Genesis Vest
        [21359] = 233391, -- Deathdealer's Boots
        [21360] = 233388, -- Deathdealer's Helm
        [21361] = 233387, -- Deathdealer's Spaulders
        [21362] = 233390, -- Deathdealer's Leggings
        [21364] = 233389, -- Deathdealer's Vest
        [21365] = 233407, -- Striker's Footguards
        [21366] = 233410, -- Striker's Diadem
        [21367] = 233409, -- Striker's Pauldrons
        [21368] = 233408, -- Striker's Leggings
        [21370] = 233411, -- Striker's Hauberk
        [21372] = 233705, -- Stormcaller's Diadem | Stormcaller's Headdress
        [21373] = 233706, -- Stormcaller's Footguards | Stormcaller's Greaves
        [21374] = 233704, -- Stormcaller's Hauberk | Stormcaller's Embrace
        [21375] = 233708, -- Stormcaller's Leggings | Stormcaller's Mail Leggings
        [21376] = 233707, -- Stormcaller's Pauldrons | Stormcaller's Epaulets
        [21387] = 233398, -- Avenger's Crown
        [21388] = 233399, -- Avenger's Greaves
        [21389] = 233397, -- Avenger's Breastplate
        [21390] = 233400, -- Avenger's Legguards
        [21391] = 233401, -- Avenger's Pauldrons
        [21579] = 233639, -- Vanquished Tentacle of C'Thun
        [21581] = 233637, -- Gauntlets of Annihilation
        [21582] = 233632, -- Grasp of the Old God
        [21583] = 233641, -- Cloak of Clarity
        [21585] = 233631, -- Dark Storm Gauntlets
        [21586] = 233635, -- Belt of Never-ending Agony
        [21596] = 233638, -- Ring of the Godslayer
        [21597] = 233616, -- Royal Scepter of Vek'lor
        [21598] = 233614, -- Royal Qiraji Belt
        [21599] = 233613, -- Vek'lor's Gloves of Devastation
        [21600] = 233611, -- Boots of Epiphany
        [21601] = 233615, -- Ring of Emperor Vek'lor
        [21602] = 233612, -- Qiraji Execution Bracers
        [21604] = 233617, -- Bracelets of Royal Redemption
        [21605] = 233618, -- Gloves of the Hidden Temple
        [21606] = 233623, -- Belt of the Fallen Emperor
        [21607] = 233622, -- Grasp of the Fallen Emperor
        [21608] = 233620, -- Amulet of Vek'nilash
        [21609] = 233619, -- Regenerating Belt of Vek'nilash
        [21610] = 233629, -- Wormscale Blocker
        [21611] = 233625, -- Burrower Bracers
        [21615] = 233624, -- Don Rigoberto's Lost Hat
        [21617] = 233608, -- Wasphide Gauntlets
        [21618] = 233610, -- Hive Defiler Wristguards
        [21619] = 233607, -- Gloves of the Messiah
        [21620] = 233609, -- Ring of the Martyr
        [21621] = 233606, -- Cloak of the Golden Hive
        [21623] = 233603, -- Gauntlets of the Righteous Champion
        [21624] = 233604, -- Gauntlets of Kalimdor
        [21625] = 233601, -- Scarab Brooch
        [21626] = 233598, -- Slime-coated Leggings
        [21627] = 233588, -- Cloak of Untold Secrets
        [21639] = 233593, -- Pauldrons of the Unrelenting
        [21645] = 233590, -- Hive Tunneler's Boots
        [21647] = 233589, -- Fetish of the Sand Reaver
        [21648] = 233573, -- Recomposed Boots
        [21651] = 233595, -- Scaled Sand Reaver Leggings
        [21652] = 233591, -- Silithid Carapace Chestguard
        [21663] = 233594, -- Robes of the Guardian Saint
        [21664] = 233587, -- Barbed Choker
        [21665] = 233592, -- Mantle of Wicked Revenge
        [21666] = 233581, -- Sartura's Might
        [21667] = 233583, -- Legplates of Blazing Light
        [21668] = 233584, -- Scaled Leggings of Qiraji Fury
        [21669] = 233578, -- Creeping Vine Helm
        [21670] = 233580, -- Badge of the Swarmguard
        [21671] = 233575, -- Robes of the Battleguard
        [21672] = 233579, -- Gloves of Enforcement
        [21674] = 233582, -- Gauntlets of Steadfast Determination
        [21675] = 233577, -- Thick Qirajihide Belt
        [21676] = 233574, -- Leggings of the Festering Swarm
        [21677] = 233600, -- Ring of the Qiraji Fury
        [21678] = 233572, -- Necklace of Purity
        [21680] = 233568, -- Vest of Swift Execution
        [21681] = 233569, -- Ring of the Devoured
        [21682] = 233564, -- Bile-Covered Gauntlets
        [21683] = 233567, -- Mantle of the Desert Crusade
        [21684] = 233566, -- Mantle of the Desert's Fury
        [21685] = 233570, -- Petrified Scarab
        [21686] = 233563, -- Mantle of Phrenic Power
        [21687] = 233565, -- Ukko's Ring of Darkness
        [21688] = 233561, -- Boots of the Fallen Hero
        [21689] = 233559, -- Gloves of Ebru
        [21690] = 233562, -- Angelista's Charm
        [21691] = 233560, -- Ooze-ridden Gauntlets
        [21692] = 233523, -- Triad Girdle
        [21693] = 233522, -- Guise of the Devourer
        [21694] = 233521, -- Ternary Mantle
        [21695] = 233524, -- Angelista's Touch
        [21696] = 233520, -- Robes of the Triumvirate
        [21697] = 233519, -- Cape of the Trinity
        [21698] = 233505, -- Leggings of Immersion
        [21699] = 233496, -- Barrage Shoulders
        [21700] = 233503, -- Pendant of the Qiraji Guardian
        [21701] = 233504, -- Cloak of Concentrated Hatred
        [21702] = 233502, -- Amulet of Foul Warding
        [21704] = 233517, -- Boots of the Redeemed Prophecy
        [21705] = 233518, -- Boots of the Fallen Prophet
        [21706] = 233514, -- Boots of the Unwavering Will
        [21707] = 233507, -- Ring of Swarming Thought
        [21708] = 233506, -- Beetle Scaled Wristguards
        [21709] = 234803, -- Ring of the Fallen God
        [21710] = 234802, -- Cloak of the Fallen God
        [21712] = 234801, -- Amulet of the Fallen God
        [21814] = 233516, -- Breastplate of Annihilation
        [21836] = 233648, -- Ritssyn's Ring of Chaos
        [21838] = 233644, -- Garb of Royal Ascension
        [21888] = 233645, -- Gloves of the Immortal
        [21889] = 233646, -- Gloves of the Redeemed Prophecy
        [21890] = 235047, -- Gloves of the Fallen Prophet
        [21891] = 233649, -- Shard of the Fallen Star
        [22222] = 235039, -- Plans: Thick Obsidian Breastplate
        [22396] = 233597, -- Totem of Life
        [22399] = 233602, -- Idol of Health
        [22730] = 233633, -- Eyestalk Waist Cord
        [22731] = 233630, -- Cloak of the Devoured
        [22732] = 233642, -- Mark of C'Thun
        [23558] = 233628, -- The Burrower's Shell
        [23570] = 233627, -- Jom Gabbar
        [22402] = 233596, -- Libram of Grace | Libram of Purification
        
        [21126] = 233634, -- Death's Sting
        [21128] = 233509, -- Staff of the Qiraji Prophets
        [21134] = 233640, -- Dark Edge of Insanity
        [21242] = 234804, -- Blessed Qiraji War Axe
        [21244] = 234806, -- Blessed Qiraji Pugio
        [21268] = 234810, -- Blessed Qiraji War Hammer
        [21272] = 234805, -- Blessed Qiraji Musket
        [21273] = 234808, -- Blessed Qiraji Acolyte Staff
        [21275] = 234809, -- Blessed Qiraji Augur Staff
        [21603] = 233571, -- Wand of Qiraji Nobility
        [21616] = 233605, -- Huhuran's Stinger
        [21622] = 233599, -- Sharpened Silithid Femur
        [21650] = 233585, -- Ancient Qiraji Ripper
        [21673] = 233576, -- Silithid Claw
        [21679] = 233621, -- Kalimdor's Revenge
        [21703] = 233515, -- Hammer of Ji'zhi
        [21837] = 233643, -- Anubisath Warhammer
        [21839] = 233636, -- Scepter of the False Prophet
        [21856] = 233647, -- Neretzek, The Blood Drinker
        [23557] = 233626, -- Larvae of the Great Worm
        [21635] = 233586, -- Barb of the Sand Reaver | Jaw of the Sand Reaver
        
        
        -- Naxxramas
        [22520] = 236350, -- The Phylactery of Kel'Thuzad
        [22682] = 236656, -- Frozen Rune
        [22798] = 236340, -- Might of Menethil
        [22799] = 236346, -- Soulseeker
        [22800] = 236284, -- Brimstone Staff
        [22801] = 236305, -- Spire of Twilight
        [22802] = 236343, -- Kingsfall
        [22803] = 236292, -- Midnight Haze
        [22804] = 236269, -- Maexxna's Fang
        [22806] = 236263, -- Widow's Remorse
        [22807] = 236265, -- Wraith Blade
        [22808] = 236306, -- The Castigator
        [22809] = 236321, -- Maul of the Redeemed Crusader
        [22810] = 236293, -- Toxin Injector
        [22811] = 236322, -- Soulstring
        [22812] = 236344, -- Nerubian Slavemaker
        [22813] = 236299, -- Claymore of Unholy Might
        [22815] = 236287, -- Severance
        [22816] = 236270, -- Hatchet of Sundered Bone
        [22818] = 236288, -- The Plague Bearer
        [22819] = 236347, -- Shield of Condemnation
        [22820] = 236290, -- Wand of Fates
        [22821] = 236349, -- Doomfinger
        [22935] = 236256, -- Touch of Frost
        [22936] = 236255, -- Wristguards of Vengeance
        [22937] = 236257, -- Gem of Nerubis
        [22938] = 236258, -- Cryptfiend Silk Cloak
        [22939] = 236259, -- Band of Unanswered Prayers
        [22940] = 236260, -- Icebane Pauldrons
        [22941] = 236262, -- Polar Shoulder Pads
        [22942] = 236264, -- The Widow's Embrace
        [22943] = 236261, -- Malice Stone Pendant
        [22947] = 236266, -- Pendant of Forgotten Names
        [22954] = 236268, -- Kiss of the Spider
        [22960] = 236289, -- Cloak of Suturing
        [22961] = 236291, -- Band of Reanimation
        [22967] = 236294, -- Icy Scale Spaulders
        [22968] = 236295, -- Glacial Mantle
        [22981] = 236300, -- Gluth's Missing Collar
        [22983] = 236298, -- Rime Covered Mantle
        [22988] = 236297, -- The End of Dreams
        [22994] = 236301, -- Digested Hand of Power
        [23000] = 236304, -- Plated Abomination Ribcage
        [23001] = 236302, -- Eye of Diminution
        [23005] = 236276, -- Totem of Flowing Water
        [23006] = 236271, -- Libram of Light
        [23009] = 236310, -- Wand of the Whispering Dead
        [23014] = 236312, -- Iblis, Blade of the Fallen Seraph
        [23017] = 236307, -- Veil of Eclipse
        [23018] = 236311, -- Signet of the Fallen Defender
        [23019] = 237275, -- Icebane Helmet
        [23020] = 236315, -- Polar Helmet
        [23021] = 236313, -- The Soul Harvester's Bindings
        [23023] = 236316, -- Sadist's Collar
        [23025] = 236318, -- Seal of the Damned
        [23027] = 236320, -- Warmth of Forgiveness
        [23028] = 236274, -- Hailstone Band
        [23029] = 236275, -- Noth's Frigid Heart
        [23030] = 236272, -- Cloak of the Scourge
        [23031] = 236273, -- Band of the Inevitable
        [23032] = 236278, -- Glacial Headdress
        [23033] = 236281, -- Icy Scale Coif
        [23035] = 236279, -- Preceptor's Hat
        [23036] = 236277, -- Necklace of Necropsy
        [23037] = 236283, -- Ring of Spiritual Fervor
        [23038] = 236286, -- Band of Unnatural Forces
        [23039] = 236285, -- The Eye of Nerub
        [23040] = 236337, -- Glyph of Deflection
        [23041] = 236334, -- Slayer's Crest
        [23042] = 236282, -- Loatheb's Reflection
        [23043] = 236336, -- The Face of Death
        [23044] = 236219, -- Harbinger of Doom
        [23045] = 236333, -- Shroud of Dominion
        [23046] = 236331, -- The Restrained Essence of Sapphiron
        [23047] = 236329, -- Eye of the Dead
        [23048] = 236330, -- Sapphiron's Right Eye
        [23049] = 236328, -- Sapphiron's Left Eye
        [23050] = 236327, -- Cloak of the Necropolis
        [23053] = 236342, -- Stormrage's Talisman of Seething
        [23054] = 236339, -- Gressil, Dawn of Ruin
        [23055] = 237773, -- Word of Thawing
        [23056] = 236348, -- Hammer of the Twisting Nether
        [23057] = 236345, -- Gem of Trapped Innocents
        [23068] = 236280, -- Legplates of Carnage
        [23069] = 236220, -- Necro-Knight's Garb
        [23070] = 236303, -- Leggings of Polarity
        [23071] = 236319, -- Leggings of Apocalypse
        [23073] = 236314, -- Boots of Displacement
        [23075] = 236296, -- Death's Bargain
        [23206] = 236352, -- Mark of the Champion
        [23207] = 236351, -- Mark of the Champion
        [23219] = 236309, -- Girdle of the Mentor
        [23220] = 236267, -- Crystal Webbed Robe
        [23221] = 236221, -- Misplaced Servo Arm
        [23226] = 236222, -- Ghoul Skin Tunic
        [23237] = 236223, -- Ring of the Eternal Flame
        [23238] = 236224, -- Stygian Buckler
        [23242] = 236338, -- Claw of the Frost Wyrm
        [23545] = 236324, -- Power of the Scourge
        [23547] = 236323, -- Resilience of the Scourge
        [23548] = 236326, -- Might of the Scourge
        [23549] = 236325, -- Fortitude of the Scourge
        [23577] = 236341, -- The Hungering Cold
        [23663] = 236225, -- Girdle of Elemental Fury
        [23664] = 236226, -- Pauldrons of Elemental Fury
        [23665] = 236230, -- Leggings of Elemental Fury
        [23666] = 236227, -- Belt of the Grand Crusader
        [23667] = 236228, -- Spaulders of the Grand Crusader
        [23668] = 236229, -- Girdle of the Grand Crusader
        
        
        -- Scarlet Enclave
        [22691] = 239301, -- Corrupted Ashbringer
    };
    
    local IntendedItems = LootReserve.Data.IntendedItems;
    if IS_SOD then
        for eraItem, sodItem in pairs(upgrades) do
            IntendedItems[eraItem] = sodItem;
        end
    else
        for eraItem, sodItem in pairs(upgrades) do
            IntendedItems[sodItem] = eraItem;
        end
    end
end

--@debug@
if CHECK_FACTION_CONVERTED_ITEMS then
    ConcatenateIf(allianceItems, true, hordeItems);
    local allItems = allianceItems;
    
    function LootReserve:CheckFactionConvertedItems()
        LootReserve:debug("Checking " .. #hordeItems .. " items...")
        local count = 0;
        LootReserve.ItemCache:OnCache(allItems, function()
            for i, itemID in ipairs(hordeItems) do
                local alliance = LootReserve.ItemCache(allianceItems[i]);
                local horde    = LootReserve.ItemCache(itemID);
                if alliance == horde then
                    LootReserve:debug(alliance:GetLink(), horde:GetLink());
                else
                    if alliance:Exists() and horde:Exists() then
                        count = count + 1;
                        for funcName, compare in pairs({
                            GetName          = false,
                            GetType          = true,
                            GetSubType       = true,
                            GetQuality       = true,
                            GetLevel         = true,
                            GetEquipLocation = true,
                            GetSkillRequired = true,
                        }) do
                            if compare and alliance[funcName](alliance) ~= horde[funcName](horde) then
                                LootReserve:debug(alliance:GetLink(), horde:GetLink());
                                break;
                            end
                        end
                    end
                end
            end
            LootReserve:debug("Done checking " .. count .. " existing items.")
        end);
    end
end
--@end-debug@

local tokenMap = {
    -- Barrow Deeps
    
    -- Quel'Shalla, the Perfect Darkness
    [269027] = {276786},
    
    
    -- Hyjal Summit
    
    -- Taldramir, the Whispering Wood
    [266151] = {266152, 266153},
    
    
    -- Forever T1
    
    -- helm
    [279033] = {280904, 280910, 280963, 280951, 280957, 280887},
    [279032] = {280936, 280930, 280937, 280877, 280924, 280918},
    [279031] = {280898, 280455, 280998, 280977, 280992, 280986},
    
    -- shoulders
    [279030] = {280903, 280909, 280962, 280944, 280956, 280882},
    [279029] = {280935, 280929, 280942, 280876, 280923, 280917},
    [279028] = {280897, 280454, 280999, 280976, 280993, 280987},
    
    -- chest
    [279026] = {280902, 280908, 280961, 280950, 280955, 280883},
    [279025] = {280934, 280928, 280941, 280879, 280919, 280912},
    [279024] = {280896, 280450, 281000, 280974, 280994, 280988},
    
    -- gloves
    [279036] = {280899, 280905, 280958, 280949, 280952, 280888},
    [279035] = {280931, 280925, 280938, 280875, 280920, 280913},
    [279034] = {280893, 280451, 281003, 280965, 280997, 280991},
    
    -- legs
    [279039] = {280901, 280907, 280960, 280947, 280954, 280886},
    [279038] = {280933, 280927, 280940, 280872, 280922, 280915},
    [279037] = {280895, 280453, 281001, 280971, 280995, 280989},
    
    -- boots
    [279042] = {280900, 280906, 280959, 280945, 280953, 280889},
    [279041] = {280932, 280926, 280939, 280878, 280921, 280914},
    [279040] = {280894, 280452, 281002, 280967, 280996, 280990},
    
    
    
    
    -- Blackfathom Deeps
    
    -- Perfect Blackfathom Pearl
    [209693] = UnitFactionGroup("player") == "Alliance" and {211450, 211451, 211449} or nil,
    [211452] = UnitFactionGroup("player") == "Horde"    and {211450, 211451, 211449} or nil,
    
    
    -- Gnomeregan
    
    -- Power Depleted Chest
    [217008] = {213311, 213310, 213313, 213312, 213314, 213315, 213316, 216485},
    -- Power Depleted Legs
    [217009] = {213329, 213328, 213332, 213331, 213333, 213334, 213330, 216486},
    -- Power Depleted Boots
    [217007] = {213336, 213337, 213341, 213342, 213339, 213338, 213335, 216484},
    
    -- Thermaplugg's Engineering Notes
    [217350] = UnitFactionGroup("player") == "Alliance" and {213345, 213346, 213344, 213343} or nil,
    [217351] = UnitFactionGroup("player") == "Horde"    and {213345, 213346, 213344, 213343} or nil,
    
    
    -- Sunken Temple
    
    -- Atal'ai Ritual Token
    [220637] = {220783, 220781, 220784, 220680, 220679, 220681, 220683, 220684, 220685, 220672, 220673, 220675, 220669, 220671, 220670, 220779, 220778, 220780},
    -- Atal'ai Blood Icon
    [220636] = {220676, 220678, 220677, 220666, 220667, 220668, 220657, 220658, 220659, 220665, 220663, 220664, 220660, 220661, 220662, 220650, 220651, 220652, 220653, 220654, 220656, 220642, 220643, 220648},
    
    -- Scapula of the Fallen Avatar
    [221346] = UnitFactionGroup("player") == "Alliance" and {220628, 220626, 220627, 220629, 220630} or nil,
    [221363] = UnitFactionGroup("player") == "Horde"    and {220628, 220626, 220627, 220629, 220630} or nil,
    
    
    -- Molten Core
    
    [227532] = {226584, 226573, 226562, 226564, 226549, 216922}, -- Incandescent Hood (Season of Discovery)
    [227764] = {226495, 226488, 226446, 226480, 226658, 226647, 226659, 226670}, -- Scorched Core  Helm (Season of Discovery)
    [227755] = {226590, 226599, 226607, 226533, 226536, 226622, 226612, 226638, 226630}, -- Molten Scaled Helm (Season of Discovery)
    
    [227537] = {226581, 226576, 226560, 226566, 226550, 216925}, -- Incandescent Shoulderpads (Season of Discovery)
    [227762] = {226492, 226491, 226444, 226478, 226653, 226644, 226665, 226674}, -- Scorched Core Shoulderpads (Season of Discovery)
    [227752] = {226588, 221783, 226605, 226527, 226543, 226624, 226611, 226640, 226632}, -- Molten Scaled Shoulderpads (Season of Discovery)
    
    [227535] = {226582, 226575, 226559, 226563, 226548, 216924}, -- Incandescent Robe (Season of Discovery)
    [227766] = {226494, 226489, 226447, 226473, 226656, 221785, 226661, 226675}, -- Scorched Core Chest (Season of Discovery)
    [227758] = {226610, 226602, 226595, 226534, 226535, 226619, 226617, 226635, 226627}, -- Molten Scaled Chest (Season of Discovery)
    
    [227531] = {226579, 226578, 226558, 226567, 226553, 216920}, -- Incandescent Bindings (Season of Discovery)
    [227760] = {226499, 226484, 226442, 226476, 226655, 226649, 226662, 226668}, -- Scorched Core Bindings (Season of Discovery)
    [227750] = {226589, 226596, 226603, 226530, 226541, 226626, 226618, 226642, 226634}, -- Molten Scaled Bindings (Season of Discovery)
    
    [227533] = {226585, 226572, 226556, 226569, 226552, 216921}, -- Incandescent Gloves (Season of Discovery)
    [227759] = {226497, 226486, 226441, 226475, 226654, 226648, 226664, 226669}, -- Scorched Core Gloves (Season of Discovery)
    [227756] = {226591, 226600, 226608, 226528, 226540, 226621, 226615, 226637, 226629}, -- Molten Scaled Gloves (Season of Discovery)
    
    [227530] = {226580, 226577, 226555, 226570, 226551, 216919}, -- Incandescent Belt (Season of Discovery)
    [227761] = {226498, 226485, 226440, 226474, 226657, 226650, 226660, 226667}, -- Scorched Core Belt (Season of Discovery)
    [227751] = {226592, 226597, 226604, 226529, 226542, 226625, 226616, 226641, 226633}, -- Molten Scaled Belt (Season of Discovery)
    
    [227534] = {226583, 226574, 226561, 226565, 226547, 216923}, -- Incandescent Leggings (Season of Discovery)
    [227763] = {226493, 226490, 226445, 226479, 226651, 226646, 226666, 226671}, -- Scorched Core Leggings (Season of Discovery)
    [227754] = {226594, 226598, 226606, 226532, 226537, 226623, 226614, 226639, 226631}, -- Molten Scaled Leggings (Season of Discovery)
    
    [227536] = {226586, 226571, 226557, 226568, 226554, 216918}, -- Incandescent Boots (Season of Discovery)
    [227765] = {226496, 226487, 226443, 226477, 226652, 226645, 226663, 226673}, -- Scorched Core Boots (Season of Discovery)
    [227757] = {226593, 226601, 226609, 226531, 226538, 226620, 226613, 226636, 226628}, -- Molten Scaled Boots (Season of Discovery)
    
    -- Shadowflame Sword (Season of Discovery)
    [228129] = {228143},
    
    -- Shadowstrike
    [17074] = {17223},
    -- Shadowstrike (Season of Discovery)
    [228272] = {228273, 229381},
    
    -- Eye of Sulfuras
    [17204] = {17182},
    -- Eye of Sulfuras (Season of Discovery)
    [227728] = {227683},
    
    -- The Eye of Divinity
    [18646] = {18608, 18609, 228335, 228336},
    -- Ancient Petrified Leaf
    [18703] = {18714, 18713, 18715, 228334, 228332},
    
    
    -- World Bosses
    
    -- Can't add mature blue dragon sinew because its reward is used by a token in MC
    -- Nightmare Engulfed Object
    [20644] = {20600},
    
    
    -- Ony
    
    -- Can't add mature black dragon sinew because its reward is used by a token in MC
    -- Head of Onyxia
    [18423] = UnitFactionGroup("player") == "Alliance" and {18404, 18403, 18406, 228685, 228687, 228686} or nil,
    [18422] = UnitFactionGroup("player") == "Horde"    and {18404, 18403, 18406, 228685, 228687, 228686} or nil,
    
    
    -- Ony/BWL
    
    -- Sack of Gems
    [11938] = {17962, 17963, 17964, 17965, 17969},
    
    
    -- BWL
    
    -- Head of Nefarian
    [19003] = UnitFactionGroup("player") == "Alliance" and {19383, 19384, 19366, 230840, 230839, 230841} or nil,
    [19002] = UnitFactionGroup("player") == "Horde"    and {19383, 19384, 19366, 230840, 230839, 230841} or nil,
    
    [231711] = {231074, 231092, 231103, 231111, 231167, 231157, 232235, 232243, 232131, 232139, 232171, 232179, }, -- Draconian Hood (Season of Discovery)
    [231719] = {231035, 231027, 231043, 231051, 231249, 231233, 231257, 231241, 232251, 232259, 232187, 232195, 232083, 232091, 232099, 232107, }, -- Primeval Helm (Season of Discovery)
    [231728] = {231194, 231178, 231186, 231059, 231068, 231219, 231203, 231227, 231211, 232155, 232147, 232163, 232115, 232123, 232203, 232211, 232219, 232227, }, -- Ancient Helm (Season of Discovery)
    
    [231709] = {231077, 231096, 231106, 231114, 231170, 231160, 232233, 232241, 232129, 232137, 232169, 232177, }, -- Draconian Shoulderpads (Season of Discovery)
    [231717] = {231033, 231025, 231039, 231047, 231251, 231235, 231259, 231243, 232249, 232257, 232185, 232193, 232081, 232089, 232097, 232105, }, -- Primeval Shoulderpads (Season of Discovery)
    [231726] = {231192, 231176, 231184, 231057, 231066, 231217, 231201, 231225, 231209, 232153, 232145, 232161, 232113, 232121, 232201, 232209, 232217, 232225, }, -- Ancient Shoulderpads (Season of Discovery)
    
    [231714] = {231076, 231095, 231105, 231113, 231169, 231159, 232238, 232246, 232134, 232142, 232174, 232182, }, -- Draconian Robe (Season of Discovery)
    [231723] = {231038, 231030, 231040, 231048, 231246, 231230, 231254, 231238, 232254, 232262, 232190, 232198, 232086, 232094, 232102, 232110, }, -- Primeval Chest (Season of Discovery)
    [231731] = {231197, 231181, 231187, 231062, 231071, 231221, 231205, 231229, 231213, 232158, 232150, 232166, 232118, 232126, 232206, 232214, 232222, 232230, }, -- Ancient Chest (Season of Discovery)
    
    [231707] = {231079, 231098, 231107, 231115, 231172, 231162, 232231, 232239, 232127, 232135, 232167, 232175, }, -- Draconian Bindings (Season of Discovery)
    [231715] = {231031, 231023, 231046, 231054, 231253, 231237, 231261, 231245, 232247, 232255, 232183, 232191, 232079, 232087, 232095, 232103, }, -- Primeval Bindings (Season of Discovery)
    [231724] = {231190, 231174, 231182, 231055, 231063, 231215, 231199, 231223, 231207, 232151, 232143, 232159, 232111, 232119, 232199, 232207, 232215, 232223, }, -- Ancient Bindings (Season of Discovery)
    
    [231712] = {231073, 231091, 231102, 231110, 231166, 231156, 232236, 232244, 232132, 232140, 232172, 232180, }, -- Draconian Gloves (Season of Discovery)
    [231720] = {231036, 231028, 231042, 231050, 231248, 231232, 231256, 231240, 232252, 232260, 232188, 232196, 232084, 232092, 232100, 232108, }, -- Primeval Gloves (Season of Discovery)
    [231729] = {231195, 231179, 231188, 231060, 231069, 231214, 231198, 231222, 231206, 232156, 232148, 232164, 232116, 232124, 232204, 232212, 232220, 232228, }, -- Ancient Gloves (Season of Discovery)
    
    [231708] = {231078, 231097, 231100, 231108, 231171, 231161, 232232, 232240, 232128, 232136, 232168, 232176, }, -- Draconian Belt (Season of Discovery)
    [231716] = {231032, 231024, 231045, 231053, 231252, 231236, 231260, 231244, 232248, 232256, 232184, 232192, 232080, 232088, 232096, 232104, }, -- Primeval Belt (Season of Discovery)
    [231725] = {231191, 231175, 231183, 231056, 231065, 231216, 231200, 231224, 231208, 232152, 232144, 232160, 232120, 232112, 232200, 232208, 232216, 232224, }, -- Ancient Belt (Season of Discovery)
    
    [231710] = {231075, 231093, 231104, 231112, 231168, 231158, 232234, 232242, 232130, 232138, 232170, 232178, }, -- Draconian Leggings (Season of Discovery)
    [231718] = {231034, 231026, 231044, 231052, 231250, 231234, 231258, 231242, 232250, 232258, 232186, 232194, 232082, 232090, 232098, 232106, }, -- Primeval Leggings (Season of Discovery)
    [231727] = {231193, 231177, 231185, 231058, 231067, 231218, 231202, 231226, 231210, 232154, 232146, 232162, 232114, 232122, 232202, 232210, 232218, 232226, }, -- Ancient Leggings (Season of Discovery)
    
    [231713] = {231072, 231090, 231101, 231109, 231165, 231155, 232237, 232245, 232133, 232141, 232173, 232181, }, -- Draconian Boots (Season of Discovery)
    [231721] = {231037, 231029, 231041, 231049, 231247, 231231, 231255, 231239, 232253, 232261, 232189, 232197, 232085, 232093, 232101, 232109, }, -- Primeval Boots (Season of Discovery)
    [231730] = {231196, 231180, 231189, 231061, 231070, 231220, 231204, 231228, 231212, 232157, 232149, 232165, 232117, 232125, 232205, 232213, 232221, 232229, }, -- Ancient Boots (Season of Discovery)
    
    -- Class quest gear
    [231722] = {229910},                 -- Depleted Staff of Chaos
    [230904] = {229971, 229972, 229909}, -- Scroll: SEENECS FO RIEF
    [229906] = {231509},                 -- Tarnished Bronze Scale
    [231814] = {224281, 224282},         -- Chromatic Heart
    [229352] = {224122},                 -- Intelligence Findings
    [231882] = {231754, 231755},         -- Suppression Device Receipt
    [231995] = {231890, 224279},         -- Hardened Elementium Slag
    [231452] = {229806, 229749},         -- Blood of the Lightbringer
    [231378] = {224280},                 -- Shimmering Golden Disk
    
    
    -- ZG
    
    -- Heart of Hakkar
    [19802] = {19950, 19949, 19948},
    -- Primal Hakkari Idol
    [22637] = {19789, 19787, 19788, 19784, 19790, 19785, 19786, 19783, 19782},
    -- Primal Hakkari Idol (SoD)
    [231512] = {231376, 231377, 231383, 231367, 231366, 231355, 231354, 231357, 231358, 231370, 231368, 231359, 231384, 231372, 231373, 231371, 231375, 231364, 231363, 231362, 231361, 231379, 231381},
    -- Primal Hakkari Shawl
    [19721] = {19826, 19832, 19845, 231330, 231322, 231325},
    -- Primal Hakkari Aegis
    [19724] = {19831, 19834, 19841, 231321, 231337, 231333},
    -- Primal Hakkari Kossack
    [19723] = {19822, 20034, 20033, 231353, 231327, 231348},
    -- Primal Hakkari Tabard
    [19722] = {19825, 19828, 19838, 231329, 231341, 231317},
    -- Primal Hakkari Armsplint
    [19717] = {19824, 19836, 19830, 231351, 231339, 231343},
    -- Primal Hakkari Bindings
    [19716] = {19827, 19833, 19846, 231331, 231323, 231326},
    -- Primal Hakkari Stanchion
    [19718] = {19843, 19848, 19840, 231335, 231347, 231319},
    -- Primal Hakkari Girdle
    [19719] = {19823, 19835, 19829, 231352, 231338, 231342},
    -- Primal Hakkari Sash
    [19720] = {19842, 19849, 19839, 231334, 231349, 231318},
    
    
    -- Nightmare Grove
    [235049] = {234155},
    
    
    -- AQ20
    
    -- Head of Ossirian the Unscarred
    [21220] = {21504, 21507, 21505, 21506, 234811, 234812, 234813, 234814},
    -- Qiraji Martial Drape
    [20885] = {21394, 21406, 21412, 21415, 233441, 233432, 233430, 233424},
    -- Qiraji Regal Drape
    [20889] = {21397, 21403, 21400, 21418, 21409, 233427, 233420, 233436, 233438, 233418},
    -- Qiraji Ceremonial Ring
    [20888] = {21402, 21405, 21411, 21417, 233422, 233434, 233431, 233440},
    -- Qiraji Magisterial Ring
    [20884] = {21393, 21396, 21399, 21414, 21408, 233443, 233428, 233437, 233425, 233419},
    -- Qiraji Ornate Hilt
    [20890] = {21410, 21413, 21416, 21407, 233429, 233423, 233439, 233417, 235008, 235013, 235010, 235012},
    -- Qiraji Spiked Hilt
    [20886] = {21392, 21395, 21401, 21404, 21398, 233442, 233426, 233421, 233433, 233435, 235006, 235007, 235009, 235011, 235005},
    
    -- Void-Touched weapons (AQ20)
    -- [233442] = {235005}, -- Sickle of Unyielding Strength
    -- [233426] = {235011}, -- Blade of Eternal Justice
    -- [233435] = {235009}, -- Hammer of the Gathering Storm
    -- [233421] = {235007}, -- Scythe of the Unseen Path
    -- [233433] = {235006}, -- Dagger of Veiled Shadows
    -- [233417] = {235012}, -- Mace of Unending Life
    -- [233429] = {235010}, -- Gavel of Infinite Wisdom
    -- [233423] = {235013}, -- Blade of Vaulted Secrets
    -- [233439] = {235008}, -- Kris of Unspoken Names
    [234115] = {234995}, -- Staff of the Ruins
    [234104] = {234993}, -- Crossbow of Imminent Doom
    [234097] = {234992}, -- Stinger of Ayamiss
    [234096] = {234991}, -- Bow of Taut Sinew
    [234067] = {234990}, -- Manslayer of the Qiraji
    [234061] = {234989}, -- Qiraji Sacrificial Dagger
    [234112] = {234994}, -- Sand Polished Hammer
    [234121] = {234997}, -- Silithid Husked Launcher
    [234119] = {235282}, -- Antenna of Invigoration
    [234122] = {234998}, -- The Lost Kris of Zedd
    [234118] = {234996}, -- Gavel of Qiraji Authority
    
    
    -- AQ40
    
    -- Eye of C'Thun
    [21221] = {21712, 21710, 21709, 234801, 234802, 234803},
    
    -- Imperial Qiraji Armaments
    [21232] = {21242, 21244, 21272, 21269},
    -- Imperial Qiraji Regalia
    [21237] = {21268, 21273, 21275},
    -- Qiraji Bindings of Command
    [20928] = {21330, 21333, 21367, 21365, 21361, 21359, 21350, 21349},
    -- Qiraji Bindings of Dominance
    [20932] = {21391, 21388, 21376, 21373, 21345, 21344, 21335, 21338, 21354, 21355},
    -- Vek'lor's Diadem
    [20930] = {21387, 21366, 21360, 21372, 21353},
    -- Vek'nilash's Circlet
    [20926] = {21329, 21348, 21347, 21337},
    -- Ouro's Intact Hide
    [20927] = {21332, 21362, 21352, 21346},
    -- Skin of the Great Sandworm
    [20931] = {21390, 21368, 21375, 21336, 21356},
    -- Carapace of the Old God
    [20929] = {21331, 21389, 21370, 21364, 21374},
    -- Husk of the Old God
    [20933] = {21351, 21343, 21334, 21357},
    
    -- Imperial Qiraji Armaments (SoD)
    [235046] = {234804, 234806, 234805, 234807, 235004, 235002, 235003},
    -- Imperial Qiraji Regalia (SoD)
    [235045] = {234810, 234808, 234809, 235001, 235000, 234999},
    
    -- Qiraji Bindings of Sovereignty (SoD)
    [233371] = {233387, 233663, 233394, 233681, 233379, 233671, 233391, 233660, 233392, 233683, 233377, 233673},
    -- Qiraji Bindings of Dominance (SoD)
    [233369] = {233401, 233684, 233689, 233707, 233702, 233383, 233697, 233717, 233713, 233722, 233413, 233399, 233686, 233691, 233706, 233701, 233384, 233696, 233716, 233712, 233721, 233414},
    -- Qiraji Bindings of Command (SoD)
    [233370] = {233658, 233376, 233668, 233409, 233403, 233677, 233652, 233372, 233665, 233407, 233405, 233675},
    
    -- Intact Entrails (SoD)
    [233368] = {233388, 233661, 233393, 233682, 233381, 233669, 233390, 233662, 233396, 233679, 233378, 233672},
    -- Intact Viscera (SoD)
    [233365] = {233398, 233687, 233692, 233705, 233700, 233385, 233695, 233718, 233709, 233723, 233412, 233400, 233685, 233690, 233708, 233703, 233382, 233698, 233714, 233710, 233719, 233416},
    -- Intact Peritoneum (SoD)
    [233367] = {233653, 233375, 233666, 233410, 233404, 233676, 233654, 233374, 233667, 233408, 233406, 233674},
    
    -- Skin of the Old God (SoD)
    [233364] = {233389, 233659, 233395, 233680, 233380, 233670},
    -- Husk of the Old God (SoD)
    [233362] = {233397, 233688, 233693, 233704, 233699, 233386, 233694, 233715, 233711, 233720, 233415},
    -- Carapace of the Old God (SoD)
    [233363] = {233651, 233373, 233664, 233411, 233402, 233678},
    
    -- Void-Touched weapons (AQ40)
    [233634] = {234984}, -- Death's Sting
    [233509] = {234974}, -- Staff of the Qiraji Prophets
    [233640] = {234985}, -- Dark Edge of Insanity
    -- [234804] = {235003}, -- Blessed Qiraji War Axe
    -- [234806] = {235002}, -- Blessed Qiraji Pugio
    -- [234810] = {234999}, -- Blessed Qiraji War Hammer
    -- [234805] = {235004}, -- Blessed Qiraji Musket
    -- [234808] = {235001}, -- Blessed Qiraji Acolyte Staff
    -- [234809] = {235000}, -- Blessed Qiraji Augur Staff
    [233571] = {234976}, -- Wand of Qiraji Nobility
    [233605] = {234980}, -- Huhuran's Stinger
    [233599] = {234979}, -- Sharpened Silithid Femur
    [233585] = {234650}, -- Ancient Qiraji Ripper
    [233576] = {234977}, -- Silithid Claw
    [233621] = {234981}, -- Kalimdor's Revenge
    [233515] = {234975}, -- Hammer of Ji'zhi
    [233643] = {234986}, -- Anubisath Warhammer
    [233636] = {235014}, -- Scepter of the False Prophet
    [233647] = {234987}, -- Neretzek, The Blood Drinker
    [233626] = {234983}, -- Larvae of the Great Worm
    [233586] = {234978}, -- Jaw of the Sand Reaver
    
    
    -- Naxx 40
    
    -- The Phylactery of Kel'Thuzad
    [22520] = {23207, 23206},
    -- Desecrated Bindings
    [22369] = {22519, 22503, 22511},
    -- Desecrated Wristguards
    [22362] = {22424, 22443, 22471, 22495},
    -- Desecrated Bracers
    [22355] = {22423, 22483},
    -- Desecrated Gloves
    [22371] = {22517, 22501, 22509},
    -- Desecrated Handguards
    [22364] = {22426, 22441, 22469, 22493},
    -- Desecrated Gauntlets
    [22357] = {22421, 22481},
    -- Desecrated Belt
    [22370] = {22518, 22502, 22510},
    -- Desecrated Girdle
    [22363] = {22431, 22442, 22470, 22494},
    -- Desecrated Waistguard
    [22356] = {22422, 22482},
    -- Desecrated Leggings
    [22366] = {22513, 22497, 22505},
    -- Desecrated Legguards
    [22359] = {22427, 22437, 22465, 22489},
    -- Desecrated Legplates
    [22352] = {22417, 22477},
    -- Desecrated Sandals
    [22372] = {22516, 22500, 22508},
    -- Desecrated Boots
    [22365] = {22430, 22440, 22468, 22492},
    -- Desecrated Sabatons
    [22358] = {22420, 22480},
    -- Desecrated Robe
    [22351] = {22512, 22496, 22504},
    -- Desecrated Tunic
    [22350] = {22425, 22436, 22464, 22488},
    -- Desecrated Breastplate
    [22349] = {22416, 22476},
    -- Desecrated Shoulderpads
    [22368] = {22515, 22499, 22507},
    -- Desecrated Spaulders
    [22361] = {22429, 22439, 22467, 22491},
    -- Desecrated Pauldrons
    [22354] = {22419, 22479},
    -- Desecrated Circlet
    [22367] = {22514, 22498, 22506},
    -- Desecrated Headpiece
    [22360] = {22428, 22438, 22466, 22490},
    -- Desecrated Helmet
    [22353] = {22418, 22478},
    
    
    -- Naxx 20 (SoD)
    
    -- The Phylactery of Kel'Thuzad
    [236350] = {236351, 236352},
    -- Rogue / Priest / Warlock Tier
    [236241] = {236025, 236037, 236110, 236103, 236064, 236072},
    [236240] = {236026, 236035, 236108, 236102, 236065, 236070},
    [236242] = {236023, 236039, 236114, 236097, 236062, 236076},
    [236245] = {236030, 236040, 236106, 236100, 236061, 236068},
    [236243] = {236028, 236038, 236111, 236104, 236063, 236073},
    [236244] = {236029, 236032, 236107, 236098, 236066, 236069},
    [236246] = {236024, 236036, 236109, 236101, 236060, 236071},
    [236239] = {236027, 236033, 236113, 236099, 236059, 236075},
    -- Warrior / Hunter / Mage Tier
    [236236] = {236016, 236007, 236046, 236054, 236083, 236091},
    [236237] = {236017, 236008, 236044, 236052, 236084, 236089},
    [236231] = {236014, 236005, 236043, 236058, 236081, 236095},
    [236235] = {236021, 236012, 236042, 236050, 236077, 236087},
    [236233] = {236019, 236010, 236047, 236055, 236082, 236092},
    [236232] = {236020, 236011, 236048, 236051, 236078, 236088},
    [236238] = {236015, 236006, 236045, 236053, 236079, 236090},
    [236234] = {236018, 236009, 236049, 236057, 236080, 236094},
    -- Paladin / Shaman / Druid Tier
    [236249] = {236117, 236128, 236137, 236155, 236144, 236174, 236165, 236196, 236182, 236214, 236205},
    [236254] = {236122, 236126, 236135, 236153, 236145, 236172, 236163, 236194, 236189, 236212, 236203},
    [236251] = {236115, 236132, 236141, 236159, 236147, 236179, 236169, 236200, 236186, 236218, 236209},
    [236247] = {236119, 236124, 236133, 236151, 236149, 236170, 236160, 236192, 236183, 236210, 236201},
    [236250] = {236118, 236129, 236138, 236156, 236142, 236175, 236166, 236197, 236184, 236215, 236206},
    [236252] = {236120, 236125, 236134, 236152, 236148, 236171, 236162, 236193, 236187, 236211, 236202},
    [236253] = {236121, 236127, 236136, 236154, 236143, 236173, 236164, 236195, 236188, 236213, 236204},
    [236248] = {236123, 236131, 236140, 236158, 236146, 236177, 236168, 236199, 236185, 236217, 236208},
    -- Desecrated Ring
    [237381] = {236067, 236074, 236085, 236093, 236112, 236105, 236198, 236190, 236216, 236207, 236031, 236034, 236041, 236056, 236157, 236150, 236176, 236167, 236116, 236130, 236139, 236022, 236013},
    
    
    -- Scarlet Enclave (SoD)
    
    -- Rogue / Priest / Warlock Tier
    [239714] = {239560, 239550, 239575, 239585, 240141, 240148},
    [239712] = {239559, 239552, 239581, 239586, 240143, 240150},
    [239715] = {239562, 239548, 239565, 239591, 240138, 240146},
    [239719] = {239555, 239547, 239583, 239588, 240145, 240152},
    [239716] = {239557, 239549, 239574, 239584, 240140, 240147},
    [239718] = {239556, 239554, 239582, 239590, 240144, 240151},
    [239721] = {239561, 239551, 239577, 239587, 240142, 240149},
    [239710] = {239558, 239553, 239572, 239589, 240139, 240153},
    -- Warrior / Hunter / Mage Tier
    [239707] = {239517, 239525, 239540, 239532, 240056, 240048},
    [239708] = {239516, 239524, 239542, 239534, 240054, 240046},
    [239761] = {239519, 239527, 239543, 239529, 240059, 240051},
    [239759] = {239512, 239520, 239544, 239536, 240052, 240044},
    [239762] = {239514, 239522, 239539, 239531, 240057, 240049},
    [239760] = {239513, 239521, 239538, 239535, 240053, 240045},
    [239709] = {239518, 239526, 239541, 239533, 240055, 240047},
    [239706] = {239515, 239523, 239537, 239530, 240058, 240050},
    -- Paladin / Shaman / Druid Tier
    [239729] = {240040, 240027, 240035, 240123, 240096, 240131, 240104, 240072, 240088, 240064, 240080},
    [239758] = {240021, 240025, 240033, 240125, 240098, 240135, 240106, 240070, 240086, 240062, 240078},
    [239731] = {240039, 240030, 240038, 240109, 240092, 240128, 240101, 240075, 240091, 240067, 240083},
    [239722] = {240042, 240023, 240031, 240127, 240100, 240137, 240108, 240068, 240084, 240060, 240076},
    [239730] = {240041, 240028, 240036, 240122, 240095, 240130, 240103, 240073, 240089, 240065, 240081},
    [239756] = {240043, 240024, 240032, 240126, 240099, 240136, 240107, 240069, 240085, 240061, 240077},
    [239757] = {240020, 240026, 240034, 240124, 240097, 240134, 240105, 240071, 240087, 240063, 240079},
    [239726] = {240022, 240029, 240037, 240110, 240093, 240129, 240102, 240074, 240090, 240066, 240082},
    
    -- Caladbolg
    [238945] = {238961, 244460},
    
    -- Corrupted Ashbringer
    [239196] = {239301},
    
    -- Strings of Fate
    [242365] = {240837},
    
    -- Putress' Diary
    [242436] = {242435, 242434, 242432, 242429, 242427, 241020},
    
    -- Charred Emblem
    [239215] = {242315, 242314, 242317, 242316},
    
    
    -- Kara
    
    -- Gloves of the Fallen Champion
    [29757] = ConcatenateIf({29065, 29067, 29072, 29048, 29032, 29034, 29039}, EXPANSION_PHASE >= 2.2, {31614, 27703, 27880, 25834, 27470, 31397, 26000}),
    -- Gloves of the Fallen Defender
    [29758] = ConcatenateIf({29017, 29020, 29055, 29057, 29090, 29092, 29097}, EXPANSION_PHASE >= 2.2, {24549, 31409, 27707, 31375, 28136, 28126}),
    -- Gloves of the Fallen Hero
    [29756] = ConcatenateIf({29085, 29080, 28968}, EXPANSION_PHASE >= 2.2, {28335, 25857, 24556, 30188}),
    -- Helm of the Fallen Champion
    [29760] = ConcatenateIf({29061, 29068, 29073, 29044, 29028, 29035, 29040}, EXPANSION_PHASE >= 2.2, {31616, 27704, 27881, 25830, 27471, 31400, 25998}),
    -- Helm of the Fallen Defender
    [29761] = ConcatenateIf({29011, 29021, 29049, 29058, 29086, 29093, 29098}, EXPANSION_PHASE >= 2.2, {24545, 31410, 27708, 31376, 28137, 28127}),
    -- Helm of the Fallen Hero
    [29759] = ConcatenateIf({29081, 29076, 28963}, EXPANSION_PHASE >= 2.2, {28331, 25855, 24553, 30187}),
    
    
    -- Gruul
    
    -- Pauldrons of the Fallen Champion
    [29763] = ConcatenateIf({29064, 29070, 29075, 29047, 29037, 29031, 29043}, EXPANSION_PHASE >= 2.2, {31619, 27706, 27883, 25832, 27473, 31407, 25999}),
    -- Pauldrons of the Fallen Defender
    [29764] = ConcatenateIf({29016, 29023, 29054, 29060, 29100, 29095, 29089}, EXPANSION_PHASE >= 2.2, {24546, 31412, 27710, 31378, 28139, 28129}),
    -- Pauldrons of the Fallen Hero
    [29762] = ConcatenateIf({29084, 29079, 28967}, EXPANSION_PHASE >= 2.2, {28333, 25854, 24554, 30186}),
    -- Leggings of the Fallen Champion
    [29766] = ConcatenateIf({29074, 29063, 29069, 29046, 29030, 29036, 29042}, EXPANSION_PHASE >= 2.2, {31618, 27705, 27882, 25833, 27472, 31406, 26001}),
    -- Leggings of the Fallen Defender
    [29767] = ConcatenateIf({29022, 29015, 29059, 29053, 29094, 29099, 29088}, EXPANSION_PHASE >= 2.2, {24547, 31411, 27709, 31377, 28138, 28128}),
    -- Leggings of the Fallen Hero
    [29765] = ConcatenateIf({29083, 29078, 28966}, EXPANSION_PHASE >= 2.2, {28332, 25858, 24555, 30201}),
    
    
    -- Mag
    
    -- Magtheridon's Head
    [32385] = UnitFactionGroup("player") == "Alliance" and {28791, 28790, 28793, 28792} or nil,
    [32386] = UnitFactionGroup("player") == "Horde"    and {28791, 28790, 28793, 28792} or nil,
    
    -- Chestguard of the Fallen Champion
    [29754] = ConcatenateIf({29071, 29066, 29062, 29045, 29038, 29033, 29029}, EXPANSION_PHASE >= 2.2, {31613, 27702, 27879, 25831, 27469, 31396, 25997}),
    -- Chestguard of the Fallen Defender
    [29753] = ConcatenateIf({29012, 29019, 29050, 29056, 29087, 29091, 29096}, EXPANSION_PHASE >= 2.2, {24544, 31413, 27711, 31379, 28140, 28130}),
    -- Chestguard of the Fallen Hero
    [29755] = ConcatenateIf({29082, 29077, 28964}, EXPANSION_PHASE >= 2.2, {28334, 25856, 24552, 30200}),
    
    
    -- SSC
    
    -- Gloves of the Vanquished Champion
    [30239] = ConcatenateIf({30130, 30135, 30124, 30145, 30189, 30165, 30170}, EXPANSION_PHASE >= 2.3, {32021, 31993, 32040, 31998, 32010, 32030, 32005}),
    -- Gloves of the Vanquished Defender
    [30240] = ConcatenateIf({30114, 30119, 30160, 30151, 30223, 30217, 30232}, EXPANSION_PHASE >= 2.3, {30487, 32015, 32034, 31987, 32056, 31967}),
    -- Gloves of the Vanquished Hero
    [30241] = ConcatenateIf({30140, 30205, 30211}, EXPANSION_PHASE >= 2.3, {31961, 32049, 31973, 31981}),
    -- Leggings of the Vanquished Champion
    [30245] = ConcatenateIf({30132, 30137, 30126, 30148, 30172, 30167, 30192}, EXPANSION_PHASE >= 2.3, {32023, 31995, 32042, 32000, 32012, 32032, 32007}),
    -- Leggings of the Vanquished Defender
    [30246] = ConcatenateIf({30121, 30116, 30153, 30162, 30229, 30220, 30234}, EXPANSION_PHASE >= 2.3, {30489, 32017, 32036, 31989, 32058, 31969}),
    -- Leggings of the Vanquished Hero
    [30247] = ConcatenateIf({30142, 30207, 30213}, EXPANSION_PHASE >= 2.3, {31963, 32051, 31975, 31983}),
    -- Helm of the Vanquished Champion
    [30242] = ConcatenateIf({30125, 30136, 30131, 30146, 30166, 30171, 30190}, EXPANSION_PHASE >= 2.3, {32022, 31997, 32041, 31999, 32011, 32031, 32006}),
    -- Helm of the Vanquished Defender
    [30243] = ConcatenateIf({30120, 30115, 30161, 30152, 30228, 30219, 30233}, EXPANSION_PHASE >= 2.3, {30488, 32016, 32035, 31988, 32057, 31968}),
    -- Helm of the Vanquished Hero
    [30244] = ConcatenateIf({30141, 30206, 30212}, EXPANSION_PHASE >= 2.3, {31962, 32048, 31974, 31980}),
    
    
    -- TK
    
    -- Verdant Sphere
    [32405] = {30018, 30017, 30007, 30015},
    -- Pauldrons of the Vanquished Champion
    [30248] = ConcatenateIf({30127, 30133, 30138, 30149, 30168, 30173, 30194}, EXPANSION_PHASE >= 2.3, {32024, 31996, 32043, 32001, 32013, 32033, 32008}),
    -- Pauldrons of the Vanquished Defender
    [30249] = ConcatenateIf({30117, 30122, 30154, 30163, 30221, 30230, 30235}, EXPANSION_PHASE >= 2.3, {30490, 32018, 32037, 31990, 32059, 31971}),
    -- Pauldrons of the Vanquished Hero
    [30250] = ConcatenateIf({30143, 30210, 30215}, EXPANSION_PHASE >= 2.3, {31964, 32047, 31976, 31979}),
    -- Chestguard of the Vanquished Champion
    [30236] = ConcatenateIf({30123, 30129, 30134, 30144, 30164, 30169, 30185}, EXPANSION_PHASE >= 2.3, {32020, 31992, 32039, 32002, 32009, 32029, 32004}),
    -- Chestguard of the Vanquished Defender
    [30237] = ConcatenateIf({30113, 30118, 30150, 30159, 30216, 30222, 30231}, EXPANSION_PHASE >= 2.3, {30486, 32019, 32038, 31991, 32060, 31972}),
    -- Chestguard of the Vanquished Hero
    [30238] = ConcatenateIf({30139, 30196, 30214}, EXPANSION_PHASE >= 2.3, {31960, 32050, 31977, 31982}),
    
    
    -- Hyjal
    
    -- Gloves of the Forgotten Conqueror
    [31092] = ConcatenateIf({30982, 30983, 30985, 31060, 31061, 31050}, EXPANSION_PHASE >= 2.5, {33723, 33696, 33750, 33717, 33744, 33676, 33684}),
    -- Gloves of the Forgotten Protector
    [31094] = ConcatenateIf({30969, 30970, 31001, 31007, 31008, 31011}, EXPANSION_PHASE >= 2.5, {33729, 33665, 33712, 33739, 33707}),
    -- Gloves of the Forgotten Vanquisher
    [31093] = ConcatenateIf({31026, 31055, 31032, 31034, 31035}, EXPANSION_PHASE >= 2.5, {33700, 33759, 33690, 33767, 33671}),
    -- Helm of the Forgotten Conqueror
    [31097] = ConcatenateIf({30987, 30988, 30989, 31063, 31064, 31051}, EXPANSION_PHASE >= 2.5, {33724, 33697, 33751, 33718, 33745, 33677, 33683}),
    -- Helm of the Forgotten Protector
    [31095] = ConcatenateIf({30972, 30974, 31003, 31012, 31014, 31015}, EXPANSION_PHASE >= 2.5, {33730, 33666, 33713, 33740, 33708}),
    -- Helm of the Forgotten Vanquisher
    [31096] = ConcatenateIf({31027, 31056, 31037, 31040, 31039}, EXPANSION_PHASE >= 2.5, {33701, 33758, 33691, 33768, 33672}),
    
    
    -- BT
    
    -- Pauldrons of the Forgotten Conqueror
    [31101] = ConcatenateIf({30996, 30997, 30998, 31069, 31070, 31054}, EXPANSION_PHASE >= 2.5, {33726, 33699, 33753, 33720, 33747, 33679, 33682}),
    -- Pauldrons of the Forgotten Protector
    [31103] = ConcatenateIf({30979, 30980, 31006, 31022, 31023, 31024}, EXPANSION_PHASE >= 2.5, {33732, 33668, 33715, 33742, 33710}),
    -- Pauldrons of the Forgotten Vanquisher
    [31102] = ConcatenateIf({31030, 31059, 31047, 31048, 31049}, EXPANSION_PHASE >= 2.5, {33703, 33757, 33693, 33770, 33674}),
    -- Leggings of the Forgotten Conqueror
    [31098] = ConcatenateIf({30993, 30994, 30995, 31067, 31068, 31053}, EXPANSION_PHASE >= 2.5, {33725, 33698, 33752, 33719, 33746, 33678, 33686}),
    -- Leggings of the Forgotten Protector
    [31100] = ConcatenateIf({30977, 30978, 31005, 31019, 31020, 31021}, EXPANSION_PHASE >= 2.5, {33731, 33667, 33714, 33741, 33709}),
    -- Leggings of the Forgotten Vanquisher
    [31099] = ConcatenateIf({31029, 31058, 31044, 31045, 31046}, EXPANSION_PHASE >= 2.5, {33702, 33761, 33692, 33769, 33673}),
    -- Chestguard of the Forgotten Conqueror
    [31089] = ConcatenateIf({30990, 30991, 30992, 31065, 31066, 31052}, EXPANSION_PHASE >= 2.5, {33722, 33695, 33749, 33721, 33748, 33680, 33685}),
    -- Chestguard of the Forgotten Protector
    [31091] = ConcatenateIf({30975, 30976, 31004, 31016, 31017, 31018}, EXPANSION_PHASE >= 2.5, {33664, 33711, 33738, 33706}),
    -- Chestguard of the Forgotten Vanquisher
    [31090] = ConcatenateIf({31028, 31057, 31041, 31042, 31043}, EXPANSION_PHASE >= 2.5, {33704, 33760, 33694, 33771, 33675}),
    
    
    -- ZA
    
    [33865] = {33993}, -- Mojo
    
    
    -- SWP
    
    -- Bracers of the Forgotten Conqueror
    [34848] = {34431, 34432, 34433, 34434, 34435, 34436},
    -- Bracers of the Forgotten Protector
    [34851] = {34441, 34442, 34443, 34437, 34438, 34439},
    -- Bracers of the Forgotten Vanquisher
    [34852] = {34448, 34447, 34444, 34445, 34446},
    -- Belt of the Forgotten Conqueror
    [34853] = {34485, 34487, 34488, 34527, 34528, 34541},
    -- Belt of the Forgotten Protector
    [34854] = {34546, 34547, 34549, 34542, 34543, 34545},
    -- Belt of the Forgotten Vanquisher
    [34855] = {34558, 34557, 34554, 34555, 34556},
    -- Boots of the Forgotten Conqueror
    [34856] = {34559, 34560, 34561, 34562, 34563, 34564},
    -- Boots of the Forgotten Protector
    [34857] = {34568, 34569, 34570, 34565, 34566, 34567},
    -- Boots of the Forgotten Vanquisher
    [34858] = {34575, 34574, 34571, 34572, 34573},
    
    -- Cloth Sunmote Exchanges
    [34339] = {34405}, -- Helm of Arcane Purity
    [34202] = {34393}, -- Shoulderpads of Knowledge's Pursuit
    [34233] = {34399}, -- Robes of Ghostly Hatred
    [34342] = {34406}, -- Gloves of Tyri's Power
    [34170] = {34386}, -- Pantaloons of Growing Strife
    
    -- Leather Sunmote Exchanges
    [34245] = {34403}, -- Cover of Ursoc the Mighty
    [34209] = {34391}, -- Spaulders of Devastation
    [34212] = {34398}, -- Utopian Tunic of Elune
    [34351] = {34407}, -- Tranquil Moonlight Wraps
    [34169] = {34384}, -- Breeches of Natural Splendor
    [34244] = {34404}, -- Mask of the Fury Hunter
    [34211] = {34397}, -- Bladed Chaos Tunic
    [34195] = {34392}, -- Demontooth Shoulderpads
    [34234] = {34408}, -- Gloves of the Forest Drifter
    [34188] = {34385}, -- Leggings of the Immortal Beast
    
    -- Mail Sunmote Exchanges
    [34332] = {34402}, -- Shroud of Chieftain Ner'zhul
    [34229] = {34396}, -- Garments of Crashing Shores
    [34208] = {34390}, -- Erupting Epaulets
    [34350] = {34409}, -- Gauntlets of the Ancient Frostwolf
    [34186] = {34383}, -- Kilt of Spiritual Reconstruction
    
    -- Plate Sunmote Exchanges
    [34243] = {34401}, -- Helm of Uther's Resolve
    [34193] = {34389}, -- Spaulders of the Thalassian Defender
    [34216] = {34395}, -- Noble Judicator's Chestguard
    [34167] = {34382}, -- Judicator's Legguards
    [34345] = {34400}, -- Crown of Dath'Remar
    [34192] = {34388}, -- Pauldrons of Berserking
    [34215] = {34394}, -- Breastplate of Agony's Aversion
    [34180] = {34381}, -- Felstrength Legplates
    
    
    -- Naxx 10
    
    -- Key to the Focusing Iris
    [44569] = {44658, 44657, 44659, 44660},
    
    -- Spaulders of the Lost Conqueror
    [40622] = {39631, 39637, 39642, 39518, 39529, 39499},
    -- Spaulders of the Lost Protector
    [40623] = {39608, 39613, 39581, 39590, 39596, 39604},
    -- Spaulders of the Lost Vanquisher
    [40624] = {39565, 39621, 39627, 39494, 39542, 39548, 39556},
    -- Chestguard of the Lost Conqueror
    [40610] = {39629, 39633, 39638, 39515, 39523, 39497},
    -- Chestguard of the Lost Protector
    [40611] = {39606, 39611, 39579, 39588, 39592, 39597},
    -- Chestguard of the Lost Vanquisher
    [40612] = {39558, 39617, 39623, 39492, 39538, 39547, 39554},
    -- Leggings of the Lost Conqueror
    [40619] = {39630, 39636, 39641, 39517, 39528, 39498},
    -- Leggings of the Lost Protector
    [40620] = {39607, 39612, 39580, 39589, 39595, 39603},
    -- Leggings of the Lost Vanquisher
    [40621] = {39564, 39620, 39626, 39493, 39539, 39546, 39555},
    -- Helm of the Lost Conqueror
    [40616] = {39628, 39635, 39640, 39514, 39521, 39496},
    -- Helm of the Lost Protector
    [40617] = {39605, 39610, 39578, 39583, 39594, 39602},
    -- Helm of the Lost Vanquisher
    [40618] = {39561, 39619, 39625, 39491, 39531, 39545, 39553},
    
    
    -- Naxx 25
    
    -- Heroic Key to the Focusing Iris
    [44577] = {44661, 44662, 44664, 44665},
    
    -- Mantle of the Lost Conqueror
    [40637] = {40573, 40578, 40584, 40450, 40459, 40424},
    -- Mantle of the Lost Protector
    [40638] = {40530, 40548, 40507, 40513, 40518, 40524},
    -- Mantle of the Lost Vanquisher
    [40639] = {40502, 40557, 40568, 40419, 40465, 40470, 40494},
    -- Breastplate of the Lost Conqueror
    [40625] = {40569, 40574, 40579, 40449, 40458, 40423},
    -- Breastplate of the Lost Protector
    [40626] = {40525, 40544, 40503, 40508, 40514, 40523},
    -- Breastplate of the Lost Vanquisher
    [40627] = {40495, 40550, 40559, 40418, 40463, 40469, 40471},
    -- Legplates of the Lost Conqueror
    [40634] = {40572, 40577, 40583, 40448, 40457, 40422},
    -- Legplates of the Lost Protector
    [40635] = {40529, 40547, 40506, 40512, 40517, 40522},
    -- Legplates of the Lost Vanquisher
    [40636] = {40500, 40556, 40567, 40417, 40462, 40468, 40493},
    -- Crown of the Lost Conqueror
    [40631] = {40571, 40576, 40581, 40447, 40456, 40421},
    -- Valorous Dreadnaught Helmet
    [40528] = {40546, 40505, 40510, 40516, 40521},
    -- Crown of the Lost Vanquisher
    [40633] = {40499, 40554, 40565, 40416, 40461, 40467, 40473},
    
    
    -- OS 10
    
    -- Gloves of the Lost Conqueror
    [40613] = {39632, 39634, 39639, 39519, 39530, 39500},
    -- Gloves of the Lost Protector
    [40614] = {39609, 39622, 39582, 39591, 39593, 39601},
    -- Gloves of the Lost Vanquisher
    [40615] = {39560, 39618, 39624, 39495, 39543, 39544, 39557},
    
    
    -- OS 25
    
    -- Gauntlets of the Lost Conqueror
    [40628] = {40570, 40575, 40580, 40445, 40454, 40420},
    -- Gauntlets of the Lost Protector
    [40629] = {40527, 40545, 40504, 40509, 40515, 40520},
    -- Gauntlets of the Lost Vanquisher
    [40630] = {40496, 40552, 40563, 40415, 40460, 40466, 40472},
    
    
    -- Ulduar 10
    
    -- Reply-Code Alpha
    [46052] = {46320, 46321, 46322, 46323},
    -- Leggings of the Wayward Conqueror
    [45650] = {45371, 45379, 45384, 45388, 45394, 45420},
    -- Leggings of the Wayward Protector
    [45651] = {45427, 45432, 45362, 45403, 45409, 45416},
    -- Leggings of the Wayward Vanquisher
    [45652] = {45399, 45338, 45343, 45367, 45347, 45353, 45357},
    -- Spaulders of the Wayward Conqueror
    [45659] = {45373, 45380, 45385, 45390, 45393, 45422},
    -- Spaulders of the Wayward Protector
    [45660] = {45428, 45433, 45363, 45404, 45410, 45415},
    -- Spaulders of the Wayward Vanquisher
    [45661] = {45400, 45339, 45344, 45369, 45349, 45352, 45359},
    -- Gloves of the Wayward Conqueror
    [45644] = {45370, 45376, 45383, 45387, 45392, 45419},
    -- Gloves of the Wayward Protector
    [45645] = {45426, 45430, 45360, 45401, 45406, 45414},
    -- Gloves of the Wayward Vanquisher
    [45646] = {45397, 45337, 45341, 46131, 45345, 45351, 45355},
    -- Helm of the Wayward Conqueror
    [45647] = {45372, 45377, 45382, 45386, 45391, 45417},
    -- Helm of the Wayward Protector
    [45648] = {45425, 45431, 45361, 45402, 45408, 45412},
    -- Helm of the Wayward Vanquisher
    [45649] = {45398, 45336, 45342, 45365, 45346, 45356, 46313},
    -- Chestguard of the Wayward Conqueror
    [45635] = {45374, 45375, 45381, 45389, 45395, 45421},
    -- Chestguard of the Wayward Protector
    [45636] = {45424, 45429, 45364, 45405, 45411, 45413},
    -- Chestguard of the Wayward Vanquisher
    [45637] = {45396, 45335, 45340, 45368, 45348, 45354, 45358},
    
    
    -- Ulduar 25
    
    -- Fragment of Val'anyr
    [45038] = {45039, 45896, 46017},
    -- Reply-Code Alpha
    [46053] = {45588, 45618, 45608, 45614},
    -- Breastplate of the Wayward Conqueror
    [45632] = {46154, 46173, 46178, 46168, 46193, 46137},
    -- Breastplate of the Wayward Protector
    [45633] = {46146, 46162, 46141, 46198, 46205, 46206},
    -- Breastplate of the Wayward Vanquisher
    [45634] = {46123, 46111, 46118, 46130, 46159, 46186, 46194},
    -- Crown of the Wayward Conqueror
    [45638] = {46156, 46175, 46180, 46172, 46197, 46140},
    -- Crown of the Wayward Protector
    [45639] = {46151, 46166, 46143, 46201, 46209, 46212},
    -- Crown of the Wayward Vanquisher
    [45640] = {46125, 46115, 46120, 46129, 46161, 46184, 46191},
    -- Legplates of the Wayward Conqueror
    [45653] = {46153, 46176, 46181, 46170, 46195, 46139},
    -- Legplates of the Wayward Protector
    [45654] = {46150, 46169, 46144, 46202, 46208, 46210},
    -- Legplates of the Wayward Vanquisher
    [45655] = {46126, 46116, 46121, 46133, 46160, 46185, 46192},
    -- Gauntlets of the Wayward Conqueror
    [45641] = {46155, 46174, 46179, 46163, 46188, 46135},
    -- Gauntlets of the Wayward Protector
    [45642] = {46148, 46164, 46142, 46199, 46200, 46207},
    -- Gauntlets of the Wayward Vanquisher
    [45643] = {46124, 46113, 46119, 46132, 46158, 46183, 46189},
    -- Mantle of the Wayward Conqueror
    [45656] = {46152, 46177, 46182, 46165, 46190, 46136},
    -- Mantle of the Wayward Protector
    [45657] = {46149, 46167, 46145, 46203, 46204, 46211},
    -- Mantle of the Wayward Vanquisher
    [45658] = {46127, 46117, 46122, 46134, 46157, 46187, 46196},
    
    
    -- ToC 10/25
    
    -- Trophy of the Crusade
    [47242] = {
        -- Alliance
        47778, 47781, 47779, 47782, 47780,
        47984, 47987, 47986, 47983, 47985, 48078, 48081, 48080, 48077, 48079,
        48225, 48227, 48223, 48224, 48226,
        48257, 48259, 48255, 48256, 48258,
        48430, 48454, 48450, 48452, 48446, 48378, 48380, 48376, 48377, 48379,
        48540, 48542, 48538, 48539, 48541, 48483, 48485, 48481, 48482, 48484,
        47754, 47757, 47756, 47753, 47755,
        48134, 48137, 48136, 48133, 48135, 48164, 48167, 48166, 48163, 48165, 48211, 48208, 48209, 48212, 48210,
        48287, 48289, 48285, 48286, 48288, 48318, 48320, 48316, 48317, 48319, 48348, 48350, 48346, 48347, 48349,
        48577, 48579, 48575, 48576, 48578, 48639, 48637, 48641, 48640, 48638, 48609, 48611, 48607, 48608, 48610,
        
        -- Horde
        47804, 47807, 47806, 47803, 47805,
        48065, 48062, 48063, 48066, 48064, 48095, 48092, 48093, 48096, 48094,
        48240, 48238, 48242, 48241, 48239,
        48272, 48270, 48274, 48273, 48271,
        48463, 48465, 48461, 48462, 48464, 48393, 48395, 48391, 48392, 48394,
        48555, 48553, 48557, 48556, 48554, 48498, 48496, 48500, 48499, 48497,
        47771, 47768, 47769, 47772, 47770,
        48151, 48148, 48149, 48152, 48150, 48181, 48178, 48179, 48182, 48180, 48194, 48197, 48196, 48193, 48195,
        48302, 48304, 48300, 48301, 48303, 48333, 48331, 48335, 48334, 48332, 48363, 48361, 48365, 48364, 48362,
        48592, 48590, 48594, 48593, 48591, 48659, 48661, 48657, 48658, 48660, 48624, 48622, 48626, 48625, 48623,
    },
    
    -- Regalia of the Grand Conqueror
    [47557] = {
        -- Alliance
        47789, 47792, 47791, 47788, 47790,
        48035, 48029, 48031, 48037, 48033, 48085, 48082, 48083, 48086, 48084,
        48582, 48580, 48584, 48583, 48581, 48644, 48646, 48642, 48643, 48645, 48614, 48612, 48616, 48615, 48613,
        
        -- Horde
        47796, 47793, 47794, 47797, 47795,
        48058, 48061, 48060, 48057, 48059, 48088, 48091, 48090, 48087, 48089,
        48587, 48585, 48589, 48588, 48586, 48649, 48647, 48651, 48650, 48648, 48619, 48621, 48617, 48618, 48620,
    },
    
    -- Regalia of the Grand Protector
    [47558] = {
        -- Alliance
        48262, 48260, 48264, 48263, 48261,
        48433, 48455, 48451, 48453, 48447, 48383, 48381, 48385, 48384, 48382,
        48292, 48290, 48294, 48293, 48291, 48323, 48321, 48325, 48324, 48322, 48353, 48351, 48355, 48354, 48352,
        
        -- Horde
        48267, 48269, 48265, 48266, 48268,
        48468, 48470, 48466, 48467, 48469, 48398, 48400, 48396, 48397, 48399,
        48307, 48309, 48305, 48306, 48308, 48328, 48330, 48326, 48327, 48329, 48358, 48360, 48356, 48357, 48359,
    },
    
    -- Regalia of the Grand Vanquisher
    [47559] = {
        -- Alliance
        48230, 48228, 48232, 48231, 48229,
        48545, 48543, 48547, 48546, 48544, 48488, 48486, 48490, 48489, 48487,
        47761, 47758, 47759, 47762, 47760,
        48141, 48138, 48139, 48142, 48140, 48171, 48168, 48169, 48172, 48170, 48204, 48207, 48206, 48203, 48205,
        
        -- Horde
        48235, 48237, 48233, 48234, 48236,
        48550, 48552, 48548, 48549, 48551, 48493, 48495, 48491, 48492, 48494,
        47764, 47767, 47766, 47763, 47765,
        48144, 48147, 48146, 48143, 48145, 48174, 48177, 48176, 48173, 48175, 48201, 48198, 48199, 48202, 48200,
    },
    
    
    -- Onyxia 10/25
    
    [49644] = {49485, 49486, 49487}, -- Head of Onyxia
    
    [49294] = {36919, 36922, 36931, 36928, 36934, 36925}, -- Ashen Sack of Gems
    
    
    -- ICC 10/25
    
    [50274] = {49623},
    
    -- Conqueror's Mark of Sanctification (Normal)
    [52027] = {
        51208, 51205, 51206, 51209, 51207,
        51178, 51175, 51176, 51179, 51177, 51184, 51182, 51180, 51183, 51181,
        51167, 51166, 51165, 51169, 51168, 51173, 51170, 51174, 51172, 51171, 51162, 51160, 51164, 51163, 51161,
    },
    
    -- Protector's Mark of Sanctification (Normal)
    [52026] = {
        51153, 51151, 51150, 51154, 51152,
        51218, 51215, 51219, 51217, 51216, 51212, 51210, 51214, 51213, 51211,
        51192, 51194, 51190, 51191, 51193, 51202, 51204, 51200, 51201, 51203, 51197, 51199, 51195, 51196, 51198,
    },
    
    -- Vanquisher's Mark of Sanctification (Normal)
    [52025] = {
        51187, 51185, 51189, 51188, 51186,
        51133, 51130, 51134, 51132, 51131, 51127, 51125, 51129, 51128, 51126,
        51158, 51155, 51156, 51159, 51157,
        51137, 51135, 51139, 51138, 51136, 51149, 51147, 51145, 51148, 51146, 51143, 51140, 51141, 51144, 51142,
    },
    
    
    -- Conqueror's Mark of Sanctification (Heroic)
    [52030] = {
        51231, 51234, 51233, 51230, 51232,
        51261, 51264, 51263, 51260, 51262, 51255, 51257, 51259, 51256, 51258,
        51272, 51273, 51274, 51270, 51271, 51266, 51269, 51265, 51267, 51268, 51277, 51279, 51275, 51276, 51278,
    },
    
    -- Protector's Mark of Sanctification (Heroic)
    [52029] = {
        51286, 51288, 51289, 51285, 51287,
        51221, 51224, 51220, 51222, 51223, 51227, 51229, 51225, 51226, 51228,
        51247, 51245, 51249, 51248, 51246, 51237, 51235, 51239, 51238, 51236, 51242, 51240, 51244, 51243, 51241,
    },
    
    -- Vanquisher's Mark of Sanctification (Heroic)
    [52028] = {
        51252, 51254, 51250, 51251, 51253,
        51306, 51309, 51305, 51307, 51308, 51312, 51314, 51310, 51311, 51313,
        51281, 51284, 51283, 51280, 51282,
        51302, 51304, 51300, 51301, 51303, 51290, 51292, 51294, 51291, 51293, 51296, 51299, 51298, 51295, 51297,
    },
    
    
    -- T11
    
    -- Crown of the Forlorn Conqueror | Helm of the Forlorn Conqueror
    [65001] = {60249, 60256, 60258, 60359, 60346, 60356, 65260, 65235, 65230, 65221, 65216, 65226},
    -- Crown of the Forlorn Protector | Helm of the Forlorn Protector
    [65000] = {60315, 60308, 60320, 60303, 60325, 60328, 65256, 65246, 65251, 65206, 65266, 65271},
    -- Crown of the Forlorn Vanquisher | Helm of the Forlorn Vanquisher
    [65002] = {60243, 60282, 60277, 60286, 60299, 60341, 60351, 65210, 65200, 65195, 65190, 65241, 65181, 65186},
    
    -- Shoulders of the Forlorn Conqueror | Mantle of the Forlorn Conqueror
    [65088] = {60252, 60253, 60262, 60362, 60348, 60358, 65263, 65238, 65233, 65223, 65218, 65228},
    -- Shoulders of the Forlorn Protector | Mantle of the Forlorn Protector
    [65087] = {60317, 60322, 60311, 60306, 60327, 60331, 65258, 65248, 65253, 65208, 65268, 65273},
    -- Shoulders of the Forlorn Vanquisher | Mantle of the Forlorn Vanquisher
    [65089] = {60246, 60284, 60279, 60289, 60302, 60343, 60353, 65213, 65203, 65198, 65193, 65243, 65183, 65188},
    
    -- Chest of the Forlorn Conqueror
    [67423] = {65262, 65237, 65232, 65219, 65214, 65224},
    -- Chest of the Forlorn Protector
    [67424] = {65254, 65244, 65249, 65204, 65264, 65269},
    -- Chest of the Forlorn Vanquisher
    [67425] = {65212, 65202, 65197, 65192, 65239, 65179, 65184},
    
    -- Gauntlets of the Forlorn Conqueror
    [67429] = {65259, 65234, 65229, 65220, 65225, 65215},
    -- Gauntlets of the Forlorn Protector
    [67430] = {65255, 65245, 65250, 65205, 65265, 65270},
    -- Gauntlets of the Forlorn Vanquisher
    [67431] = {65209, 65199, 65194, 65189, 65240, 65180, 65185},
    
    -- Leggings of the Forlorn Conqueror
    [67428] = {65261, 65236, 65231, 65222, 65217, 65227},
    -- Leggings of the Forlorn Protector
    [67427] = {65257, 65247, 65252, 65207, 65267, 65272},
    -- Leggings of the Forlorn Vanquisher
    [67426] = {65211, 65201, 65196, 65191, 65242, 65182, 65187},
    
    
    -- T12
    
    -- Helm of the Fiery Conqueror | Crown of the Fiery Conqueror
    [71677] = {71282, 71277, 71272, 71093, 71065, 70948, 71595, 71533, 71528, 71519, 71514, 71524},
    -- Helm of the Fiery Protector | Crown of the Fiery Protector
    [71684] = {71051, 71293, 71298, 71303, 71070, 70944, 71503, 71554, 71544, 71549, 71599, 71606},
    -- Helm of the Fiery Vanquisher | Crown of the Fiery Vanquisher
    [71670] = {71287, 71108, 71103, 71098, 71047, 71060, 70954, 71508, 71497, 71492, 71488, 71539, 71478, 71483},
    
    -- Mantle of the Fiery Conqueror | Shoulders of the Fiery Conqueror
    [71680] = {71285, 71280, 71275, 71095, 71067, 70946, 71598, 71536, 71531, 71521, 71516, 71526},
    -- Mantle of the Fiery Protector | Shoulders of the Fiery Protector
    [71687] = {71053, 71295, 71300, 71305, 71072, 70941, 71505, 71556, 71543, 71551, 71603, 71608},
    -- Mantle of the Fiery Vanquisher | Shoulders of the Fiery Vanquisher
    [71673] = {71290, 71111, 71106, 71101, 71049, 71062, 70951, 71511, 71500, 71495, 71490, 71541, 71480, 71485},
    
    -- Chest of the Fiery Conqueror
    [71679] = {71597, 71535, 71530, 71517, 71512, 71522},
    -- Chest of the Fiery Protector
    [71686] = {71501, 71552, 71546, 71547, 71600, 71604},
    -- Chest of the Fiery Vanquisher
    [71672] = {71510, 71499, 71494, 71486, 71537, 71476, 71481},
    
    -- Gauntlets of the Fiery Conqueror
    [71676] = {71594, 71532, 71527, 71518, 71513, 71523},
    -- Gauntlets of the Fiery Protector
    [71683] = {71502, 71553, 71542, 71548, 71601, 71605},
    -- Gauntlets of the Fiery Vanquisher
    [71669] = {71507, 71496, 71491, 71487, 71538, 71477, 71482},
    
    -- Leggings of the Fiery Conqueror
    [71678] = {71596, 71534, 71529, 71520, 71515, 71525},
    -- Leggings of the Fiery Protector
    [71685] = {71504, 71555, 71545, 71550, 71602, 71607},
    -- Leggings of the Fiery Vanquisher
    [71671] = {71509, 71498, 71493, 71489, 71540, 71479, 71484},
    
    
    -- Firelands
    
    -- Firestone upgrades
    [71617] = {
        71641, 71561, 71563, 71564, 69113, 69109, 71559, 71560, 71557, 71562, 71558,
        71579, 71575, 71590, 71587, 71577, 71567, 71580, 71568, 71593, 71592,
    },
    
    
    -- T13
    
    -- Crown of the Corrupted Conqueror
    [78850] = {76767, 78692, 76876, 78693, 77005, 78695, 76347, 78703, 76358, 78700, 76342, 78702},
    -- Crown of the Corrupted Vanquisher
    [78851] = {76983, 78688, 76990, 78689, 77030, 78698, 77037, 78685, 76758, 78691, 77042, 78686},
    -- Crown of the Corrupted Protector
    [78852] = {77025, 78699, 76976, 78687, 77010, 78697, 76213, 78701, 77019, 78696, 76750, 78690, 77015, 78694},
    
    -- Shoulders of the Corrupted Conqueror
    [78859] = {76769, 78746, 76878, 78742, 77007, 78745, 76344, 78750, 76361, 78747, 76339, 78749},
    -- Shoulders of the Corrupted Vanquisher
    [78860] = {76987, 78735, 76992, 78734, 77032, 78737, 77035, 78741, 76760, 78739, 77044, 78733},
    -- Shoulders of the Corrupted Protector
    [78861] = {77027, 78738, 76978, 78736, 77012, 78751, 76216, 78748, 77022, 78744, 76753, 78740, 77017, 78743},
    
    -- Chest of the Corrupted Conqueror
    [78847] = {76765, 78726, 76874, 78727, 77003, 78732, 76345, 78731, 76360, 78728, 76340, 78730},
    -- Chest of the Corrupted Vanquisher
    [78848] = {76984, 78657, 76988, 78658, 77028, 78661, 77039, 78723, 76756, 78725, 77040, 78724},
    -- Chest of the Corrupted Protector
    [78849] = {77023, 78664, 76974, 78659, 77008, 78663, 76215, 78729, 77021, 78662, 76752, 78660, 77013, 78665},
    
    -- Gauntlets of the Corrupted Conqueror
    [78853] = {76766, 78673, 76875, 78675, 77004, 78677, 76348, 78682, 76357, 78683, 76343, 78681},
    -- Gauntlets of the Corrupted Vanquisher
    [78854] = {76985, 78668, 76989, 78669, 77029, 78674, 77038, 78666, 76757, 78672, 77041, 78667},
    -- Gauntlets of the Corrupted Protector
    [78855] = {77024, 78679, 76975, 78670, 77009, 78678, 76212, 78671, 77018, 78676, 76749, 78680, 77014, 78684},
    
    -- Leggings of the Corrupted Conqueror
    [78856] = {76768, 78717, 76877, 78712, 77006, 78715, 76346, 78722, 76359, 78719, 76341, 78721},
    -- Leggings of the Corrupted Vanquisher
    [78857] = {76986, 78706, 76991, 78705, 77031, 78709, 77036, 78711, 76759, 78718, 77043, 78704},
    -- Leggings of the Corrupted Protector
    [78858] = {77026, 78708, 76977, 78707, 77011, 78716, 76214, 78720, 77020, 78714, 76751, 78710, 77016, 78713},
    
    
    -- Dragon Soul
    
    -- Fangs of the Father
    [77952] = {77947, 77948, 77949, 77950},
    
    
    -- T14
    
    -- Helm of the Shadowy Conqueror
    [89259] = {85346, 87106, 85341, 87101, 85321, 87111, 85365, 87120, 85362, 87115, 85370, 87188},
    -- Helm of the Shadowy Vanquisher
    [89258] = {85301, 87126, 85336, 86915, 85316, 86920, 85377, 87008, 85307, 86934, 85357, 86929, 85311, 86925, 85381, 86940},
    -- Helm of the Shadowy Protector
    [89260] = {85333, 87192, 85326, 87199, 85296, 87004, 85291, 87141, 85351, 87131, 85286, 87136, 85390, 87090, 85396, 87086, 85386, 87096},
    
    -- Shoulders of the Shadowy Conqueror
    [89262] = {85344, 87108, 85339, 87103, 85319, 87113, 85368, 87123, 85359, 87118, 85373, 87191},
    -- Shoulders of the Shadowy Vanquisher
    [89261] = {85299, 87128, 85334, 86917, 85314, 86922, 85374, 87011, 85304, 86937, 85354, 86932, 85309, 86927, 85383, 86942},
    -- Shoulders of the Shadowy Protector
    [89263] = {85329, 87196, 85324, 87201, 85294, 87006, 85293, 87143, 85349, 87133, 85284, 87138, 85393, 87093, 85398, 87088, 85384, 87098},
    
    -- Chest of the Shadowy Conqueror
    [89250] = {85348, 87104, 85343, 87099, 85323, 87109, 85367, 87122, 85360, 87117, 85372, 87190},
    -- Chest of the Shadowy Vanquisher
    [89249] = {85303, 87124, 85338, 86913, 85318, 86918, 85375, 87010, 85305, 86936, 85355, 86931, 85313, 86923, 85379, 86938},
    -- Chest of the Shadowy Protector
    [89251] = {85332, 87193, 85328, 87197, 85298, 87002, 85289, 87139, 85353, 87129, 85288, 87134, 85392, 87092, 85394, 87084, 85388, 87094},
    
    -- Gauntlets of the Shadowy Conqueror
    [89256] = {85347, 87105, 85342, 87100, 85322, 87110, 85364, 87119, 85363, 87114, 85369, 87187},
    -- Gauntlets of the Shadowy Vanquisher
    [89255] = {85302, 87125, 85337, 86914, 85317, 86919, 85378, 87007, 85308, 86933, 85358, 86928, 85312, 86924, 85380, 86939},
    -- Gauntlets of the Shadowy Protector
    [89257] = {85331, 87194, 85327, 87198, 85297, 87003, 85290, 87140, 85352, 87130, 85287, 87135, 85389, 87089, 85395, 87085, 85387, 87095},
    
    -- Leggings of the Shadowy Conqueror
    [89253] = {85345, 87107, 85340, 87102, 85320, 87112, 85366, 87121, 85361, 87116, 85371, 87189},
    -- Leggings of the Shadowy Vanquisher
    [89252] = {85300, 87127, 85335, 86916, 85315, 86921, 85376, 87009, 85306, 86935, 85356, 86930, 85310, 86926, 85382, 86941},
    -- Leggings of the Shadowy Protector
    [89254] = {85330, 87195, 85325, 87200, 85295, 87005, 85292, 87142, 85350, 87132, 85285, 87137, 85391, 87091, 85397, 87087, 85385, 87097},
    
    
    -- T15
    
    -- Helm of the Crackling Conqueror
    [96624] = {95287, 96661, 95282, 96656, 95292, 96666, 95301, 96675, 95296, 96670, 95326, 96726},
    -- Helm of the Crackling Protector
    [96625] = {95330, 96730, 95337, 96737, 95257, 96628, 95322, 96696, 95312, 96686, 95317, 96691, 95271, 96645, 95267, 96641, 95277, 96651},
    -- Helm of the Crackling Vanquisher
    [96623] = {95307, 96681, 95227, 96571, 95232, 96576, 95261, 96635, 95246, 96590, 95241, 96585, 95237, 96581, 95252, 96596},
     
    -- Shoulders of the Crackling Conqueror
    [96700] = {95289, 96663, 95284, 96658, 95294, 96668, 95304, 96678, 95299, 96673, 95329, 96729},
    -- Shoulders of the Crackling Protector
    [96701] = {95334, 96734, 95339, 96739, 95259, 96630, 95324, 96698, 95314, 96688, 95319, 96693, 95274, 96648, 95269, 96643, 95279, 96653},
    -- Shoulders of the Crackling Vanquisher
    [96699] = {95309, 96683, 95229, 96573, 95234, 96578, 95264, 96638, 95249, 96593, 95244, 96588, 95239, 96583, 95254, 96598},
     
    -- Chest of the Crackling Conqueror
    [96567] = {95285, 96659, 95280, 96654, 95290, 96664, 95303, 96677, 95298, 96672, 95328, 96728},
    -- Chest of the Crackling Protector
    [96568] = {95331, 96731, 95335, 96735, 95255, 96626, 95320, 96694, 95310, 96684, 95315, 96689, 95273, 96647, 95265, 96639, 95275, 96649},
    -- Chest of the Crackling Vanquisher
    [96566] = {95305, 96679, 95225, 96569, 95230, 96574, 95263, 96637, 95248, 96592, 95243, 96587, 95235, 96579, 95250, 96594},
     
    -- Gauntlets of the Crackling Conqueror
    [96600] = {95286, 96660, 95281, 96655, 95291, 96665, 95300, 96674, 95295, 96669, 95325, 96725},
    -- Gauntlets of the Crackling Protector
    [96601] = {95332, 96732, 95336, 96736, 95256, 96627, 95321, 96695, 95311, 96685, 95316, 96690, 95270, 96644, 95266, 96640, 95276, 96650},
    -- Gauntlets of the Crackling Vanquisher
    [96599] = {95306, 96680, 95226, 96570, 95231, 96575, 95260, 96634, 95245, 96589, 95240, 96584, 95236, 96580, 95251, 96595},
     
    -- Leggings of the Crackling Conqueror
    [96632] = {95288, 96662, 95283, 96657, 95293, 96667, 95302, 96676, 95297, 96671, 95327, 96727},
    -- Leggings of the Crackling Protector
    [96633] = {95333, 96733, 95338, 96738, 95258, 96629, 95323, 96697, 95313, 96687, 95318, 96692, 95272, 96646, 95268, 96642, 95278, 96652},
    -- Leggings of the Crackling Vanquisher
    [96631] = {95308, 96682, 95228, 96572, 95233, 96577, 95262, 96636, 95247, 96591, 95242, 96586, 95238, 96582, 95253, 96597},
    
    
    -- T16
    
    -- Helm of the Cursed Conqueror
    [99724] = {99135, 99376, 99138, 99379, 99128, 99370, 99122, 99360, 99117, 99366, 99097, 99425},
    -- Helm of the Cursed Protector
    [99725] = {99206, 99418, 99203, 99409, 99157, 99402, 99093, 99332, 99109, 99353, 99103, 99341, 99148, 99389, 99156, 99393, 99142, 99384},
    -- Helm of the Cursed Vanquisher
    [99723] = {99114, 99348, 99194, 99337, 99190, 99323, 99161, 99398, 99175, 99433, 99178, 99436, 99182, 99328, 99164, 99421},
    
    
    -- Shoulders of the Cursed Conqueror
    [99718] = {99125, 99378, 99132, 99373, 99130, 99364, 99111, 99363, 99120, 99358, 99205, 99417},
    -- Shoulders of the Cursed Protector
    [99719] = {99200, 99414, 99196, 99407, 99159, 99404, 99095, 99334, 99100, 99346, 99105, 99343, 99151, 99381, 99146, 99395, 99144, 99386},
    -- Shoulders of the Cursed Vanquisher
    [99717] = {99116, 99350, 99187, 99339, 99179, 99325, 99153, 99401, 99169, 99428, 99173, 99431, 99184, 99322, 99166, 99423},
    
    -- Chest of the Cursed Conqueror
    [99715] = {99133, 99374, 99136, 99387, 99126, 99368, 99110, 99362, 99119, 99357, 99204, 99416},
    -- Chest of the Cursed Protector
    [99716] = {99197, 99411, 99201, 99415, 99167, 99405, 99106, 99344, 99107, 99351, 99101, 99347, 99150, 99391, 99154, 99396, 99140, 99382},
    -- Chest of the Cursed Vanquisher
    [99714] = {99112, 99356, 99192, 99335, 99188, 99330, 99152, 99400, 99177, 99427, 99172, 99430, 99180, 99326, 99170, 99419},
    
    -- Gauntlets of the Cursed Conqueror
    [99721] = {99134, 99375, 99137, 99380, 99127, 99369, 99121, 99359, 99131, 99365, 99096, 99424},
    -- Gauntlets of the Cursed Protector
    [99722] = {99198, 99412, 99202, 99408, 99168, 99406, 99092, 99345, 99108, 99352, 99102, 99340, 99147, 99388, 99155, 99392, 99141, 99383},
    -- Gauntlets of the Cursed Vanquisher
    [99720] = {99113, 99355, 99193, 99336, 99189, 99331, 99160, 99397, 99174, 99432, 99185, 99435, 99181, 99327, 99163, 99420},
    
    -- Leggings of the Cursed Conqueror
    [99712] = {99124, 99377, 99139, 99372, 99129, 99371, 99123, 99361, 99118, 99367, 99098, 99426},
    -- Leggings of the Cursed Protector
    [99713] = {99199, 99413, 99195, 99410, 99158, 99403, 99094, 99333, 99099, 99354, 99104, 99342, 99149, 99390, 99145, 99394, 99143, 99385},
    -- Leggings of the Cursed Vanquisher
    [99726] = {99115, 99349, 99186, 99338, 99191, 99324, 99162, 99399, 99176, 99434, 99171, 99429, 99183, 99329, 99165, 99422},
};

for token, rewards in pairs(tokenMap) do
    if LootReserve.Data.TokenMap.Rewards[token] then
        geterrorhandler()("[LootReserve] Duplicate token detected: " .. token);
    end
    LootReserve.Data.TokenMap.Rewards[token] = rewards;
    
    for _, reward in ipairs(rewards) do
        if LootReserve.Data.TokenMap.Tokens[reward] then
            geterrorhandler()("[LootReserve] Duplicate reward detected: " .. reward);
        end
        LootReserve.Data.TokenMap.Tokens[reward] = token;
    end
end


local heroicMirrors = {
    -- Season of Discovery
    
    -- Molten
    [228508] = 228128, -- Hammer of The Black Anvil
    [229374] = 228139, -- Fist of the Firesworn
    [229378] = 228145, -- Magmadar's Right Claw
    [229377] = 228146, -- Magmadar's Left Claw
    [229373] = 228160, -- Faithbringer
    [228459] = 228229, -- Obsidian Edged Blade
    [228463] = 228248, -- Earthshaker
    [228519] = 228252, -- Striker's Mark
    [229376] = 228263, -- Sorcerous Dagger
    [228462] = 228264, -- Aurastone Hammer
    [228506] = 228265, -- Brutality Blade
    [228702] = 228266, -- Drillborer Disk
    [229372] = 228267, -- Gutgore Ripper
    [228517] = 228269, -- Azuresong Mageblade
    [228922] = 228271, -- Staff of Dominance
    [229380] = 228272, -- Shadowstrike
    [228701] = 228277, -- Core Hound Tooth
    [229382] = 228278, -- Hyperthermically Insulated Lava Dredger
    [228461] = 228288, -- Bonereaver's Edge
    [228511] = 228296, -- Perdition's Blade
    [228460] = 228299, -- Spinal Reaper
    [229379] = 228350, -- Eskhandar's Right Claw
    
    -- Shadowflame
    [232566] = 230242, -- The Untamed Blade
    [232567] = 230241, -- Spineshatter
    [232565] = 230247, -- Dragonfang Blade
    [232557] = 230794, -- Claw of Chromaggus
    [232564] = 230254, -- Maladath, Runed Blade of the Black Flight
    [232558] = 230747, -- Chromatically Tempered Sword
    [232562] = 230271, -- Drake Talon Cleaver
    [232563] = 230270, -- Shadow Wing Focus Staff
    [232556] = 230813, -- Staff of the Shadow Flame
    [232559] = 230738, -- Herald of Woe
    [232551] = 230844, -- Draconic Maul
    [232552] = 230838, -- Lok'amir il Romathis
    [232555] = 230837, -- Crul'shorukh, Edge of Chaos
    [232550] = 230818, -- Ashkandi, Greatsword of the Brotherhood
    [232561] = 230276, -- Claw of the Black Drake
    [232576] = 232357, -- Draconic Avenger
    [232577] = 230845, -- Doom's Edge
    [232606] = 230801, -- Ashjre'thul, Crossbow of Smiting
    [232607] = 230253, -- Heartstriker
    [232608] = 230726, -- Dragonbreath Hand Cannon
    
    
    -- Bloodied
    [231856] = 231293, -- Ancient Hakkari Manslayer
    [231852] = 231302, -- Gurubashi Dwarf Destroyer
    [231854] = 231315, -- Zin'rokh, Destroyer of Worlds
    [231855] = 231301, -- Fang of the Faceless
    [231857] = 231308, -- Touch of Chaos
    [231858] = 231296, -- Bloodcaller
    [231853] = 231309, -- Warblade of the Hakkari
    [231869] = 230992, -- Warblade of the Hakkari
    [231867] = 230989, -- Bloodlord's Defender
    [231870] = 230991, -- Halberd of Smiting
    [231860] = 231004, -- Jin'do's Judgement
    [231859] = 231002, -- Jin'do's Hexxer
    [231875] = 230925, -- Thekal's Grasp
    [231873] = 230868, -- Zulian Stone Axe
    [231876] = 230930, -- Zulian Slicer
    [231874] = 230865, -- Fang of Venoxis
    [231850] = 230939, -- Will of Arlokk
    [231851] = 230934, -- Arlokk's Grasp
    [231861] = 230911, -- Jeklik's Crusher
    [231866] = 230918, -- Mar'li's Touch
    [231848] = 231016, -- Nat Pagle's Fish Terminator
    [231849] = 231272, -- Tigule's Harpoon
    [231847] = 231274, -- Gri'lek's Grinder
    [231846] = 231273, -- Gri'lek's Carver
    [231863] = 231276, -- Thoughtblighter
    [231862] = 231275, -- Blazefury Retributer
    [231864] = 231277, -- Pitchfork of Madness
    [232310] = 232309, -- Renataki's Soul Conduit
    [231871] = 231279, -- Wushoolay's Poker
    [231872] = 231278, -- Hoodoo Hunting Bow
    [231868] = 230993, -- Mandokir's Sting
    [231865] = 230863, -- Zulian Scepter of Rites
    
    
    -- ToC 10 Alliance
    [47617] = 47921, -- Icehowl Cinch
    [47613] = 47923, -- Shoulderpads of the Glacial Wilds
    [47608] = 47919, -- Acidmaw Boots
    [47616] = 47926, -- Shoulderguards of the Spirit Walker
    [47610] = 47916, -- Armbands of the Northern Stalker
    [47611] = 47918, -- Dreadscale Armguards
    [47609] = 47917, -- Gauntlets of Rising Anger
    [47615] = 47924, -- Belt of the Frozen Reach
    [47614] = 47925, -- Girdle of the Impaler
    [47607] = 47915, -- Collar of Ceaseless Torment
    [47578] = 47920, -- Carnivorous Band
    [47612] = 47922, -- Rod of Imprisoned Souls
    [47663] = 47927, -- Felspark Bindings
    [47620] = 47931, -- Leggings of the Demonic Messenger
    [47669] = 47929, -- Belt of the Winter Solstice
    [47621] = 47932, -- Girdle of the Farseer
    [49235] = 49238, -- Boots of Tortured Space
    [47683] = 47933, -- Sentinel Scouting Greaves
    [47680] = 47935, -- Armguards of the Nether Lord
    [47711] = 47937, -- Girdle of the Nether Champion
    [47619] = 47930, -- Amulet of Binding Elements
    [47679] = 47939, -- Endurance of the Infernal
    [47618] = 47928, -- Firestorm Ring
    [47703] = 47934, -- Planestalker Signet
    [47676] = 47938, -- Dirk of the Night Watch
    [47721] = 47940, -- Sandals of the Silver Magus
    [47719] = 47945, -- Gloves of the Silver Assassin
    [47718] = 47942, -- Helm of the Silver Ranger
    [47717] = 47943, -- Faceplate of the Silver Champion
    [47720] = 47944, -- Pauldrons of the Silver Defender
    [47728] = 47947, -- Binding Light
    [47727] = 47949, -- Fervor of the Frostborn
    [47726] = 47946, -- Talisman of Volatile Power
    [47725] = 47948, -- Victor's Call
    [47724] = 47941, -- Blade of the Silver Disciple
    [47745] = 47956, -- Gloves of Looming Shadow
    [49231] = 49234, -- Boots of the Grieving Soul
    [47746] = 47959, -- Helm of the Snowy Grotto
    [47739] = 47954, -- Armor of Shifting Shadows
    [47744] = 47961, -- Gloves of the Azure Prophet
    [47738] = 47952, -- Sabatons of the Lingering Vortex
    [47747] = 47957, -- Darkbane Pendant
    [47700] = 47955, -- Loop of the Twin Val'kyr
    [47742] = 47958, -- Chalice of Benedictus
    [47736] = 47953, -- Icefall Blade
    [47737] = 47951, -- Reckoning
    [47743] = 47960, -- Enlightenment
    [47740] = 47950, -- The Diplomat
    [47838] = 47974, -- Vestments of the Sleepless
    [47837] = 47977, -- Cinch of the Undying
    [47832] = 47972, -- Spaulders of the Snow Bandit
    [47813] = 47965, -- Helmet of the Crypt Lord
    [47829] = 47969, -- Pauldrons of the Timeless Hunter
    [47811] = 47964, -- Chestguard of the Warden
    [47836] = 47976, -- Legplates of the Immortal Spider
    [47830] = 47970, -- Legplates of the Silver Hand
    [47810] = 47967, -- Crusader's Glory
    [47814] = 47971, -- Westfall Saber
    [47808] = 47966, -- The Lion's Maw
    [47809] = 47962, -- Argent Resolve
    [47816] = 47973, -- The Grinder
    [47834] = 47979, -- Fordragon Blades
    [47815] = 47968, -- Cold Convergence
    [47835] = 47978, -- Bulwark of the Royal Guard
    [47812] = 47963, -- Vigilant Ward
    [47741] = 47975, -- Baelgun's Heavy Crossbow
    
    -- ToC 10 Horde
    [47855] = 47994, -- Icehowl Binding
    [47857] = 47996, -- Pauldrons of the Glacial Wilds
    [47853] = 47992, -- Acidmaw Treads
    [47860] = 47999, -- Pauldrons of the Spirit Walker
    [47850] = 47989, -- Bracers of the Northern Stalker
    [47852] = 47991, -- Dreadscale Bracers
    [47851] = 47990, -- Gauntlets of Mounting Anger
    [47859] = 47998, -- Belt of the Impaler
    [47858] = 47997, -- Girdle of the Frozen Reach
    [47849] = 47988, -- Collar of Unending Torment
    [47854] = 47993, -- Gormok's Band
    [47856] = 47995, -- Scepter of Imprisoned Souls
    [47861] = 48000, -- Felspark Bracers
    [47865] = 48004, -- Legwraps of the Demonic Messenger
    [47863] = 48002, -- Belt of the Bloodhoof Emissary
    [47866] = 48005, -- Darkspear Ritual Binding
    [49236] = 49237, -- Sabatons of Tortured Space
    [47867] = 48006, -- Warsong Poacher's Greaves
    [47869] = 48008, -- Armplates of the Nether Lord
    [47870] = 48009, -- Belt of the Nether Champion
    [47872] = 48011, -- Fortitude of the Infernal
    [47864] = 48003, -- Pendant of Binding Elements
    [47862] = 48001, -- Firestorm Band
    [47868] = 48007, -- Planestalker Band
    [47871] = 48010, -- Orcish Deathblade
    [47873] = 48012, -- Sunreaver Magus' Sandals
    [47878] = 48017, -- Sunreaver Assassin's Gloves
    [47875] = 48014, -- Sunreaver Ranger's Helm
    [47876] = 48015, -- Sunreaver Champion's Faceplate
    [47877] = 48016, -- Sunreaver Defender's Pauldrons
    [47880] = 48019, -- Binding Stone
    [47882] = 48021, -- Eitrigg's Oath
    [47879] = 48018, -- Fetish of Volatile Power
    [47881] = 48020, -- Vengeance of the Forsaken
    [47874] = 48013, -- Sunreaver Disciple's Blade
    [47889] = 48028, -- Looming Shadow Wraps
    [49232] = 49233, -- Sandals of the Grieving Soul
    [47891] = 48034, -- Helm of the High Mesa
    [47887] = 48026, -- Vest of Shifting Shadows
    [47893] = 48038, -- Sen'jin Ritualist Gloves
    [47885] = 48024, -- Greaves of the Lingering Vortex
    [47890] = 48030, -- Darkbane Amulet
    [47888] = 48027, -- Band of the Twin Val'kyr
    [47913] = 48032, -- Lightbane Focus
    [47886] = 48025, -- Nemesis Blade
    [47884] = 48023, -- Edge of Agony
    [47892] = 48036, -- Illumination
    [47883] = 48022, -- Widebarrel Flintlock
    [47906] = 48051, -- Robes of the Sleepless
    [47909] = 48054, -- Belt of the Eternal
    [47904] = 48049, -- Shoulderpads of the Snow Bandit
    [47897] = 48042, -- Helm of the Crypt Lord
    [47901] = 48046, -- Pauldrons of the Shadow Hunter
    [47896] = 48041, -- Stoneskin Chestplate
    [47902] = 48047, -- Legplates of Redeemed Blood | Legplates of the Redeemed Blood Knight
    [47908] = 48053, -- Sunwalker Legguards
    [47899] = 48044, -- Ardent Guard
    [47903] = 48048, -- Forsaken Bonecarver
    [47898] = 48043, -- Frostblade Hatchet
    [47894] = 48039, -- Mace of the Earthborn Chieftain
    [47905] = 48050, -- Blackhorn Bludgeon
    [47911] = 48056, -- Anguish
    [47900] = 48045, -- Perdition
    [47910] = 48055, -- Aegis of the Coliseum
    [47895] = 48040, -- Pride of the Kor'kron
    [47907] = 48052, -- Darkmaw Crossbow
    
    -- ToC 25 Alliance
    [46992] = 46993, -- Flowing Vestments of Ascent
    [46972] = 46973, -- Cord of the Tenebrous Mist
    [46974] = 46975, -- Leggings of the Broken Beast
    [46988] = 46989, -- Boots of the Unrelenting Storm
    [46960] = 46965, -- Breastplate of Cruel Intent
    [46990] = 46991, -- Belt of the Ice Burrower
    [46962] = 46968, -- Chestplate of the Towering Monstrosity
    [46961] = 46967, -- Boneshatter Armplates
    [46985] = 46986, -- Boots of the Courageous
    [46970] = 46971, -- Drape of the Untamed Predator
    [46976] = 46977, -- Shawl of the Refreshing Winds
    [46959] = 46966, -- Band of the Violent Temperment
    [46979] = 46980, -- Blade of Tarasque
    [46958] = 46969, -- Steel Bladebreaker
    [46963] = 46964, -- Crystal Plated Vanguard
    [47051] = 47062, -- Leggings of the Soothing Touch
    [47000] = 47004, -- Cuirass of Calamitous Fate
    [47055] = 47066, -- Bracers of the Autumn Willow
    [47056] = 47068, -- Bracers of Cloudy Omen
    [46999] = 47002, -- Bloodbath Belt
    [47057] = 47067, -- Legplates of Failing Light
    [47052] = 47061, -- Legguards of Feverish Dedication
    [46997] = 47003, -- Dawnbreaker Greaves
    [47042] = 47063, -- Pride of the Eredar
    [47043] = 47060, -- Charge of the Demon Lord
    [47223] = 47224, -- Ring of the Darkmender
    [47041] = 47059, -- Solace of the Defeated
    [47053] = 47064, -- Symbol of Transgression
    [46996] = 47001, -- Lionhead Slasher
    [46994] = 46995, -- Talonstrike
    [47081] = 47084, -- Cord of Biting Cold
    [47092] = 47097, -- Boots of the Mourning Widow
    [47094] = 47096, -- Vestments of the Shattered Fellowship
    [47071] = 47077, -- Treads of the Icewalker
    [47073] = 47074, -- Bracers of the Untold Massacre
    [47083] = 47087, -- Legguards of Concealed Hatred
    [47090] = 47099, -- Boots of Tremoring Earth
    [47082] = 47086, -- Chestplate of the Frostborn Hero
    [47093] = 47098, -- Vambraces of the Broken Bond
    [47072] = 47076, -- Girdle of Bloodied Scars
    [47089] = 47095, -- Cloak of Displacement
    [47070] = 47075, -- Ring of Callous Aggression
    [47080] = 47088, -- Satrina's Impeding Scarab
    [47069] = 47078, -- Justicebringer
    [47079] = 47085, -- Bastion of Purity
    [47126] = 47129, -- Skyweaver Robes
    [47141] = 47143, -- Bindings of Dark Essence
    [47107] = 47112, -- Belt of the Merciless Killer
    [47140] = 47145, -- Cord of Pale Thorns
    [47106] = 47109, -- Sabatons of Ruthless Judgment
    [47142] = 47147, -- Breastplate of the Frozen Lake
    [47108] = 47111, -- Bracers of the Shieldmaiden
    [47121] = 47132, -- Legguards of Ascension
    [47116] = 47133, -- The Arbiter's Muse
    [47105] = 47110, -- The Executioner's Malice
    [47139] = 47144, -- Wail of the Val'kyr
    [47115] = 47131, -- Death's Verdict
    [47138] = 47146, -- Chalice of Searing Light
    [47104] = 47113, -- Twin Spike
    [47114] = 47130, -- Lupine Longstaff
    [47203] = 47208, -- Armbands of the Ashen Saint
    [47235] = 47236, -- Gloves of the Lifeless Touch
    [47187] = 47189, -- Leggings of the Deepening Void
    [47194] = 47205, -- Footpads of the Icy Floe
    [47151] = 47155, -- Bracers of Dark Determination
    [47186] = 47190, -- Legwraps of the Awakening
    [47204] = 47209, -- Chestguard of Flowing Elements
    [47152] = 47153, -- Belt of Deathly Dominion
    [47184] = 47191, -- Legguards of the Lurking Threat
    [47234] = 47240, -- Gloves of Bitter Reprisal
    [47195] = 47207, -- Belt of the Forgotten Martyr
    [47150] = 47154, -- Greaves of the 7th Legion
    [47225] = 47238, -- Maiden's Favor
    [47183] = 47192, -- Strength of the Nerub
    [47054] = 47237, -- Band of Deplorable Violence
    [47149] = 47157, -- Signet of the Traitor King
    [47182] = 47188, -- Reign of the Unliving
    [47148] = 47156, -- Stormpike Cleaver
    [47193] = 47206, -- Misery's End
    [47233] = 47239, -- Archon Glaive
    
    -- ToC 25 Horde
    [47264] = 47425, -- Flowing Robes of Ascent
    [47258] = 47419, -- Belt of the Tenebrous Mist
    [47259] = 47420, -- Legwraps of the Broken Beast
    [47262] = 47423, -- Boots of the Harsh Winter
    [47251] = 47412, -- Cuirass of Cruel Intent
    [47265] = 47426, -- Binding of the Ice Burrower
    [47254] = 47415, -- Hauberk of the Towering Monstrosity
    [47253] = 47414, -- Boneshatter Vambraces
    [47263] = 47424, -- Sabatons of the Courageous
    [47257] = 47418, -- Cloak of the Untamed Predator
    [47256] = 47417, -- Drape of the Refreshing Winds
    [47252] = 47413, -- Ring of the Violent Temperament
    [47261] = 47422, -- Barb of Tarasque
    [47255] = 47416, -- Stygian Bladebreaker
    [47260] = 47421, -- Forlorn Barrier
    [47274] = 47435, -- Pants of the Soothing Touch
    [47270] = 47431, -- Vest of Calamitous Fate
    [47277] = 47438, -- Bindings of the Autumn Willow
    [47280] = 47441, -- Wristwraps of Cloudy Omen
    [47268] = 47429, -- Bloodbath Girdle
    [47279] = 47440, -- Leggings of Failing Light
    [47273] = 47434, -- Legplates of Feverish Dedication
    [47269] = 47430, -- Dawnbreaker Sabatons
    [47275] = 47436, -- Pride of the Demon Lord
    [47272] = 47433, -- Charge of the Eredar
    [47278] = 47439, -- Circle of the Darkmender
    [47271] = 47432, -- Solace of the Fallen
    [47276] = 47437, -- Talisman of Heedless Sins
    [47266] = 47427, -- Blood Fury
    [47267] = 47428, -- Death's Head Crossbow
    [47286] = 47447, -- Belt of Biting Cold
    [47293] = 47454, -- Sandals of the Mourning Widow
    [47292] = 47453, -- Robes of the Shattered Fellowship
    [47284] = 47445, -- Icewalker Treads
    [47281] = 47442, -- Bracers of the Silent Massacre
    [47289] = 47450, -- Leggings of Concealed Hatred
    [47295] = 47456, -- Sabatons of Tremoring Earth
    [47288] = 47449, -- Chestplate of the Frostwolf Hero
    [47294] = 47455, -- Bracers of the Broken Bond
    [47283] = 47444, -- Belt of Bloodied Scars
    [47291] = 47452, -- Shroud of Displacement
    [47282] = 47443, -- Band of Callous Aggression
    [47290] = 47451, -- Juggernaut's Vitality
    [47285] = 47446, -- Dual-blade Butcher
    [47287] = 47448, -- Bastion of Resolve
    [47301] = 47462, -- Skyweaver Vestments
    [47306] = 47467, -- Dark Essence Bindings
    [47308] = 47469, -- Belt of Pale Thorns
    [47299] = 47460, -- Belt of the Pitiless Killer
    [47296] = 47457, -- Greaves of Ruthless Judgment
    [47310] = 47471, -- Chestplate of the Frozen Lake
    [47298] = 47459, -- Armguards of the Shieldmaiden
    [47304] = 47465, -- Legplates of Ascension
    [47307] = 47468, -- Cry of the Val'kyr
    [47305] = 47466, -- Legionnaire's Gorget
    [47297] = 47458, -- The Executioner's Vice
    [47303] = 47464, -- Death's Choice
    [47309] = 47470, -- Mystifying Charm
    [47300] = 47461, -- Gouge of the Frigid Heart
    [47302] = 47463, -- Twin's Pact
    [47324] = 47485, -- Bindings of the Ashen Saint
    [47326] = 47487, -- Handwraps of the Lifeless Touch
    [47317] = 47478, -- Breeches of the Deepening Void
    [47321] = 47482, -- Boots of the Icy Floe
    [47313] = 47474, -- Armbands of Dark Determination
    [47318] = 47479, -- Leggings of the Awakening
    [47325] = 47486, -- Cuirass of Flowing Elements
    [47311] = 47472, -- Waistguard of Deathly Dominion
    [47319] = 47480, -- Leggings of the Lurking Threat
    [47330] = 47492, -- Gauntlets of Bitter Reprisal
    [47323] = 47484, -- Girdle of the Forgotten Martyr
    [47312] = 47473, -- Greaves of the Saronite Citadel
    [47328] = 47490, -- Maiden's Adoration
    [47320] = 47481, -- Might of the Nerub
    [47315] = 47476, -- Band of the Traitor King
    [47327] = 47489, -- Lurid Manifestation
    [47316] = 47477, -- Reign of the Dead
    [47314] = 47475, -- Hellscream Slicer
    [47322] = 47483, -- Suffering's End
    [47329] = 47491, -- Hellion Glaive
    
    -- ICC 10
    [50773] = 51930, -- Cord of the Patronizing Practitioner
    [50774] = 51929, -- Coldwraith Bracers
    [50762] = 51935, -- Linked Scourge Vertebrae
    [50775] = 51928, -- Corrupted Silverplate Leggings
    [50772] = 51931, -- Ancient Skeletal Boots
    [50764] = 51933, -- Shawl of Nerubian Silk
    [50763] = 51934, -- Marrowgar's Scratching Choker
    [50339] = 50346, -- Sliver of Pure Ice
    [50771] = 51932, -- Frost Needle
    [50761] = 51936, -- Citadel Enforcer's Claymore
    [50759] = 51938, -- Bone Warden's Splitter
    [50760] = 51937, -- Bonebreaker Scepter
    [50785] = 51918, -- Bracers of Dark Blessings
    [50782] = 51921, -- Sister's Handshrouds
    [50780] = 51923, -- Chestguard of the Frigid Noose
    [50778] = 51925, -- Soulthief's Braided Belt
    [50783] = 51920, -- Boots of the Frozen Seed
    [50777] = 51926, -- Handgrips of Frost and Sleet
    [50784] = 51919, -- Deathspeaker Disciple's Belt
    [50779] = 51924, -- Deathspeaker Zealot's Helm
    [50786] = 51917, -- Ghoul Commander's Cuirass
    [50342] = 50343, -- Whispering Fanged Skull
    [50781] = 51922, -- Scourgelord's Baton
    [50776] = 51927, -- Njorndar Bone Bow
    [50795] = 51908, -- Cord of Dark Suffering
    [50797] = 51906, -- Ice-Reinforced Vrykul Helm
    [50792] = 51911, -- Pauldrons of Lost Hope
    [50789] = 51914, -- Icecrown Rampart Bracers
    [50796] = 51907, -- Bracers of Pale Illumination
    [50788] = 51915, -- Bone Drake's Enameled Boots
    [50791] = 51912, -- Saronite Gargoyle Cloak
    [50790] = 51913, -- Abomination's Bloody Ring
    [50340] = 50345, -- Muradin's Spyglass
    [50793] = 51910, -- Midnight Sun
    [50787] = 51916, -- Frost Giant's Cleaver
    [50794] = 51909, -- Neverending Winter
    [50807] = 51896, -- Thaumaturge's Crackling Cowl
    [50804] = 51899, -- Icecrown Spire Sandals
    [50799] = 51904, -- Scourge Stranglers
    [50806] = 51897, -- Leggings of Unrelenting Blood
    [50800] = 51903, -- Hauberk of a Thousand Cuts
    [50801] = 51902, -- Blade-Scored Carapace
    [50802] = 51901, -- Gargoyle Spit Bracers
    [50808] = 51895, -- Deathforged Legplates
    [50809] = 51894, -- Soulcleave Pendant
    [50803] = 51900, -- Saurfang's Cold-Forged Band
    [50798] = 51905, -- Ramaladni's Blade of Culling
    [50805] = 51898, -- Mag'hari Chieftain's Staff
    [50988] = 51883, -- Bloodstained Surgeon's Shoulderguards
    [50990] = 51882, -- Kilt of Untreated Wounds
    [50985] = 51885, -- Wrists of Septic Shock
    [50858] = 51889, -- Plague-Soaked Leather Leggings
    [50812] = 51891, -- Taldron's Long Neglected Boots
    [50967] = 51886, -- Festergut's Gaseous Gloves
    [50811] = 51892, -- Festering Fingerguards
    [50859] = 51888, -- Cloak of Many Skins
    [50852] = 51890, -- Precious's Putrid Collar
    [50986] = 51884, -- Signet of Putrefaction
    [50810] = 51893, -- Gutbuster
    [50966] = 51887, -- Abracadaver
    [51007] = 51872, -- Ether-Soaked Bracers
    [51005] = 51874, -- Gloves of Broken Fingers
    [51009] = 51870, -- Chestguard of the Failed Experiment
    [51002] = 51877, -- Taldron's Short-Sighted Helm
    [51006] = 51873, -- Shuffling Shoes
    [51000] = 51879, -- Flesh-Shaper's Gurney Strap
    [51008] = 51871, -- Choker of Filthy Diamonds
    [51001] = 51878, -- Rotface's Rupturing Ring
    [51003] = 51876, -- Abomination Knuckles
    [51004] = 51875, -- Lockjaw
    [50998] = 51881, -- Shaft of Glacial Ice
    [51020] = 51859, -- Shoulders of Ruinous Senility
    [51017] = 51862, -- Cauterized Cord
    [51013] = 51866, -- Discarded Bag of Entrails
    [51015] = 51864, -- Shoulderpads of the Morbid Ritual
    [51019] = 51860, -- Rippling Flesh Kilt
    [51014] = 51865, -- Scalpel-Sharpening Shoulderguards
    [51018] = 51861, -- Chestplate of Septic Stitches
    [51012] = 51867, -- Infected Choker
    [51016] = 51863, -- Pendant of Split Veins
    [50341] = 50344, -- Unidentifiable Organ
    [51011] = 51868, -- Flesh-Carving Scalpel
    [51010] = 51869, -- The Facelifter
    [51379] = 51851, -- Bloodsoul Raiment
    [51380] = 51850, -- Pale Corpse Boots
    [51023] = 51856, -- Taldaram's Soft Slippers
    [51325] = 51853, -- Blood-Drinker's Girdle
    [51383] = 51847, -- Spaulders of the Blood Princes
    [51025] = 51854, -- Battle-Maiden's Legguards
    [51382] = 51848, -- Heartsick Mender's Cape
    [51381] = 51849, -- Cerise Coiled Ring
    [51024] = 51855, -- Thrice Fanged Signet
    [51021] = 51858, -- Soulbreaker
    [51022] = 51857, -- Hersir's Greatspear
    [51326] = 51852, -- Wand of Ruby Claret
    [51554] = 51837, -- Cowl of Malefic Repose
    [51552] = 51839, -- Shoulderpads of the Searing Kiss
    [51550] = 51841, -- Ivory-Inlaid Leggings
    [51551] = 51840, -- Chestguard of Siphoned Elements
    [51386] = 51844, -- Throatrender Handguards
    [51556] = 51835, -- Veincrusher Gauntlets
    [51555] = 51836, -- Tightening Waistband
    [51548] = 51842, -- Collar of Haughty Disdain
    [51387] = 51843, -- Seal of the Twilight Queen
    [51384] = 51846, -- Bloodsipper
    [51385] = 51845, -- Stakethrower
    [51553] = 51838, -- Lana'thel's Bloody Nail
    [51777] = 51823, -- Leggings of the Refracted Mind
    [51585] = 51825, -- Sister Svalna's Spangenhelm
    [51565] = 51830, -- Skinned Whelp Shoulders
    [51583] = 51827, -- Stormbringer Gloves
    [51566] = 51829, -- Legguards of the Twisted Dream
    [51586] = 51824, -- Emerald Saint's Spaulders
    [51563] = 51832, -- Taiga Bindings
    [51564] = 51831, -- Ironrope Belt of Ymirjar
    [51584] = 51826, -- Lich Wrappings
    [51562] = 51833, -- Oxheart
    [51582] = 51828, -- Sister Svalna's Aether Staff
    [51561] = 51834, -- Dreamhunter's Carbine
    [51790] = 51813, -- Robes of Azure Downfall
    [51783] = 51820, -- Vambraces of the Frost Wyrm Queen
    [51789] = 51814, -- Icicle Shapers
    [51792] = 51811, -- Shoulderguards of Crystalline Bone
    [51785] = 51818, -- Wyrmwing Treads
    [51782] = 51821, -- Etched Dragonbone Girdle
    [51786] = 51817, -- Legplates of Aetheric Strife
    [51787] = 51816, -- Scourge Fanged Stompers
    [51779] = 51822, -- Rimetooth Pendant
    [51784] = 51819, -- Splintershard
    [51788] = 51815, -- Bleak Coldarra Carver
    [51791] = 51812, -- Lost Pavise of the Blue Flight
    [51801] = 51941, -- Pugius, Fist of Defiance
    [51803] = 51939, -- Tel'thas, Dagger of the Blood King
    [51800] = 51942, -- Stormfury, Black Blade of the Betrayer
    [51795] = 51947, -- Troggbane, Axe of the Frostborne King
    [51798] = 51944, -- Valius, Gavel of the Lightbringer
    [51796] = 51946, -- Warmace of Menethil
    [51799] = 51943, -- Halion, Staff of Forgotten Love
    [51797] = 51945, -- Tainted Twig of Nordrassil
    [51802] = 51940, -- Windrunner's Heartseeker
    
    -- ICC 25
    [49978] = 50613, -- Crushing Coldwraith Belt
    [49979] = 50615, -- Handguards of Winter's Respite
    [49950] = 50607, -- Frostbitten Fur Boots
    [49952] = 50605, -- Snowserpent Mail Helm
    [49980] = 50617, -- Rusted Bonespike Pauldrons
    [49951] = 50606, -- Gendarme's Cuirass
    [49960] = 50611, -- Bracers of Dark Reckoning
    [49964] = 50612, -- Legguards of Lost Hope
    [49975] = 50609, -- Bone Sentinel's Amulet
    [49949] = 50604, -- Band of the Bone Colossus
    [49977] = 50614, -- Loop of the Endless Labyrinth
    [49967] = 50610, -- Marrowgar's Frigid Eye
    [49968] = 50608, -- Frozen Bonespike
    [50415] = 50709, -- Bryntroll, the Bone Arbiter
    [49976] = 50616, -- Bulwark of Smouldering Steel
    [49991] = 50643, -- Shoulders of Mercy Killing
    [49994] = 50651, -- The Lady's Brittle Bracers
    [49987] = 50646, -- Cultist's Bloodsoaked Spaulders
    [49996] = 50649, -- Deathwhisper Raiment
    [49988] = 50645, -- Leggings of Northern Lights
    [49993] = 50652, -- Necrophotic Greaves
    [49986] = 50640, -- Broken Ram Skull Helm
    [49995] = 50650, -- Fallen Lord's Handguards
    [49983] = 50639, -- Blood-Soaked Saronite Stompers
    [49989] = 50647, -- Ahn'kahar Onyx Neckguard
    [49985] = 50642, -- Juggernaut Band
    [49990] = 50644, -- Ring of Maddening Whispers
    [49982] = 50641, -- Heartpierce
    [49992] = 50648, -- Nibelung
    [50034] = 50638, -- Zod's Repeating Longbow
    [50006] = 50661, -- Corp'rethar Ceremonial Crown
    [50011] = 50663, -- Gunship Captain's Mittens
    [50001] = 50656, -- Ikfirus's Sack of Wonder
    [50009] = 50665, -- Boots of Unnatural Growth
    [50000] = 50655, -- Scourge Hunter's Vambraces
    [50003] = 50660, -- Boneguard Commander's Pauldrons
    [50002] = 50659, -- Polar Bear Claw Bracers
    [50010] = 50667, -- Waistband of Righteous Fury
    [49998] = 50653, -- Shadowvault Slayer's Cloak
    [50005] = 50658, -- Amulet of the Silent Eulogy
    [50008] = 50664, -- Ring of Rapid Ascent
    [49999] = 50657, -- Skeleton Lord's Circle
    [50359] = 50366, -- Althor's Abacus
    [50352] = 50349, -- Corpse Tongue Coin
    [50411] = 50654, -- Scourgeborne Waraxe
    [50333] = 50670, -- Toskk's Maximized Wristguards
    [50015] = 50671, -- Belt of the Blood Nova
    [50014] = 50668, -- Greatcloak of the Turned Champion
    [50362] = 50363, -- Deathbringer's Will
    [50412] = 50672, -- Bloodvenom Blade
    [50063] = 50702, -- Lingering Illness
    [50056] = 50694, -- Plaguebringer's Stained Pants
    [50062] = 50699, -- Plague Scientist's Boots
    [50042] = 50697, -- Gangrenous Leggings
    [50041] = 50696, -- Leather of Stitched Scourge Parts
    [50059] = 50698, -- Horrific Flesh Epaulets
    [50038] = 50689, -- Carapace of Forgotten Kings
    [50064] = 50703, -- Unclean Surgical Gloves
    [50413] = 50688, -- Nerub'ar Stalker's Cord
    [50060] = 50701, -- Faceplate of the Forgotten
    [50037] = 50690, -- Fleshrending Gauntlets
    [50036] = 50691, -- Belt of Broken Bones
    [50061] = 50700, -- Holiday's Grace
    [50414] = 50693, -- Might of Blight
    [50035] = 50692, -- Black Bruise
    [50040] = 50695, -- Distant Land
    [50032] = 50686, -- Death Surgeon's Sleeves
    [50026] = 50679, -- Helm of the Elder Moon
    [50021] = 50675, -- Aldriana's Gloves of Secrecy
    [50022] = 50673, -- Dual-Bladed Pauldrons
    [50030] = 50687, -- Bloodsunder's Bracers
    [50020] = 50674, -- Raging Behemoth's Shoulderplates
    [50024] = 50681, -- Blightborne Warplate
    [50027] = 50680, -- Rot-Resistant Breastplate
    [50019] = 50677, -- Winding Sheet
    [50023] = 50682, -- Bile-Encrusted Medallion
    [50025] = 50678, -- Seal of Many Mouths
    [50353] = 50348, -- Dislodged Foreign Object
    [50028] = 50685, -- Trauma
    [50016] = 50676, -- Rib Spreader
    [50033] = 50684, -- Corpse-Impaling Spike
    [50067] = 50707, -- Astrylian's Sutured Cinch
    [50069] = 50705, -- Professor's Bloodied Smock
    [50351] = 50706, -- Tiny Abomination in a Jar
    [50179] = 50708, -- Last Word
    [50068] = 50704, -- Rigormortis
    [50172] = 50717, -- Sanguine Silk Robes
    [50176] = 50722, -- San'layn Ritualist Gloves
    [50073] = 50713, -- Geistlord's Punishment Sack
    [50171] = 50715, -- Shoulders of Frost-Tipped Thorns
    [50177] = 50723, -- Mail of Crimson Coins
    [50071] = 50711, -- Treads of the Wasteland
    [50072] = 50712, -- Landsoul's Horned Greathelm
    [50175] = 50721, -- Crypt Keeper's Bracers
    [50075] = 50716, -- Taldaram's Plated Fists
    [50074] = 50718, -- Royal Crimson Cloak
    [50174] = 50720, -- Incarnadine Band of Mending
    [50170] = 50714, -- Valanar's Other Signet Ring
    [50173] = 50719, -- Shadow Silk Spindle
    [50184] = 50710, -- Keleseth's Seducer
    [49919] = 50603, -- Cryptmaker
    [50182] = 50724, -- Blood Queen's Crimson Choker
    [50180] = 50728, -- Lana'thel's Chain of Flagellation
    [50354] = 50726, -- Bauble of True Blood
    [50178] = 50727, -- Bloodfall
    [50181] = 50725, -- Dying Light
    [50065] = 50729, -- Icecrown Glacial Wall
    [50418] = 50629, -- Robe of the Waking Nightmare
    [50417] = 50630, -- Bracers of Eternal Dreaming
    [50202] = 50626, -- Snowstorm Helm
    [50188] = 50619, -- Anub'ar Stalker's Gloves
    [50187] = 50620, -- Coldwraith Links
    [50199] = 50623, -- Leggings of Dying Candles
    [50192] = 50624, -- Scourge Reaver's Legplates
    [50416] = 50632, -- Boots of the Funeral March
    [50190] = 50625, -- Grinning Skull Greatboots
    [50205] = 50628, -- Frostbinder's Shredded Cape
    [50195] = 50627, -- Noose of Malachite
    [50185] = 50622, -- Devium's Eternally Cold Ring
    [50186] = 50618, -- Frostbrood Sapphire Ring
    [50183] = 50621, -- Lungbreaker
    [50472] = 50631, -- Nightmare Ender
    [50421] = 50633, -- Sindragosa's Cruel Claw
    [50424] = 50636, -- Memory of Malygos
    [50360] = 50365, -- Phylactery of the Nameless Lich
    [50361] = 50364, -- Sindragosa's Flawless Fang
    [50423] = 50635, -- Sundial of Eternal Dusk
    [50426] = 50736, -- Heaven's Fall, Kryss of a Thousand Lies
    [50427] = 50732, -- Bloodsurge, Kel'Thuzad's Blade of Agony
    [50070] = 50730, -- Glorenzelg, High-Blade of the Silver Hand
    [50012] = 50737, -- Havoc's Call, Blade of Lordaeron Kings
    [50428] = 50734, -- Royal Scepter of Terenas II
    [49997] = 50738, -- Mithrios, Bronzebeard's Legacy
    [50425] = 50735, -- Oathbinder, Charge of the Ranger-General
    [50429] = 50731, -- Archus, Greatstaff of Antonidas
    [49981] = 50733, -- Fal'inrush, Defender of Quel'thalas
    
    -- RS 10
    [53118] = 54562, -- Misbegotten Belt
    [53114] = 54561, -- Gloaming Sark
    [53117] = 54560, -- Changeling Gloves
    [53113] = 54566, -- Twilight Scale Shoulders
    [53119] = 54558, -- Boots of Divided Being
    [53112] = 54559, -- Bracers of the Heir
    [53121] = 54565, -- Surrogate Belt
    [53111] = 54564, -- Scion's Treads
    [53115] = 54556, -- Abduction's Cover
    [53103] = 54557, -- Baltharus' Gift
    [53116] = 54563, -- Saviana's Tribute
    [53110] = 54567, -- Zarithrian's Offering
    
    -- RS 25
    [53486] = 54582, -- Bracers of Fiery Night
    [53134] = 54584, -- Phaseshifter's Bracers
    [53126] = 54580, -- Umbrage Armbands
    [53488] = 54587, -- Split Shape Belt
    [53127] = 54577, -- Returning Footfalls
    [53125] = 54578, -- Apocalypse's Advance
    [53487] = 54586, -- Foreshadow Steps
    [53129] = 54579, -- Treads of Impending Resurrection
    [53489] = 54583, -- Cloak of Burning Dusk
    [53132] = 54581, -- Penumbra Pendant
    [53490] = 54585, -- Ring of Phased Regeneration
    [53133] = 54576, -- Signet of Twilight
    [54572] = 54588, -- Charred Twilight Scale
    [54573] = 54589, -- Glowing Twilight Scale
    [54571] = 54591, -- Petrified Twilight Scale
    [54569] = 54590, -- Sharpened Twilight Scale
    
    
    -- T11 tokens
    [63683] = 65001, -- Helm of the Forlorn Conqueror | Crown of the Forlorn Conqueror
    [63684] = 65000, -- Helm of the Forlorn Protector | Crown of the Forlorn Protector
    [63682] = 65002, -- Helm of the Forlorn Vanquisher | Crown of the Forlorn Vanquisher
    [64315] = 65088, -- Mantle of the Forlorn Conqueror | Shoulders of the Forlorn Conqueror
    [64316] = 65087, -- Mantle of the Forlorn Protector | Shoulders of the Forlorn Protector
    [64314] = 65089, -- Mantle of the Forlorn Vanquisher | Shoulders of the Forlorn Vanquisher
    
    -- Blackwing Descent
    [59219] = 65077, -- Power Generator Hood
    [59217] = 65079, -- X-Tron Duct Tape
    [59218] = 65078, -- Passive Resistor Spaulders
    [59120] = 65083, -- Poison Protocol Pauldrons
    [63540] = 65004, -- Circuit Design Breastplate
    [59119] = 65084, -- Voltage Source Chestguard
    [59216] = 65080, -- Life Force Chargers
    [59118] = 65085, -- Electron Inductor Coils
    [59117] = 65086, -- Jumbotron Power Belt
    [59220] = 65076, -- Security Measure Alpha
    [59121] = 65082, -- Lightning Conductor Band
    [59122] = 65081, -- Organic Lifeform Inverter
    [59336] = 65044, -- Flame Pillar Leggings
    [59452] = 65020, -- Crown of Burning Waters
    [59335] = 65045, -- Scorched Wormling Vest
    [59329] = 65050, -- Parasitic Bands
    [59334] = 65046, -- Lifecycle Waistguard
    [59331] = 65049, -- Leggings of Lethal Force
    [59340] = 65042, -- Breastplate of Avenging Flame
    [59328] = 65051, -- Molten Tantrum Boots
    [59332] = 65048, -- Symbiotic Worm
    [59341] = 65041, -- Incineratus
    [59333] = 65047, -- Lava Spine
    [59492] = 65007, -- Akirus the Worm-Breaker
    [59325] = 65054, -- Mantle of Roaring Flames
    [59322] = 65056, -- Bracers of the Burningeye
    [59312] = 65066, -- Helm of the Blind Seer
    [59318] = 65060, -- Sark of the Unwatched
    [59324] = 65055, -- Gloves of Cacophony
    [59315] = 65063, -- Boots of Vertigo
    [59316] = 65062, -- Battleplate of Ancient Kings
    [59317] = 65061, -- Legguards of the Unseeing
    [59326] = 65053, -- Bell of Enraging Resonance
    [59319] = 65059, -- Ironstar Amulet
    [59327] = 65052, -- Kingdom's Heart
    [59320] = 65058, -- Themios the Darkbringer
    [59234] = 65069, -- Einhorn's Galoshes
    [59313] = 65065, -- Brackish Gloves
    [59451] = 65021, -- Manacles of the Sleeping Beast
    [59223] = 65073, -- Double Attack Handguards
    [59310] = 65068, -- Chaos Beast Bracers
    [59355] = 65028, -- Chimaeron Armguards
    [59311] = 65067, -- Burden of Mortality
    [59225] = 65071, -- Plated Fists of Provocation
    [59221] = 65075, -- Massacre Treads
    [59224] = 65072, -- Heart of Rage
    [59233] = 65070, -- Bile-O-Tron Nut
    [59314] = 65064, -- Finkle's Mixer Upper
    [59349] = 65034, -- Belt of Arcane Storms
    [59351] = 65032, -- Legwraps of the Greatest Son
    [59353] = 65030, -- Leggings of Consuming Flames
    [59343] = 65039, -- Aberration's Leggings
    [59350] = 65033, -- Treads of Flawless Creation
    [59346] = 65037, -- Tunic of Failed Experiments
    [59352] = 65031, -- Flash Freeze Gauntlets
    [59342] = 65040, -- Belt of Absolute Zero
    [59344] = 65038, -- Dragon Bone Warhelm
    [59348] = 65035, -- Cloak of Biting Chill
    [59354] = 65029, -- Jar of Ancient Remedies
    [59347] = 65036, -- Mace of Acrid Death
    [59454] = 65019, -- Shadowblaze Robes
    [59337] = 65043, -- Mantle of Nefarius
    [59321] = 65057, -- Belt of the Nightmare
    [59222] = 65074, -- Spaulders of the Scarred Lady
    [59450] = 65022, -- Belt of the Blackhand
    [59356] = 65027, -- Pauldrons of the Apocalypse
    [59457] = 65018, -- Shadow of Dread
    [59442] = 65025, -- Rage of Ages
    [59441] = 65026, -- Prestor's Talisman of Machination
    [59459] = 65017, -- Andoros, Fist of the Dragon King
    [59443] = 65024, -- Crul'korak, the Lightning's Arc
    [63679] = 65003, -- Reclaimed Ashkandi, Greatsword of the Brotherhood
    [59444] = 65023, -- Akmin-Kurai, Dominion's Shield
    
    -- Bastion of Twilight
    [59475] = 65138, -- Bracers of the Bronze Flight
    [59482] = 65135, -- Robes of the Burning Acolyte
    [59469] = 65144, -- Storm Rider's Boots
    [59481] = 65136, -- Helm of the Nether Scion
    [59472] = 65141, -- Proto-Handler's Gauntlets
    [59476] = 65137, -- Legguards of the Emerald Brood
    [59471] = 65142, -- Pauldrons of the Great Ettin
    [59470] = 65143, -- Bracers of Impossible Strength
    [59483] = 65134, -- Wyrmbreaker's Amulet
    [59473] = 65140, -- Essence of the Cyclone
    [59484] = 65133, -- Book of Binding Will
    [59474] = 65139, -- Malevolence
    [63534] = 65093, -- Helm of Eldritch Authority
    [63535] = 65092, -- Waistguard of Hatred
    [63531] = 65096, -- Daybreaker Helm
    [59516] = 65108, -- Drape of the Twins
    [59512] = 65112, -- Valiona's Medallion
    [59517] = 65107, -- Necklace of Strife
    [59518] = 65106, -- Ring of Rivalry
    [59519] = 65105, -- Theralion's Mirror
    [59515] = 65109, -- Vial of Stolen Memories
    [63536] = 65091, -- Blade of the Witching Hour
    [63533] = 65094, -- Fang of Twilight
    [63532] = 65095, -- Dragonheart Piercer
    [59508] = 65116, -- Treads of Liquid Ice
    [59511] = 65113, -- Hydrolance Gloves
    [59502] = 65122, -- Dispersing Belt
    [59510] = 65114, -- Feludius' Mantle
    [59504] = 65120, -- Arion's Crown
    [59509] = 65115, -- Glaciated Helm
    [59503] = 65121, -- Terrastra's Legguards
    [59505] = 65119, -- Gravitational Pull
    [59507] = 65117, -- Glittering Epidermis
    [59514] = 65110, -- Heart of Ignacious
    [59506] = 65118, -- Crushing Weight
    [59513] = 65111, -- Scepter of Ice
    [59498] = 65126, -- Hands of the Twilight Council
    [59495] = 65128, -- Treads of Hideous Transformation
    [59490] = 65129, -- Membrane of C'Thun
    [59499] = 65125, -- Kilt of the Forgotten Battle
    [59485] = 65132, -- Coil of Ten-Thousand Screams
    [59497] = 65127, -- Shackles of the End of Days
    [59487] = 65130, -- Helm of Maddening Whispers
    [59486] = 65131, -- Battleplate of the Apocalypse
    [59501] = 65123, -- Signet of the Fifth Circle
    [59500] = 65124, -- Fall of Mortality
    [63680] = 65090, -- Twilight's Hammer
    [59494] = 68600, -- Uhn'agh Fash, the Darkest Betrayal
    [59330] = 65145, -- Shalug'doom, the Axe of Unmaking
    
    -- Throne Of The Four Winds
    [63498] = 65376, -- Soul Breath Belt
    [63497] = 65374, -- Gale Rouser Belt
    [63493] = 65371, -- Wind Stalker Belt
    [63496] = 65377, -- Lightning Well Belt
    [63492] = 65368, -- Star Chaser Belt
    [63495] = 65375, -- Tempest Keeper Belt
    [63490] = 65369, -- Sky Strider Belt
    [63491] = 65370, -- Thunder Wall Belt
    [63494] = 65373, -- Planetary Band
    [63488] = 65367, -- Mistral Circle
    [63489] = 65372, -- Permafrost Signet
    [63507] = 65383, -- Soul Breath Leggings
    [63506] = 65384, -- Gale Rouser Leggings
    [63503] = 65381, -- Wind Stalker Leggings
    [63505] = 65386, -- Lightning Well Legguards
    [63502] = 65378, -- Star Chaser Legguards
    [63504] = 65385, -- Tempest Keeper Leggings
    [63500] = 65379, -- Sky Strider Greaves
    [63501] = 65380, -- Thunder Wall Greaves
    [69835] = 69881, -- Planetary Drape
    [69831] = 69884, -- Mistral Drape
    [69834] = 69879, -- Cloudburst Cloak
    [69833] = 69878, -- Permafrost Cape
    [69830] = 69882, -- Planetary Amulet
    [69827] = 69880, -- Mistral Pendant
    [69829] = 69885, -- Cloudburst Necklace
    [69828] = 69883, -- Permafrost Choker
    [63499] = 65382, -- Cloudburst Ring
    [68127] = 68132, -- Stormwake, the Tempest's Reach
    [68129] = 68130, -- Stormwake, the Tempest's Reach
    [68128] = 68131, -- Stormwake, the Tempest's Reach
    
    -- T12 tokens
    [71675] = 71677, -- Helm of the Fiery Conqueror | Crown of the Fiery Conqueror
    [71682] = 71684, -- Helm of the Fiery Protector | Crown of the Fiery Protector
    [71668] = 71670, -- Helm of the Fiery Vanquisher | Crown of the Fiery Vanquisher
    [71681] = 71680, -- Mantle of the Fiery Conqueror | Shoulders of the Fiery Conqueror
    [71688] = 71687, -- Mantle of the Fiery Protector | Shoulders of the Fiery Protector
    [71674] = 71673, -- Mantle of the Fiery Vanquisher | Shoulders of the Fiery Vanquisher
    
    -- Firelands
    [71041] = 71407, -- Robes of Smoldering Devastation
    [71040] = 71411, -- Cowl of the Clicking Menace
    [71044] = 71410, -- Cindersilk Gloves
    [71031] = 71402, -- Cinderweb Leggings
    [71042] = 71412, -- Thoracic Flame Kilt
    [71030] = 71403, -- Flickering Shoulders
    [71043] = 71413, -- Spaulders of Manifold Eyes
    [71029] = 71404, -- Arachnaflame Treads
    [70914] = 71405, -- Carapace of Imbibed Flame
    [71032] = 71401, -- Widow's Kiss
    [68981] = 69138, -- Spidersilk Spindle
    [71038] = 71408, -- Ward of the Red Widow
    [71039] = 71409, -- Funeral Pyre
    [70922] = 71406, -- Mandible of Beth'tilac
    [71011] = 71421, -- Flickering Cowl
    [71010] = 71424, -- Incendic Chestguard
    [71003] = 71416, -- Hood of Rampant Disdain
    [71005] = 71417, -- Flaming Core Chestguard
    [71009] = 71425, -- Lava Line Wristbands
    [71007] = 71426, -- Grips of the Raging Giant
    [71004] = 71418, -- Earthcrack Bracers
    [70993] = 71419, -- Fireskin Gauntlets
    [70912] = 71420, -- Cracked Obsidian Stompers
    [71012] = 71423, -- Heartstone of Rhyolith
    [70992] = 71415, -- Dreadfire Drape
    [71006] = 71422, -- Volcanospike
    [70991] = 71414, -- Arbalest of Erupting Fury
    [70989] = 71435, -- Leggings of Billowing Fire
    [70987] = 71436, -- Phoenix-Down Treads
    [70735] = 71428, -- Flickering Wristbands
    [70985] = 71438, -- Craterflame Spaulders
    [70986] = 71437, -- Clawshaper Gauntlets
    [70736] = 71429, -- Moltenfeather Leggings
    [70988] = 71439, -- Clutch of the Firemother
    [70734] = 71430, -- Greathelm of the Voracious Maw
    [70739] = 71431, -- Lavaworm Legplates
    [70737] = 71432, -- Spaulders of Recurring Flame
    [68983] = 69149, -- Eye of Blazing Power
    [70990] = 71434, -- Wings of Flame
    [70738] = 71433, -- Alysrazor's Band
    [70733] = 71427, -- Alysra's Razor
    [71023] = 71447, -- Coalwalker Sandals
    [71025] = 71450, -- Flickering Shoulderpads
    [71020] = 71440, -- Gloves of Dissolving Smoke
    [71027] = 71451, -- Treads of Implicit Obedience
    [71018] = 71442, -- Scalp of the Bandit Prince
    [71026] = 71452, -- Bracers of the Dread Hunter
    [71028] = 71453, -- Legplates of Absolute Control
    [71021] = 71443, -- Uncrushable Belt of Fury
    [70913] = 71444, -- Legplates of Frenzied Devotion
    [71024] = 71449, -- Crystal Prison Band
    [71019] = 71446, -- Necklace of Fetishes
    [71022] = 71448, -- Goblet of Anger
    [71013] = 71441, -- Feeding Frenzy
    [71014] = 71445, -- Skullstealer Greataxe
    [71343] = 71461, -- Mantle of Closed Doors
    [71341] = 71463, -- Glowing Wing Bracers
    [71345] = 71456, -- Shoulderpads of the Forgotten Gate
    [71314] = 71455, -- Breastplate of the Incendiary Soul
    [71340] = 71464, -- Gatekeeper's Embrace
    [71315] = 71457, -- Decimation Treads
    [71342] = 71465, -- Casque of Flame
    [70917] = 71458, -- Flickering Handguards
    [70916] = 71459, -- Helm of Blazing Glory
    [68982] = 69139, -- Necromantic Focus
    [71323] = 71462, -- Molten Scream
    [71312] = 71454, -- Gatecrasher
    [70915] = 71460, -- Shard of Torment
    [71350] = 71471, -- Wristwraps of Arrogant Doom
    [71349] = 71474, -- Firecat Leggings
    [71313] = 71467, -- Sandals of Leaping Coals
    [71346] = 71468, -- Grips of Unerring Precision
    [71351] = 71475, -- Treads of the Penitent Man
    [71344] = 71469, -- Breastplate of Shifting Visions
    [70920] = 71470, -- Bracers of the Fiery Path
    [71348] = 71472, -- Flowform Choker
    [68926] = 69111, -- Jaws of Defeat
    [68927] = 69112, -- The Hungerer
    [71347] = 71473, -- Stinger of the Flaming Scorpion
    [69897] = 71466, -- Fandral's Flamescythe
    [71358] = 71614, -- Fingers of Incineration
    [71357] = 71613, -- Majordomo's Chain of Office
    [71356] = 71616, -- Crown of Flame
    [70921] = 71612, -- Pauldrons of Roaring Flame
    [68925] = 69110, -- Variable Pulse Lightning Capacitor
    [68994] = 69150, -- Matrix Restabilizer
    [68995] = 69167, -- Vessel of Acceleration
    [71354] = 71610, -- Choker of the Vanquished Lord
    [71798] = 71797, -- Sho'ravon, Greatstaff of Annihilation
    [71355] = 71615, -- Ko'gun, Hammer of the Firelord
    [71352] = 70723, -- Sulfuras, the Extinguished Hand
    [71353] = 71611, -- Arathar, the Eye of Flame
    [71775] = 71774, -- Smoldering Censer of Purity
    [71785] = 71784, -- Firethorn Mindslicer
    [71776] = 71777, -- Eye of Purification
    [71779] = 71778, -- Avool's Incendiary Shanker
    [71787] = 71786, -- Entrail Disgorger
    [71782] = 71783, -- Shatterskull Bonecrusher
    [71780] = 71781, -- Zoid's Firelit Greatsword
    
    -- T13 tokens
    [78183] = 78853, -- Gauntlets of the Corrupted Conqueror
    [78178] = 78854, -- Gauntlets of the Corrupted Protector
    [78173] = 78855, -- Gauntlets of the Corrupted Vanquisher
    [78181] = 78856, -- Leggings of the Corrupted Conqueror
    [78176] = 78857, -- Leggings of the Corrupted Protector
    [78171] = 78858, -- Leggings of the Corrupted Vanquisher
    [78180] = 78859, -- Shoulders of the Corrupted Conqueror
    [78175] = 78860, -- Shoulders of the Corrupted Protector
    [78170] = 78861, -- Shoulders of the Corrupted Vanquisher
    [78184] = 78847, -- Chest of the Corrupted Conqueror
    [78179] = 78848, -- Chest of the Corrupted Protector
    [78174] = 78849, -- Chest of the Corrupted Vanquisher
    [78182] = 78850, -- Crown of the Corrupted Conqueror
    [78177] = 78851, -- Crown of the Corrupted Protector
    [78172] = 78852, -- Crown of the Corrupted Vanquisher
    
    -- Dragon Soul
    [77267] = 78366, -- Mosswrought Shoulderguards
    [77263] = 78365, -- Robe of Glowing Stone
    [77261] = 78372, -- Mycosynth Wristguards
    [77271] = 78368, -- Underdweller's Spaulders
    [77266] = 78370, -- Girdle of Shattered Stone
    [77269] = 78362, -- Sporebeard Gauntlets
    [77265] = 78361, -- Pillarfoot Greaves
    [77270] = 78373, -- Rockhide Bracers
    [77268] = 78367, -- Brackenshell Shoulderplates
    [77262] = 78364, -- Petrified Fungal Heart
    [77214] = 78363, -- Vagaries of Time
    [77212] = 78371, -- Hand of Morchok
    [77213] = 78369, -- Razor Saronite Chip
    [77255] = 78391, -- Cord of the Slain Champion
    [77260] = 78388, -- Belt of Flayed Skin
    [77257] = 78393, -- Grotesquely Writhing Bracers
    [77259] = 78389, -- Treads of Crushed Flesh
    [77258] = 78390, -- Graveheart Bracers
    [77204] = 77989, -- Seal of the Seven Signs
    [77216] = 78392, -- Finger of Zon'ozz
    [77215] = 78387, -- Horrifying Horn Arbalest
    [77254] = 78402, -- Interrogator's Bloody Footpads
    [77252] = 78405, -- Mindstrainer Treads
    [77253] = 78406, -- Heartblood Wristplates
    [77219] = 78404, -- Scalpel of Unrelenting Agony
    [77218] = 78401, -- Spire of Coagulated Globules
    [77217] = 78403, -- Experimental Specimen Slicer
    [77203] = 77991, -- Insignia of the Corrupted Mind
    [77206] = 77990, -- Soulshifter Vortex
    [77249] = 78417, -- Bracers of the Banished
    [77248] = 78420, -- Girdle of the Grotesque
    [77251] = 78415, -- Treads of Dormant Dreams
    [77250] = 78416, -- Runescriven Demon Collar
    [78012] = 78419, -- Ring of the Riven
    [78011] = 78413, -- Signet of Grasping Mouths
    [77221] = 78418, -- Lightning Rod
    [77220] = 78414, -- Electrowing Dagger
    [77243] = 78434, -- Treads of Sordid Screams
    [77242] = 78435, -- Imperfect Specimens 27 and 28
    [77247] = 78430, -- Bracers of Looming Darkness
    [77244] = 78436, -- Dragonfracture Belt
    [77246] = 78431, -- Stillheart Warboots
    [78013] = 78432, -- Curled Twilight Claw
    [77205] = 77992, -- Creche of the Final Dragon
    [77245] = 78433, -- Ledger of Revolting Rituals
    [77223] = 78429, -- Morningstar of Heroic Will
    [77240] = 78446, -- Shadow Wing Armbands
    [77234] = 78449, -- Janglespur Jackboots
    [77239] = 78452, -- Goriona's Collar
    [77241] = 78447, -- Belt of the Beloved Companion
    [77202] = 77993, -- Starcatcher Compass
    [77224] = 78445, -- Ataraxis, Cudgel of the Warmaster
    [77225] = 78451, -- Visage of the Destroyer
    [77226] = 78448, -- Blackhorn's Mighty Bulwark
    [77227] = 78450, -- Timepiece of the Bronze Flight
    [78357] = 78461, -- Gloves of Liquid Smoke
    [77238] = 78462, -- Molten Blood Footpads
    [77237] = 78463, -- Belt of Shattered Elementium
    [77235] = 78464, -- Gauntlets of the Golden Thorn
    [77236] = 78465, -- Backbreaker Spaulders
    [77198] = 77995, -- Will of Unbinding
    [77199] = 77996, -- Heart of Unliving
    [77197] = 77994, -- Wrath of Unchaining
    [77200] = 77997, -- Eye of Unmaking
    [77201] = 77998, -- Resolve of Undying
    [77195] = 78475, -- Rathrak, the Poisonous Mind
    [77190] = 78477, -- Ti'tahk, the Steps of Time
    [77196] = 78476, -- Maw of the Dragonlord
    [77189] = 78474, -- Blade of the Unmaker
    [77188] = 78472, -- No'Kaled, the Elements of Death
    [77194] = 78473, -- Kiril, Fury of Beasts
    [77193] = 78479, -- Souldrinker
    [77191] = 78478, -- Gurthalak, Voice of the Deeps
    [78359] = 78471, -- Vishanka, Jaws of the Earth
    [77228] = 78490, -- Infinite Loop
    [77229] = 78491, -- Signet of Suturing
    [77231] = 78489, -- Seal of Primordial Shadow
    [77230] = 78492, -- Breathstealer Band
    [77232] = 78493, -- Hardheart Ring
    [77208] = 78000, -- Cunning of the Cruel
    [77209] = 78001, -- Windward Heart
    [77207] = 77999, -- Vial of Shadows
    [77210] = 78002, -- Bone-Link Fetish
    [77211] = 78003, -- Indomitable Pride
    
    
    -- Mogu'shan Vaults
    [89767] = 89930, -- Ruby-Linked Girdle
    [89768] = 89931, -- Claws of Amethyst
    [85978] = 87017, -- Jade Dust Leggings
    [85977] = 87019, -- Stonebound Cinch
    [85926] = 87013, -- Stoneflesh Leggings
    [85976] = 87020, -- Sixteen-Fanged Crown
    [89766] = 89929, -- Stonefang Chestguard
    [85923] = 87014, -- Stonemaw Armguards
    [85975] = 87021, -- Heavenly Jade Greatboots
    [85925] = 87015, -- Jasper Clawfeet
    [86134] = 87060, -- Star-Stealer Waistguard
    [85979] = 87018, -- Cape of Three Lanterns
    [85922] = 87016, -- Beads of the Mogu'shi
    [85924] = 87012, -- Dagger of the Seven Stars
    [85990] = 87027, -- Imperial Ghostbinder's Robes
    [85989] = 87029, -- Hood of Cursed Dreams
    [85982] = 87022, -- Tomb Raider's Girdle
    [85987] = 87030, -- Chain of Shadow
    [85980] = 87023, -- Wildfire Worldwalkers
    [85988] = 87031, -- Legplates of Sagacious Shadows
    [85984] = 87024, -- Nullification Greathelm
    [85983] = 87025, -- Bracers of Six Oxen
    [85986] = 87028, -- Amulet of Seven Curses
    [89803] = 89933, -- Feng's Ring of Dreams
    [89802] = 89932, -- Feng's Seal of Binding
    [86082] = 87044, -- Arrow Breaking Windcloak
    [85985] = 87026, -- Cloak of Peacock Feathers
    [89424] = 89425, -- Fan of Fiery Winds
    [86041] = 87038, -- Shadowsummoner Spaulders
    [85997] = 87037, -- Sandals of the Severed Soul
    [86039] = 87041, -- Spaulders of the Divided Mind
    [85995] = 87033, -- Netherrealm Shoulderpads
    [86040] = 87042, -- Leggings of Imprisoned Will
    [85993] = 87034, -- Fetters of Death
    [86027] = 87043, -- Bindings of Ancient Spirits
    [89817] = 89934, -- Bonded Soul Bracers
    [85992] = 87035, -- Sollerets of Spirit Splitting
    [86038] = 87040, -- Circuit of the Frail Soul
    [85991] = 87036, -- Soulgrasp Choker
    [85996] = 87039, -- Eye of the Ancient Spirit
    [85994] = 87032, -- Gara'kal, Fist of the Spiritbinder
    [86128] = 87052, -- Undying Shadow Grips
    [86129] = 87051, -- Hood of Blind Eyes
    [86127] = 87054, -- Bracers of Dark Thoughts
    [89818] = 89935, -- Bracers of Violent Meditation
    [86084] = 87055, -- Meng's Treads of Insanity
    [86081] = 87047, -- Subetai's Pillaging Leggings
    [86086] = 87056, -- Girdle of Delirious Visions
    [86076] = 87048, -- Breastplate of the Kings' Guard
    [86080] = 87049, -- Shoulderguards of the Unflanked
    [89819] = 89936, -- Mindshard Drape
    [86083] = 87053, -- Zian's Choker of Coalesced Shadow
    [86082] = 87044, -- Arrow Breaking Windcloak
    [86047] = 87045, -- Amulet of the Hidden Kings
    [86071] = 87046, -- Screaming Tiger, Qiang's Unbreakable Polearm
    [86075] = 87050, -- Steelskin, Qiang's Impervious Shield
    [86139] = 87064, -- Orbital Belt
    [89822] = 89938, -- Galaxyfire Girdle
    [86138] = 87067, -- Phasewalker Striders
    [86136] = 87058, -- Chestguard of Total Annihilation
    [86141] = 87068, -- Shoulders of Empyreal Focus
    [89821] = 89939, -- Crown of Keening Stars
    [86135] = 87059, -- Starcrusher Gauntlets
    [86133] = 87065, -- Light of the Cosmos
    [86132] = 87057, -- Bottle of Infinite Stars
    [86131] = 87063, -- Vial of Dragon's Blood
    [89824] = 89937, -- Band of Bursting Novas
    [86137] = 87066, -- Torch of the Celestial Spark
    [86130] = 87062, -- Elegion, the Fanged Crescent
    [86140] = 87061, -- Starshatter
    [86151] = 87073, -- Hood of Focused Energy
    [86150] = 87077, -- Magnetized Leggings
    [86146] = 87070, -- Crown of Opportunistic Strikes
    [89825] = 89942, -- Enameled Grips of Solemnity
    [89820] = 89940, -- Dreadeye Gaze
    [87827] = 87825, -- Grips of Terra Cotta
    [86149] = 87078, -- Spaulders of the Emperor's Rage
    [86145] = 87071, -- Jang-xi's Devastating Legplates
    [89823] = 89941, -- Chestguard of Eternal Vigilance
    [86152] = 87076, -- Worldwaker Cabochon
    [86147] = 87075, -- Qin-xi's Polarizing Seal
    [86144] = 87072, -- Lei Shen's Final Orders
    [86148] = 87074, -- Tihan, Scepter of the Sleeping Emperor
    [86142] = 87069, -- Fang Kung, Spark of Titans
    
    -- Heart of Fear
    [86157] = 86948, -- Attenuating Bracers
    [86161] = 86947, -- Gloves of Grasping Claws
    [89829] = 89918, -- Scent-Soaked Sandals
    [86159] = 86950, -- Gauntlets of Undesired Gifts
    [86153] = 86943, -- Boots of the Still Breath
    [86160] = 86951, -- Mail of Screaming Secrets
    [87824] = 87822, -- Zor'lok's Fizzing Chestguard
    [86158] = 86952, -- Chestplate of the Forbidden Tower
    [89826] = 89919, -- Warbelt of Sealed Pods
    [86203] = 86944, -- Articulated Legplates
    [86156] = 86949, -- Fragment of Fear Made Flesh
    [89827] = 89917, -- Pheromone-Coated Choker
    [86154] = 86945, -- Hisek's Chrysanthemum Cape
    [86155] = 86946, -- Vizier's Ruby Signet
    [86170] = 86958, -- Twisting Wind Bracers
    [86167] = 86959, -- Boots of the Blowing Wind
    [89831] = 89922, -- Hood of Stilled Winds
    [86163] = 86954, -- Bracers of Unseen Strikes
    [86168] = 86962, -- Bracers of Tempestuous Fury
    [90738] = 90740, -- Kaz'tik's Stormseizer Gauntlets
    [89830] = 89920, -- Sword Dancer's Leggings
    [86164] = 86955, -- Waistplate of Overwhelming Assault
    [89828] = 89921, -- Pauldrons of the Broken Blade
    [86165] = 86956, -- Windblade Talons
    [86169] = 86961, -- Drape of Gathering Clouds
    [86166] = 86953, -- Choker of the Unleashed Storm
    [86162] = 86957, -- Ring of the Bladed Tempest
    [86171] = 86960, -- Tornado-Summoning Censer
    [86178] = 86969, -- Sandals of the Unbidden
    [86181] = 86970, -- Xaril's Hood of Intoxicating Vapors
    [89833] = 89924, -- Shoulders of Foaming Fluids
    [86180] = 86972, -- Robes of Eighty Lights
    [86176] = 86964, -- Bonebreaker Gauntlets
    [89834] = 89925, -- Vestments of Steaming Ichor
    [86175] = 86965, -- Grips of the Leviathan
    [86179] = 86973, -- Grasps of Panic
    [89832] = 89923, -- Garalon's Graven Carapace
    [86174] = 86966, -- Garalon's Hollow Skull
    [86182] = 86971, -- Stormwake Mistcloak
    [86173] = 86963, -- Legbreaker Greatcloak
    [86177] = 86967, -- Necklace of Congealed Weaknesses
    [86172] = 86968, -- Ring of the Shattered Shell
    [89240] = 89256, -- Gauntlets of the Shadowy Conqueror
    [89241] = 89257, -- Gauntlets of the Shadowy Protector
    [89242] = 89255, -- Gauntlets of the Shadowy Vanquisher
    [86513] = 86975, -- Robes of Torn Nightmares
    [86514] = 86977, -- Clutches of Dying Hope
    [86204] = 86978, -- Wingslasher Pauldrons
    [86201] = 86979, -- Impaling Treads
    [86205] = 86976, -- Korven's Amber-Sealed Beetle
    [86200] = 86974, -- Painful Thorned Ring
    [86202] = 86980, -- Cloak of Raining Blades
    [89243] = 89253, -- Leggings of the Shadowy Conqueror
    [89244] = 89254, -- Leggings of the Shadowy Protector
    [89245] = 89252, -- Leggings of the Shadowy Vanquisher
    [86210] = 86981, -- Belt of Malleable Amber
    [86212] = 86984, -- Treads of Deadly Secretions
    [86214] = 86985, -- Monstrous Stompers
    [86213] = 86986, -- Shoulderpads of Misshapen Life
    [86211] = 86982, -- Seal of the Profane
    [86217] = 86983, -- Un'sok's Amber Scalpel
    [86219] = 86987, -- Scimitar of Seven Stars
    [89237] = 89250, -- Chest of the Shadowy Conqueror
    [89238] = 89251, -- Chest of the Shadowy Protector
    [89239] = 89249, -- Chest of the Shadowy Vanquisher
    [86229] = 86989, -- Leggings of Shadow Infestation
    [89836] = 89926, -- Shadow Heart Spaulders
    [89835] = 89927, -- Hood of Dark Dreams
    [86228] = 86991, -- Crown of the Doomed Empress
    [89837] = 89928, -- Legplates of Regal Reinforcement
    [86227] = 86990, -- Kri'tak, Imperial Scepter of the Swarm
    [86226] = 86988, -- Claws of Shek'zeer
    
    -- Terrace of Endless Spring
    [86316] = 90512, -- Cloak of Overwhelming Corruption
    [90526] = 90512, -- Cloak of Overwhelming Corruption
    [87150] = 90512, -- Cloak of Overwhelming Corruption
    [86317] = 90510, -- Cuffs of the Corrupted Waters
    [90524] = 90510, -- Cuffs of the Corrupted Waters
    [87149] = 90510, -- Cuffs of the Corrupted Waters
    [86320] = 90514, -- Asani's Uncleansed Sandals
    [90528] = 90514, -- Asani's Uncleansed Sandals
    [87153] = 90514, -- Asani's Uncleansed Sandals
    [89841] = 90504, -- Legguards of Failing Purification
    [90518] = 90504, -- Legguards of Failing Purification
    [89943] = 90504, -- Legguards of Failing Purification
    [86319] = 90515, -- Lightning Prisoner's Boots
    [90529] = 90515, -- Lightning Prisoner's Boots
    [87154] = 90515, -- Lightning Prisoner's Boots
    [89885] = 90505, -- Waterborne Shoulderguards
    [90519] = 90505, -- Waterborne Shoulderguards
    [89944] = 90505, -- Waterborne Shoulderguards
    [86318] = 90516, -- Casque of Expelled Corruption
    [90530] = 90516, -- Casque of Expelled Corruption
    [87155] = 90516, -- Casque of Expelled Corruption
    [86230] = 90506, -- Bracers of Defiled Earth
    [90520] = 90506, -- Bracers of Defiled Earth
    [87145] = 90506, -- Bracers of Defiled Earth
    [86232] = 90507, -- Deepwater Greatboots
    [90521] = 90507, -- Deepwater Greatboots
    [87146] = 90507, -- Deepwater Greatboots
    [86315] = 90511, -- Watersoul Signet
    [90525] = 90511, -- Watersoul Signet
    [87151] = 90511, -- Watersoul Signet
    [86231] = 90503, -- Regail's Band of the Endless
    [90517] = 90503, -- Regail's Band of the Endless
    [87144] = 90503, -- Regail's Band of the Endless
    [86233] = 90508, -- Shackle of Eversparks
    [90522] = 90508, -- Shackle of Eversparks
    [87147] = 90508, -- Shackle of Eversparks
    [86234] = 90509, -- Kaolan's Withering Necklace
    [90523] = 90509, -- Kaolan's Withering Necklace
    [87148] = 90509, -- Kaolan's Withering Necklace
    [86390] = 90513, -- Regail's Crackling Dagger
    [90527] = 90513, -- Regail's Crackling Dagger
    [87152] = 90513, -- Regail's Crackling Dagger
    [86338] = 87177, -- Invoker's Belt of Final Winter
    [89883] = 89947, -- Shoulderpads of Twisted Fate
    [86339] = 87179, -- Sorcerer's Belt of Final Winter
    [86330] = 87162, -- Sandals of the Blackest Night
    [86326] = 87161, -- Belt of Embodied Terror
    [86337] = 87178, -- Healer's Belt of Final Winter
    [89884] = 89948, -- Fear-Blackened Leggings
    [86340] = 87181, -- Weaver's Cord of Eternal Autumn
    [86341] = 87180, -- Stalker's Cord of Eternal Autumn
    [89842] = 89945, -- Gauntlets of the Shadow's Caress
    [86342] = 87183, -- Binder's Chain of Unending Summer
    [86324] = 87157, -- Sunwrought Mail Hauberk
    [86343] = 87182, -- Ranger's Chain of Unending Summer
    [86383] = 87184, -- Mender's Girdle of Endless Spring
    [86329] = 87165, -- Sollerets of Instability
    [86385] = 87186, -- Patroller's Girdle of Endless Spring
    [89843] = 89946, -- Grasps of Serpentine Might
    [86384] = 87185, -- Protector's Girdle of Endless Spring
    [86327] = 87163, -- Spirits of the Sun
    [86322] = 87158, -- Dread Shadow Ring
    [86323] = 87160, -- Stuff of Nightmares
    [86325] = 87159, -- Daybreak Drape
    [86328] = 87164, -- Loshan, Terror Incarnate
    [86321] = 87156, -- Gao-Rei, Staff of the Legendary Protector
    [89246] = 89262, -- Shoulders of the Shadowy Conqueror
    [89247] = 89263, -- Shoulders of the Shadowy Protector
    [89248] = 89261, -- Shoulders of the Shadowy Vanquisher
    [86334] = 87169, -- Robes of the Unknown Fear
    [86338] = 87177, -- Invoker's Belt of Final Winter
    [86339] = 87179, -- Sorcerer's Belt of Final Winter
    [86337] = 87178, -- Healer's Belt of Final Winter
    [86340] = 87181, -- Weaver's Cord of Eternal Autumn
    [86341] = 87180, -- Stalker's Cord of Eternal Autumn
    [86342] = 87183, -- Binder's Chain of Unending Summer
    [86343] = 87182, -- Ranger's Chain of Unending Summer
    [86383] = 87184, -- Mender's Girdle of Endless Spring
    [86385] = 87186, -- Patroller's Girdle of Endless Spring
    [86333] = 87171, -- Cuirass of the Animated Protector
    [86384] = 87185, -- Protector's Girdle of Endless Spring
    [86332] = 87167, -- Terror in the Mists
    [86336] = 87172, -- Darkmist Vortex
    [86335] = 87170, -- Jin'ya, Orb of the Waterspeaker
    [86391] = 87166, -- Spiritsever
    [86331] = 87168, -- Taoren, the Soul Burner
    [89235] = 89259, -- Helm of the Shadowy Conqueror
    [89236] = 89260, -- Helm of the Shadowy Protector
    [89234] = 89258, -- Helm of the Shadowy Vanquisher
    [86389] = 87174, -- Dreadwoven Leggings of Failure
    [89887] = 89949, -- Robes of Pinioned Eyes
    [89886] = 89950, -- Wrap of Instant Petrification
    [89839] = 89951, -- Shadowgrip Girdle
    [86388] = 87175, -- Essence of Terror
    [86387] = 87173, -- Kilrak, Jaws of Terror
    [86386] = 87176, -- Shin'ka, Execution of Dominion
    
    -- Throne of Thunder
    [95510] = 96368, -- Sign of the Bloodied God
    [95996] = 96368, -- Sign of the Bloodied God
    [96740] = 96368, -- Sign of the Bloodied God
    [94512] = 96369, -- Renataki's Soul Charm
    [95997] = 96369, -- Renataki's Soul Charm
    [96741] = 96369, -- Renataki's Soul Charm
    [94724] = 96370, -- Lightning-Eye Hood
    [95998] = 96370, -- Lightning-Eye Hood
    [96742] = 96370, -- Lightning-Eye Hood
    [94728] = 96371, -- Spearman's Jingling Leggings
    [95999] = 96371, -- Spearman's Jingling Leggings
    [96743] = 96371, -- Spearman's Jingling Leggings
    [94725] = 96372, -- Static-Shot Shoulderguards
    [96000] = 96372, -- Static-Shot Shoulderguards
    [96744] = 96372, -- Static-Shot Shoulderguards
    [94726] = 96373, -- Cloudbreaker Greatbelt
    [96001] = 96373, -- Cloudbreaker Greatbelt
    [96745] = 96373, -- Cloudbreaker Greatbelt
    [94723] = 96374, -- Chestplate of Violent Detonation
    [96002] = 96374, -- Chestplate of Violent Detonation
    [96746] = 96374, -- Chestplate of Violent Detonation
    [94727] = 96375, -- Bracers of Constant Implosion
    [96003] = 96375, -- Bracers of Constant Implosion
    [96747] = 96375, -- Bracers of Constant Implosion
    [94722] = 96376, -- Worldbreaker's Stormscythe
    [96004] = 96376, -- Worldbreaker's Stormscythe
    [96748] = 96376, -- Worldbreaker's Stormscythe
    [94729] = 96377, -- Jin'rokh's Soulcrystal
    [96005] = 96377, -- Jin'rokh's Soulcrystal
    [96749] = 96377, -- Jin'rokh's Soulcrystal
    [94737] = 96378, -- Lightningweaver Gauntlets
    [96006] = 96378, -- Lightningweaver Gauntlets
    [96750] = 96378, -- Lightningweaver Gauntlets
    [94739] = 96379, -- Al'set's Tormented Leggings
    [96007] = 96379, -- Al'set's Tormented Leggings
    [96751] = 96379, -- Al'set's Tormented Leggings
    [94733] = 96380, -- Fissure-Split Shoulderwraps
    [96008] = 96380, -- Fissure-Split Shoulderwraps
    [96752] = 96380, -- Fissure-Split Shoulderwraps
    [94731] = 96381, -- Robes of Static Bursts
    [96009] = 96381, -- Robes of Static Bursts
    [96753] = 96381, -- Robes of Static Bursts
    [94738] = 96382, -- Jin'rokh's Dreamshard
    [96010] = 96382, -- Jin'rokh's Dreamshard
    [96754] = 96382, -- Jin'rokh's Dreamshard
    [94735] = 96383, -- Drape of Booming Nights
    [96011] = 96383, -- Drape of Booming Nights
    [96755] = 96383, -- Drape of Booming Nights
    [94730] = 96384, -- Soulblade of the Breaking Storm
    [96012] = 96384, -- Soulblade of the Breaking Storm
    [96756] = 96384, -- Soulblade of the Breaking Storm
    [94514] = 96385, -- Horridon's Last Gasp
    [96013] = 96385, -- Horridon's Last Gasp
    [96757] = 96385, -- Horridon's Last Gasp
    [94732] = 96386, -- Infinitely Conducting Bracers
    [96014] = 96386, -- Infinitely Conducting Bracers
    [96758] = 96386, -- Infinitely Conducting Bracers
    [94736] = 96387, -- Ghostbinder Greatboots
    [96015] = 96387, -- Ghostbinder Greatboots
    [96759] = 96387, -- Ghostbinder Greatboots
    [94734] = 96388, -- Ionized Yojamban Carapace
    [96016] = 96388, -- Ionized Yojamban Carapace
    [96760] = 96388, -- Ionized Yojamban Carapace
    [94748] = 96389, -- Wastewalker's Sandblasted Drape
    [96017] = 96389, -- Wastewalker's Sandblasted Drape
    [96761] = 96389, -- Wastewalker's Sandblasted Drape
    [94746] = 96390, -- Talisman of Living Poison
    [96018] = 96390, -- Talisman of Living Poison
    [96762] = 96390, -- Talisman of Living Poison
    [94740] = 96391, -- Jalak's Maelstrom Staff
    [96019] = 96391, -- Jalak's Maelstrom Staff
    [96763] = 96391, -- Jalak's Maelstrom Staff
    [94743] = 96392, -- Bindings of Multiplicative Strikes
    [96020] = 96392, -- Bindings of Multiplicative Strikes
    [96764] = 96392, -- Bindings of Multiplicative Strikes
    [94741] = 96393, -- Sul'lithuz Sandmail
    [96021] = 96393, -- Sul'lithuz Sandmail
    [96765] = 96393, -- Sul'lithuz Sandmail
    [94742] = 96394, -- Frozen Warlord's Bracers
    [96022] = 96394, -- Frozen Warlord's Bracers
    [96766] = 96394, -- Frozen Warlord's Bracers
    [94747] = 96395, -- Bloodlord's Bloodsoaked Legplates
    [96023] = 96395, -- Bloodlord's Bloodsoaked Legplates
    [96767] = 96395, -- Bloodlord's Bloodsoaked Legplates
    [94744] = 96396, -- Puncture-Proof Greathelm
    [96024] = 96396, -- Puncture-Proof Greathelm
    [96768] = 96396, -- Puncture-Proof Greathelm
    [94745] = 96397, -- Horn-Rimmed Doomcloak
    [96025] = 96397, -- Horn-Rimmed Doomcloak
    [96769] = 96397, -- Horn-Rimmed Doomcloak
    [94526] = 96398, -- Spark of Zandalar
    [96026] = 96398, -- Spark of Zandalar
    [96770] = 96398, -- Spark of Zandalar
    [94752] = 96399, -- Flamecaster's Burning Crown
    [96027] = 96399, -- Flamecaster's Burning Crown
    [96771] = 96399, -- Flamecaster's Burning Crown
    [94750] = 96400, -- Vaccinator's Armwraps
    [96028] = 96400, -- Vaccinator's Armwraps
    [96772] = 96400, -- Vaccinator's Armwraps
    [94749] = 96401, -- Dinomancer's Spiritbinding Spire
    [96029] = 96401, -- Dinomancer's Spiritbinding Spire
    [96773] = 96401, -- Dinomancer's Spiritbinding Spire
    [98012] = 96401, -- Dinomancer's Spiritbinding Spire
    [94754] = 96402, -- Horridon's Tusk Fragment
    [96030] = 96402, -- Horridon's Tusk Fragment
    [96774] = 96402, -- Horridon's Tusk Fragment
    [95514] = 96403, -- Petrified Eye of the Basilisk
    [96031] = 96403, -- Petrified Eye of the Basilisk
    [96775] = 96403, -- Petrified Eye of the Basilisk
    [94755] = 96404, -- Venomlord's Totemic Wand
    [96032] = 96404, -- Venomlord's Totemic Wand
    [96776] = 96404, -- Venomlord's Totemic Wand
    [94756] = 96405, -- Roots of Rampaging Earth
    [96033] = 96405, -- Roots of Rampaging Earth
    [96777] = 96405, -- Roots of Rampaging Earth
    [94753] = 96406, -- Spaulders of Dinomancy
    [96034] = 96406, -- Spaulders of Dinomancy
    [96778] = 96406, -- Spaulders of Dinomancy
    [94975] = 96407, -- Legguards of Scintillating Scales
    [96035] = 96407, -- Legguards of Scintillating Scales
    [96779] = 96407, -- Legguards of Scintillating Scales
    [94751] = 96408, -- Armplates of the Vanquished Abomination
    [96036] = 96408, -- Armplates of the Vanquished Abomination
    [96780] = 96408, -- Armplates of the Vanquished Abomination
    [94523] = 96409, -- Bad Juju
    [96037] = 96409, -- Bad Juju
    [96781] = 96409, -- Bad Juju
    [94759] = 96410, -- Kura-Kura, Kazra'jin's Skullcleaver
    [96038] = 96410, -- Kura-Kura, Kazra'jin's Skullcleaver
    [96782] = 96410, -- Kura-Kura, Kazra'jin's Skullcleaver
    [94762] = 96411, -- Mar'li's Bloodstained Sandals
    [96039] = 96411, -- Mar'li's Bloodstained Sandals
    [96783] = 96411, -- Mar'li's Bloodstained Sandals
    [94761] = 96412, -- Zandalari Robes of the Final Rite
    [96040] = 96412, -- Zandalari Robes of the Final Rite
    [96784] = 96412, -- Zandalari Robes of the Final Rite
    [94513] = 96413, -- Wushoolay's Final Choice
    [96041] = 96413, -- Wushoolay's Final Choice
    [96785] = 96413, -- Wushoolay's Final Choice
    [94760] = 96414, -- Amun-Thoth, Sul's Spiritrending Talons
    [96042] = 96414, -- Amun-Thoth, Sul's Spiritrending Talons
    [96786] = 96414, -- Amun-Thoth, Sul's Spiritrending Talons
    [94765] = 96415, -- Robes of Treacherous Ground
    [96043] = 96415, -- Robes of Treacherous Ground
    [96787] = 96415, -- Robes of Treacherous Ground
    [94763] = 96416, -- Gaze of Gara'jal
    [96044] = 96416, -- Gaze of Gara'jal
    [96788] = 96416, -- Gaze of Gara'jal
    [94767] = 96417, -- Loa-Ridden Bracers
    [96045] = 96417, -- Loa-Ridden Bracers
    [96789] = 96417, -- Loa-Ridden Bracers
    [94764] = 96418, -- Overloaded Bladebreaker Cuirass
    [96046] = 96418, -- Overloaded Bladebreaker Cuirass
    [96790] = 96418, -- Overloaded Bladebreaker Cuirass
    [94758] = 96419, -- Zerat, Malakk's Soulburning Greatsword
    [96047] = 96419, -- Zerat, Malakk's Soulburning Greatsword
    [96791] = 96419, -- Zerat, Malakk's Soulburning Greatsword
    [94766] = 96420, -- Talisman of Angry Spirits
    [96048] = 96420, -- Talisman of Angry Spirits
    [96792] = 96420, -- Talisman of Angry Spirits
    [94516] = 96421, -- Fortitude of the Zandalari
    [96049] = 96421, -- Fortitude of the Zandalari
    [96793] = 96421, -- Fortitude of the Zandalari
    [94769] = 96422, -- Shattered Tortoiseshell Longbow
    [96050] = 96422, -- Shattered Tortoiseshell Longbow
    [96794] = 96422, -- Shattered Tortoiseshell Longbow
    [94770] = 96423, -- Rockfall Ribwraps
    [96051] = 96423, -- Rockfall Ribwraps
    [96795] = 96423, -- Rockfall Ribwraps
    [94777] = 96424, -- Grips of Vampiric Cruelty
    [96052] = 96424, -- Grips of Vampiric Cruelty
    [96796] = 96424, -- Grips of Vampiric Cruelty
    [94775] = 96425, -- Beady-Eye Bracers
    [96053] = 96425, -- Beady-Eye Bracers
    [96797] = 96425, -- Beady-Eye Bracers
    [94772] = 96426, -- Quakestompers
    [96054] = 96426, -- Quakestompers
    [96798] = 96426, -- Quakestompers
    [94773] = 96427, -- Shoulderguards of Centripetal Destruction
    [96055] = 96427, -- Shoulderguards of Centripetal Destruction
    [96799] = 96427, -- Shoulderguards of Centripetal Destruction
    [94771] = 96428, -- Shell-Coated Wristplates
    [96056] = 96428, -- Shell-Coated Wristplates
    [96800] = 96428, -- Shell-Coated Wristplates
    [94776] = 96429, -- Amulet of the Primal Turtle
    [96057] = 96429, -- Amulet of the Primal Turtle
    [96801] = 96429, -- Amulet of the Primal Turtle
    [94768] = 96430, -- Shellsplitter Greataxe
    [96058] = 96430, -- Shellsplitter Greataxe
    [96802] = 96430, -- Shellsplitter Greataxe
    [94774] = 96431, -- Beakbreaker Greatcloak
    [96059] = 96431, -- Beakbreaker Greatcloak
    [96803] = 96431, -- Beakbreaker Greatcloak
    [94781] = 96432, -- Azure Shell Bracers
    [96060] = 96432, -- Azure Shell Bracers
    [96804] = 96432, -- Azure Shell Bracers
    [94782] = 96433, -- Stonegaze Hood
    [96061] = 96433, -- Stonegaze Hood
    [96805] = 96433, -- Stonegaze Hood
    [94780] = 96434, -- Crystal-Claw Gloves
    [96062] = 96434, -- Crystal-Claw Gloves
    [96806] = 96434, -- Crystal-Claw Gloves
    [98013] = 96434, -- Crystal-Claw Gloves
    [94785] = 96435, -- Shimmershell Cape
    [96063] = 96435, -- Shimmershell Cape
    [96807] = 96435, -- Shimmershell Cape
    [94778] = 96436, -- Tortos' Discarded Shell
    [96064] = 96436, -- Tortos' Discarded Shell
    [96808] = 96436, -- Tortos' Discarded Shell
    [94786] = 96437, -- Vampire Bat-Hide Bracers
    [96065] = 96437, -- Vampire Bat-Hide Bracers
    [96809] = 96437, -- Vampire Bat-Hide Bracers
    [94779] = 96438, -- Robes of Concussive Shocks
    [96066] = 96438, -- Robes of Concussive Shocks
    [96810] = 96438, -- Robes of Concussive Shocks
    [94783] = 96439, -- Spaulders of Quaking Fear
    [96067] = 96439, -- Spaulders of Quaking Fear
    [96811] = 96439, -- Spaulders of Quaking Fear
    [94784] = 96440, -- Refreshing Abalone Girdle
    [96068] = 96440, -- Refreshing Abalone Girdle
    [96812] = 96440, -- Refreshing Abalone Girdle
    [94787] = 96441, -- Tortos' Shellseizers
    [96069] = 96441, -- Tortos' Shellseizers
    [96813] = 96441, -- Tortos' Shellseizers
    [94788] = 96442, -- Megaera's Poisoned Fang
    [96070] = 96442, -- Megaera's Poisoned Fang
    [96814] = 96442, -- Megaera's Poisoned Fang
    [94794] = 96443, -- Quadra-Head Brooch
    [96071] = 96443, -- Quadra-Head Brooch
    [96815] = 96443, -- Quadra-Head Brooch
    [94791] = 96444, -- Poisonblood Bladeshoulders
    [96072] = 96444, -- Poisonblood Bladeshoulders
    [96816] = 96444, -- Poisonblood Bladeshoulders
    [94790] = 96445, -- Grips of Cinderflesh
    [96073] = 96445, -- Grips of Cinderflesh
    [96817] = 96445, -- Grips of Cinderflesh
    [94792] = 96446, -- Plated Toothbreaker Girdle
    [96074] = 96446, -- Plated Toothbreaker Girdle
    [96818] = 96446, -- Plated Toothbreaker Girdle
    [94789] = 96447, -- Rot-Proof Greatplate
    [96075] = 96447, -- Rot-Proof Greatplate
    [96819] = 96447, -- Rot-Proof Greatplate
    [94795] = 96448, -- Spinescale Seal
    [96076] = 96448, -- Spinescale Seal
    [96820] = 96448, -- Spinescale Seal
    [94793] = 96449, -- Hydraskull Choker
    [96077] = 96449, -- Hydraskull Choker
    [96821] = 96449, -- Hydraskull Choker
    [94799] = 96450, -- Sandals of Arcane Fury
    [96078] = 96450, -- Sandals of Arcane Fury
    [96822] = 96450, -- Sandals of Arcane Fury
    [94801] = 96451, -- Gleaming-Eye Shoulderpads
    [96079] = 96451, -- Gleaming-Eye Shoulderpads
    [96823] = 96451, -- Gleaming-Eye Shoulderpads
    [94804] = 96452, -- Frostborn Wristwraps
    [96080] = 96452, -- Frostborn Wristwraps
    [96824] = 96452, -- Frostborn Wristwraps
    [94803] = 96453, -- Megaera's Shining Eye
    [96081] = 96453, -- Megaera's Shining Eye
    [96825] = 96453, -- Megaera's Shining Eye
    [98007] = 96453, -- Megaera's Shining Eye
    [94796] = 96454, -- Fetish of the Hydra
    [96082] = 96454, -- Fetish of the Hydra
    [96826] = 96454, -- Fetish of the Hydra
    [94521] = 96455, -- Breath of the Hydra
    [96083] = 96455, -- Breath of the Hydra
    [96827] = 96455, -- Breath of the Hydra
    [94520] = 96456, -- Inscribed Bag of Hydra-Spawn
    [96084] = 96456, -- Inscribed Bag of Hydra-Spawn
    [96828] = 96456, -- Inscribed Bag of Hydra-Spawn
    [94800] = 96457, -- Hood of Smoldering Flesh
    [96085] = 96457, -- Hood of Smoldering Flesh
    [96829] = 96457, -- Hood of Smoldering Flesh
    [94802] = 96458, -- Links of the Bifurcated Tongue
    [96086] = 96458, -- Links of the Bifurcated Tongue
    [96830] = 96458, -- Links of the Bifurcated Tongue
    [94797] = 96459, -- Chain of Consuming Magic
    [96087] = 96459, -- Chain of Consuming Magic
    [96831] = 96459, -- Chain of Consuming Magic
    [94798] = 96460, -- Ice-Scored Treads
    [96088] = 96460, -- Ice-Scored Treads
    [96832] = 96460, -- Ice-Scored Treads
    [94812] = 96461, -- Pinionfeather Greatcloak
    [96089] = 96461, -- Pinionfeather Greatcloak
    [96833] = 96461, -- Pinionfeather Greatcloak
    [94813] = 96462, -- Cord of Cacophonous Cawing
    [96090] = 96462, -- Cord of Cacophonous Cawing
    [96834] = 96462, -- Cord of Cacophonous Cawing
    [94806] = 96463, -- Robe of Midnight Down
    [96091] = 96463, -- Robe of Midnight Down
    [96835] = 96463, -- Robe of Midnight Down
    [94805] = 96464, -- Giorgio's Caduceus of Pure Moods
    [96092] = 96464, -- Giorgio's Caduceus of Pure Moods
    [96836] = 96464, -- Giorgio's Caduceus of Pure Moods
    [94811] = 96465, -- Featherflight Belt
    [96093] = 96465, -- Featherflight Belt
    [96837] = 96465, -- Featherflight Belt
    [94808] = 96466, -- Grasp of the Ruthless Mother
    [96094] = 96466, -- Grasp of the Ruthless Mother
    [96838] = 96466, -- Grasp of the Ruthless Mother
    [94809] = 96467, -- Crown of Potentiated Birth
    [96095] = 96467, -- Crown of Potentiated Birth
    [96839] = 96467, -- Crown of Potentiated Birth
    [94810] = 96468, -- Talonrender Chestplate
    [96096] = 96468, -- Talonrender Chestplate
    [96840] = 96468, -- Talonrender Chestplate
    [94807] = 96469, -- Egg-Shard Grips
    [96097] = 96469, -- Egg-Shard Grips
    [96841] = 96469, -- Egg-Shard Grips
    [94515] = 96470, -- Fabled Feather of Ji-Kun
    [96098] = 96470, -- Fabled Feather of Ji-Kun
    [96842] = 96470, -- Fabled Feather of Ji-Kun
    [94527] = 96471, -- Ji-Kun's Rising Winds
    [96099] = 96471, -- Ji-Kun's Rising Winds
    [96843] = 96471, -- Ji-Kun's Rising Winds
    [94814] = 96472, -- Durumu's Baleful Gaze
    [96100] = 96472, -- Durumu's Baleful Gaze
    [96844] = 96472, -- Durumu's Baleful Gaze
    [94816] = 96473, -- Crimson Bloom Legguards
    [96101] = 96473, -- Crimson Bloom Legguards
    [96845] = 96473, -- Crimson Bloom Legguards
    [94819] = 96474, -- Links of the Disintegrator
    [96102] = 96474, -- Links of the Disintegrator
    [96846] = 96474, -- Links of the Disintegrator
    [94818] = 96475, -- Aberrant Chestguard of Torment
    [96103] = 96475, -- Aberrant Chestguard of Torment
    [96847] = 96475, -- Aberrant Chestguard of Torment
    [94820] = 96476, -- Caustic Spike Bracers
    [96104] = 96476, -- Caustic Spike Bracers
    [96848] = 96476, -- Caustic Spike Bracers
    [94815] = 96477, -- Legplates of the Dark Parasite
    [96105] = 96477, -- Legplates of the Dark Parasite
    [96849] = 96477, -- Legplates of the Dark Parasite
    [94817] = 96478, -- Treads of the Blind Eye
    [96106] = 96478, -- Treads of the Blind Eye
    [96850] = 96478, -- Treads of the Blind Eye
    [94821] = 96479, -- Artery Rippers
    [96107] = 96479, -- Artery Rippers
    [96851] = 96479, -- Artery Rippers
    [94822] = 96480, -- Reinforced Mirror-Sheen Cloak
    [96108] = 96480, -- Reinforced Mirror-Sheen Cloak
    [96852] = 96480, -- Reinforced Mirror-Sheen Cloak
    [95511] = 96481, -- Durumu's Severed Tentacle
    [96109] = 96481, -- Durumu's Severed Tentacle
    [96853] = 96481, -- Durumu's Severed Tentacle
    [94925] = 96482, -- Lifedrainer's Sordid Grip
    [96110] = 96482, -- Lifedrainer's Sordid Grip
    [96854] = 96482, -- Lifedrainer's Sordid Grip
    [94923] = 96483, -- Leggings of Pulsing Blood
    [96111] = 96483, -- Leggings of Pulsing Blood
    [96855] = 96483, -- Leggings of Pulsing Blood
    [94928] = 96484, -- Chilblain Spaulders
    [96112] = 96484, -- Chilblain Spaulders
    [96856] = 96484, -- Chilblain Spaulders
    [94929] = 96485, -- Deadly Glare Cape
    [96113] = 96485, -- Deadly Glare Cape
    [96857] = 96485, -- Deadly Glare Cape
    [94931] = 96486, -- Durumu's Captive Eyeball
    [96114] = 96486, -- Durumu's Captive Eyeball
    [96858] = 96486, -- Durumu's Captive Eyeball
    [94922] = 96487, -- Ritual Dagger of the Mind's Eye
    [96115] = 96487, -- Ritual Dagger of the Mind's Eye
    [96859] = 96487, -- Ritual Dagger of the Mind's Eye
    [94927] = 96488, -- Sandals of the Starving Eye
    [96116] = 96488, -- Sandals of the Starving Eye
    [96860] = 96488, -- Sandals of the Starving Eye
    [94926] = 96489, -- Vein-Cover Bracers
    [96117] = 96489, -- Vein-Cover Bracers
    [96861] = 96489, -- Vein-Cover Bracers
    [94924] = 96490, -- Iceshatter Gauntlets
    [96118] = 96490, -- Iceshatter Gauntlets
    [96862] = 96490, -- Iceshatter Gauntlets
    [94930] = 96491, -- Legplates of Re-Emergence
    [96119] = 96491, -- Legplates of Re-Emergence
    [96863] = 96491, -- Legplates of Re-Emergence
    [94522] = 96492, -- Talisman of Bloodlust
    [96120] = 96492, -- Talisman of Bloodlust
    [96864] = 96492, -- Talisman of Bloodlust
    [94939] = 96493, -- Gloves of Cushioned Air
    [96121] = 96493, -- Gloves of Cushioned Air
    [96865] = 96493, -- Gloves of Cushioned Air
    [94940] = 96494, -- Bracers of Mutagenic Fervor
    [96122] = 96494, -- Bracers of Mutagenic Fervor
    [96866] = 96494, -- Bracers of Mutagenic Fervor
    [94943] = 96495, -- Synapse-String Handguards
    [96123] = 96495, -- Synapse-String Handguards
    [96867] = 96495, -- Synapse-String Handguards
    [94938] = 96496, -- Pathogenic Gauntlets
    [96124] = 96496, -- Pathogenic Gauntlets
    [96868] = 96496, -- Pathogenic Gauntlets
    [94944] = 96497, -- Black Blood Legplates
    [96125] = 96497, -- Black Blood Legplates
    [96869] = 96497, -- Black Blood Legplates
    [94941] = 96498, -- Metabolically Boosted Shoulderplates
    [96126] = 96498, -- Metabolically Boosted Shoulderplates
    [96870] = 96498, -- Metabolically Boosted Shoulderplates
    [94942] = 96499, -- Hydra-Scale Bloodcloak
    [96127] = 96499, -- Hydra-Scale Bloodcloak
    [96871] = 96499, -- Hydra-Scale Bloodcloak
    [95513] = 96500, -- Band of the Scaled Tyrant
    [96128] = 96500, -- Band of the Scaled Tyrant
    [96872] = 96500, -- Band of the Scaled Tyrant
    [94519] = 96501, -- Primordius' Talisman of Rage
    [96129] = 96501, -- Primordius' Talisman of Rage
    [96873] = 96501, -- Primordius' Talisman of Rage
    [94937] = 96502, -- Acid-Spine Bonemace
    [96130] = 96502, -- Acid-Spine Bonemace
    [96874] = 96502, -- Acid-Spine Bonemace
    [94951] = 96503, -- Robes of Mutagenic Blood
    [96131] = 96503, -- Robes of Mutagenic Blood
    [96875] = 96503, -- Robes of Mutagenic Blood
    [94947] = 96504, -- Helix-Breaker Gloves
    [96132] = 96504, -- Helix-Breaker Gloves
    [96876] = 96504, -- Helix-Breaker Gloves
    [94953] = 96505, -- Leggings of Ebon Veins
    [96133] = 96505, -- Leggings of Ebon Veins
    [96877] = 96505, -- Leggings of Ebon Veins
    [94948] = 96506, -- Bracers of Fragile Bone
    [96134] = 96506, -- Bracers of Fragile Bone
    [96878] = 96506, -- Bracers of Fragile Bone
    [94525] = 96507, -- Stolen Relic of Zuldazar
    [96135] = 96507, -- Stolen Relic of Zuldazar
    [96879] = 96507, -- Stolen Relic of Zuldazar
    [94946] = 96508, -- Leggings of the Malformed Sapling
    [96136] = 96508, -- Leggings of the Malformed Sapling
    [96880] = 96508, -- Leggings of the Malformed Sapling
    [94949] = 96509, -- Clear-Mind Helm
    [96137] = 96509, -- Clear-Mind Helm
    [96881] = 96509, -- Clear-Mind Helm
    [94952] = 96510, -- Bonemender Bracers
    [96138] = 96510, -- Bonemender Bracers
    [96882] = 96510, -- Bonemender Bracers
    [94950] = 96511, -- Spaulders of Primordial Growth
    [96139] = 96511, -- Spaulders of Primordial Growth
    [96883] = 96511, -- Spaulders of Primordial Growth
    [94945] = 96512, -- Greatshield of the Gloaming
    [96140] = 96512, -- Greatshield of the Gloaming
    [96884] = 96512, -- Greatshield of the Gloaming
    [94961] = 96513, -- Gore-Soaked Gear
    [96141] = 96513, -- Gore-Soaked Gear
    [96885] = 96513, -- Gore-Soaked Gear
    [94954] = 96514, -- Hand of the Dark Animus
    [96142] = 96514, -- Hand of the Dark Animus
    [96886] = 96514, -- Hand of the Dark Animus
    [94959] = 96515, -- Hood of the Crimson Wake
    [96143] = 96515, -- Hood of the Crimson Wake
    [96887] = 96515, -- Hood of the Crimson Wake
    [94531] = 96516, -- Cha-Ye's Essence of Brilliance
    [96144] = 96516, -- Cha-Ye's Essence of Brilliance
    [96888] = 96516, -- Cha-Ye's Essence of Brilliance
    [94960] = 96517, -- Constantly Accelerating Cloak
    [96145] = 96517, -- Constantly Accelerating Cloak
    [96889] = 96517, -- Constantly Accelerating Cloak
    [94955] = 96518, -- Athame of the Sanguine Ritual
    [96146] = 96518, -- Athame of the Sanguine Ritual
    [96890] = 96518, -- Athame of the Sanguine Ritual
    [94962] = 96519, -- Worldbinder Leggings
    [96147] = 96519, -- Worldbinder Leggings
    [96891] = 96519, -- Worldbinder Leggings
    [94957] = 96520, -- Anima-Ringed Fingers
    [96148] = 96520, -- Anima-Ringed Fingers
    [96892] = 96520, -- Anima-Ringed Fingers
    [94956] = 96521, -- Matter-Swapped Legplates
    [96149] = 96521, -- Matter-Swapped Legplates
    [96893] = 96521, -- Matter-Swapped Legplates
    [94958] = 96522, -- Crown of the Golden Golem
    [96150] = 96522, -- Crown of the Golden Golem
    [96894] = 96522, -- Crown of the Golden Golem
    [94518] = 96523, -- Delicate Vial of the Sanguinaire
    [96151] = 96523, -- Delicate Vial of the Sanguinaire
    [96895] = 96523, -- Delicate Vial of the Sanguinaire
    [94971] = 96524, -- Iron Qon's Boot Knife
    [96152] = 96524, -- Iron Qon's Boot Knife
    [96896] = 96524, -- Iron Qon's Boot Knife
    [94963] = 96525, -- Voice of the Quilen
    [96153] = 96525, -- Voice of the Quilen
    [96897] = 96525, -- Voice of the Quilen
    [94970] = 96526, -- Quet'zal's Crackling Cord
    [96154] = 96526, -- Quet'zal's Crackling Cord
    [96898] = 96526, -- Quet'zal's Crackling Cord
    [94966] = 96527, -- Saddle-Scarred Leggings
    [96155] = 96527, -- Saddle-Scarred Leggings
    [96899] = 96527, -- Saddle-Scarred Leggings
    [94968] = 96528, -- Dam'ren's Frozen Footguards
    [96156] = 96528, -- Dam'ren's Frozen Footguards
    [96900] = 96528, -- Dam'ren's Frozen Footguards
    [95512] = 96529, -- Ro'shak's Remembrance
    [96157] = 96529, -- Ro'shak's Remembrance
    [96901] = 96529, -- Ro'shak's Remembrance
    [94965] = 96530, -- Orb of Arcing Lightning
    [96158] = 96530, -- Orb of Arcing Lightning
    [96902] = 96530, -- Orb of Arcing Lightning
    [94967] = 96531, -- Spurs of the Storm Cavalry
    [96159] = 96531, -- Spurs of the Storm Cavalry
    [96903] = 96531, -- Spurs of the Storm Cavalry
    [94969] = 96532, -- Ro'shak's Molten Chain
    [96160] = 96532, -- Ro'shak's Molten Chain
    [96904] = 96532, -- Ro'shak's Molten Chain
    [94972] = 96533, -- Rein-Binder's Fists
    [96161] = 96533, -- Rein-Binder's Fists
    [96905] = 96533, -- Rein-Binder's Fists
    [94964] = 96534, -- Qon's Flaming Scimitar
    [96162] = 96534, -- Qon's Flaming Scimitar
    [96906] = 96534, -- Qon's Flaming Scimitar
    [94973] = 96535, -- Wu-Lai, Bladed Fan of the Empyreans
    [96163] = 96535, -- Wu-Lai, Bladed Fan of the Empyreans
    [96907] = 96535, -- Wu-Lai, Bladed Fan of the Empyreans
    [94977] = 96536, -- Robes of the Moon Lotus
    [96164] = 96536, -- Robes of the Moon Lotus
    [96908] = 96536, -- Robes of the Moon Lotus
    [94980] = 96537, -- Passionfire Choker
    [96165] = 96537, -- Passionfire Choker
    [96909] = 96537, -- Passionfire Choker
    [95515] = 96538, -- Shield of Twinned Despair
    [96166] = 96538, -- Shield of Twinned Despair
    [96910] = 96538, -- Shield of Twinned Despair
    [94974] = 96539, -- Suen-Wo, Spire of the Falling Sun
    [96167] = 96539, -- Suen-Wo, Spire of the Falling Sun
    [96911] = 96539, -- Suen-Wo, Spire of the Falling Sun
    [94979] = 96540, -- Bracers of the Midnight Comet
    [96168] = 96540, -- Bracers of the Midnight Comet
    [96912] = 96540, -- Bracers of the Midnight Comet
    [94978] = 96541, -- Girdle of Night and Day
    [96169] = 96541, -- Girdle of Night and Day
    [96913] = 96541, -- Girdle of Night and Day
    [94976] = 96542, -- Tidal Force Treads
    [96170] = 96542, -- Tidal Force Treads
    [96914] = 96542, -- Tidal Force Treads
    [94529] = 96543, -- Gaze of the Twins
    [96171] = 96543, -- Gaze of the Twins
    [96915] = 96543, -- Gaze of the Twins
    [94981] = 96544, -- Moonjade Necklace
    [96172] = 96544, -- Moonjade Necklace
    [96916] = 96544, -- Moonjade Necklace
    [94757] = 96545, -- Fingers of the Night
    [96173] = 96545, -- Fingers of the Night
    [96917] = 96545, -- Fingers of the Night
    [94532] = 96546, -- Rune of Re-Origination
    [96174] = 96546, -- Rune of Re-Origination
    [96918] = 96546, -- Rune of Re-Origination
    [94983] = 96547, -- Shan-Dun, Breaker of Hope
    [96175] = 96547, -- Shan-Dun, Breaker of Hope
    [96919] = 96547, -- Shan-Dun, Breaker of Hope
    [94987] = 96548, -- Fusion Slasher Chestguard
    [96176] = 96548, -- Fusion Slasher Chestguard
    [96920] = 96548, -- Fusion Slasher Chestguard
    [94986] = 96549, -- Conduit-Breaker Chain Leggings
    [96177] = 96549, -- Conduit-Breaker Chain Leggings
    [96921] = 96549, -- Conduit-Breaker Chain Leggings
    [94984] = 96550, -- Doomed Crown of Lei Shen
    [96178] = 96550, -- Doomed Crown of Lei Shen
    [96922] = 96550, -- Doomed Crown of Lei Shen
    [95535] = 96551, -- Legplates of the Lightning Throne
    [96179] = 96551, -- Legplates of the Lightning Throne
    [96923] = 96551, -- Legplates of the Lightning Throne
    [94985] = 96552, -- Legplates of Whipping Ionization
    [96180] = 96552, -- Legplates of Whipping Ionization
    [96924] = 96552, -- Legplates of Whipping Ionization
    [94982] = 96553, -- Uroe, Harbinger of Terror
    [96181] = 96553, -- Uroe, Harbinger of Terror
    [96925] = 96553, -- Uroe, Harbinger of Terror
    [95472] = 96554, -- Ultimate Protection of the Emperor
    [96182] = 96554, -- Ultimate Protection of the Emperor
    [96926] = 96554, -- Ultimate Protection of the Emperor
    [94528] = 96555, -- Soul Barrier
    [96183] = 96555, -- Soul Barrier
    [96927] = 96555, -- Soul Barrier
    [94990] = 96556, -- Legwraps of Cardinality
    [96184] = 96556, -- Legwraps of Cardinality
    [96928] = 96556, -- Legwraps of Cardinality
    [94993] = 96557, -- Gloves of the Maimed Vizier
    [96185] = 96557, -- Gloves of the Maimed Vizier
    [96929] = 96557, -- Gloves of the Maimed Vizier
    [94524] = 96558, -- Unerring Vision of Lei Shen
    [96186] = 96558, -- Unerring Vision of Lei Shen
    [96930] = 96558, -- Unerring Vision of Lei Shen
    [94988] = 96559, -- Torall, Rod of the Shattered Throne
    [96187] = 96559, -- Torall, Rod of the Shattered Throne
    [96931] = 96559, -- Torall, Rod of the Shattered Throne
    [94994] = 96560, -- Soul Prism of Lei Shen
    [96188] = 96560, -- Soul Prism of Lei Shen
    [96932] = 96560, -- Soul Prism of Lei Shen
    [94530] = 96561, -- Lightning-Imbued Chalice
    [96189] = 96561, -- Lightning-Imbued Chalice
    [96933] = 96561, -- Lightning-Imbued Chalice
    [95473] = 96562, -- Lei Shen's Orb of Command
    [96190] = 96562, -- Lei Shen's Orb of Command
    [96934] = 96562, -- Lei Shen's Orb of Command
    [94991] = 96563, -- Grips of Slicing Electricity
    [96191] = 96563, -- Grips of Slicing Electricity
    [96935] = 96563, -- Grips of Slicing Electricity
    [94992] = 96564, -- Leggings of the Violent Gale
    [96192] = 96564, -- Leggings of the Violent Gale
    [96936] = 96564, -- Leggings of the Violent Gale
    [94989] = 96565, -- Lei Shen's Grounded Carapace
    [96193] = 96565, -- Lei Shen's Grounded Carapace
    [96937] = 96565, -- Lei Shen's Grounded Carapace
    [95569] = 96566, -- Chest of the Crackling Vanquisher
    [96194] = 96566, -- Chest of the Crackling Vanquisher
    [96938] = 96566, -- Chest of the Crackling Vanquisher
    [95574] = 96567, -- Chest of the Crackling Conqueror
    [96195] = 96567, -- Chest of the Crackling Conqueror
    [96939] = 96567, -- Chest of the Crackling Conqueror
    [95579] = 96568, -- Chest of the Crackling Protector
    [96196] = 96568, -- Chest of the Crackling Protector
    [96940] = 96568, -- Chest of the Crackling Protector
    [95570] = 96599, -- Gauntlets of the Crackling Vanquisher
    [96227] = 96599, -- Gauntlets of the Crackling Vanquisher
    [96971] = 96599, -- Gauntlets of the Crackling Vanquisher
    [95575] = 96600, -- Gauntlets of the Crackling Conqueror
    [96228] = 96600, -- Gauntlets of the Crackling Conqueror
    [96972] = 96600, -- Gauntlets of the Crackling Conqueror
    [95580] = 96601, -- Gauntlets of the Crackling Protector
    [96229] = 96601, -- Gauntlets of the Crackling Protector
    [96973] = 96601, -- Gauntlets of the Crackling Protector
    [95499] = 96602, -- Invocation of the Dawn
    [96230] = 96602, -- Invocation of the Dawn
    [96974] = 96602, -- Invocation of the Dawn
    [95503] = 96603, -- Miracoran, the Vehement Chord
    [96231] = 96603, -- Miracoran, the Vehement Chord
    [96975] = 96603, -- Miracoran, the Vehement Chord
    [95501] = 96604, -- Fyn's Flickering Dagger
    [96232] = 96604, -- Fyn's Flickering Dagger
    [96976] = 96604, -- Fyn's Flickering Dagger
    [95504] = 96605, -- Zeeg's Ancient Kegsmasher
    [96233] = 96605, -- Zeeg's Ancient Kegsmasher
    [96977] = 96605, -- Zeeg's Ancient Kegsmasher
    [95507] = 96606, -- Darkwood Spiritstaff
    [96234] = 96606, -- Darkwood Spiritstaff
    [96978] = 96606, -- Darkwood Spiritstaff
    [95061] = 96607, -- Lost Shoulders of Fire
    [96235] = 96607, -- Lost Shoulders of Fire
    [96979] = 96607, -- Lost Shoulders of Fire
    [95066] = 96608, -- Lost Shoulders of Healing
    [96236] = 96608, -- Lost Shoulders of Healing
    [96980] = 96608, -- Lost Shoulders of Healing
    [95067] = 96609, -- Lost Shoulders of Fluidity
    [96237] = 96609, -- Lost Shoulders of Fluidity
    [96981] = 96609, -- Lost Shoulders of Fluidity
    [95506] = 96610, -- Nadagast's Exsanguinator
    [96238] = 96610, -- Nadagast's Exsanguinator
    [96982] = 96610, -- Nadagast's Exsanguinator
    [95500] = 96611, -- Jerthud, Graceful Hand of the Savior
    [96239] = 96611, -- Jerthud, Graceful Hand of the Savior
    [96983] = 96611, -- Jerthud, Graceful Hand of the Savior
    [95065] = 96612, -- Forgotten Mantle of the Moon
    [96240] = 96612, -- Forgotten Mantle of the Moon
    [96984] = 96612, -- Forgotten Mantle of the Moon
    [95062] = 96613, -- Forgotten Mantle of the Sun
    [96241] = 96613, -- Forgotten Mantle of the Sun
    [96985] = 96613, -- Forgotten Mantle of the Sun
    [95060] = 96614, -- Abandoned Spaulders of Arrowflight
    [96242] = 96614, -- Abandoned Spaulders of Arrowflight
    [96986] = 96614, -- Abandoned Spaulders of Arrowflight
    [95064] = 96615, -- Abandoned Spaulders of Renewal
    [96243] = 96615, -- Abandoned Spaulders of Renewal
    [96987] = 96615, -- Abandoned Spaulders of Renewal
    [95069] = 96616, -- Reconstructed Holy Shoulderplates
    [96244] = 96616, -- Reconstructed Holy Shoulderplates
    [96988] = 96616, -- Reconstructed Holy Shoulderplates
    [95063] = 96617, -- Reconstructed Furious Shoulderplates
    [96245] = 96617, -- Reconstructed Furious Shoulderplates
    [96989] = 96617, -- Reconstructed Furious Shoulderplates
    [95068] = 96618, -- Reconstructed Bloody Shoulderplates
    [96246] = 96618, -- Reconstructed Bloody Shoulderplates
    [96990] = 96618, -- Reconstructed Bloody Shoulderplates
    [95505] = 96619, -- Greatsword of Frozen Hells
    [96247] = 96619, -- Greatsword of Frozen Hells
    [96991] = 96619, -- Greatsword of Frozen Hells
    [95502] = 96620, -- Do-tharak, the Swordbreaker
    [96248] = 96620, -- Do-tharak, the Swordbreaker
    [96992] = 96620, -- Do-tharak, the Swordbreaker
    [95498] = 96621, -- Bo-Ris, Horror in the Night
    [96249] = 96621, -- Bo-Ris, Horror in the Night
    [96993] = 96621, -- Bo-Ris, Horror in the Night
    [95516] = 96622, -- Visage of the Doomed
    [96250] = 96622, -- Visage of the Doomed
    [96994] = 96622, -- Visage of the Doomed
    [95571] = 96623, -- Helm of the Crackling Vanquisher
    [96251] = 96623, -- Helm of the Crackling Vanquisher
    [96995] = 96623, -- Helm of the Crackling Vanquisher
    [95577] = 96624, -- Helm of the Crackling Conqueror
    [96252] = 96624, -- Helm of the Crackling Conqueror
    [96996] = 96624, -- Helm of the Crackling Conqueror
    [95582] = 96625, -- Helm of the Crackling Protector
    [96253] = 96625, -- Helm of the Crackling Protector
    [96997] = 96625, -- Helm of the Crackling Protector
    [95572] = 96631, -- Leggings of the Crackling Vanquisher
    [96259] = 96631, -- Leggings of the Crackling Vanquisher
    [97003] = 96631, -- Leggings of the Crackling Vanquisher
    [95576] = 96632, -- Leggings of the Crackling Conqueror
    [96260] = 96632, -- Leggings of the Crackling Conqueror
    [97004] = 96632, -- Leggings of the Crackling Conqueror
    [95581] = 96633, -- Leggings of the Crackling Protector
    [96261] = 96633, -- Leggings of the Crackling Protector
    [97005] = 96633, -- Leggings of the Crackling Protector
    [95573] = 96699, -- Shoulders of the Crackling Vanquisher
    [96327] = 96699, -- Shoulders of the Crackling Vanquisher
    [97071] = 96699, -- Shoulders of the Crackling Vanquisher
    [95578] = 96700, -- Shoulders of the Crackling Conqueror
    [96328] = 96700, -- Shoulders of the Crackling Conqueror
    [97072] = 96700, -- Shoulders of the Crackling Conqueror
    [95583] = 96701, -- Shoulders of the Crackling Protector
    [96329] = 96701, -- Shoulders of the Crackling Protector
    [97073] = 96701, -- Shoulders of the Crackling Protector
    [97126] = 97127, -- Tia-Tia, the Scything Star
    [97128] = 97127, -- Tia-Tia, the Scything Star
    [97130] = 97127, -- Tia-Tia, the Scything Star
    
    -- Siege of Orgrimmar
    [99688] = 99712, -- Leggings of the Cursed Conqueror
    [99699] = 99712, -- Leggings of the Cursed Conqueror
    [99738] = 99712, -- Leggings of the Cursed Conqueror
    [99693] = 99713, -- Leggings of the Cursed Protector
    [99700] = 99713, -- Leggings of the Cursed Protector
    [99739] = 99713, -- Leggings of the Cursed Protector
    [99696] = 99714, -- Chest of the Cursed Vanquisher
    [99709] = 99714, -- Chest of the Cursed Vanquisher
    [99727] = 99714, -- Chest of the Cursed Vanquisher
    [99686] = 99715, -- Chest of the Cursed Conqueror
    [99710] = 99715, -- Chest of the Cursed Conqueror
    [99728] = 99715, -- Chest of the Cursed Conqueror
    [99691] = 99716, -- Chest of the Cursed Protector
    [99711] = 99716, -- Chest of the Cursed Protector
    [99729] = 99716, -- Chest of the Cursed Protector
    [99685] = 99717, -- Shoulders of the Cursed Vanquisher
    [99701] = 99717, -- Shoulders of the Cursed Vanquisher
    [99730] = 99717, -- Shoulders of the Cursed Vanquisher
    [99690] = 99718, -- Shoulders of the Cursed Conqueror
    [99707] = 99718, -- Shoulders of the Cursed Conqueror
    [99731] = 99718, -- Shoulders of the Cursed Conqueror
    [99695] = 99719, -- Shoulders of the Cursed Protector
    [99708] = 99719, -- Shoulders of the Cursed Protector
    [99732] = 99719, -- Shoulders of the Cursed Protector
    [99682] = 99720, -- Gauntlets of the Cursed Vanquisher
    [99702] = 99720, -- Gauntlets of the Cursed Vanquisher
    [99740] = 99720, -- Gauntlets of the Cursed Vanquisher
    [99687] = 99721, -- Gauntlets of the Cursed Conqueror
    [99703] = 99721, -- Gauntlets of the Cursed Conqueror
    [99741] = 99721, -- Gauntlets of the Cursed Conqueror
    [99692] = 99722, -- Gauntlets of the Cursed Protector
    [99704] = 99722, -- Gauntlets of the Cursed Protector
    [99733] = 99722, -- Gauntlets of the Cursed Protector
    [99683] = 99723, -- Helm of the Cursed Vanquisher
    [99705] = 99723, -- Helm of the Cursed Vanquisher
    [99734] = 99723, -- Helm of the Cursed Vanquisher
    [99689] = 99724, -- Helm of the Cursed Conqueror
    [99706] = 99724, -- Helm of the Cursed Conqueror
    [99735] = 99724, -- Helm of the Cursed Conqueror
    [99694] = 99725, -- Helm of the Cursed Protector
    [99697] = 99725, -- Helm of the Cursed Protector
    [99736] = 99725, -- Helm of the Cursed Protector
    [99684] = 99726, -- Leggings of the Cursed Vanquisher
    [99698] = 99726, -- Leggings of the Cursed Vanquisher
    [99737] = 99726, -- Leggings of the Cursed Vanquisher
    [103749] = 104411, -- Immerseus' Crystalline Eye
    [105158] = 104411, -- Immerseus' Crystalline Eye
    [105407] = 104411, -- Immerseus' Crystalline Eye
    [103726] = 104412, -- Trident of Corrupted Waters
    [105159] = 104412, -- Trident of Corrupted Waters
    [105408] = 104412, -- Trident of Corrupted Waters
    [103728] = 104413, -- Hood of Blackened Tears
    [105160] = 104413, -- Hood of Blackened Tears
    [105409] = 104413, -- Hood of Blackened Tears
    [103730] = 104414, -- Puddle Punishers
    [105161] = 104414, -- Puddle Punishers
    [105410] = 104414, -- Puddle Punishers
    [103738] = 104415, -- Bubble-Burst Bracers
    [105162] = 104415, -- Bubble-Burst Bracers
    [105411] = 104415, -- Bubble-Burst Bracers
    [103736] = 104416, -- Chestplate of Congealed Corrosion
    [105163] = 104416, -- Chestplate of Congealed Corrosion
    [105412] = 104416, -- Chestplate of Congealed Corrosion
    [103733] = 104417, -- Corruption-Rotted Gauntlets
    [105164] = 104417, -- Corruption-Rotted Gauntlets
    [105413] = 104417, -- Corruption-Rotted Gauntlets
    [103744] = 104418, -- Treads of Unchained Hate
    [105165] = 104418, -- Treads of Unchained Hate
    [105414] = 104418, -- Treads of Unchained Hate
    [103741] = 104419, -- Bracers of Sordid Sleep
    [105166] = 104419, -- Bracers of Sordid Sleep
    [105415] = 104419, -- Bracers of Sordid Sleep
    [103747] = 104420, -- Pauldrons of Violent Eruption
    [105167] = 104420, -- Pauldrons of Violent Eruption
    [105416] = 104420, -- Pauldrons of Violent Eruption
    [103727] = 104421, -- Encapsulated Essence of Immerseus
    [105168] = 104421, -- Encapsulated Essence of Immerseus
    [105417] = 104421, -- Encapsulated Essence of Immerseus
    [103752] = 104422, -- Bolt-Burster Grips
    [105169] = 104422, -- Bolt-Burster Grips
    [105418] = 104422, -- Bolt-Burster Grips
    [103755] = 104423, -- Ichor-Dripping Shoulderpads
    [105170] = 104423, -- Ichor-Dripping Shoulderpads
    [105419] = 104423, -- Ichor-Dripping Shoulderpads
    [103751] = 104424, -- Hood of Swirling Senses
    [105171] = 104424, -- Hood of Swirling Senses
    [105420] = 104424, -- Hood of Swirling Senses
    [103769] = 104425, -- Cloak of Misguided Power
    [105172] = 104425, -- Cloak of Misguided Power
    [105421] = 104425, -- Cloak of Misguided Power
    [102293] = 104426, -- Purified Bindings of Immerseus
    [105173] = 104426, -- Purified Bindings of Immerseus
    [105422] = 104426, -- Purified Bindings of Immerseus
    [103771] = 104427, -- Seal of Eternal Sorrow
    [105174] = 104427, -- Seal of Eternal Sorrow
    [105423] = 104427, -- Seal of Eternal Sorrow
    [103760] = 104428, -- Salt Water Sandals
    [105175] = 104428, -- Salt Water Sandals
    [105424] = 104428, -- Salt Water Sandals
    [103757] = 104429, -- Bracers of Purified Spirit
    [105176] = 104429, -- Bracers of Purified Spirit
    [105425] = 104429, -- Bracers of Purified Spirit
    [103763] = 104430, -- Soul-Soaked Gloves
    [105177] = 104430, -- Soul-Soaked Gloves
    [105426] = 104430, -- Soul-Soaked Gloves
    [103966] = 104431, -- Greatbelt of Living Waters
    [105178] = 104431, -- Greatbelt of Living Waters
    [105427] = 104431, -- Greatbelt of Living Waters
    [103766] = 104432, -- Waterwalker Greatboots
    [105179] = 104432, -- Waterwalker Greatboots
    [105428] = 104432, -- Waterwalker Greatboots
    [103776] = 104433, -- Death Lotus Crossbow
    [105180] = 104433, -- Death Lotus Crossbow
    [105429] = 104433, -- Death Lotus Crossbow
    [103775] = 104434, -- Softfoot's Last Resort
    [105181] = 104434, -- Softfoot's Last Resort
    [105430] = 104434, -- Softfoot's Last Resort
    [103777] = 104435, -- Stonetoe's Tormented Treads
    [105182] = 104435, -- Stonetoe's Tormented Treads
    [105431] = 104435, -- Stonetoe's Tormented Treads
    [103780] = 104436, -- Grips of Unending Anguish
    [105183] = 104436, -- Grips of Unending Anguish
    [105432] = 104436, -- Grips of Unending Anguish
    [103787] = 104437, -- Poisonbinder Girth
    [105184] = 104437, -- Poisonbinder Girth
    [105433] = 104437, -- Poisonbinder Girth
    [103783] = 104438, -- Darkfallen Shoulderplates
    [105185] = 104438, -- Darkfallen Shoulderplates
    [105434] = 104438, -- Darkfallen Shoulderplates
    [103790] = 104439, -- Shockstriker Gauntlets
    [105186] = 104439, -- Shockstriker Gauntlets
    [105435] = 104439, -- Shockstriker Gauntlets
    [103793] = 104440, -- Sorrowpath Signet
    [105187] = 104440, -- Sorrowpath Signet
    [105436] = 104440, -- Sorrowpath Signet
    [103799] = 104441, -- Gloomwrap Greatcloak
    [105188] = 104441, -- Gloomwrap Greatcloak
    [105437] = 104441, -- Gloomwrap Greatcloak
    [102296] = 104442, -- Rook's Unlucky Talisman
    [105189] = 104442, -- Rook's Unlucky Talisman
    [105438] = 104442, -- Rook's Unlucky Talisman
    [103804] = 104443, -- Sha-Seared Sandals
    [105190] = 104443, -- Sha-Seared Sandals
    [105439] = 104443, -- Sha-Seared Sandals
    [103802] = 104444, -- Robes of the Tendered Heart
    [105191] = 104444, -- Robes of the Tendered Heart
    [105440] = 104444, -- Robes of the Tendered Heart
    [103807] = 104445, -- Shoulderpads of Dou Dou Chong
    [105192] = 104445, -- Shoulderpads of Dou Dou Chong
    [105441] = 104445, -- Shoulderpads of Dou Dou Chong
    [103809] = 104446, -- Lifebane Bracers
    [105193] = 104446, -- Lifebane Bracers
    [105442] = 104446, -- Lifebane Bracers
    [103822] = 104447, -- Petrified Pennyroyal Ring
    [105194] = 104447, -- Petrified Pennyroyal Ring
    [105443] = 104447, -- Petrified Pennyroyal Ring
    [103801] = 104448, -- Purehearted Cricket Cage
    [105195] = 104448, -- Purehearted Cricket Cage
    [105444] = 104448, -- Purehearted Cricket Cage
    [103924] = 104449, -- Shoulders of the Roiling Inferno
    [105196] = 104449, -- Shoulders of the Roiling Inferno
    [105445] = 104449, -- Shoulders of the Roiling Inferno
    [103812] = 104450, -- Sabatons of Defilement
    [105197] = 104450, -- Sabatons of Defilement
    [105446] = 104450, -- Sabatons of Defilement
    [103815] = 104451, -- Shoulderguards of Dark Meditations
    [105198] = 104451, -- Shoulderguards of Dark Meditations
    [105447] = 104451, -- Shoulderguards of Dark Meditations
    [103817] = 104452, -- Grips of the Fallen Council
    [105199] = 104452, -- Grips of the Fallen Council
    [105448] = 104452, -- Grips of the Fallen Council
    [103820] = 104453, -- Gaze of Echoing Despair
    [105200] = 104453, -- Gaze of Echoing Despair
    [105449] = 104453, -- Gaze of Echoing Despair
    [103827] = 104454, -- Norushen's Shortblade
    [105201] = 104454, -- Norushen's Shortblade
    [105450] = 104454, -- Norushen's Shortblade
    [103841] = 104455, -- Reality Ripper Ring
    [105202] = 104455, -- Reality Ripper Ring
    [105451] = 104455, -- Reality Ripper Ring
    [103834] = 104456, -- Robes of the Blackened Watcher
    [105203] = 104456, -- Robes of the Blackened Watcher
    [105452] = 104456, -- Robes of the Blackened Watcher
    [103830] = 104457, -- Gloves of the Golden Protector
    [105204] = 104457, -- Gloves of the Golden Protector
    [105453] = 104457, -- Gloves of the Golden Protector
    [103838] = 104458, -- Leggings of Unabashed Anger
    [105205] = 104458, -- Leggings of Unabashed Anger
    [105454] = 104458, -- Leggings of Unabashed Anger
    [103836] = 104459, -- Quarantine Shoulderguards
    [105206] = 104459, -- Quarantine Shoulderguards
    [105455] = 104459, -- Quarantine Shoulderguards
    [103740] = 104460, -- Bracers of Blind Hatred
    [105207] = 104460, -- Bracers of Blind Hatred
    [105456] = 104460, -- Bracers of Blind Hatred
    [103839] = 104461, -- Rage-Blind Greathelm
    [105208] = 104461, -- Rage-Blind Greathelm
    [105457] = 104461, -- Rage-Blind Greathelm
    [103845] = 104462, -- Drape of the Despairing Pit
    [105209] = 104462, -- Drape of the Despairing Pit
    [105458] = 104462, -- Drape of the Despairing Pit
    [102295] = 104463, -- Fusion-Fire Core
    [105210] = 104463, -- Fusion-Fire Core
    [105459] = 104463, -- Fusion-Fire Core
    [103826] = 104464, -- Xifeng, Longblade of the Titanic Guardian
    [105211] = 104464, -- Xifeng, Longblade of the Titanic Guardian
    [105460] = 104464, -- Xifeng, Longblade of the Titanic Guardian
    [103849] = 104465, -- Bracers of Broken Causation
    [105212] = 104465, -- Bracers of Broken Causation
    [105461] = 104465, -- Bracers of Broken Causation
    [103852] = 104466, -- Blight Hurlers
    [105213] = 104466, -- Blight Hurlers
    [105462] = 104466, -- Blight Hurlers
    [103855] = 104467, -- Sash of the Last Guardian
    [105214] = 104467, -- Sash of the Last Guardian
    [105463] = 104467, -- Sash of the Last Guardian
    [103857] = 104468, -- Rime-Rift Shoulders
    [105215] = 104468, -- Rime-Rift Shoulders
    [105464] = 104468, -- Rime-Rift Shoulders
    [103867] = 104469, -- Untainted Guardian's Chain
    [105216] = 104469, -- Untainted Guardian's Chain
    [105465] = 104469, -- Untainted Guardian's Chain
    [103847] = 104470, -- Norushen's Enigmatic Barrier
    [105217] = 104470, -- Norushen's Enigmatic Barrier
    [105466] = 104470, -- Norushen's Enigmatic Barrier
    [103762] = 104471, -- Boots of Broken Reliance
    [105218] = 104471, -- Boots of Broken Reliance
    [105467] = 104471, -- Boots of Broken Reliance
    [103858] = 104472, -- Confident Grips
    [105219] = 104472, -- Confident Grips
    [105468] = 104472, -- Confident Grips
    [103861] = 104473, -- Bracers of Final Serenity
    [105220] = 104473, -- Bracers of Final Serenity
    [105469] = 104473, -- Bracers of Final Serenity
    [103942] = 104474, -- Shadow-Binder's Kilt
    [105221] = 104474, -- Shadow-Binder's Kilt
    [105470] = 104474, -- Shadow-Binder's Kilt
    [103864] = 104475, -- Wristplates of Broken Doubt
    [105222] = 104475, -- Wristplates of Broken Doubt
    [105471] = 104475, -- Wristplates of Broken Doubt
    [102292] = 104476, -- Assurance of Consequence
    [105223] = 104476, -- Assurance of Consequence
    [105472] = 104476, -- Assurance of Consequence
    [103881] = 104477, -- Necklace of Fading Light
    [105224] = 104477, -- Necklace of Fading Light
    [105473] = 104477, -- Necklace of Fading Light
    [102299] = 104478, -- Prismatic Prison of Pride
    [105225] = 104478, -- Prismatic Prison of Pride
    [105474] = 104478, -- Prismatic Prison of Pride
    [103873] = 104479, -- Gaze of Arrogance
    [105226] = 104479, -- Gaze of Arrogance
    [105475] = 104479, -- Gaze of Arrogance
    [103876] = 104480, -- Self-Reflecting Mask
    [105227] = 104480, -- Self-Reflecting Mask
    [105476] = 104480, -- Self-Reflecting Mask
    [103821] = 104481, -- Crown of Boastful Words
    [105228] = 104481, -- Crown of Boastful Words
    [105477] = 104481, -- Crown of Boastful Words
    [103878] = 104482, -- Greaves of Sublime Superiority
    [105229] = 104482, -- Greaves of Sublime Superiority
    [105478] = 104482, -- Greaves of Sublime Superiority
    [103869] = 104483, -- Greatsword of Pride's Fall
    [105230] = 104483, -- Greatsword of Pride's Fall
    [105479] = 104483, -- Greatsword of Pride's Fall
    [103883] = 104484, -- Choker of the Final Word
    [105231] = 104484, -- Choker of the Final Word
    [105480] = 104484, -- Choker of the Final Word
    [103870] = 104485, -- Shield of Mockery
    [105232] = 104485, -- Shield of Mockery
    [105481] = 104485, -- Shield of Mockery
    [103885] = 104486, -- Dagryn's Discarded Longbow
    [105233] = 104486, -- Dagryn's Discarded Longbow
    [105482] = 104486, -- Dagryn's Discarded Longbow
    [103842] = 104487, -- Swift Serpent Signet
    [105234] = 104487, -- Swift Serpent Signet
    [105483] = 104487, -- Swift Serpent Signet
    [103778] = 104488, -- Unrepentant Heels
    [105235] = 104488, -- Unrepentant Heels
    [105484] = 104488, -- Unrepentant Heels
    [103831] = 104489, -- Korgra's Venom-Soaked Gauntlets
    [105236] = 104489, -- Korgra's Venom-Soaked Gauntlets
    [105485] = 104489, -- Korgra's Venom-Soaked Gauntlets
    [103887] = 104490, -- Cannoneer's Multipocket Gunbelt
    [105237] = 104490, -- Cannoneer's Multipocket Gunbelt
    [105486] = 104490, -- Cannoneer's Multipocket Gunbelt
    [103889] = 104491, -- Dagryn's Fuselight Bracers
    [105238] = 104491, -- Dagryn's Fuselight Bracers
    [105487] = 104491, -- Dagryn's Fuselight Bracers
    [103892] = 104492, -- Thranok's Shattering Helm
    [105239] = 104492, -- Thranok's Shattering Helm
    [105488] = 104492, -- Thranok's Shattering Helm
    [103743] = 104493, -- Arcsmasher Bracers
    [105240] = 104493, -- Arcsmasher Bracers
    [105489] = 104493, -- Arcsmasher Bracers
    [103748] = 104494, -- Krugruk's Rigid Shoulderplates
    [105241] = 104494, -- Krugruk's Rigid Shoulderplates
    [105490] = 104494, -- Krugruk's Rigid Shoulderplates
    [102298] = 104495, -- Evil Eye of Galakras
    [105242] = 104495, -- Evil Eye of Galakras
    [105491] = 104495, -- Evil Eye of Galakras
    [103894] = 104496, -- Galakrond Control Band
    [105243] = 104496, -- Galakrond Control Band
    [105492] = 104496, -- Galakrond Control Band
    [103805] = 104497, -- Bone-Inlaid Sandals
    [105244] = 104497, -- Bone-Inlaid Sandals
    [105493] = 104497, -- Bone-Inlaid Sandals
    [103850] = 104498, -- Scalebane Bracers
    [105245] = 104498, -- Scalebane Bracers
    [105494] = 104498, -- Scalebane Bracers
    [103900] = 104499, -- Flameslinger's Fiery Cowl
    [105246] = 104499, -- Flameslinger's Fiery Cowl
    [105495] = 104499, -- Flameslinger's Fiery Cowl
    [103902] = 104500, -- Skydancer Boots
    [105247] = 104500, -- Skydancer Boots
    [105496] = 104500, -- Skydancer Boots
    [103756] = 104501, -- Shoulderpads of Pulsing Protection
    [105248] = 104501, -- Shoulderpads of Pulsing Protection
    [105497] = 104501, -- Shoulderpads of Pulsing Protection
    [103823] = 104502, -- Extinguished Ember of Galakras
    [105249] = 104502, -- Extinguished Ember of Galakras
    [105498] = 104502, -- Extinguished Ember of Galakras
    [103875] = 104503, -- Drakebinder Greatstaff
    [105250] = 104503, -- Drakebinder Greatstaff
    [105499] = 104503, -- Drakebinder Greatstaff
    [103905] = 104504, -- Dragonmaw Emergency Strap
    [105251] = 104504, -- Dragonmaw Emergency Strap
    [105500] = 104504, -- Dragonmaw Emergency Strap
    [103765] = 104505, -- Grips of Tidal Force
    [105252] = 104505, -- Grips of Tidal Force
    [105501] = 104505, -- Grips of Tidal Force
    [103865] = 104506, -- Smoldering Drakescale Bracers
    [105253] = 104506, -- Smoldering Drakescale Bracers
    [105502] = 104506, -- Smoldering Drakescale Bracers
    [103907] = 104507, -- Windfire Legplates
    [105254] = 104507, -- Windfire Legplates
    [105503] = 104507, -- Windfire Legplates
    [103908] = 104508, -- Seismic Bore
    [105255] = 104508, -- Seismic Bore
    [105504] = 104508, -- Seismic Bore
    [103909] = 104509, -- Laser Burn Bracers
    [105256] = 104509, -- Laser Burn Bracers
    [105505] = 104509, -- Laser Burn Bracers
    [103912] = 104510, -- Ricocheting Shoulderguards
    [105257] = 104510, -- Ricocheting Shoulderguards
    [105506] = 104510, -- Ricocheting Shoulderguards
    [103731] = 104511, -- Minelayer's Padded Boots
    [105258] = 104511, -- Minelayer's Padded Boots
    [105507] = 104511, -- Minelayer's Padded Boots
    [103782] = 104512, -- Precision Cutters
    [105259] = 104512, -- Precision Cutters
    [105508] = 104512, -- Precision Cutters
    [103788] = 104513, -- Demolisher's Reinforced Belt
    [105260] = 104513, -- Demolisher's Reinforced Belt
    [105509] = 104513, -- Demolisher's Reinforced Belt
    [103739] = 104514, -- Wall-Borer Bracers
    [105261] = 104514, -- Wall-Borer Bracers
    [105510] = 104514, -- Wall-Borer Bracers
    [103735] = 104515, -- Tar-Coated Gauntlets
    [105262] = 104515, -- Tar-Coated Gauntlets
    [105511] = 104515, -- Tar-Coated Gauntlets
    [103914] = 104516, -- Earthbreaker's Steaming Chestplate
    [105263] = 104516, -- Earthbreaker's Steaming Chestplate
    [105512] = 104516, -- Earthbreaker's Steaming Chestplate
    [103916] = 104517, -- Juggernaut's Ignition Keys
    [105264] = 104517, -- Juggernaut's Ignition Keys
    [105513] = 104517, -- Juggernaut's Ignition Keys
    [102297] = 104518, -- Juggernaut's Focusing Crystal
    [105265] = 104518, -- Juggernaut's Focusing Crystal
    [105514] = 104518, -- Juggernaut's Focusing Crystal
    [103898] = 104519, -- Belt of Ominous Trembles
    [105266] = 104519, -- Belt of Ominous Trembles
    [105515] = 104519, -- Belt of Ominous Trembles
    [103921] = 104520, -- Leggings of Furious Flame
    [105267] = 104520, -- Leggings of Furious Flame
    [105516] = 104520, -- Leggings of Furious Flame
    [103811] = 104521, -- Bracers of the Broken Fault
    [105268] = 104521, -- Bracers of the Broken Fault
    [105517] = 104521, -- Bracers of the Broken Fault
    [103754] = 104522, -- Earthripper Gloves
    [105269] = 104522, -- Earthripper Gloves
    [105518] = 104522, -- Earthripper Gloves
    [103922] = 104523, -- Shock Pulse Robes
    [105270] = 104523, -- Shock Pulse Robes
    [105519] = 104523, -- Shock Pulse Robes
    [103773] = 104524, -- Laser-Slice Signet
    [105271] = 104524, -- Laser-Slice Signet
    [105520] = 104524, -- Laser-Slice Signet
    [103918] = 104525, -- Juggernaut's Power Core
    [105272] = 104525, -- Juggernaut's Power Core
    [105521] = 104525, -- Juggernaut's Power Core
    [103759] = 104526, -- Castlebreaker Bracers
    [105273] = 104526, -- Castlebreaker Bracers
    [105522] = 104526, -- Castlebreaker Bracers
    [103813] = 104527, -- Treads of Autonomic Motion
    [105274] = 104527, -- Treads of Autonomic Motion
    [105523] = 104527, -- Treads of Autonomic Motion
    [103863] = 104528, -- Cavemaker Wristguards
    [105275] = 104528, -- Cavemaker Wristguards
    [105524] = 104528, -- Cavemaker Wristguards
    [103767] = 104529, -- Borer Drill Boots
    [105276] = 104529, -- Borer Drill Boots
    [105525] = 104529, -- Borer Drill Boots
    [103934] = 104530, -- Poisonmist Nightcloak
    [105277] = 104530, -- Poisonmist Nightcloak
    [105526] = 104530, -- Poisonmist Nightcloak
    [102301] = 104531, -- Haromm's Talisman
    [105278] = 104531, -- Haromm's Talisman
    [105527] = 104531, -- Haromm's Talisman
    [103927] = 104532, -- Damron's Belt of Darkness
    [105279] = 104532, -- Damron's Belt of Darkness
    [105528] = 104532, -- Damron's Belt of Darkness
    [103929] = 104533, -- Riou's Vigilant Leggings
    [105280] = 104533, -- Riou's Vigilant Leggings
    [105529] = 104533, -- Riou's Vigilant Leggings
    [103930] = 104534, -- Haromm's Horrifying Helm
    [105281] = 104534, -- Haromm's Horrifying Helm
    [105530] = 104534, -- Haromm's Horrifying Helm
    [103880] = 104535, -- Wolf-Rider Spurs
    [105282] = 104535, -- Wolf-Rider Spurs
    [105531] = 104535, -- Wolf-Rider Spurs
    [103737] = 104536, -- Breastplate of Shamanic Mirrors
    [105283] = 104536, -- Breastplate of Shamanic Mirrors
    [105532] = 104536, -- Breastplate of Shamanic Mirrors
    [103932] = 104537, -- Ashen Wall Girdle
    [105284] = 104537, -- Ashen Wall Girdle
    [105533] = 104537, -- Ashen Wall Girdle
    [103798] = 104538, -- Bloodclaw Band
    [105285] = 104538, -- Bloodclaw Band
    [105534] = 104538, -- Bloodclaw Band
    [103926] = 104539, -- Haromm's Frozen Crescent
    [105286] = 104539, -- Haromm's Frozen Crescent
    [105535] = 104539, -- Haromm's Frozen Crescent
    [103895] = 104540, -- Ring of the Iron Tomb
    [105287] = 104540, -- Ring of the Iron Tomb
    [105536] = 104540, -- Ring of the Iron Tomb
    [103806] = 104541, -- Toxic Tornado Treads
    [105288] = 104541, -- Toxic Tornado Treads
    [105537] = 104541, -- Toxic Tornado Treads
    [103938] = 104542, -- Iron Wolf Hood
    [105289] = 104542, -- Iron Wolf Hood
    [105538] = 104542, -- Iron Wolf Hood
    [103868] = 104543, -- Ashflare Pendant
    [105290] = 104543, -- Ashflare Pendant
    [105539] = 104543, -- Ashflare Pendant
    [102300] = 104544, -- Kardris' Toxic Totem
    [105291] = 104544, -- Kardris' Toxic Totem
    [105540] = 104544, -- Kardris' Toxic Totem
    [103936] = 104545, -- Kardris' Scepter
    [105292] = 104545, -- Kardris' Scepter
    [105541] = 104545, -- Kardris' Scepter
    [103877] = 104546, -- Darkfang Mask
    [105293] = 104546, -- Darkfang Mask
    [105542] = 104546, -- Darkfang Mask
    [103940] = 104547, -- Belt of the Iron Prison
    [105294] = 104547, -- Belt of the Iron Prison
    [105543] = 104547, -- Belt of the Iron Prison
    [103816] = 104548, -- Shoulderguards of Foul Streams
    [105295] = 104548, -- Shoulderguards of Foul Streams
    [105544] = 104548, -- Shoulderguards of Foul Streams
    [103866] = 104549, -- Shackles of Stinking Slime
    [105296] = 104549, -- Shackles of Stinking Slime
    [105545] = 104549, -- Shackles of Stinking Slime
    [103943] = 104550, -- Shoulderplates of Gushing Geysers
    [105297] = 104550, -- Shoulderplates of Gushing Geysers
    [105546] = 104550, -- Shoulderplates of Gushing Geysers
    [103829] = 104551, -- Nazgrim's Gutripper
    [105298] = 104551, -- Nazgrim's Gutripper
    [105547] = 104551, -- Nazgrim's Gutripper
    [103904] = 104552, -- Sandals of Two Little Bees
    [105299] = 104552, -- Sandals of Two Little Bees
    [105548] = 104552, -- Sandals of Two Little Bees
    [102294] = 104553, -- Nazgrim's Burnished Insignia
    [105300] = 104553, -- Nazgrim's Burnished Insignia
    [105549] = 104553, -- Nazgrim's Burnished Insignia
    [103946] = 104554, -- Arcweaver Spell Sword
    [105301] = 104554, -- Arcweaver Spell Sword
    [105550] = 104554, -- Arcweaver Spell Sword
    [103913] = 104555, -- Shoulderguards of the Righteous Stand
    [105302] = 104555, -- Shoulderguards of the Righteous Stand
    [105551] = 104555, -- Shoulderguards of the Righteous Stand
    [103947] = 104556, -- Robes of the Warrior's Fall
    [105303] = 104556, -- Robes of the Warrior's Fall
    [105552] = 104556, -- Robes of the Warrior's Fall
    [103732] = 104557, -- Ravager's Pathwalkers
    [105304] = 104557, -- Ravager's Pathwalkers
    [105553] = 104557, -- Ravager's Pathwalkers
    [103949] = 104558, -- Crown of Tragic Truth
    [105305] = 104558, -- Crown of Tragic Truth
    [105554] = 104558, -- Crown of Tragic Truth
    [103945] = 104559, -- Gar'tok, Strength of the Faithful
    [105306] = 104559, -- Gar'tok, Strength of the Faithful
    [105555] = 104559, -- Gar'tok, Strength of the Faithful
    [103872] = 104560, -- Bulwark of the Fallen General
    [105307] = 104560, -- Bulwark of the Fallen General
    [105556] = 104560, -- Bulwark of the Fallen General
    [103808] = 104561, -- Spaulders of Kor'kron Fealty
    [105308] = 104561, -- Spaulders of Kor'kron Fealty
    [105557] = 104561, -- Spaulders of Kor'kron Fealty
    [103843] = 104562, -- Ring of Restless Energy
    [105309] = 104562, -- Ring of Restless Energy
    [105558] = 104562, -- Ring of Restless Energy
    [103953] = 104563, -- Kor'kron Hand Cannon
    [105310] = 104563, -- Kor'kron Hand Cannon
    [105559] = 104563, -- Kor'kron Hand Cannon
    [103952] = 104564, -- Halberd of Inner Shadows
    [105311] = 104564, -- Halberd of Inner Shadows
    [105560] = 104564, -- Halberd of Inner Shadows
    [103835] = 104565, -- Lazahk's Lost Shadowrap
    [105312] = 104565, -- Lazahk's Lost Shadowrap
    [105561] = 104565, -- Lazahk's Lost Shadowrap
    [103890] = 104566, -- Wristguards of Ruination
    [105313] = 104566, -- Wristguards of Ruination
    [105562] = 104566, -- Wristguards of Ruination
    [103879] = 104567, -- Malkorok's Giant Stompers
    [105314] = 104567, -- Malkorok's Giant Stompers
    [105563] = 104567, -- Malkorok's Giant Stompers
    [103742] = 104568, -- Blood Rage Bracers
    [105315] = 104568, -- Blood Rage Bracers
    [105564] = 104568, -- Blood Rage Bracers
    [103954] = 104569, -- Legplates of Willful Doom
    [105316] = 104569, -- Legplates of Willful Doom
    [105565] = 104569, -- Legplates of Willful Doom
    [103917] = 104570, -- Malkorok's Tainted Dog Tags
    [105317] = 104570, -- Malkorok's Tainted Dog Tags
    [105566] = 104570, -- Malkorok's Tainted Dog Tags
    [103951] = 104571, -- Malkorok's Skullcleaver
    [105318] = 104571, -- Malkorok's Skullcleaver
    [105567] = 104571, -- Malkorok's Skullcleaver
    [102306] = 104572, -- Vial of Living Corruption
    [105319] = 104572, -- Vial of Living Corruption
    [105568] = 104572, -- Vial of Living Corruption
    [103899] = 104573, -- Miasmic Skullbelt
    [105320] = 104573, -- Miasmic Skullbelt
    [105569] = 104573, -- Miasmic Skullbelt
    [103939] = 104574, -- Hood of Perpetual Implosion
    [105321] = 104574, -- Hood of Perpetual Implosion
    [105570] = 104574, -- Hood of Perpetual Implosion
    [103923] = 104575, -- Robes of Riven Dreams
    [105322] = 104575, -- Robes of Riven Dreams
    [105571] = 104575, -- Robes of Riven Dreams
    [102303] = 104576, -- Frenzied Crystal of Rage
    [105323] = 104576, -- Frenzied Crystal of Rage
    [105572] = 104576, -- Frenzied Crystal of Rage
    [103959] = 104577, -- Black-Blooded Drape
    [105324] = 104577, -- Black-Blooded Drape
    [105573] = 104577, -- Black-Blooded Drape
    [103772] = 104578, -- Seal of Sullen Fury
    [105325] = 104578, -- Seal of Sullen Fury
    [105574] = 104578, -- Seal of Sullen Fury
    [103848] = 104579, -- Visage of the Monstrous
    [105326] = 104579, -- Visage of the Monstrous
    [105575] = 104579, -- Visage of the Monstrous
    [103761] = 104580, -- Boots of Perilous Infusion
    [105327] = 104580, -- Boots of Perilous Infusion
    [105576] = 104580, -- Boots of Perilous Infusion
    [103758] = 104581, -- Bracers of Averted Fatality
    [105328] = 104581, -- Bracers of Averted Fatality
    [105577] = 104581, -- Bracers of Averted Fatality
    [103955] = 104582, -- Ebon Blood Chestguard
    [105329] = 104582, -- Ebon Blood Chestguard
    [105578] = 104582, -- Ebon Blood Chestguard
    [103957] = 104583, -- Terrorguard Chestplate
    [105330] = 104583, -- Terrorguard Chestplate
    [105579] = 104583, -- Terrorguard Chestplate
    [102302] = 104584, -- Sigil of Rampage
    [105331] = 104584, -- Sigil of Rampage
    [105580] = 104584, -- Sigil of Rampage
    [103961] = 104585, -- Enchanted Shao-Tien Saber
    [105332] = 104585, -- Enchanted Shao-Tien Saber
    [105581] = 104585, -- Enchanted Shao-Tien Saber
    [103779] = 104586, -- Pandaren Roofsprinters
    [105333] = 104586, -- Pandaren Roofsprinters
    [105582] = 104586, -- Pandaren Roofsprinters
    [103911] = 104587, -- Mantid Carapace Augments
    [105334] = 104587, -- Mantid Carapace Augments
    [105583] = 104587, -- Mantid Carapace Augments
    [103888] = 104588, -- Arrowflight Girdle
    [105335] = 104588, -- Arrowflight Girdle
    [105584] = 104588, -- Arrowflight Girdle
    [103962] = 104589, -- Ancient Archer's Chestguard
    [105336] = 104589, -- Ancient Archer's Chestguard
    [105585] = 104589, -- Ancient Archer's Chestguard
    [103893] = 104590, -- Helm of the Night Watchman
    [105337] = 104590, -- Helm of the Night Watchman
    [105586] = 104590, -- Helm of the Night Watchman
    [103933] = 104591, -- Untarnishable Greatbelt
    [105338] = 104591, -- Untarnishable Greatbelt
    [105587] = 104591, -- Untarnishable Greatbelt
    [103745] = 104592, -- Ominous Mogu Greatboots
    [105339] = 104592, -- Ominous Mogu Greatboots
    [105588] = 104592, -- Ominous Mogu Greatboots
    [103796] = 104593, -- Seal of the Forgotten Kings
    [105340] = 104593, -- Seal of the Forgotten Kings
    [105589] = 104593, -- Seal of the Forgotten Kings
    [103871] = 104594, -- Ancient Mogu Tower Shield
    [105341] = 104594, -- Ancient Mogu Tower Shield
    [105590] = 104594, -- Ancient Mogu Tower Shield
    [103851] = 104595, -- Avool's Ancestral Bracers
    [105342] = 104595, -- Avool's Ancestral Bracers
    [105591] = 104595, -- Avool's Ancestral Bracers
    [103803] = 104596, -- Mantid Vizier's Robes
    [105343] = 104596, -- Mantid Vizier's Robes
    [105592] = 104596, -- Mantid Vizier's Robes
    [103882] = 104597, -- Lost Necklace of the Mogu Empress
    [105344] = 104597, -- Lost Necklace of the Mogu Empress
    [105593] = 104597, -- Lost Necklace of the Mogu Empress
    [103964] = 104598, -- Immaculately Preserved Wand
    [105345] = 104598, -- Immaculately Preserved Wand
    [105594] = 104598, -- Immaculately Preserved Wand
    [103860] = 104599, -- Klaxxi Grips of Rejuvenation
    [105346] = 104599, -- Klaxxi Grips of Rejuvenation
    [105595] = 104599, -- Klaxxi Grips of Rejuvenation
    [103967] = 104600, -- Shado-Pan Reliquary Kilt
    [105347] = 104600, -- Shado-Pan Reliquary Kilt
    [105596] = 104600, -- Shado-Pan Reliquary Kilt
    [103941] = 104601, -- Chitin-Link Chain Belt
    [105348] = 104601, -- Chitin-Link Chain Belt
    [105597] = 104601, -- Chitin-Link Chain Belt
    [103862] = 104602, -- Bracers of the Pristine Purifier
    [105349] = 104602, -- Bracers of the Pristine Purifier
    [105598] = 104602, -- Bracers of the Pristine Purifier
    [103965] = 104603, -- Plate Belt of the War-Healer
    [105350] = 104603, -- Plate Belt of the War-Healer
    [105599] = 104603, -- Plate Belt of the War-Healer
    [103768] = 104604, -- Mogu Mindbender's Greaves
    [105351] = 104604, -- Mogu Mindbender's Greaves
    [105600] = 104604, -- Mogu Mindbender's Greaves
    [103828] = 104605, -- Hvitserk's Formidable Shanker
    [105352] = 104605, -- Hvitserk's Formidable Shanker
    [105601] = 104605, -- Hvitserk's Formidable Shanker
    [103750] = 104606, -- Gleaming Eye of the Devilsaur
    [105353] = 104606, -- Gleaming Eye of the Devilsaur
    [105602] = 104606, -- Gleaming Eye of the Devilsaur
    [103853] = 104607, -- Montak's Grips of Scorching Breath
    [105354] = 104607, -- Montak's Grips of Scorching Breath
    [105603] = 104607, -- Montak's Grips of Scorching Breath
    [104308] = 104608, -- Akolik's Acid-Soaked Robes
    [105355] = 104608, -- Akolik's Acid-Soaked Robes
    [105604] = 104608, -- Akolik's Acid-Soaked Robes
    [103919] = 104609, -- Festering Primordial Globule
    [105356] = 104609, -- Festering Primordial Globule
    [105605] = 104609, -- Festering Primordial Globule
    [103774] = 104610, -- Signet of the Dinomancers
    [105357] = 104610, -- Signet of the Dinomancers
    [105606] = 104610, -- Signet of the Dinomancers
    [102304] = 104611, -- Thok's Acid-Grooved Tooth
    [105358] = 104611, -- Thok's Acid-Grooved Tooth
    [105607] = 104611, -- Thok's Acid-Grooved Tooth
    [103915] = 104612, -- Icy Blood Chestplate
    [105359] = 104612, -- Icy Blood Chestplate
    [105608] = 104612, -- Icy Blood Chestplate
    [102305] = 104613, -- Thok's Tail Tip
    [105360] = 104613, -- Thok's Tail Tip
    [105609] = 104613, -- Thok's Tail Tip
    [103968] = 104614, -- Britomart's Jagged Pike
    [105361] = 104614, -- Britomart's Jagged Pike
    [105610] = 104614, -- Britomart's Jagged Pike
    [103896] = 104615, -- Devilfang Band
    [105362] = 104615, -- Devilfang Band
    [105611] = 104615, -- Devilfang Band
    [102311] = 104616, -- Ticking Ebon Detonator
    [105363] = 104616, -- Ticking Ebon Detonator
    [105612] = 104616, -- Ticking Ebon Detonator
    [103970] = 104617, -- Fusespark Gloves
    [105364] = 104617, -- Fusespark Gloves
    [105613] = 104617, -- Fusespark Gloves
    [103874] = 104618, -- Lever of the Megantholithic Apparatus
    [105365] = 104618, -- Lever of the Megantholithic Apparatus
    [105614] = 104618, -- Lever of the Megantholithic Apparatus
    [102309] = 104619, -- Dysmorphic Samophlange of Discontinuity
    [105366] = 104619, -- Dysmorphic Samophlange of Discontinuity
    [105615] = 104619, -- Dysmorphic Samophlange of Discontinuity
    [103910] = 104620, -- Bomber's Blackened Wristwatch
    [105367] = 104620, -- Bomber's Blackened Wristwatch
    [105616] = 104620, -- Bomber's Blackened Wristwatch
    [103891] = 104621, -- Bracers of Infinite Pipes
    [105368] = 104621, -- Bracers of Infinite Pipes
    [105617] = 104621, -- Bracers of Infinite Pipes
    [103814] = 104622, -- Powder-Stained Totemic Treads
    [105369] = 104622, -- Powder-Stained Totemic Treads
    [105618] = 104622, -- Powder-Stained Totemic Treads
    [103792] = 104623, -- Calixian Bladebreakers
    [105370] = 104623, -- Calixian Bladebreakers
    [105619] = 104623, -- Calixian Bladebreakers
    [103794] = 104624, -- Asgorathian Blood Seal
    [105371] = 104624, -- Asgorathian Blood Seal
    [105620] = 104624, -- Asgorathian Blood Seal
    [103969] = 104625, -- Siegecrafter's Forge Hammer
    [105372] = 104625, -- Siegecrafter's Forge Hammer
    [105621] = 104625, -- Siegecrafter's Forge Hammer
    [103884] = 104626, -- Blackfuse's Blasting Cord
    [105373] = 104626, -- Blackfuse's Blasting Cord
    [105622] = 104626, -- Blackfuse's Blasting Cord
    [103886] = 104627, -- Hisek's Reserve Longbow
    [105374] = 104627, -- Hisek's Reserve Longbow
    [105623] = 104627, -- Hisek's Reserve Longbow
    [103844] = 104628, -- Kil'ruk's Band of Ascendancy
    [105375] = 104628, -- Kil'ruk's Band of Ascendancy
    [105624] = 104628, -- Kil'ruk's Band of Ascendancy
    [103971] = 104629, -- Korven's Crimson Crescent
    [105376] = 104629, -- Korven's Crimson Crescent
    [105625] = 104629, -- Korven's Crimson Crescent
    [103810] = 104630, -- Bracers of Sonic Projection
    [105377] = 104630, -- Bracers of Sonic Projection
    [105626] = 104630, -- Bracers of Sonic Projection
    [103973] = 104631, -- Rik'kal's Bloody Scalpel
    [105378] = 104631, -- Rik'kal's Bloody Scalpel
    [105627] = 104631, -- Rik'kal's Bloody Scalpel
    [103824] = 104632, -- Iyyokuk's Hereditary Seal
    [105379] = 104632, -- Iyyokuk's Hereditary Seal
    [105628] = 104632, -- Iyyokuk's Hereditary Seal
    [103948] = 104633, -- Amber Parasite Wraps
    [105380] = 104633, -- Amber Parasite Wraps
    [105629] = 104633, -- Amber Parasite Wraps
    [103956] = 104634, -- Chestguard of Toxic Injections
    [105381] = 104634, -- Chestguard of Toxic Injections
    [105630] = 104634, -- Chestguard of Toxic Injections
    [103819] = 104635, -- Gauntlets of Insane Calculations
    [105382] = 104635, -- Gauntlets of Insane Calculations
    [105631] = 104635, -- Gauntlets of Insane Calculations
    [102308] = 104636, -- Skeer's Bloodsoaked Talisman
    [105383] = 104636, -- Skeer's Bloodsoaked Talisman
    [105632] = 104636, -- Skeer's Bloodsoaked Talisman
    [103972] = 104637, -- Kil'ruk's Furious Blade
    [105384] = 104637, -- Kil'ruk's Furious Blade
    [105633] = 104637, -- Kil'ruk's Furious Blade
    [103974] = 104638, -- Kor'kron Spire of Supremacy
    [105385] = 104638, -- Kor'kron Spire of Supremacy
    [105634] = 104638, -- Kor'kron Spire of Supremacy
    [103928] = 104639, -- Cord of Black Dreams
    [105386] = 104639, -- Cord of Black Dreams
    [105635] = 104639, -- Cord of Black Dreams
    [103729] = 104640, -- Kor'kron Elite Skullmask
    [105387] = 104640, -- Kor'kron Elite Skullmask
    [105636] = 104640, -- Kor'kron Elite Skullmask
    [103963] = 104641, -- Chestguard of Relentless Tyranny
    [105388] = 104641, -- Chestguard of Relentless Tyranny
    [105637] = 104641, -- Chestguard of Relentless Tyranny
    [103931] = 104642, -- Penetrating Gaze of Y'Shaarj
    [105389] = 104642, -- Penetrating Gaze of Y'Shaarj
    [105638] = 104642, -- Penetrating Gaze of Y'Shaarj
    [103837] = 104643, -- Shoulderguards of Intended Power
    [105390] = 104643, -- Shoulderguards of Intended Power
    [105639] = 104643, -- Shoulderguards of Intended Power
    [104311] = 104644, -- Legplates of Unthinking Strife
    [105391] = 104644, -- Legplates of Unthinking Strife
    [105640] = 104644, -- Legplates of Unthinking Strife
    [103784] = 104645, -- Spaulders of the Fallen Warchief
    [105392] = 104645, -- Spaulders of the Fallen Warchief
    [105641] = 104645, -- Spaulders of the Fallen Warchief
    [103785] = 104646, -- Tusks of Mannoroth
    [105393] = 104646, -- Tusks of Mannoroth
    [105642] = 104646, -- Tusks of Mannoroth
    [103840] = 104647, -- Greathelm of the Warchief
    [105394] = 104647, -- Greathelm of the Warchief
    [105643] = 104647, -- Greathelm of the Warchief
    [103649] = 104648, -- Xal'atoh, Desecrated Image of Gorehowl
    [105395] = 104648, -- Xal'atoh, Desecrated Image of Gorehowl
    [105644] = 104648, -- Xal'atoh, Desecrated Image of Gorehowl
    [102307] = 104649, -- Curse of Hubris
    [105396] = 104649, -- Curse of Hubris
    [105645] = 104649, -- Curse of Hubris
    [103856] = 104650, -- Belt of the Broken Pact
    [105397] = 104650, -- Belt of the Broken Pact
    [105646] = 104650, -- Belt of the Broken Pact
    [103901] = 104651, -- Ebon Ritual Hood
    [105398] = 104651, -- Ebon Ritual Hood
    [105647] = 104651, -- Ebon Ritual Hood
    [102310] = 104652, -- Black Blood of Y'Shaarj
    [105399] = 104652, -- Black Blood of Y'Shaarj
    [105648] = 104652, -- Black Blood of Y'Shaarj
    [103937] = 104653, -- Horned Mace of the Old Ones
    [105400] = 104653, -- Horned Mace of the Old Ones
    [105649] = 104653, -- Horned Mace of the Old Ones
    [103920] = 104654, -- Revelations of Y'Shaarj
    [105401] = 104654, -- Revelations of Y'Shaarj
    [105650] = 104654, -- Revelations of Y'Shaarj
    [103906] = 104655, -- Seal of Karmic Return
    [105402] = 104655, -- Seal of Karmic Return
    [105651] = 104655, -- Seal of Karmic Return
    [103925] = 104656, -- Hopeglow Spaulders
    [105403] = 104656, -- Hopeglow Spaulders
    [105652] = 104656, -- Hopeglow Spaulders
    [103950] = 104657, -- Cowl of Smoking Dreams
    [105404] = 104657, -- Cowl of Smoking Dreams
    [105653] = 104657, -- Cowl of Smoking Dreams
    [103958] = 104658, -- Chestplate of Fallen Passion
    [105405] = 104658, -- Chestplate of Fallen Passion
    [105654] = 104658, -- Chestplate of Fallen Passion
    [103944] = 104659, -- Mantle of Looming Darkness
    [105406] = 104659, -- Mantle of Looming Darkness
    [105655] = 104659, -- Mantle of Looming Darkness
    [103935] = 105840, -- Cape of the Alpha
    [103854] = 105841, -- Kalaena's Arcane Handwraps
    [103753] = 105842, -- Seebo's Sainted Touch
    [103770] = 105843, -- Drape of the Omega
    [103960] = 105844, -- Brave Niunai's Cloak
    [103832] = 105845, -- Siid's Silent Stranglers
    [103859] = 105846, -- Crimson Gauntlets of Death
    [103781] = 105847, -- Keengrip Arrowpullers
    [103764] = 105848, -- Marco's Crackling Gloves
    [103818] = 105849, -- Romy's Reliable Grips
    [103734] = 105850, -- Zoid's Molten Gauntlets
    [103791] = 105851, -- Gauntlets of Discarded Time
    [103846] = 105852, -- Aeth's Swiftcinder Cloak
    [103800] = 105853, -- Turtleshell Greatcloak
    [105857] = 105866, -- Essence of the Cursed Protector
    [105858] = 105867, -- Essence of the Cursed Conqueror
    [105859] = 105868, -- Essence of the Cursed Vanquisher
};

for normal, heroic in pairs(heroicMirrors) do
    LootReserve.Data.TokenMap.HeroicMirrors[normal] = true;
    
    if LootReserve.Data.TokenMap.Tokens[normal] then
        geterrorhandler()("[LootReserve] Duplicate normal item detected: " .. normal);
    end
    LootReserve.Data.TokenMap.Tokens[normal] = heroic;
    
    
    if LootReserve.Data.TokenMap.Rewards[heroic] then
        tinsert(LootReserve.Data.TokenMap.Rewards[heroic], normal);
    else
        LootReserve.Data.TokenMap.Rewards[heroic] = {normal};
    end
end


-- ItemLevelOverrides
do
    local Enum_ClassID = {
        WARRIOR     = 1,
        PALADIN     = 2,
        HUNTER      = 3,
        ROGUE       = 4,
        PRIEST      = 5,
        DEATHKNIGHT = 6,
        SHAMAN      = 7,
        MAGE        = 8,
        WARLOCK     = 9,
        MONK        = 10,
        DRUID       = 11,
        DEMONHUNTER = 12,
        EVOKER      = 13,
    };
    local _, MY_CLASS = UnitClassBase("player");
    local function TableMax(t)
        local key, val = next(t);
        local max = val;
        repeat
            max = math.max(max, val);
            key, val = next(t, key);
        until not val
        return max;
    end
    local function GetItemLevelByClass(classLevels, default)
        return classLevels[MY_CLASS] or default or TableMax(classLevels);
    end
    
    for ids, ilvl in pairs({
        [{279033, 279032, 279031, 279030, 279029, 279028, 279026, 279025, 279024, 279036, 279035, 279034, 279039, 279038, 279037, 279042, 279041, 279040}] = 70, -- T1 (Forever)
        
        [{215390, 215417, 215386, 215388, 215419, 215392}] = 30, -- Waylaid Supplies
        [{215398, 215402, 215408, 215411}] = 35, -- Waylaid Supplies
        [{215415, 215403}] = 40, -- Waylaid Supplies
        [{217337}] = 30, -- Supply Shipment
        [{217338}] = 35, -- Supply Shipment
        [{221008, 221009, 221010}] = 45, -- Supply Shipment
        
        [{221299, 221289, 221280, 221272}] = 55, -- Darkmoon Decks (SoD)
        [{19228, 19257, 19267, 19277}] = 66, -- Darkmoon Decks
        
        [{209693, 211452}] = 33, -- Perfect Blackfathom Pearl
        
        [{217350, 217351}] = 45, -- Thermaplugg's Engineering Notes
        [{217008, 217009, 217007}] = 45, -- Gnomeregan Set (SoD)
        
        [{221346, 221363}] = 55, -- Scapula of the Fallen Avatar
        [{220637, 220636}] = 55, -- Sunken Temple Set (SoD)
        
        [{18422, 18423}] = Ternary(IS_FOREVER, 65, 74), -- Head of Onyxia
        
        [{227532, 227537, 227535, 227531, 227533, 227530, 227534, 227536, 227764, 227762, 227766, 227760, 227759, 227761, 227763, 227765, 227755, 227752, 227758, 227750, 227756, 227751, 227754, 227757}] = 66, -- T1 (SoD)
        
        [{18665, 18646}] = 75, -- Benediction / Anathema
        [{18703, 18704, 18705}] = 75, -- Lok'delar, Rhok'delar, Lamina
        [{228129}] = 71, -- Shadowflame Sword
        [{17204, 227728}] = 80, -- Sulfuras
        [{18563, 18564}] = 80, -- Thunderfury
        
        [{231711, 231709, 231714, 231707, 231712, 231708, 231710, 231713, 231719, 231717, 231723, 231715, 231720, 231716, 231718, 231721, 231728, 231726, 231731, 231724, 231729, 231725, 231727, 231730}] = 76, -- T2 (SoD)
        
        [{19002, 19003}] = 83, -- Head of Nefarian
        
        [{19721}] = Ternary(IS_SOD, 65, 61), -- Primal Hakkari Shawl
        [{19724}] = Ternary(IS_SOD, 68, GetItemLevelByClass({
            [Enum_ClassID.HUNTER] = 68,
            [Enum_ClassID.ROGUE]  = 65,
            [Enum_ClassID.PRIEST] = 68,
        })), -- Primal Hakkari Aegis
        [{19723}] = Ternary(IS_SOD, 68, 65), -- Primal Hakkari Kossack
        [{19722}] = Ternary(IS_SOD, 68, 65), -- Primal Hakkari Tabard
        [{19717}] = Ternary(IS_SOD, 65, 61), -- Primal Hakkari Armsplint
        [{19716}] = Ternary(IS_SOD, 65, 61), -- Primal Hakkari Bindings
        [{19718}] = Ternary(IS_SOD, 65, 61), -- Primal Hakkari Stanchion
        [{19719}] = Ternary(IS_SOD, 65, 61), -- Primal Hakkari Girdle
        [{19720}] = Ternary(IS_SOD, 65, 61), -- Primal Hakkari Sash
        
        [{19939, 19940, 19941, 19942, 19819, 19820, 19818, 19814, 19821, 19816, 19817, 19813, 19815}] = 65, -- ZG Trinkets
        
        [{19802}] = 68, -- Heart of Hakkar
        
        [{20644}]  = 72, -- Nightmare Engulfed Object
        [{235049}] = 75, -- Nightmare Engulfed Object (SoD)
        
        [{20888}] = Ternary(IS_SOD, 74, 65), -- Qiraji Ceremonial Ring
        [{20884}] = Ternary(IS_SOD, 74, 65), -- Qiraji Magisterial Ring
        [{20885}] = Ternary(IS_SOD, 76, 67), -- Qiraji Martial Drape
        [{20889}] = Ternary(IS_SOD, 76, 67), -- Qiraji Regal Drape
        [{20890}] = Ternary(IS_SOD, 79, 70), -- Qiraji Ornate Hilt
        [{20886}] = Ternary(IS_SOD, 79, 70), -- Qiraji Spiked Hilt
        
        [{20220}]  = 70, -- Head of Ossirian the Unscarred
        [{235048}] = 77, -- Head of Ossirian the Unscarred (SoD)
        
        [{21237, 21232}] = 79, -- Imperial Qiraji Regalia, Imperial Qiraji Armaments
        [{20928}] = GetItemLevelByClass({
            [Enum_ClassID.WARRIOR] = 78,
            [Enum_ClassID.HUNTER]  = 81,
            [Enum_ClassID.ROGUE]   = 78,
            [Enum_ClassID.PRIEST]  = 78,
        }, 78), -- Qiraji Bindings of Command
        [{20932}] = 78, -- Qiraji Bindings of Dominance
        
        [{20930, 20926}] = 81, -- Vek'lor's Diadem, Vek'nilash's Circlet
        [{20927, 20931}] = 81, -- Ouro's Intact Hide, Skin of the Great Sandworm
        [{20929, 20933}] = 88, -- Carapace of the Old God, Husk of the Old God
        
        [{235046}] = 79, -- Imperial Qiraji Armaments (SoD)
        [{235045}] = 79, -- Imperial Qiraji Regalia (SoD)
        
        [{233371}] = 78, -- Qiraji Bindings of Sovereignty (SoD)
        [{233369}] = 78, -- Qiraji Bindings of Dominance (SoD)
        [{233370}] = GetItemLevelByClass({
            [Enum_ClassID.WARRIOR] = 78,
            [Enum_ClassID.HUNTER]  = 81,
            [Enum_ClassID.MAGE]    = 78,
        }, 78), -- Qiraji Bindings of Command (SoD),
        
        [{233368}] = 81, -- Intact Entrails (SoD)
        [{233365}] = 81, -- Intact Viscera (SoD)
        [{233367}] = 81, -- Intact Peritoneum (SoD)
        
        [{233364}] = 88, -- Skin of the Old God (SoD)
        [{233362}] = 88, -- Husk of the Old God (SoD)
        [{233363}] = 88, -- Carapace of the Old God (SoD)
        
        [{21221}] = 88, -- Eye of C'Thun
        
        [{22726, 22727, 22724, 22733, 22734}] = 90, -- Atiesh
        
        [{22367, 22360, 22353, 236241, 236236, 236249}] = 88, -- T3 Heads
        [{22368, 22361, 22354, 236240, 236237, 236254}] = 86, -- T3 Shoulders
        [{22351, 22350, 22349, 236242, 236231, 236251}] = 92, -- T3 Chests
        [{22369, 22362, 22355, 236245, 236235, 236247}] = 88, -- T3 Bracers
        [{22371, 22364, 22357, 236243, 236233, 236250}] = 88, -- T3 Gloves
        [{22370, 22363, 22356, 236244, 236232, 236252}] = 88, -- T3 Belts
        [{22366, 22359, 22352, 236246, 236238, 236253}] = 88, -- T3 Legs
        [{22372, 22365, 22358, 236239, 236234, 236248}] = 86, -- T3 Shoes
        
        [{22520, 236350}] = 90, -- The Phylactery of Kel'Thuzad
        
        [{242465, 239117, 239714, 239712, 239715, 239719, 239716, 239718, 239721, 239710, 239707, 239708, 239761, 239759, 239762, 239760, 239709, 239706, 239729, 239758, 239731, 239722, 239730, 239756, 239757, 239726}] = 98, -- T3.5 (Sod)
        
        [{239215}] = 96, -- Charred Emblem
        [{238945}] = 96, -- Caladbolg
        [{242365, 242364, 242366}] = 100, -- Strings of Fate
        [{239196, 239216, 239696}] = 100, -- Corrupted Ashbringer
        
        [{242425}] = 88,  -- Putress' Diary - Page 1
        [{242426}] = 90,  -- Putress' Diary - Page 2
        [{242428}] = 92,  -- Putress' Diary - Page 3
        [{242430}] = 94,  -- Putress' Diary - Page 4
        [{242431}] = 96,  -- Putress' Diary - Page 5
        [{242433}] = 100, -- Putress' Diary - Page 6
        
        
        
        [{29757, 29758, 29756, 29760, 29761, 29759, 29763, 29764, 29762, 29766, 29767, 29765, 29754, 29753, 29755}] = 120, -- T4
        
        [{32385, 32386}] = 125, -- Magtheridon's Head
        
        [{30239, 30240, 30241, 30245, 30246, 30247, 30242, 30243, 30244, 30248, 30249, 30250, 30236, 30237, 30238}] = 133, -- T5
        
        [{32405}] = 138, -- Verdant Sphere
        
        [{31092, 31094, 31093, 31097, 31095, 31096, 31101, 31103, 31102, 31098, 31100, 31099, 31089, 31091, 31090}] = 146, -- T6 BT/Hyjal
        [{34848, 34851, 34852, 34853, 34854, 34855, 34856, 34857, 34858}] = 154, -- T6 SWP
        
        
        
        [{40610, 40611, 40612, 40613, 40614, 40615, 40616, 40617, 40618, 40619, 40620, 40621, 40622, 40623, 40624}] = 200, -- T7 10
        [{40625, 40626, 40627, 40628, 40629, 40630, 40631, 40632, 40633, 40634, 40635, 40636, 40637, 40638, 40639}] = 213, -- T7 25
        [{44569}] = 213, -- Key to the Focusing Iris 10
        [{44581}] = 226, -- Key to the Focusing Iris 25
        
        [{45635, 45636, 45637, 45644, 45645, 45646, 45647, 45648, 45649, 45650, 45651, 45652, 45659, 45660, 45661}] = 225, -- T8 10
        [{45632, 45633, 45634, 45638, 45639, 45640, 45653, 45654, 45655, 45641, 45642, 45643, 45656, 45657, 45658}] = 232, -- T8 25
        [{46052}] = 239, -- Reply-Code Alpha 10
        [{46053}] = 252, -- Reply-Code Alpha 25
        [{45038}] = 258, -- Fragment of Val'anyr
        
        [{47242}] = 245, -- T9 10H / 25 / 25H
        [{47557, 47558, 47559}] = 258, -- T9 25H
        
        [{49643, 49644}] = 245, -- Head of Onyxia
        
        [{52025, 52026, 52027}] = 264, -- T10 10H / 25 / 25H
        [{52028, 52029, 52030}] = 277, -- T10 25H
        [{50274, 49869, 50226, 50231}] = 284, -- Shadowmourne
        
        [{63683, 63684, 63682, 64315, 64316, 64314}] = 359, -- T11 N
        [{67429, 67430, 67431, 67428, 67427, 67426, 65001, 65000, 65002, 67423, 67424, 67425, 65088, 65087, 65089, 66998}] = 372, -- T11 H
        
        [{71675, 71682, 71668, 71681, 71688, 71674}] = 378, -- T12 N
        [{71677, 71684, 71670, 71680, 71687, 71673, 71679, 71686, 71672, 71676, 71683, 71669, 71678, 71685, 71671}] = 391, -- T12 H
        [{71617}] = 391, -- Firestone
        
        [{78182, 78177, 78172, 78180, 78175, 78170, 78184, 78179, 78174, 78183, 78178, 78173, 78181, 78176, 78171}] = 397, -- T13 N
        [{78850, 78851, 78852, 78859, 78860, 78861, 78847, 78848, 78849, 78853, 78854, 78855, 78856, 78857, 78858}] = 410, -- T13 H
        
        [{89235, 89234, 89236, 89246, 89248, 89247, 89237, 89239, 89238, 89240, 89242, 89241, 89243, 89245, 89244}] = 496, -- T14 N
        [{89259, 89258, 89260, 89262, 89261, 89263, 89250, 89249, 89251, 89256, 89255, 89257, 89253, 89252, 89254}] = 509, -- T14 H
        
        [{95577, 95582, 95571, 95578, 95583, 95573, 95574, 95579, 95569, 95575, 95580, 95570, 95576, 95581, 95572}] = 522, -- T15 N
        [{96624, 96625, 96623, 96700, 96701, 96699, 96567, 96568, 96566, 96600, 96601, 96599, 96632, 96633, 96631}] = 535, -- T15 H
        
        [{99689, 99694, 99683, 99690, 99695, 99685, 99686, 99691, 99696, 99687, 99692, 99682, 99688, 99693, 99684, 105858, 105857, 105859}] = 553, -- T16 N
        [{99724, 99725, 99723, 99718, 99719, 99717, 99715, 99716, 99714, 99721, 99722, 99720, 99712, 99713, 99726, 105867, 105866, 105868}] = 566, -- T16 H
        [{105856}] = 566 -- Echoes of War
    }) do
        for _, id in ipairs(ids) do
            LootReserve.Data.ItemLevelOverrides[id] = ilvl
        end
    end
end


function LootReserve.Data:IsItemInCategories(itemID, categories)
    if itemID == 0 then return false; end
    for _, category in ipairs(categories) do
        if category <= 0 then return false; end

        category = self.Categories[category];
        if category and category.Children and self:IsCategoryVisible(category) then
            for _, child in ipairs(category.Children) do
                if child.Loot then
                    for _, lootItem in ipairs(child.Loot) do
                        if LootReserve.ItemCache(lootItem):GetID() == itemID then
                            return true;
                        end
                    end
                end
            end
        end
    end

    return false;
end

function LootReserve.Data:GetItemCategories(itemID)
    local categories = { };
    for category in pairs(self.Categories) do
        if self:IsItemInCategories(itemID, {category}) then
            table.insert(categories, category);
        end
    end
    return categories;
end

function LootReserve.Data:IsCategoryVisible(category)
    return not category.Expansion or category.Expansion <= LootReserve:GetCurrentExpansion();
end

function LootReserve.Data.CategorySorter(a, b, aID, bID)
    if a.Sort then aID = a.Sort end
    if b.Sort then bID = b.Sort end
    if aID > 0 and bID > 0 and a.Expansion ~= b.Expansion then
        return a.Expansion > b.Expansion;
    end
    return aID < bID;
end

function LootReserve.Data:GetQuestStarter(itemID)
    return self.QuestStarters[itemID];
end
function LootReserve.Data:GetQuestDropRequirement(itemID)
    return self.QuestDrops[itemID];
end

function LootReserve.Data:GetToken(itemID)
    return self.TokenMap.Tokens[itemID];
end
function LootReserve.Data:GetTokenRewards(itemID)
    return self.TokenMap.Rewards[itemID];
end
function LootReserve.Data:IsToken(itemID)
    return self:GetTokenRewards(itemID) ~= nil;
end
function LootReserve.Data:IsTokenReward(itemID)
    return self:GetToken(itemID) ~= nil;
end
function LootReserve.Data:IsHeroicMirror(itemID)
    return self.TokenMap.HeroicMirrors[itemID] or false;
end
function LootReserve.Data:GetItemLevelOverride(itemID)
    return self.ItemLevelOverrides[itemID];
end

function LootReserve.Data:GetIntendedItem(itemID)
    local intendedItem = self.OtherFactionItems[itemID] or self.IntendedItems[itemID];
    if intendedItem then
        if intendedItem == itemID then
            return intendedItem;
        else
            return self:GetIntendedItem(intendedItem);
        end
    else
        return itemID;
    end
end
