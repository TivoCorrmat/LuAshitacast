local Settings = {
    CurrentLevel = 0,
};
local profile = {};
local sets = {
    Idle_Priority = {
        Main = { 'Elm Staff' },
        -- Range = { 'Gemshorn +1' },
        Head = { 'Entrancing Ribbon' },
        Neck = { 'Bird Whistle' },
        Body = { 'Beetle Harness +1' },
        Hands = { 'Beetle Mittens +1' },
        Ring1 = { 'Rajas Ring' },
        Waist = { 'Friar\'s Rope' },
        Legs = { 'Beetle Subligar +1' },
        Feet = { 'Btl. Leggings +1' },
    },
    Madrigal_Priority = {
        Range = { 'Traversiere +1' },
    },
    Mambo_Priority = {
        Range = { 'Gemshorn +1' },
    },
    Minne_Priority = {
        Range = { 'Harp +1' },
    },
    Threnody_Priority = {
        
    },
    Minuet_Priority = {
        Range = { 'Cornette +1' },
    },
    March_Priority = {
        Range = { 'Kingdom Horn' },
    },
};
profile.Sets = sets;

profile.Packer = {
};

profile.OnLoad = function()
    gSettings.AllowAddSet = true;

    AshitaCore:GetChatManager():QueueCommand(1, '/macro book 9');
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
end

profile.HandleAbility = function()
end

profile.HandleItem = function()
end

profile.HandlePrecast = function()
    local action = gData.GetAction();
    -- gFunc.Message('action name: ' .. action.Name);

    if (string.contains(action.Name, 'Minuet')) then
        gFunc.EquipSet(sets.Minuet);
    elseif (string.contains(action.Name, 'Mambo')) then
        gFunc.EquipSet(sets.Mambo);
    elseif (string.contains(action.Name, 'Minne')) then
        gFunc.EquipSet(sets.Minne);
    elseif (string.contains(action.Name, 'Madrigal')) then
        gFunc.EquipSet(sets.Madrigal);
    elseif (string.contains(action.Name, 'March')) then
        gFunc.EquipSet(sets.March);
    end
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