local gcinclude = gFunc.LoadFile('common/Popny_ginclude.lua');

local WeaponSetTable = {
    [1] = 'MX',
    [2] = 'MK',
    [3] = 'MR',
    [4] = 'MT',
    [5] = 'BB',
    [6] = 'Bolt',
    [7] = 'Bomb',
    [8] = 'Ung',
};

local MeleeSetTable = {
	[1] = 'Default',
	[2] = 'MaxHaste',
    [3] = 'Mix1',
    [4] = 'Mix2',
    [5] = 'Mix3',
    [6] = 'MaxAcc',
    [7] = 'MaxEva',
};

local ThSetTable = {
    [1] = 'Off',
    [2] = 'On',
};

local RaThSetTable = {
    [1] = 'Off',
    [2] = 'On',
};

local RangedSetTable = {
    [1] = 'Default',
    [2] = 'Int',
};

local WsSetTable = {
    [1] = 'DMG',
    [2] = 'ACC',
};

local WorkSetTable = {
    [1] = 'Default',
    [2] = 'Craft',
    [3] = 'Rod',
};

local NationSetTable = {
    [1] = 'Off',
    [2] = 'In',
    [3] = 'Out',
};

local Settings = {
    WeaponSet = 1,
    MeleeSet = 1,
    ThSet = 1,
    RangedSet = 1,
    WsSet = 1,
    WorkSet = 1,
    NationSet = 1,
};
local profile = {};
local sets = {
    -- COMMANDS
    -- /Rod
    Rod = {
        Range = 'Lu Shang\'s F. Rod',
        Ammo = 'Fly Lure',
    },
    -- /Craft
    Craft = {
        Head = 'Magnifying Specs.',
        Body = 'Weaver\'s Apron',
        Hands = 'Tanner\'s Gloves',
    },
    -- /MX
    Weapon_MX = {
        Main = 'Mandau',
        Sub = 'X\'s Knife',
    },
    -- /MK
    Weapon_MK = {
        Main = 'Mandau',
        Sub = 'Mercurial Kris',
    },
    -- /MR
    Weapon_MR = {
        Main = 'Mandau',
        Sub = 'Ridill',
        Neck = 'Peacock Amulet',
        Ear1 = 'Hollow Earring',
        Ear2 = 'Stealth Earring',
        Feet = 'Homam Gambieras',
    },
    -- /MT
    Weapon_MT = {
        Main = 'Mandau',
        Sub = 'Tatami Shield',
    },
    -- /BB
    Weapon_BB = {
        Main = 'Buccaneer\'s Knife',
    },
    -- /Bolt
    Weapon_Bolt = {
		Range = 'Ziska\'s Crossbow',
    },
    -- /Bomb
    Weapon_Bomb = {
        Ammo = 'Bomb Core',
    },
    -- /Ung
    Weapon_Ung = {
        Range = 'Ungur Boomerang',
    },

    -- STATES
    -- Copy of Melee_MaxEva for now
    Idle = {
        Head = 'Rog. Bonnet +1',
        Neck = 'Evasion Torque',
        Body = 'Scp. Harness +1',
        Hands = 'War Gloves +1',
        Ring1 = 'Nimble Ring',
        Ring2 = 'Nimble Ring',
        Back = 'Boxer\'s Mantle',
        Waist = 'Scouter\'s Rope',
        Legs = 'Raven Hose',
        Feet = 'Trotter Boots',

		--[[
        Head = 'Homam Zucchetto',
		Neck = 'Love Torque',
		Ear1 = 'Brutal Earring',
		Ear2 = 'Stealth Earring',
		Body = 'Rapparee Harness',
		Hands = 'Dusk Gloves +1',
		Ring1 = 'Rajas Ring',
		Ring2 = 'Toreador\'s Ring',
		Back = 'Forager\'s Mantle',
		Waist = 'Sonic Belt',
		Legs = 'Homam Cosciales',
		Feet = 'Dusk Ledelsens +1',
        ]]
    },
    Engaged = {
        Head = 'Homam Zucchetto',
		Neck = 'Love Torque',
		Body = 'Rapparee Harness',
		Hands = 'Dusk Gloves +1',
		Ring1 = 'Rajas Ring',
		Ring2 = 'Toreador\'s Ring',
		Back = 'Forager\'s Mantle',
		Waist = 'Sonic Belt',
		Legs = 'Homam Cosciales',
		Feet = 'Dusk Ledelsens +1',
    },
    City = {
        Head = 'President. Hairpin',
        Neck = 'Peacock Amulet',
        Body = 'Dragon Harness +1',
        Hands = 'Rog. Armlets +1',
        Ring1 = 'Nimble Ring',
        Ring2 = 'Nimble Ring',
        Back = 'Boxer\'s Mantle',
        Waist = 'Warwolf Belt',
        Feet = 'Trotter Boots',
    },
    Moving = {
    },
    Melee_MaxHaste = {
        Head = 'Homam Zucchetto',
        Body = 'Rapparee Harness',
        Hands = 'Dusk Gloves +1',
        Back = 'Forager\'s Mantle',
        Waist = 'Sonic Belt',
        Legs = 'Homam Cosciales',
        Feet = 'Dusk Ledelsens +1',
    },
    Melee_Mix1 = {
        Hands = 'Homam Manopolas',
        Feet = 'Homam Gambieras',
    },
    Melee_Mix2 = {
        Body = 'Homam Corazza',
    },
    Melee_Mix3 = {
        Head = 'Optical Hat',
        Ring1 = 'Toreador\'s Ring',
        Waist = 'Life Belt',
    },
    Melee_MaxAcc = {
        Head = 'Optical Hat',
        Neck = 'Peacock Amulet',
        Ear1 = 'Suppanomimi',
        Ear2 = 'Hollow Earring',
        Body = 'Homam Corazza',
        Hands = 'War Gloves +1',
        Ring1 = 'Toreador\'s Ring',
        Ring2 = 'Toreador\'s Ring',
        Back = 'Assassin\'s Cape',
        Waist = 'Life Belt',
        Legs = 'Homam Cosciales',
        Feet = 'Homam Gambieras',
    },
    Melee_MaxEva = {
        Head = 'Rog. Bonnet +1',
        Neck = 'Evasion Torque',
        Ear1 = 'Suppanomimi',
        Ear2 = 'Novia Earring',
        Body = 'Scp. Harness +1',
        Hands = 'War Gloves +1',
        Ring1 = 'Nimble Ring',
        Ring2 = 'Nimble Ring',
        Back = 'Boxer\'s Mantle',
        Waist = 'Scouter\'s Rope',
        Legs = 'Raven Hose',
        Feet = 'Dance Shoes +1',
    },

    -- STATS
    DEX = {
        Head = 'Asn. Bonnet +1',
        Neck = 'Love Torque',
        Ear1 = 'Hollow Earring',
        Ear2 = 'Suppanomimi',
        Body = 'Dragon Harness +1',
        Hands = 'Hct. Mittens +1',
        Ring1 = 'Rajas Ring',
        Ring2 = 'Adroit Ring',
        Back = 'Assassin\'s Cape',
        Waist = 'Warwolf Belt',
        Legs = 'Drn. Subligar +1',
        Feet = 'Hct. Leggings +1',
    },
    AGI = {
        Neck = 'Hope Torque',
        Ring1 = 'Nimble Ring',
        Ring2 = 'Nimble Ring',
        Back = 'Assassin\'s Cape',
        Waist = 'Scouter\'s Rope',
    },
    STR = {
        Neck = 'Justice Torque',
        Body = 'Hct. Harness +1',
        Hands = 'Hct. Mittens +1',
        Ring1 = 'Rajas Ring',
        Ring2 = 'Triumph Ring',
        Back = 'Forager\'s Mantle',
        Waist = 'Warwolf Belt',
        Feet = 'Hct. Leggings +1',
    },
    TH = {
        Neck = 'Nanaa\'s Charm',
        Hands = 'Assassin\'s Armlets',
    },

    -- CASTING
    Precast = {
        Ear1 = 'Loquac. Earring',
        Legs = 'Homam Cosciales',
    },

    -- RANGED
    Ranged_Default = {
        Head = 'Optical Hat',
        Ear2 = 'Hollow Earring',
        Neck = 'Peacock Amulet',
        Body = 'Rapparee Harness',
        Feet = 'Homam Gambieras',
    },
    Ranged_Int = {
        Head = 'Rog. Bonnet +1',
        Ear1 = 'Morion Earring +1',
        Ear2 = 'Morion Earring +1',
        Neck = 'Peacock Amulet',
        Body = 'Rapparee Harness',
        Ring1 = 'Omniscient Ring',
        Ring2 = 'Omniscient Ring',
        Feet = 'Homam Gambieras',
    },

    -- JOB ABILITIES
    Steal = {
        Main = 'Btm. Knife',
        Head = 'Rog. Bonnet +1',
        Neck = 'Rabbit Charm',
        Body = 'Assassin\'s Vest',
        Hands = 'Thief\'s Kote',
        Ring1 = 'Rogue\'s Ring',
        Legs = 'Assassin\'s Culottes',
        Feet = 'Rog. Poulaines +1',
    },
    Mug = {
        Head = 'Asn. Bonnet +1',
    },
    Hide = {
        Body = 'Rog. Vest +1',
    },
    Flee = {
        Feet = 'Rog. Poulaines +1',
    },
    SA = {
        Head = 'Homam Zucchetto',
        Ear1 = 'Brutal Earring',
        Ear2 = 'Stealth Earring',
        Body = 'Rapparee Harness',
        Hands = 'Dusk Gloves +1',
        Waist = 'Sonic Belt',
        Legs = 'Homam Cosciales',
        Feet = 'Trotter Boots',
    },
    TA = {
        Head = 'Homam Zucchetto',
        Ear1 = 'Brutal Earring',
        Ear2 = 'Stealth Earring',
        Body = 'Rapparee Harness',
        Hands = 'Rog. Armlets +1',
        Waist = 'Sonic Belt',
        Legs = 'Homam Cosciales',
        Feet = 'Trotter Boots',
    },
    SATA = {
        Head = 'Homam Zucchetto',
        Ear1 = 'Brutal Earring',
        Ear2 = 'Stealth Earring',
        Body = 'Rapparee Harness',
        Hands = 'Dusk Gloves +1',
        Waist = 'Sonic Belt',
        Legs = 'Homam Cosciales',
        Feet = 'Trotter Boots',
    },

    -- WEAPONSKILLS
    WS_DMG = {
        Ear1 = 'Brutal Earring',
        Back = 'Forager\'s Mantle',
    },
    WS_ACC = {
        Ear1 = 'Brutal Earring',
        Back = 'Forager\'s Mantle',
    },

    -- Viper Bite
    VB_DMG = {
        Ear1 = 'Brutal Earring',
        Back = 'Forager\'s Mantle'
    },
    VB_ACC = {
        Ear1 = 'Brutal Earring',
        Back = 'Forager\'s Mantle'
    },

    -- Shadowstitch
    SS_DMG = {
        Ear1 = 'Brutal Earring',
        Back = 'Forager\'s Mantle'
    },
    SS_ACC = {
        Ear1 = 'Brutal Earring',
        Back = 'Forager\'s Mantle'
    },

    -- Gust Slash
    GS_DMG = {
        Head = 'Rogue\'s Bonnet',
        Neck = 'Prudence Torque',
        Ear1 = 'Moldavite Earring',
        Ear2 = 'Morion Earring +1',
        Ring1 = 'Omniscient Ring',
        Ring2 = 'Omniscient Ring',
        Feet = 'River Gaiters',
    },
    GS_ACC = {
        Head = 'Rogue\'s Bonnet',
        Neck = 'Prudence Torque',
        Ear1 = 'Moldavite Earring',
        Ear2 = 'Morion Earring +1',
        Ring1 = 'Omniscient Ring',
        Ring2 = 'Omniscient Ring',
        Feet = 'River Gaiters',
    },

    -- Cyclone
    CC_DMG = {
        Head = 'Rogue\'s Bonnet',
        Neck = 'Prudence Torque',
        Ear1 = 'Moldavite Earring',
        Ear2 = 'Morion Earring +1',
        Ring1 = 'Omniscient Ring',
        Ring2 = 'Omniscient Ring',
        Feet = 'River Gaiters',
    },
    CC_ACC = {
        Head = 'Rogue\'s Bonnet',
        Neck = 'Prudence Torque',
        Ear1 = 'Moldavite Earring',
        Ear2 = 'Morion Earring +1',
        Ring1 = 'Omniscient Ring',
        Ring2 = 'Omniscient Ring',
        Feet = 'River Gaiters',
    },

    -- Energy Steal
    ES_DMG = {
        Neck = 'Promise Badge',
        Ear1 = 'Cmn. Earring',
        Ear2 = 'Cmn. Earring',
        Ring1 = 'Communion Ring',
        Ring2 = 'Communion Ring',
    },
    ES_ACC = {
        Neck = 'Promise Badge',
        Ear1 = 'Cmn. Earring',
        Ear2 = 'Cmn. Earring',
        Ring1 = 'Communion Ring',
        Ring2 = 'Communion Ring',
    },

    -- Energy Drain
    ED_DMG = {
        Neck = 'Promise Badge',
        Ear1 = 'Cmn. Earring',
        Ear2 = 'Cmn. Earring',
        Ring1 = 'Communion Ring',
        Ring2 = 'Communion Ring',
    },
    ED_ACC = {
        Neck = 'Promise Badge',
        Ear1 = 'Cmn. Earring',
        Ear2 = 'Cmn. Earring',
        Ring1 = 'Communion Ring',
        Ring2 = 'Communion Ring',
    },

    -- Dancing Edge
    DE_DMG = {
        Ear1 = 'Brutal Earring',
        Back = 'Forager\'s Mantle'
    },
    DE_ACC = {
        Head = 'Optical Hat',
        Ear1 = 'Hollow Earring',
        Body = 'Homam Corazza',
        Ring2 = 'Toreador\'s Ring',
        Back = 'Forager\'s Mantle'
    },

    -- Shark Bite
    SB_DMG = {
        Ear1 = 'Brutal Earring',
        Back = 'Forager\'s Mantle',
    },
    SB_ACC = {
        Head = 'Optical Hat',
        Ear1 = 'Hollow Earring',
        Body = 'Homam Corazza',
        Ring2 = 'Toreador\'s Ring',
        Back = 'Forager\'s Mantle',
    },

    -- Evisceration
    EV_DMG = {
        Ear1 = 'Brutal Earring',
        Back = 'Forager\'s Mantle'
    },
    EV_ACC = {
        Head = 'Optical Hat',
        Ear1 = 'Hollow Earring',
        Body = 'Homam Corazza',
        Ring2 = 'Toreador\'s Ring',
        Back = 'Forager\'s Mantle'
    },

    -- Mercy Stroke
    MS_DMG = {
        Head = 'Asn. Bonnet +1',
        Ear1 = 'Brutal Earring',
        Ear2 = 'Suppanomimi',
        Legs = 'Drn. Subligar +1',
    },
    MS_ACC = {
        Head = 'Optical Hat',
        Neck = 'Love Torque',
        Ear1 = 'Hollow Earring',
        Ear2 = 'Suppanomimi',
        Body = 'Homam Corazza',
        Ring2 = 'Toreador\'s Ring',
        Waist = 'Life Belt',
        Legs = 'Drn. Subligar +1',
    },
};
profile.Sets = sets;

profile.Packer = {
};

profile.OnLoad = function()
    gSettings.AllowAddSet = true;
    AshitaCore:GetChatManager():QueueCommand(1, '/macro book 5');
    gcinclude.InitBaseCommands(gData.GetPlayer().MainJob, gData.GetPlayer().SubJob);
end

profile.OnUnload = function()
end

profile.HandleCommand = function(args)
    -- /Craft + /Rod
    if (args[1] == 'Craft') and (Settings.WorkSet ~= 2) then
        Settings.WorkSet = 2;
    elseif (args[1] == 'Rod') and (Settings.WorkSet ~= 3) then
        Settings.WorkSet = 3;
    else
        -- Back to default if any other command is passed
        Settings.WorkSet = 1;
    end

    -- /Wsdmg + /WSacc
    if (args[1] == 'Wsdmg') then
        Settings.WsSet = 1;
    elseif (args[1] == 'WSacc') then
        Settings.WsSet = 2;
    end

    -- /Nation + /NationOff + /NationIn + /NationOut
    if (args[1] == 'Nation') then
        Settings.NationSet = Settings.NationSet + 1;
		if (Settings.NationSet > #NationSetTable) then
			Settings.NationSet = 1;
		end
		-- gFunc.Message('NationSet: ' .. GearVariantTable[Settings.NationSet]);
    elseif (args[1] == 'NationOff') then
        Settings.NationSet = 1;
    elseif (args[1] == 'NationIn') then
        Settings.NationSet = 2;
    elseif (args[1] == 'NationOut') then
        Settings.NationSet = 3;
	end

    -- Weapon Sets /MX /MK /MR /MT /BB /Bolt /Bomb /Ung
    if (args[1] == 'MK') then
        Settings.WeaponSet = 1;
    elseif (args[1] == 'MK') then
        Settings.WeaponSet = 2;
    elseif (args[1] == 'MR') then
        Settings.WeaponSet = 3;
    elseif (args[1] == 'MT') then
        Settings.WeaponSet = 4;
    elseif (args[1] == 'BB') then
        Settings.WeaponSet = 5;
    elseif (args[1] == 'Bolt') then
        Settings.WeaponSet = 6;
    elseif (args[1] == 'Bomb') then
        Settings.WeaponSet = 7;
    elseif (args[1] == 'Ung') then
        Settings.WeaponSet = 8;
    end

    -- Melee Sets
    -- Has || Mix1 || Mix2 || Mix3 || Acc || Eva
    if (args[1] == 'MeleeSet') then
        Settings.MeleeSet = Settings.MeleeSet + 1;
		if (Settings.MeleeSet > #MeleeSetTable) then
			Settings.MeleeSet = 1;
		end
    elseif (args[1] == 'Has') then
        Settings.MeleeSet = 2;
    elseif (args[1] == 'Mix1') then
        Settings.MeleeSet = 3;
    elseif (args[1] == 'Mix2') then
        Settings.MeleeSet = 4;
    elseif (args[1] == 'Mix3') then
        Settings.MeleeSet = 5;
    elseif (args[1] == 'Acc') then
        Settings.MeleeSet = 6;
    elseif (args[1] == 'Eva') then
        Settings.MeleeSet = 7;
	end

    -- TH
    if (args[1] == 'TH') then
        Settings.ThSet = Settings.ThSet + 1;
        if (Settings.ThSet > #ThSetTable) then
            Settings.ThSet = 1;
        end
    end

    -- RATH
    if (args[1] == 'RATH') then
        Settings.RaThSet = Settings.RaThSet + 1;
        if (Settings.RaThSet > #RaThSetTable) then
            Settings.RaThSet = 1;
        end
    end

    -- INT
    if (args[1] == 'INT') then
        Settings.RangedSet = Settings.RangedSet + 1;
        if (Settings.RangedSet > #RangedSetTable) then
            Settings.RangedSet = 1;
        end
    end

    -- /2h
    if (args[1] == '2h') then
        AshitaCore:GetChatManager():QueueCommand(-1, '/ja "Perfect Dodge" Popny');
    end

    -- Global commands
    gcinclude.DealWithGlobalCommands(args[1]);
end

profile.HandleDefault = function()
	local jobString = AshitaCore:GetResourceManager():GetString("jobs.names_abbr", gState.PlayerJob);
	local SID = AshitaCore:GetMemoryManager():GetPlayer():GetSubJob();
	local subJobString = AshitaCore:GetResourceManager():GetString("jobs.names_abbr", SID);
    local player = gData.GetPlayer();
    local zone = gData.GetEnvironment('Area');

    local mix1 = gFunc.Combine(sets.Melee_MaxHaste, sets.Melee_Mix1);
    local mix2 = gFunc.Combine(mix1, sets.Melee_Mix2);
    local mix3 = gFunc.Combine(mix2, sets.Melee_Mix3);

    -- Not engaged
    if (player.Status ~= 'Engaged') then
        -- Craft | Rod | City
        if (WorkSetTable[Settings.WorkSet] == 'Craft') then
            gFunc.EquipSet(sets.Craft);
        elseif (WorkSetTable[Settings.WorkSet] == 'Rod') then
            gFunc.EquipSet(sets.Rod);
        elseif (gcinclude.Zone.City[zone.Area]) then
            gFunc.EquipSet(sets.City);
            gFunc.EquipSet('Weapon_' .. WeaponSetTable[Settings.WeaponSet]);
        else
            -- Otherwise defaults to Idle
            gFunc.EquipSet(sets.Idle);
            gFunc.EquipSet('Weapon_' .. WeaponSetTable[Settings.WeaponSet]);
        end
        
    else
        -- Engaged
        if (MeleeSetTable[Settings.MeleeSet] == 'Default') then
            -- Default Engaged set
            gFunc.EquipSet(sets.Engaged);
            gFunc.EquipSet('Weapon_' .. WeaponSetTable[Settings.WeaponSet]);
        else
            -- Melee Sets
            if (MeleeSetTable[Settings.MeleeSet] == 'Mix1') then
                gFunc.EquipSet(mix1);
            elseif (MeleeSetTable[Settings.MeleeSet] == 'Mix2') then
                gFunc.EquipSet(mix2);
            elseif (MeleeSetTable[Settings.MeleeSet] == 'Mix3') then
                gFunc.EquipSet(mix3);
            else
                gFunc.EquipSet('Melee_' .. MeleeSetTable[Settings.MeleeSet]);
            end

            gFunc.EquipSet('Weapon_' .. WeaponSetTable[Settings.WeaponSet]);
        end
        
        -- TH here
        if (ThSetTable[Settings.ThSet] == 'On') then
            gFunc.EquipSet(sets.TH);
        end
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
    elseif string.match(ability.Name, 'Mug') then
        gFunc.EquipSet(sets.Mug);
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
	gFunc.InterimEquipSet(sets.Melee_MaxEva);

    -- All Spells will use MaxHaste set for now
    -- Could create a check for some specific spells here
    gFunc.EquipSet(sets.Melee_MaxHaste);
end

profile.HandlePreshot = function()
end

profile.HandleMidshot = function()
    -- RangedSetTable
    gFunc.EquipSet('Ranged_' .. RangedSetTable[Settings.RangedSet]);

    -- TH here
    if (RaThSetTable[Settings.RaThSet] == 'On') then
        gFunc.EquipSet(sets.TH);
    end
end

profile.HandleWeaponskill = function()
    local action = gData.GetAction();
    local ta = gData.GetBuffCount('Trick Attack');
    local sa = gData.GetBuffCount('Sneak Attack');

    if (gcinclude.WsDex:contains(action.Name)) then
        gFunc.EquipSet(sets.DEX);
    else
        gFunc.EquipSet(sets.STR);
    end

    if (action.Name == 'Wasp Sting') then
        gFunc.EquipSet('WS_' .. WsSetTable[Settings.WsSet]);
    elseif (action.Name == 'Viper Bite') then
        gFunc.EquipSet('VB_' .. WsSetTable[Settings.WsSet]);
    elseif (action.Name == 'Shadowstitch') then
        gFunc.EquipSet('SS_' .. WsSetTable[Settings.WsSet]);
    elseif (action.Name == 'Gust Slash') then
        gFunc.EquipSet('GS_' .. WsSetTable[Settings.WsSet]);
    elseif (action.Name == 'Cyclone') then
        gFunc.EquipSet('CC_' .. WsSetTable[Settings.WsSet]);
    elseif (action.Name == 'Energy Steal') then
        gFunc.EquipSet('ES_' .. WsSetTable[Settings.WsSet]);
    elseif (action.Name == 'Energy Drain') then
        gFunc.EquipSet('ED_' .. WsSetTable[Settings.WsSet]);
    elseif (action.Name == 'Dancing Edge') then
        gFunc.EquipSet('DE_' .. WsSetTable[Settings.WsSet]);
    elseif (action.Name == 'Shark Bite') then
        gFunc.EquipSet('SB_' .. WsSetTable[Settings.WsSet]);
    elseif (action.Name == 'Evisceration') then
        gFunc.EquipSet('EV_' .. WsSetTable[Settings.WsSet]);
    elseif (action.Name == 'Mercy Stroke') then
        gFunc.EquipSet('MS_' .. WsSetTable[Settings.WsSet]);
    else
        -- Default to Wasp Sting set
        gFunc.EquipSet('WS_' .. WsSetTable[Settings.WsSet]);
    end

    -- Combine with SATA | SA | TA
    if (sa == 1) and (ta == 1) then
        gFunc.EquipSet(sets.SATA);
    elseif (sa == 1) then
        gFunc.EquipSet(sets.SA);
    elseif (ta == 1) then
        gFunc.EquipSet(sets.TA);
    end
end

return profile;