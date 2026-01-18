local gcinclude = gFunc.LoadFile('common/gcinclude.lua');
local varhelper = gFunc.LoadFile('common/varhelper.lua');

local Cities = {
    ['Port Jeuno'] = true,
    ['Upper Jeuno'] = true,
    ['Lower Jeuno'] = true,
    ['Ru\'Lude Gardens'] = true,

    ['Bastok Mines'] = true,
    ['Bastok Markets'] = true,
    ['Port Bastok'] = true,
    ['Metalworks'] = true,

    ['Port San d\'Oria'] = true,
    ['Southern San d\'Oria'] = true, 
    ['Northern San d\'Oria'] = true,
    ['Chateau d\'Oraguille'] = true,

    ['Port Windurst'] = true;
    ['Windurst Woods'] = true;
    ['Windurst Waters'] = true;
    ['Windurst Walls'] = true;

    ['Kazham'] = true,
    ['Norg'] = true,
    ['Rabao'] = true,

    ['Whitegate'] = true,
    ['Nashmau'] = true,
};

local Settings = {
    CurrentLevel = 0,
};
local profile = {};
local sets = {
    Idle_Default_Priority = {
        -- Head = { 'Optical Hat' },
        Head = { 'Homam Zucchetto', 'Mrc.Cpt. Headgear' },
        Neck = { 'Love Torque', 'Peacock Amulet' },
        Ear1 = { 'Ethereal Earring', 'Beetle Earring +1' },
        Ear2 = { 'Stealth Earring', 'Beetle Earring +1' },
        Body = { 'Homam Corazza', 'Brigandine' },
        Hands = { 'Homam Manopolas', 'San. Gloves' },
        Ring1 = { 'Rajas Ring' },
        Ring2 = { 'Toreador\'s Ring', 'Woodsman Ring' },
        Back = { 'Forager\'s Mantle', 'Agile Mantle' },
        Waist = { 'Swift Belt', 'Life Belt' },
        Legs = { 'Homam Cosciales', 'Noct Brais +1' },
        Feet = { 'Homam Gambieras', 'Btl. Leggings +1' },
    },
    Idle_Evasion_Priority = {
        Head = { 'Optical Hat' },
        Neck = { 'Evasion Torque' },
        Ear1 = { 'Ethereal Earring' },
        Ear2 = { 'Stealth Earring' },
        Body = { 'Scorpion Harness' },
        Hands = { 'War Gloves +1' },
        Ring1 = { 'Rajas Ring' },
        Ring2 = { 'Toreador\'s Ring' },
        Back = { 'Boxer\'s Mantle' },
        Waist = { 'Scouter\'s Rope' },
        Legs = { 'Raven Hose' },
        Feet = { 'Dance Shoes' },
    },
    WS_Priority = {
        Head = { 'Assassin\'s Bonnet' },
        Neck = { 'Spike Necklace' },
        Ear1 = { 'Ethereal Earring' },
        Ear2 = { 'Spike Earring' },
        Body = { 'Dragon Harness' },
        Hands = { 'Custom M Gloves' },
        Ring1 = { 'Rajas Ring' },
        Ring2 = { 'Spinel Ring' },
        Back = { 'Forager\'s Mantle' },
        Waist = { 'Warwolf Belt', 'Ryl.Kgt. Belt' },
        Legs = { 'Dragon Subligar' },
        Feet = { 'Dragon Leggings' },
    },
    WS_AGI_Priority = {
        Head = { 'Dragon Cap' },
        Neck = { 'Spike Necklace' },
        Ear1 = { 'Ethereal Earring' },
        Ear2 = { 'Spike Earring' },
        Body = { 'Dragon Harness' },
        Hands = { 'Rog. Armlets +1', 'Dragon Mittens' },
        Ring1 = { 'Rajas Ring' },
        Ring2 = { 'Spinel Ring' },
        Back = { 'Forager\'s Mantle' },
        Waist = { 'Warwolf Belt', 'Ryl.Kgt. Belt' },
        Legs = { 'War Brais +1' },
        Feet = { 'Dragon Leggings' },
    },
    Ranged_Default_Priority = {
        Head = { 'Optical Hat' },
        Neck = { 'Peacock Amulet' },
        Ring1 = { 'Coral Ring' },
        Ring2 = { 'Coral Ring' },
        Legs = { 'Noct Brais +1' },
    },
    Ranged_Int_Priority = {
        Head = { 'Rogue\'s Bonnet' },
        Neck = { 'Checkered Scarf' },
        Body = { 'Justaucorps' },
        Ring1 = { 'Zircon Ring' },
        Ring2 = { 'Zircon Ring' },
        Waist = { 'Ryl.Kgt. Belt' },
        Legs = { 'Noct Brais +1' },
        Feet = { 'Custom M Boots' },
    },
    Ranged_Treasure_Priority = {
        Head = { 'Optical Hat' },
        Neck = { 'Nanaa\'s Charm' },
        Hands = { 'Assassin\'s Armlets' },
        Ring1 = { 'Coral Ring' },
        Ring2 = { 'Coral Ring' },
        Legs = { 'Noct Brais +1' },
    },
    Steal_Priority = {
        Head = { 'Rogue\'s Bonnet' },
        Hands = { 'Thief\'s Kote' },
        Legs = { 'Rogue\'s Culottes' },
        Feet = { 'Rogue\'s Poulaines' },
    },
    Flee_Priority = {
        Feet = { 'Rogue\'s Poulaines' },
    },
    Hide_Priority = {
        Body = { 'Rogue\'s Vest' },
    },
    Precast_Priority = {
        -- Ear1 = 'Loquac. Earring',
        Legs = 'Homam Cosciales',
    },
    Haste_Priority = {
        Head = { 'Homam Zucchetto' },
        Hands = { 'Homam Manopolas' },
        Legs = { 'Homam Cosciales' },
        Feet = { 'Homam Gambieras' },
    },
    Weapons_Default_Priority = {
        Range = { 'Velocity Bow' },
    },
    Weapons_Evasion_Priority = {
        Range = { 'Ungur Boomerang' },
    },
    Cities_Priority = {
    },
    RecoverMP = {
		Main = 'Pluto\'s Staff',
	},
};
profile.Sets = sets;

profile.Packer = {
};

profile.OnLoad = function()
    gSettings.AllowAddSet = true;
    varhelper.Initialize();
    varhelper.CreateToggle('Boomerang', true);
    varhelper.CreateCycle('GearVariant', { [1] = 'Default', [2] = 'Evasion' });
    varhelper.CreateCycle('RangedVariant', { [1] = 'Default', [2] = 'Int', [3] = 'Treasure' });
    varhelper.CreateToggle('THCasting', false);
    
	AshitaCore:GetChatManager():QueueCommand(1, '/macro book 3');
    -- AshitaCore:GetChatManager():QueueCommand(1, '/lockstyleset 2');
    (function() AshitaCore:GetChatManager():QueueCommand(1, '/lockstyleset 2'); end):once(3);

    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD1 /equipset 20');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD2 /equipset 19');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD3 /equipset 18');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD4 /equipset 17');
end

profile.OnUnload = function()
    varhelper.Destroy();

    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD1');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD2');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD3');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD4');
end

profile.HandleCommand = function(args)
	if (args[1] == 'GearVariant') then
        varhelper.AdvanceCycle('GearVariant');
	end
    if (args[1] == 'RangedVariant') then
        varhelper.AdvanceCycle('RangedVariant');
	end
    if (args[1] == 'WeaponsVariant') then
        varhelper.AdvanceToggle('Boomerang');
	end
    if (args[1] == 'THCasting') then
        varhelper.AdvanceToggle('THCasting');
	end
end

profile.HandleDefault = function()
	local jobString = AshitaCore:GetResourceManager():GetString("jobs.names_abbr", gState.PlayerJob);
	local SID = AshitaCore:GetMemoryManager():GetPlayer():GetSubJob();
	local subJobString = AshitaCore:GetResourceManager():GetString("jobs.names_abbr", SID);
    local zone = gData.GetEnvironment('Area');
    local player = gData.GetPlayer();
	
	local myLevel = AshitaCore:GetMemoryManager():GetPlayer():GetMainJobLevel();
    if (myLevel ~= Settings.CurrentLevel) then
        gFunc.EvaluateLevels(profile.Sets, myLevel);
        Settings.CurrentLevel = myLevel;
    end

	gFunc.EquipSet('Idle_' .. varhelper.GetCycle('GearVariant'));
    
    if (varhelper.GetToggle('Boomerang') == true) then
        gFunc.EquipSet(sets.Weapons_Evasion);
    else
        gFunc.EquipSet(sets.Weapons_Default);
    end
    -- gFunc.EquipSet('Weapons_' .. WeaponsVariantTable[Settings.WeaponsVariant]);

    if (Cities[zone.Area]) then
        gFunc.EquipSet(sets.Cities);
    end

    if (player.Status == 'Resting') and (varhelper.GetToggle('THCasting') == true) then
        gFunc.EquipSet(sets.RecoverMP);
    end
end

profile.HandleAbility = function()
    local ability = gData.GetAction();
	if string.match(ability.Name, 'Flee') then
        gFunc.EquipSet(sets.Flee);
    elseif string.match(ability.Name, 'Steal') then
        gFunc.EquipSet(sets.Steal);
    elseif string.match(ability.Name, 'Hide') then
        gFunc.EquipSet(sets.Hide);
    end
end

profile.HandleItem = function()
end

profile.HandlePrecast = function()
    gFunc.EquipSet(sets.Precast);
end

profile.HandleMidcast = function()
    local action = gData.GetAction();
    local player = gData.GetPlayer();

    -- Check if SJ is RDM to set correct fast cast value
	if (player.SubJob == 'RDM') then
		fcv = 0.16;
	else
		fcv = 0.01;
	end

    -- Delay gear swap to .5 sec before cast
	local fastCastValue = fcv;
	local minimumBuffer = 0.5;
	local packetDelay = 0.25;
	local castDelay = ((action.CastTime * (1 - fastCastValue)) / 1000) - minimumBuffer;
	if (castDelay >= packetDelay) then
		gFunc.SetMidDelay(castDelay);
	end
	

    -- All Spells will use MaxHaste set for now
    -- Could create a check for some specific spells here
    
    
    if (varhelper.GetToggle('THCasting') == true) then
        gFunc.Equip('Neck', 'Nanaa\'s Charm');
        gFunc.Equip('Hands', 'Assassin\'s Armlets');
    else
        gFunc.InterimEquipSet(sets.Idle_Evasion);
        gFunc.EquipSet(sets.Haste);
    end
end

profile.HandlePreshot = function()
    gFunc.EquipSet('Ranged_' .. varhelper.GetCycle('RangedVariant'));
end

profile.HandleMidshot = function()
    gFunc.EquipSet('Ranged_' .. varhelper.GetCycle('RangedVariant'));
end

profile.HandleWeaponskill = function()
    local action = gData.GetAction();
    local ta = gData.GetBuffCount('Trick Attack');

    if (ta == 1) then
        gFunc.EquipSet(sets.WS_AGI);
    else 
        gFunc.EquipSet(sets.WS);
    end

    -- Soil Gorget here
    if (action.Name == 'Evisceration') or (action.Name == 'Dancing Edge') then
        gFunc.Equip('Neck', 'Soil gorget');
    end
    if (action.Name == 'Shark Bite') then
        gFunc.Equip('Neck', 'Thunder gorget');
    end
end

return profile;