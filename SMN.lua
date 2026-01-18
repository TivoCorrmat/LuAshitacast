local gcinclude = gFunc.LoadFile('common/gcinclude.lua');

local AvatarRages = {
    ['Titan'] = {'Rock Throw', 'Rock Buster', 'Megalith Throw'},
    ['Leviathan'] = {'Barracuda Dive', 'Tail Whip'},
    ['Garuda'] = {'Claw'},
    ['Ifrit'] = {'Punch', 'Burning Strike', 'Double Punch'},
    ['Shiva'] = {'Axe Kick', 'Double Slap'},
    ['Ramuh'] = {'Shock Strike'},
    ['Carbuncle'] = {'Poison Nails'},
    ['Diabolos'] = {'Camisado'},
    ['Fenrir'] = {'Moonlit Charge', 'Crescent Fang', 'Eclipse Bite'},
};

local AvatarBigMoves = {
    ['Titan'] = {'Mountain Buster'},
    ['Leviathan'] = {'Spinning Dive'},
    ['Garuda'] = {'Predator Claws'},
    ['Ifrit'] = {'Flaming Crush'},
    ['Shiva'] = {'Rush'},
    ['Ramuh'] = {'Chaotic Strike'},
};

-- {Ward, target}
local AvatarWards = {
    ['Titan'] = {{'Earthen Ward', 'me'}},
    ['Leviathan'] = {{'Spring Water', 'me'}, {'Slowga', 'stnpc'}},
    ['Garuda'] = {{'Hastega', 'me'}, {'Aerial Armor', 'me'}, {'Whispering Wind', 'me'}},
    ['Ifrit'] = {{'Crimson Howl', 'me'}},
    ['Shiva'] = {{'Sleepga', 'stnpc'}, {'Frost Armor', 'me'}},
    ['Ramuh'] = {{'Rolling Thunder', 'me'}, {'Lightning Armor', 'me'}},
    ['Carbuncle'] = {{'Healing Ruby', 'me'}, {'Shining Ruby', 'me'}},
    ['Diabolos'] = {{'Noctoshield', 'me'}, {'Dream Shroud', 'me'}, {'Nightmare', 'stnpc'}, {'Ultimate Terror', 'stnpc'}},
    ['Fenrir'] = {{'Ecliptic Howl', 'me'}, {'Ecliptic Growl', 'me'}, {'Lunar Cry', 'stnpc'}, {'Lunar Roar', 'stnpc'}},
};

local ElementalStaff = {
    ['Fire'] = 'Vulcan\'s Staff',
    ['Earth'] = 'Terra\'s Staff',
    ['Water'] = 'Water Staff',
    ['Wind'] = 'Auster\'s Staff',
    ['Ice'] = 'Ice Staff',
    ['Thunder'] = 'Jupiter\'s Staff',
    ['Light'] = 'Light Staff',
    ['Dark'] = 'Pluto\'s Staff'
};

local Settings = {
    CurrentLevel = 0,
	GearVariant = 1,
};

local profile = {};
local sets = {
    Idle_Priority = {
        Ammo = { 'Fortune Egg' },
        Head = { 'Austere Hat', 'Silver Hairpin +1', 'Brass Hairpin +1' },
        Neck = { 'Justice Badge' },
        Body = { 'Austere Robe', 'Seer\'s Tunic' },
        Hands = { 'Summoner\'s Brcr.', 'Austere Cuffs', 'Zealot\'s Mitts' },
        Ring1 = { 'Astral Ring' },
        Ring2 = { 'Astral Ring' },
        Back = { 'Summoner\'s Cape', 'Red Cape' },
        Waist = { 'Friar\'s Rope' },
        Legs = { 'Summoner\'s Spats', 'Austere Slops', 'Baron\'s Slops' },
        Feet = { 'Summoner\'s Pgch.', 'Austere Sabots', 'Seer\'s Pumps' },
    },
    RecoverMP_Priority = {
        Main = { 'Pluto\'s Staff' },
        Neck = { 'Checkered Scarf' },
        Body = { 'Errant Hpl.', 'Seer\'s Tunic' },
        Legs = { 'Baron\'s Slops' },
    },
};
profile.Sets = sets;

profile.Packer = {
};

profile.OnLoad = function()
    gSettings.AllowAddSet = true;
    AshitaCore:GetChatManager():QueueCommand(1, '/macro book 6');
    (function() AshitaCore:GetChatManager():QueueCommand(1, '/lockstyleset 5'); end):once(3);

    -- Avatars
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD1 /ma "Titan" <me>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD2 /ma "Leviathan" <me>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD3 /ma "Garuda" <me>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD4 /ma "Ifrit" <me>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD5 /ma "Shiva" <me>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD6 /ma "Ramuh" <me>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD7 /ma "Carbuncle" <me>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD8 /ma "Diabolos" <me>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD9 /ma "Fenrir" <me>');

    -- (Ctrl) Commands
    AshitaCore:GetChatManager():QueueCommand(1, '/bind ^NUMPAD1 /pet "Assault" <stnpc>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind ^NUMPAD2 /pet "Retreat" <me>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind ^NUMPAD3 /pet "Release" <me>');

    -- (Alt) [1-3] Wards 
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD1 /lac fwd Ward 1');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD2 /lac fwd Ward 2');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD3 /lac fwd Ward 3');
    
    -- (Alt) [4-6] Rages
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD4 /lac fwd Rage 1');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD5 /lac fwd Rage 2');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD6 /lac fwd Rage 3');
    
    -- (Alt) [7-9] Elementals
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD7 /lac fwd BigMove 1');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD8 /lac fwd BigMove 2');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD9 /lac fwd BigMove 3');
end

profile.OnUnload = function()
    -- Avatars
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD1');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD2');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD3');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD4');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD5');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD6');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD7');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD8');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind NUMPAD9');

    -- (Ctrl) Commands
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind ^NUMPAD1');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind ^NUMPAD2');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind ^NUMPAD3');

    -- (Alt) [1-3] Wards 
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind !NUMPAD1');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind !NUMPAD2');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind !NUMPAD3');
    
    -- (Alt) [4-6] Rages
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind !NUMPAD4');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind !NUMPAD5');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind !NUMPAD6');
    
    -- (Alt) [7-9] Elementals
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind !NUMPAD7');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind !NUMPAD8');
    AshitaCore:GetChatManager():QueueCommand(1, '/unbind !NUMPAD9');
end

profile.HandleCommand = function(args)
    if (gData.GetPet() ~= nil) then
        local petName = gData.GetPet().Name;
        local skillNb = tonumber(args[2]);

        if (args[1] == 'Rage') then
            if (AvatarRages[petName][skillNb] ~= nil) then
                gFunc.Message('Rage : ' .. AvatarRages[petName][skillNb]);
                AshitaCore:GetChatManager():QueueCommand(1, '/pet "' .. AvatarRages[petName][skillNb] .. '" <stnpc>');
            else
                gFunc.Message('Rage out of bond');
            end
        elseif (args[1] == 'BigMove') then
            if (AvatarBigMoves[petName][skillNb][1] ~= nil) then
                gFunc.Message('BigMove : ' .. AvatarBigMoves[petName][skillNb]);
                AshitaCore:GetChatManager():QueueCommand(1, '/pet "' .. AvatarBigMoves[petName][skillNb] .. '" <stnpc>');
            else
                gFunc.Message('BigMove out of bond');
            end
        elseif (args[1] == 'Ward') then
            if (AvatarWards[petName][skillNb][1] ~= nil) then
                local skillTarget = AvatarWards[petName][skillNb][2];
                gFunc.Message('Ward : ' .. AvatarWards[petName][skillNb][1]);
                AshitaCore:GetChatManager():QueueCommand(1, '/pet "' .. AvatarWards[petName][skillNb][1] ..'" <' .. skillTarget .. '>');
            else
                gFunc.Message('Ward out of bond');
            end
        end
    end

    gcinclude.DealWithGlobalCommands(args[1]);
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
	    gFunc.EquipSet(sets.Idle);
    end
end

profile.HandleAbility = function()
    local action = gData.GetAction();
    if (action.Name ~= "Release") and (action.Name ~= "Assault") and (action.Name ~= "Retreat") then
        AshitaCore:GetChatManager():QueueCommand(1, '/p ' .. action.Name .. ' on <t>');
    end
    --[[
    gFunc.Message('action name: ' .. action.Name);
    gFunc.Message('action id: ' .. action.Id);
    gFunc.Message('action element: ' .. action.Element);
    ]]
end

profile.HandleItem = function()
end

profile.HandlePrecast = function()
    local action = gData.GetAction();
    gFunc.Equip('main', ElementalStaff[action.Element]);
    -- gFunc.Message('action name: ' .. action.Name);
    -- gFunc.Message('action element: ' .. action.Element);
end

profile.HandleMidcast = function()
end

profile.HandlePreshot = function()
end

profile.HandleMidshot = function()
end

profile.HandleWeaponskill = function()
end

return profile;