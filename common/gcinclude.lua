local gcinclude = {};

gcinclude.SmnSkill = T{'Shining Ruby','Glittering Ruby','Crimson Howl','Inferno Howl','Frost Armor','Crystal Blessing','Aerial Armor','Hastega II','Fleet Wind','Hastega','Earthen Ward','Earthen Armor','Rolling Thunder','Lightning Armor','Soothing Current','Ecliptic Growl','Heavenward Howl','Ecliptic Howl','Noctoshield','Dream Shroud','Altana\'s Favor','Reraise','Reraise II','Reraise III','Raise','Raise II','Raise III','Wind\'s Blessing'};
gcinclude.SmnMagical = T{'Searing Light','Meteorite','Holy Mist','Inferno','Fire II','Fire IV','Meteor Strike','Conflag Strike','Diamond Dust','Blizzard II','Blizzard IV','Heavenly Strike','Aerial Blast','Aero II','Aero IV','Wind Blade','Earthen Fury','Stone II','Stone IV','Geocrush','Judgement Bolt','Thunder II','Thunder IV','Thunderstorm','Thunderspark','Tidal Wave','Water II','Water IV','Grand Fall','Howling Moon','Lunar Bay','Ruinous Omen','Somnolence','Nether Blast','Night Terror','Level ? Holy'};
gcinclude.SmnHealing = T{'Healing Ruby','Healing Ruby II','Whispering Wind','Spring Water'};
gcinclude.SmnHybrid = T{'Flaming Crush','Burning Strike'};
gcinclude.SmnEnfeebling = T{'Diamond Storm','Sleepga','Shock Squall','Slowga','Tidal Roar','Pavor Nocturnus','Ultimate Terror','Nightmare','Mewing Lullaby','Eerie Eye'};

gcinclude.AvatarRages = {
    ['Carbuncle'] = 'Poison Nails',
    ['Ifrit'] = 'Punch',
};

gcinclude.AvatarWards = T{
    ['Carbuncle'] = T{{'Healing Ruby', '512'}}
};

gcinclude.DealWithGlobalCommands = function(args)
    if (args == 'Paralyna') then
        AshitaCore:GetChatManager():QueueCommand(-1, '/ma "Paralyna" <stpc>');
    elseif (args == 'Blindna') then
        AshitaCore:GetChatManager():QueueCommand(-1, '/ma "Blindna" <stpc>');
    elseif (args == 'Silena') then
        AshitaCore:GetChatManager():QueueCommand(-1, '/ma "Silena" <stpc>');
    elseif (args == 'Erase') then
        AshitaCore:GetChatManager():QueueCommand(-1, '/ma "Erase" <stpc>');
    end
end

return gcinclude;