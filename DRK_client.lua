local Settings = {
    CurrentLevel = 0,
};
local profile = {};
local sets = {
    Idle_Priority = {
        Ammo = 'Bomb Core',
        Head = 'Chaos Burgeonet',
        Neck = 'Peacock Amulet',
        Ear1 = 'Spike Earring',
        Ear2 = 'Spike Earring',
        Body = 'Haubergeon',
        Hands = 'Alumine Moufles',
        Ring1 = 'Toreador\'s Ring',
        Ring2 = 'Rajas Ring',
        Back = 'Amemet Mantle',
        Waist = 'Swift Belt',
        Legs = 'Ryl.Kgt. Breeches',
        Feet = 'Chaos Sollerets',
    },
    WS_Priority = {
        Head = 'Valkyrie\'s Mask', 
        Ring2 = 'Puissance Ring',
        Waist = 'Swordbelt',
    },

};
profile.Sets = sets;

profile.Packer = {
};

profile.OnLoad = function()
    gSettings.AllowAddSet = true;
end

profile.OnUnload = function()
end

profile.HandleCommand = function(args)
end

profile.HandleDefault = function()
    local Soul = gData.GetBuffCount('Souleater');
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
    if (Soul == 1) and (player.Status == 'Engaged') then
        gFunc.Equip('Head', 'Chaos Burgeonet');
    end
end

profile.HandleAbility = function()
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