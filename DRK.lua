local Settings = {
    CurrentLevel = 0,
};
local profile = {};
local sets = {
    Idle_Priority = {
        Ammo = { 'Bomb Core' },
        Head = { 'Homam Zucchetto', 'Optical Hat', 'Luisant Salade' },
        Neck = { 'Parade Gorget' },
        Ear1 = { 'Ethereal Earring', 'Spike Earring', 'Beetle Earring +1' },
        Ear2 = { 'Spike Earring', 'Beetle Earring +1' },
        Body = { 'Plastron' },
        Hands = { 'Homam Manopolas', 'Thick Mufflers', 'Chaos Gauntlets', 'Alumine Moufles' },
        Ring1 = { 'Rajas Ring' },
        Ring2 = { 'Toreador\'s Ring', 'Woodsman Ring' },
        Back = { 'Forager\'s Mantle', 'Amemet Mantle' },
        Waist = { 'Swift Belt', 'Life Belt' },
        Legs = { 'Homam Cosciales', 'Thick Breeches', 'Luisant Brayettes' },
        Feet = { 'Homam Gambieras', 'Thick Sollerets +1', 'Chaos Sollerets', 'Luisant Sollerets' },
    },
    Engaged_Priority = {
        Neck = { 'Peacock Amulet' },
        Body = { 'Homam Corazza', 'Haubergeon', 'Luisant Haubert' },
    },
    WS_Priority = {
        Neck = { 'Spike Necklace' },
        Body = { 'Plastron' },
        Hands = { 'Pallas\'s Bracelets' },
        Ring2 = { 'Sun Ring' },
        Waist = { 'Warwolf Belt' },
        Legs = { 'Black Cuisses' },
        Feet = { 'Black Sollerets' },
    },
    Casting_Priority = {
        Neck = 'Checkered Scarf',
        Body = 'Justaucorps',
        Ring1 = 'Zircon Ring',
        Ring2 = 'Zircon Ring',
        Waist = 'Ryl.Kgt. Belt',
        Legs = 'Chaos Flanchard',
        Feet = 'Custom M Boots',
    },
    Dark_Priority = {
        Neck = { 'Dark Torque' },
        Hands = {'Crimson Fng. Gnt.'},
        Legs = { 'Abyss Flanchard' },
    },
    Absorb_Priority = {
        Hands = 'Black Gadlings',
        Legs = 'Black Cuisses',
        Feet = 'Black Sollerets',
    },
    Enfeebling_Priority = {
        Neck = 'Enfeebling Torque',
        Body = 'Chaos Cuirass',
        Legs = 'Abyss flanchard',
        Feet = 'Abyss Sollerets',
    },
};
profile.Sets = sets;

profile.Packer = {
};

profile.OnLoad = function()
    gSettings.AllowAddSet = true;

    AshitaCore:GetChatManager():QueueCommand(1, '/macro book 5');
    -- AshitaCore:GetChatManager():QueueCommand(1, '/lockstyleset 4');
    (function() AshitaCore:GetChatManager():QueueCommand(1, '/lockstyleset 4'); end):once(3);
end

profile.OnUnload = function()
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

    gFunc.EquipSet(sets.Idle);
    if (subJobString == 'DRG') then
        gFunc.Equip('ear2', 'Wyvern earring');
    end
    
    if (player.Status == 'Engaged') then
		gFunc.EquipSet(sets.Engaged);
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

    if (action.Skill ~= 'Ninjutsu') then
        gFunc.EquipSet(sets.Casting);
    end

    if (action.Skill == 'Enfeebling Magic') then
        gFunc.EquipSet(sets.Enfeebling);
    elseif (action.Skill == 'Dark Magic') then
        gFunc.EquipSet(sets.Dark);
        if (action.Name:contains("Absorb")) then
            gFunc.EquipSet(sets.Absorb);
        end
    end
end

profile.HandlePreshot = function()
end

profile.HandleMidshot = function()
end

profile.HandleWeaponskill = function()
    -- gFunc.EquipSet(sets.WS);
end

return profile;