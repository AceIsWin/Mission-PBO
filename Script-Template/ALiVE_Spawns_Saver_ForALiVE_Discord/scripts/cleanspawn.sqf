//spawnsaver system for ALiVE by Blackhawk Thunderpause
//deletes all item_ every 7mins //{deleteVehicle _x} forEach nearestObjects [player, ["Item_MobilePhone"], 300];
if (hasInterface) then {
while {true} do {
params [ "_unit" ];
_unit = player;
sleep 420;
[_unit] remoteExec[ "TAG_fnc_cleanspawns", 2 ];
};
};

