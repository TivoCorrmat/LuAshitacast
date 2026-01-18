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

local Settings = {
    CurrentLevel = 0,
};
local profile = {};
local sets = {
    Idle_Priority = {
        -- Main = { Name='Yew Wand +1', Bag="Wardrobe" },
        Main = { 'Terra\'s Staff' },
        Ammo = { 'Fortune Egg' },
        Head = { 'Wizard\'s Petasos', 'Seer\'s Crown +1' },
        Neck = { 'Checkered Scarf', 'Justice Badge' },
        Ear1 = { 'Morion Earring' },
        Ear2 = { 'Morion Earring' },
        Body = { 'Justaucorps', 'Ryl.Sqr. Robe', 'Seer\'s Tunic +1' },
        Hands = { 'Wizard\'s Gloves', 'Seer\'s Mitts +1' },
        Ring1 = { 'Zircon Ring', 'Astral Ring' },
        Ring2 = { 'Zircon Ring', 'Astral Ring' },
        Back = { 'Black Cape +1' },
        Waist = { 'Penitent\'s Rope', 'Friar\'s Rope' },
        Legs = { 'Seer\'s Slacks +1' },
        Feet = { 'Custom M Boots' },
    },
    RecoverMP_Priority = {
        Main = { 'Pluto\'s Staff' },
        Neck = { 'Checkered Scarf' },
        Body = { 'Seer\'s Tunic +1' },
        Legs = { 'Baron\'s Slops' },
    },
};
profile.Sets = sets;

profile.Packer = {
};

profile.OnLoad = function()
    gSettings.AllowAddSet = true;

    AshitaCore:GetChatManager():QueueCommand(1, '/macro book 13');
    (function() AshitaCore:GetChatManager():QueueCommand(1, '/lockstyleset 9'); end):once(3);

    -- Single target 3
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD1 /ma "Stone III" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD2 /ma "Water III" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD3 /ma "Aero III" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD4 /ma "Fire III" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD5 /ma "Blizzard III" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind NUMPAD6 /ma "Thunder II" <t>');

    -- Single target 2 (Ctrl)
    AshitaCore:GetChatManager():QueueCommand(1, '/bind ^NUMPAD1 /ma "Stone II" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind ^NUMPAD2 /ma "Water II" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind ^NUMPAD3 /ma "Aero II" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind ^NUMPAD4 /ma "Fire II" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind ^NUMPAD5 /ma "Blizzard II" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind ^NUMPAD6 /ma "Thunder" <t>');

    -- Aga spells (Alt)
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD1 /ma "Stonega III" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD2 /ma "Waterga II" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD3 /ma "Aeroga II" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD4 /ma "Firaga II" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD5 /ma "Blizzaga II" <t>');
    AshitaCore:GetChatManager():QueueCommand(1, '/bind !NUMPAD6 /ma "Thundaga II" <t>');
end

profile.OnUnload = function()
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
end

profile.HandleCommand = function(args)
end

profile.HandleDefault = function()
    local jobString = AshitaCore:GetResourceManager():GetString("jobs.names_abbr", gState.PlayerJob);
	local SID = AshitaCore:GetMemoryManager():GetPlayer():GetSubJob();
	local subJobString = AshitaCore:GetResourceManager():GetString("jobs.names_abbr", SID);
    local player = gData.GetPlayer();
	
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
end

profile.HandleItem = function()
end

profile.HandlePrecast = function()
end

profile.HandleMidcast = function()
    local action = gData.GetAction();
    gFunc.Equip('main', ElementalStaffTable[action.Element]);

    if (action.Name == "Freeze") or (action.Name == "Tornado") or (action.Name == "Quake") or (action.Name == "Flood") then
        AshitaCore:GetChatManager():QueueCommand(1, '/p --' .. action.Name .. '-- on <t>!');
    end
end

profile.HandlePreshot = function()
end

profile.HandleMidshot = function()
end

profile.HandleWeaponskill = function()
end

return profile;