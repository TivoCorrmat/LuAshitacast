local varhelper = gFunc.LoadFile('common/varhelper.lua');

local Settings = {
    CurrentLevel = 0,
};
local profile = {};
local sets = {
    Idle_Priority = {
        Head = { 'Optical Hat', 'Luisant Salade', 'Centurion\'s Visor' },
        Neck = { 'Justice Torque', 'Peacock Amulet' },
        Ear1 = { 'Bushinomimi', 'Spike Earring', 'Beetle Earring +1' },
        Ear2 = { 'Ethereal Earring', 'Spike Earring', 'Beetle Earring +1' },
        Body = { 'Hachiman Domaru', 'Haubergeon', 'Scorpion Harness', 'Luisant Haubert' },
        Hands = { 'Hachiman Kote' },
        Ring1 = { 'Rajas Ring' },
        Ring2 = { 'Toreador\'s Ring', 'Woodsman Ring' },
        Back = { 'Forager\'s Mantle', 'Amemet Mantle' },
        Waist = { 'Swift Belt', 'Life Belt' },
        Legs = { 'Byakko\'s Haidate', 'Hachiman Hakama', 'Luisant Brayettes' },
        Feet = { 'Saotome Sune-Ate', 'Luisant Sollerets' },
    },
    WS_Priority = {
        Neck = { 'Spike Necklace' },
        Hands = { 'Pallas\'s Bracelets' },
        Ring2 = { 'Sun Ring' },
        Waist = { 'Warwolf Belt' },
        Legs = { 'Hachiman Hakama' },
        Feet = { 'Rutter Sabatons' },
    },
    WS_Side_Priority = {
        Ear1 = { 'Drone Earring' },
        Ear2 = { 'Drone Earring' },
        Ring1 = { 'Coral Ring', 'Beetle Ring +1' },
        Ring2 = { 'Coral Ring', 'Woodsman Ring' },
        Waist = { 'Sao. Koshi-Ate', 'Ryl.Kgt. Belt' },
        Legs = { 'Saotome Haidate' },
        Feet = { 'Custom M Boots' },
    },
    Meditate_Priority = {
        Head = { 'Myochin kabuto' },
        Hands = { 'Saotome Kote' },
    },
};
profile.Sets = sets;

profile.Packer = {
};

profile.OnLoad = function()
    gSettings.AllowAddSet = true;

    AshitaCore:GetChatManager():QueueCommand(1, '/macro book 10');
    -- AshitaCore:GetChatManager():QueueCommand(1, '/lockstyleset 3');
end

profile.OnUnload = function()
end

profile.HandleCommand = function(args)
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

	gFunc.EquipSet(sets.Idle);
    if (subJobString == 'DRG') then
        gFunc.Equip('ear2', 'Wyvern earring');
    end
end

profile.HandleAbility = function()
    local ability = gData.GetAction();
	if string.match(ability.Name, 'Meditate') then
        gFunc.EquipSet(sets.Meditate);
    end
end

profile.HandleItem = function()
end

profile.HandlePrecast = function()
end

profile.HandleMidcast = function()
end

profile.HandlePreshot = function()
    gFunc.EquipSet(sets.WS_Side);
end

profile.HandleMidshot = function()
end

profile.HandleWeaponskill = function()
    local action = gData.GetAction();
    
	if (action.Name == 'Sidewinder') or (action.Name == 'Flaming Arrow') or (action.Name == 'Blast Arrow') then
        gFunc.EquipSet(sets.WS_Side);
    else
        gFunc.EquipSet(sets.WS);
    end

    if (action.Name == 'Tachi: Enpi') then
        gFunc.Equip('Neck', 'Soil gorget');
    end

    if (action.Name == 'Tachi: Gekko') or (action.Name == 'Tachi: Yukikaze') then
        gFunc.Equip('Neck', 'Snow gorget');
    end
end

return profile;