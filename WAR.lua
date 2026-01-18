local Settings = {
    CurrentLevel = 0,
};
local profile = {};
local sets = {
    Idle_Priority = {
        Ammo = { 'Bomb Core' },
        Head = { 'Optical Hat' },
        Neck = { 'Peacock Amulet' },
        Ear1 = { 'Bushinomimi' },
        Ear2 = { 'Ethereal Earring' },
        Body = { 'Haubergeon' },
        Hands = { 'Thick Mufflers' },
        Ring1 = { 'Rajas Ring' },
        Ring2 = { 'Toreador\'s Ring' },
        Back = { 'Forager\'s Mantle' },
        Waist = { 'Swift Belt', 'Life Belt' },
        Legs = { 'Thick Breeches' },
        Feet = { 'Thick Sollerets +1', 'Fighter\'s Calligae' },
    },
    Warcry_Priority = {
        Head = { 'Warrior\'s Mask' },
    },
    WS_Priority = {
        Neck = { 'Spike Necklace' },
        Hands = { 'Pallas\'s Bracelets' },
        Ring2 = { 'Sun Ring' },
        Waist = { 'Ryl.Kgt. Belt' },
        Legs = { 'Warrior\'s Cuisses' },
    },
};
profile.Sets = sets;

profile.Packer = {
};

profile.OnLoad = function()
    gSettings.AllowAddSet = true;

    AshitaCore:GetChatManager():QueueCommand(1, '/macro book 4');
    -- AshitaCore:GetChatManager():QueueCommand(1, '/lockstyleset 3');
    (function() AshitaCore:GetChatManager():QueueCommand(1, '/lockstyleset 3'); end):once(3);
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
    if (subJobString == "NIN") then
        gFunc.Equip('ear1', 'Stealth Earring');
    end
end

profile.HandleAbility = function()
    local ability = gData.GetAction();
	if string.match(ability.Name, 'Warcry') then
        gFunc.EquipSet(sets.Warcry);
    end
end

profile.HandleItem = function()
end

profile.HandlePrecast = function()
end

profile.HandleMidcast = function()
end

profile.HandlePreshot = function()
end

profile.HandleMidshot = function()
end

profile.HandleWeaponskill = function()
    gFunc.EquipSet(sets.WS);
end

return profile;