local Settings = {
    CurrentLevel = 0,
};
local profile = {};
local sets = {
    Idle_Priority = {
    },
    Warcry_Priority = {
    },
    WS_Priority = {
    },
};
profile.Sets = sets;

profile.Packer = {
};

profile.OnLoad = function()
    gSettings.AllowAddSet = true;

    -- AshitaCore:GetChatManager():QueueCommand(1, '/macro book 4');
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

    local petAction = gData.GetPetAction();
    if (petAction ~= nil) and (petAction.Name ~= nil)then
        gFunc.Message('PetAction Default: ' .. petAction.Name);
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
end

return profile;