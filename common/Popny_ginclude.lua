local gcinclude = {};
gcinclude.Zone = {};

gcinclude.WsDex = T{'Wasp Sting', 'Viper Bite', 'Shadowstitch', 'Gust Slash', 'Cyclone', 'Energy Steal', 'Energy Drain', 'Dancing Edge', 'Shark Bite', 'Evisceration'};
gcinclude.WsStr = T{'Mercy Stroke'};

gcinclude.Zone.City = {
  ['Port Jeuno'] = true,
  ['Upper Jeuno'] = true,
  ['Lower Jeuno'] = true,
  ['Ru\'Lude Gardens'] = true,

  ['Bastok Mines'] = true,
  ['Bastok Markets'] = true,
  ['Port Bastok'] = true,
  ['Metalworks'] = true,

  ['Port San d\'Oria'] = true,
  ['Southern San d\'Oria'] = true, 
  ['Northern San d\'Oria'] = true,
  ['Chateau d\'Oraguille'] = true,

  ['Port Windurst'] = true;
  ['Windurst Woods'] = true;
  ['Windurst Waters'] = true;
  ['Windurst Walls'] = true;

  ['Kazham'] = true,
  ['Norg'] = true,
  ['Rabao'] = true,

  ['Whitegate'] = true,
  ['Nashmau'] = true,
}

gcinclude.InitBaseCommands = function(JobName, SubJobName)
  --[[
    GLOBAL
  ]]
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Craft /lac fwd Craft');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Rod /lac fwd Rod');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /WSdmg /lac fwd WSdmg');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /WSacc /lac fwd WSacc');

  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /2h /lac fwd 2h');    
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Drops /lac fwd Drops');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Eye /lac fwd Eye');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Anti /lac fwd Anti');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Rem /lac fwd Rem');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Holy /lac fwd Holy');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Vile /lac fwd Vile');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Vile1 /lac fwd Vile1');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Wing /lac fwd Wing');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /PP /lac fwd PP');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Prism /lac fwd Prism');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Oil /lac fwd Oil');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Sole /lac fwd Sole');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Bag /lac fwd Bag');
    
  --[[
    GLOBAL TOGGLES
  ]]
  -- Default || In || Out
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Nation /lac fwd Nation');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /NationIn /lac fwd NationIn');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /NationOut /lac fwd NationOut');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias /NationOff /lac fwd NationOff');

  --[[
    JOB SPECIFIC
  ]]
  if (JobName == 'THF') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /MX /lac fwd MX');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /MK /lac fwd MK');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /MR /lac fwd MR');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /MT /lac fwd MT');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /BB /lac fwd BB');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Bolt /lac fwd Bolt');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Bomb /lac fwd Bomb');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Ung /lac fwd Ung');

    -- TP set :: Default || Has || Mix1 || Mix2 || Mix3 || Acc || Eva
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /MeleeSet /lac fwd MeleeSet');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Has /lac fwd Has');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Mix1 /lac fwd Mix1');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Mix2 /lac fwd Mix2');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Mix3 /lac fwd Mix3');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Acc /lac fwd Acc');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Eva /lac fwd Eva');

    -- TH :: Off || On
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /TH /lac fwd TH');

    -- RATH :: Off || On
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /RATH /lac fwd RATH');

    -- Range :: Default || Int
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /INT /lac fwd INT');
  end

  if (JobName == 'THF') or (SubJobName == 'THF') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /FL /lac fwd FL');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Hide /lac fwd Hide');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /SA /lac fwd SA');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /TA /lac fwd TA');
  end

  if (JobName == 'NIN') or (SubJobName == 'NIN') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Ni /lac fwd Ni');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Ic /lac fwd Ic');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Tonko /lac fwd Tonko');
  end

  if (JobName == 'BLM') or (SubJobName == 'BLM') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Warp /lac fwd Warp');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Escape /lac fwd Escape');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /ES /lac fwd ES');
  end

  if (JobName == 'WHM') or (SubJobName == 'WHM') or (JobName == 'RDM') or (SubJobName == 'RDM') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /SNK /lac fwd SNK');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /INVIS /lac fwd INVIS');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /RR /lac fwd RR');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /Raise /lac fwd Raise');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /DV /lac fwd DV');
  end

  if (JobName == 'WAR') or (SubJobName == 'WAR') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /BER /lac fwd BER');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /WAR /lac fwd WAR');
  end

  if (JobName == 'SAM') or (SubJobName == 'SAM') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias /MED /lac fwd MED');
  end
end

gcinclude.DestroyBaseCommands = function(JobName)
  --[[
    GLOBAL
  ]]
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Craft');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Rod');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Wsmod');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Nation');

  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /2h');    
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Drops');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Eye');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Anti');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Rem');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Holy');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Vile');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Vile1');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Wing');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /fwd PP');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Prism');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Oil');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Sole');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Bag');

  --[[
    GLOBAL TOGGLES
  ]]
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Nation');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /NationIn');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /NationOut');
  AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /NationOff');

  --[[
    JOB SPECIFIC
  ]]
  if (JobName == 'THF') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /MX');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /MK');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /MR');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /MT');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /BB');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Bolt');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Bomb');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Ung');

    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /MeleeSet');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Has');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Mix1');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Mix2');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Mix3');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Acc');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Eva');

    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /TH');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /INT');
  end

  if (JobName == 'THF') or (SubJobName == 'THF') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /FL');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Hide');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /SA');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /TA');
  end

  if (JobName == 'NIN') or (SubJobName == 'NIN') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Ni');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Ic');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Tonko');
  end

  if (JobName == 'BLM') or (SubJobName == 'BLM') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Warp');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Escape');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /ES');
  end

  if (JobName == 'WHM') or (SubJobName == 'WHM') or (JobName == 'RDM') or (SubJobName == 'RDM') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /SNK');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /INVIS');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /RR');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /Raise');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /DV');
  end

  if (JobName == 'WAR') or (SubJobName == 'WAR') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /BER');
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /WAR');
  end

  if (JobName == 'SAM') or (SubJobName == 'SAM') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/alias delete /MED');
  end
end

gcinclude.DealWithGlobalCommands = function(args)
  -- THF
  if (args == 'FL') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/ja "Flee" Popny');
  elseif (args == 'Hide') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/ja "Hide" Popny');
  elseif (args == 'SA') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/ja "Sneak Attack" Popny');
  elseif (args == 'TA') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/ja "Trick Attack" Popny');
  end

  -- SAM
  if (args == 'MED') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/ja "Meditate" Popny');
  end

  -- WAR
  if (args == 'BER') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/ja "Berserk" Popny');
  elseif (args == 'WAR') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/ja "Warcry" Popny');
  end

  -- BLM
  if (args == 'ES') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/ja "Elemental Seal" Popny');
  end

  -- WHM
  if (args == 'DV') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/ja "Divine Seal" Popny');
  end

  -- White Magic
  if (args == 'SNK') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/ma "Sneak" Popny');
  elseif (args == 'INVIS') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/ma "Invisible" Popny');
  elseif (args == 'RR') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/ma "Reraise" Popny');
  elseif (args == 'Raise') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/ma "Raise" <t>');
  end

  -- Black Magic
  if (args == 'Warp') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/ma "Warp" Popny');
  elseif (args == 'Escape') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/ma "Escape" Popny');
  end

  -- Ninjutsu
  if (args == 'Ni') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/ma "Utsusemi: Ni" Popny');
  elseif (args == 'Ic') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/ma "Utsusemi: Ichi" Popny');
  elseif (args == 'Tonko') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/ma "Tonko: Ni" Popny');
  end

  -- Items
  if (args == 'Drops') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/item "Echo Drops" Popny');
  elseif (args == 'Eye') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/item "Eye Drops" Popny');
  elseif (args == 'Anti') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/item "Antidote" Popny');
  elseif (args == 'Rem') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/item "Remedy" Popny');
  elseif (args == 'Holy') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/item "Holy Water" Popny');
  elseif (args == 'Vile') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/item "Vile Elixir" Popny');
  elseif (args == 'Vile1') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/item "Vile Elixir +1" Popny');
  elseif (args == 'Wing') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/item "Icarus Wing" Popny');
  elseif (args == 'PP') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/item "Poison Potion" Popny');
  elseif (args == 'Prism') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/item "Prism Powder" Popny');
  elseif (args == 'Oil') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/item "Silent Oil" Popny');
  elseif (args == 'Sole') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/item "Sole Sushi +1" Popny');
  elseif (args == 'Sole') then
    AshitaCore:GetChatManager():QueueCommand(-1, '/item "Toolbag (Shihe)" Popny');
  end
end

return gcinclude;