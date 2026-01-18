local gcinclude = gFunc.LoadFile('common/gcinclude.lua');
local varhelper = gFunc.LoadFile('common/varhelper.lua');

local Settings = {
    CurrentLevel = 0,
};
local profile = {};
local sets = {
	--[[
	Idle = {
        Main = { Name = 'Lathi', AugPath='A' },
        Sub = 'Enki Strap',
        Ammo = 'Staunch Tathlum +1',
        Head = 'Befouled Crown',
        Neck = { Name = 'Loricate Torque +1', AugPath='A' },
        Ear1 = 'Hearty Earring',
        Ear2 = 'Etiolation Earring',
        Body = { Name = 'Amalric Doublet +1', AugPath='A' },
        Hands = { Name = 'Amalric Gages +1', AugPath='D' },
        Ring1 = 'Defending Ring',
        Ring2 = 'Shneddick Ring',
        Back = 'Moonlight Cape',
        Waist = 'Fucho-no-Obi',
        Legs = 'Assid. Pants +1',
        Feet = { Name = 'Amalric Nails +1', AugPath='D' },
    },
	DefaultWeaponskill = {
	},
	]]
	Idle_Casting_Priority = {
        Head = { 'Duelist\'s Chapeau', 'Warlock\'s Chapeau', 'Wool Hat' },
        Neck = { 'Justice Badge' },
		Ear1 = { 'Elusive Earring', 'Spike Earring' },
        Ear2 = { 'Elusive Earring', 'Spike Earring' },
        Body = { 'Warlock\'s Tabard', 'Ryl.Sqr. Robe' },
        Hands = { 'Warlock\'s Gloves', 'Beetle Mittens +1' },
        Ring1 = { 'Aquamarine Ring', 'Saintly Ring' },
        Ring2 = { 'Aquamarine Ring', 'San d\'Orian Ring' },
        Back = { 'Rainbow Cape', 'Red Cape' },
        Waist = { 'Duelist\'s Belt', 'Ryl.Kgt. Belt' },
        Legs = { 'Warlock\'s Tights', 'Beetle Subligar +1' },
        Feet = { 'Warlock\'s Boots', 'Btl. Leggings +1' },
	},
	Idle_Melee_Priority = {
        Head = { 'Optical Hat' },
        Neck = { 'Peacock Amulet', 'Spike Necklace' },
        Ear1 = { 'Ethereal Earring', 'Spike Earring' },
        Ear2 = { 'Stealth Earring', 'Spike Earring' },
        Body = { 'Scorpion Harness' },
        Hands = { 'Warlock\'s Gloves' },
        Ring1 = { 'Rajas Ring' },
        Ring2 = { 'Toreador\'s Ring', 'Woodsman Ring' },
        Back = { 'Forager\'s Mantle' },
        Waist = { 'Life Belt' },
        Legs = { 'Duelist\'s Tights' },
        Feet = { 'Crimson Greaves', 'Warlock\'s Boots' },
	},
	RecoverMP = {
		Main = 'Pluto\'s Staff',
		Neck = 'Checkered Scarf',
		Body = 'Errant Hpl.',
        Waist = { 'Duelist\'s Belt' },
		Legs = 'Libra Subligar',
	},
	FastCast_Priority = {
		Head = { 'Warlock\'s Chapeau' },
		Body = { 'Duelist\'s Tabard' },
	},
	-- Mind Sets
	DebuffMND_Priority = {
		Head = { 'Errant Hat', 'Warlock\'s Chapeau' },
        Neck = { 'Justice Badge' },
        Body = { 'Warlock\'s Tabard' },
        Hands = { 'Warlock\'s Gloves' },
        Ring1 = { 'Aquamarine Ring' },
        Ring2 = { 'Aquamarine Ring' },
        Back = { 'Rainbow Cape', 'Red Cape' },
        Waist = { 'Duelist\'s Belt', 'Ryl.Kgt. Belt' },
        Legs = { 'Errant Slops', 'Warlock\'s Tights' },
        Feet = { 'Errant Pigaches', 'Warlock\'s Boots' },
	},
	MND_Priority = {
		Head = { 'Errant Hat', 'Warlock\'s Chapeau' },
        Neck = { 'Justice Badge' },
        Body = { 'Errant Hpl.', 'Justaucorps' },
        Hands = { 'Warlock\'s Gloves' },
        Ring1 = { 'Aquamarine Ring' },
        Ring2 = { 'Aquamarine Ring' },
        Back = { 'Rainbow Cape', 'Red Cape' },
        Waist = { 'Duelist\'s Belt', 'Ryl.Kgt. Belt' },
        Legs = { 'Errant Slops', 'Warlock\'s Tights' },
        Feet = { 'Errant Pigaches', 'Warlock\'s Boots' },
	},
	Cure = DebuffMND,
	Enhancing_Priority = {
		Neck = 'Enhancing Torque',
        Hands = 'Duelist\'s Gloves',
        Legs = 'Warlock\'s Tights',
	},
	-- Cure = {},
	-- Enhancing = {},
	-- Haste = {},
	-- Int Sets
	DebuffINT_Priority = {
		-- Main = { {Name = 'Mandau', Level=75}, 'Blau Dolch', 'Cermet Kukri' },
		Head = { 'Errant Hat', 'Warlock\'s Chapeau' },
        Neck = { 'Checkered Scarf' },
        Body = { 'Warlock\'s Tabard' },
        Hands = { 'Errant Cuffs', 'Warlock\'s Gloves' },
        Ring1 = { 'Zircon Ring' },
        Ring2 = { 'Zircon Ring' },
        Back = { 'Rainbow Cape', 'Red Cape' },
        Waist = { 'Duelist\'s Belt', 'Ryl.Kgt. Belt' },
        Legs = { 'Warlock\'s Tights' },
        Feet = { 'Warlock\'s Boots' },
	},
	INT_Priority = {
		Head = { 'Warlock\'s Chapeau' },
        Neck = { 'Checkered Scarf' },
        Body = { 'Errant Hpl.', 'Justaucorps' },
        Hands = { 'Errant Cuffs', 'Warlock\'s Gloves' },
        Ring1 = { 'Zircon Ring' },
        Ring2 = { 'Zircon Ring' },
        Back = { 'Rainbow Cape', 'Red Cape' },
        Waist = { 'Duelist\'s Belt', 'Ryl.Kgt. Belt' },
        Legs = { 'Errant Slops', 'Warlock\'s Tights' },
        Feet = { 'Warlock\'s Boots' },
	},
    Dark_Priority = {
        Neck = { 'Dark Torque' },
        Hands = {'Crimson Fng. Gnt.'},
    },
    Enfeebling_Priority = {
        Head = { 'Duelist\'s Chapeau' },
        Neck = { 'Enfeebling Torque' },
        Body = { 'Warlock\'s Tabard' },
    },
    STR_Priority = {
        Head = { 'Shadow Mask' },
        Neck = { 'Spike Necklace' },
        Ear1 = { 'Ethereal Earring' },
        Ear2 = { 'Spike Earring' },
        Hands = { 'Pallas\'s Bracelets' },
        Ring1 = { 'Rajas Ring' },
        Ring2 = { 'Sun Ring' },
        Back = { 'Forager\'s Mantle' },
        Waist = { 'Warwolf Belt' },
        Feet = { 'Rutter Sabatons' },
    },
	-- Elemental = {},
	-- ElementalDebuff = {},
	-- Stun = {},
    Weapons_Staves = {
        Main = 'Terra\'s Staff',
		Ammo = 'Fortune Egg',
    },
    Weapons_Swords = {
        Main = 'Justice Sword',
        Sub = 'Joyeuse',
        Ammo = 'Virtue Stone',
    },
    Weapons_Daggers = {
        Main = 'Blau Dolch',
		Sub = 'Joyeuse',
        Ammo = 'Fortune Egg',
    },
    Weapons_Joy = {
		Main = 'Joyeuse',
		Sub = 'Msk.Cmd. Shield',
		Ear2 = 'Spike Earring',
	},
};

profile.Sets = sets;

profile.Packer = {
};

profile.OnLoad = function()
    gSettings.AllowAddSet = true;
    varhelper.Initialize();
	
	AshitaCore:GetChatManager():QueueCommand(1, '/macro book 2');
    (function() AshitaCore:GetChatManager():QueueCommand(1, '/lockstyleset 1'); end):once(3);

    varhelper.CreateCycle('GearVariant', { [1] = 'Casting', [2] = 'Melee' });
    varhelper.CreateCycle('WeaponsVariant', { [1] = 'Staves', [2] = 'Swords', [3] = 'Daggers' });

    -- Single target 3
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD1 /ma "Stone III" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD2 /ma "Water III" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD3 /ma "Aero III" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD4 /ma "Fire III" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD5 /ma "Blizzard III" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD6 /ma "Thunder III" <t>');

    -- Single target 2 (Ctrl)
    AshitaCore:GetChatManager():QueueCommand(1, '/bind ^NUMPAD1 /ma "Stone II" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind ^NUMPAD2 /ma "Water II" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind ^NUMPAD3 /ma "Aero II" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind ^NUMPAD4 /ma "Fire II" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind ^NUMPAD5 /ma "Blizzard II" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind ^NUMPAD6 /ma "Thunder II" <t>');

    -- Aga spells (Alt)
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD1 /ma "Stonega" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD2 /ma "Waterga" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD3 /ma "Aeroga" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD4 /ma "Firaga" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD5 /ma "Blizzaga" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD6 /ma "Thundaga" <t>');

    -- Buffs
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD7 /ma "Haste" <stpc>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD8 /ma "Regen" <stpc>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD9 /ma "Refresh" <stpc>');

    -- More Buffs (Ctrl)
    AshitaCore:GetChatManager():QueueCommand(1, '/bind ^NUMPAD7 /ma "Sneak" <stpc>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind ^NUMPAD8 /ma "Invisible" <stpc>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind ^NUMPAD9 /ma "Stoneskin" <me>');

    -- Debuffs (Alt)
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD7 /ma "Dispel" <stnpc>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD8 /ma "Drain" <stnpc>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD9 /ma "Aspir" <stnpc>');
end

profile.OnUnload = function()
    varhelper.Destroy();

    -- Single target 3
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD1');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD2');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD3');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD4');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD5');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD6');

    -- Single target 2 (Ctrl)
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind ^NUMPAD1');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind ^NUMPAD2');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind ^NUMPAD3');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind ^NUMPAD4');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind ^NUMPAD5');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind ^NUMPAD6');

    -- Aga spells (Alt)
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind !NUMPAD1');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind !NUMPAD2');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind !NUMPAD3');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind !NUMPAD4');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind !NUMPAD5');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind !NUMPAD6');

    -- Buffs
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD7');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD8');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD9');

    -- More Buffs (Ctrl)
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind ^NUMPAD7');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind ^NUMPAD8');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind ^NUMPAD9');

    -- Debuffs (Alt)
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind !NUMPAD7');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind !NUMPAD8');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind !NUMPAD9');
end

profile.HandleCommand = function(args)
    if (args[1] == 'GearVariant') then
        varhelper.AdvanceCycle('GearVariant');
    elseif (args[1] == 'WeaponsVariant') then
        varhelper.AdvanceCycle('WeaponsVariant');
    else
        gcinclude.DealWithGlobalCommands(args[1]);
	end
end

profile.HandleDefault = function()
	local jobString = AshitaCore:GetResourceManager():GetString("jobs.names_abbr", gState.PlayerJob);
	local SID = AshitaCore:GetMemoryManager():GetPlayer():GetSubJob();
	local subJobString = AshitaCore:GetResourceManager():GetString("jobs.names_abbr", SID);
	
	local myLevel = AshitaCore:GetMemoryManager():GetPlayer():GetMainJobLevel();
    if (myLevel ~= Settings.CurrentLevel) then
        gFunc.EvaluateLevels(profile.Sets, myLevel);
        Settings.CurrentLevel = myLevel;
    end

	local player = gData.GetPlayer();
	if (player.Status == 'Resting') then
        gFunc.EquipSet(sets.RecoverMP);
    else
        -- Casting // Melee
        gFunc.EquipSet('Idle_' .. varhelper.GetCycle('GearVariant'));
        
        -- Staves // Swords // Daggers // Joy
        if (subJobString == "NIN") then
            gFunc.EquipSet('Weapons_' .. varhelper.GetCycle('WeaponsVariant'));
        elseif (varhelper.GetCycle('GearVariant') == 'Melee') then
            gFunc.EquipSet('Weapons_Joy');
        else
            gFunc.EquipSet('Weapons_Staves');
        end
    end
end

profile.HandleAbility = function()
end

profile.HandleItem = function()
end

profile.HandlePrecast = function()
    gFunc.EquipSet(sets.FastCast);
end

profile.HandleMidcast = function()
	local IntDebuffs = T{ 'Bind', 'Blind', 'Dispel', 'Gravity', 'Sleep', 'Sleep II', 'Sleepga', 'Sleepga II', 'Poison', 'Poison II', 'Poisonga' };
	local MndDebuffs = T{ 'Paralyze', 'Paralyze II', 'Silence', 'Slow', 'Slow II', 'Addle', 'Addle II', 'Dia', 'Dia II', 'Diaga' };
	local ElementalDebuffs = T{ 'Burn', 'Rasp', 'Drown', 'Choke', 'Frost', 'Shock' };
	
	local ElementalStaffTable = {
		['Fire'] = 'Vulcan\'s Staff',
		['Earth'] = 'Terra\'s Staff',
		['Water'] = 'Neptune\'s Staff',
		['Wind'] = 'Auster\'s Staff',
		['Ice'] = 'Aquilo\'s Staff',
		['Thunder'] = 'Jupiter\'s Staff',
		['Light'] = 'Apollo\'s Staff',
		['Dark'] = 'Pluto\'s Staff'
	};	
	
	-- gFunc.Message('TP Set: ' .. TpVariantTable[Settings.TpVariant]);
	
    local action = gData.GetAction();
	local player = gData.GetPlayer();
    
	if (action.Skill == 'Enfeebling Magic') then
        if (MndDebuffs:contains(action.Name)) then
			gFunc.EquipSet(sets.DebuffMND);
        else
			gFunc.EquipSet(sets.DebuffINT);
        end
        gFunc.EquipSet(sets.Enfeebling);

    elseif (action.Skill == 'Elemental Magic') or (action.Skill == 'Dark Magic') then
        gFunc.EquipSet(sets.INT);
        if (action.Skill == 'Dark Magic') then
            gFunc.EquipSet(sets.Dark);
        end
    elseif string.match(action.Name, 'Cure') or string.match(action.Name, 'Curaga') then
        gFunc.EquipSet(sets.MND);
    elseif (action.Skill == 'Enhancing Magic') then
        gFunc.EquipSet(sets.MND);
		gFunc.EquipSet(sets.Enhancing);		
    else
        gFunc.EquipSet(sets.MND);
    end
	
	if (varhelper.GetCycle('GearVariant') == 'Casting') then
		gFunc.Equip('main', ElementalStaffTable[action.Element]);
	end
	
	--[[
    if (action.Skill == 'Enfeebling Magic') then
        if (MndDebuffs:contains(action.Name)) then
            gFunc.EquipSet(sets.DebuffMND);
        else
            gFunc.EquipSet(sets.DebuffINT);
        end
		gFunc.Equip('main', ElementalStaffTable[action.Element]);
    elseif (action.Skill == 'Elemental Magic') then
        if (ElementalDebuffs:contains(action.Name)) then
            gFunc.EquipSet(sets.ElementalDebuff);
        else
            gFunc.EquipSet(sets.Elemental);
        end
		gFunc.Equip('main', ElementalStaffTable[action.Element]);
    elseif (action.Skill == 'Dark Magic') then
        if (action.Name == 'Stun') then
            gFunc.EquipSet(sets.Stun);
        else
            gFunc.EquipSet(sets.DarkMagic);
        end
		gFunc.Equip('main', ElementalStaffTable[action.Element]);
    elseif string.match(action.Name, 'Cure') or string.match(action.Name, 'Curaga') then
        gFunc.EquipSet(sets.Cure);
    elseif (action.Skill == 'Enhancing Magic') then
        gFunc.EquipSet(sets.Enhancing);
    else
        gFunc.EquipSet(sets.Haste);
    end
	]]
end

profile.HandlePreshot = function()
end

profile.HandleMidshot = function()
end

profile.HandleWeaponskill = function()
	local action = gData.GetAction();
    if (action.Name == 'Savage Blade') or (action.Name == 'Vorpal Blade') then
        gFunc.EquipSet(sets.STR);
        gFunc.Equip('Neck', 'Soil gorget');
    end

    if (action.Name == 'Evisceration') or (action.Name == 'Dancing Edge') then
        gFunc.Equip('Neck', 'Soil gorget');
    end
    if (action.Name == 'Shark Bite') then
        gFunc.Equip('Neck', 'Thunder gorget');
    end

    --[[
	local action = gData.GetAction();
    
	if (action.Name == 'Savage Blade') then
        gFunc.EquipSet(sets.SavageBlade);
    elseif (action.Name == 'Sanguine Blade') then
        gFunc.EquipSet(sets.SanguineBlade);
    elseif (action.Name == 'Spirits Within') then
        gFunc.EquipSet(sets.SpiritsWithin);
    else
        gFunc.EquipSet(sets.DefaultWeaponskill);
    end
	]]
	-- gFunc.EquipSet(sets.DefaultWeaponskill);
end

return profile;