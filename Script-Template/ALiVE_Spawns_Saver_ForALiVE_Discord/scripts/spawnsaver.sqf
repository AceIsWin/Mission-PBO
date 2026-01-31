//spawnsaver system for ALiVE by Blackhawk Thunderpause

TAG_fnc_savespawns = {
if !( isServer ) exitWith { _this remoteExec[ "TAG_fnc_savespawns", 2 ] };
 params ["_unit", "_corpse" ];
	_corpse = getPosATL _unit;
	createVehicle ["Item_MobilePhone", _corpse, [], 0.7, "CAN_COLLIDE"];
};

TAG_fnc_cleanspawns = {
if !( isServer ) exitWith { _this remoteExec[ "TAG_fnc_cleanspawns", 2 ] };
params [ "_unit" ];
{deleteVehicle _x} forEach nearestObjects [_unit, ["Item_MobilePhone"], 300];
};

TAG_fnc_deletespawns = {
if !( isServer ) exitWith { _this remoteExec[ "TAG_fnc_deletespawns", 2 ] };
{deleteVehicle _x} forEach nearestObjects [[5000,5000,0], ["Item_MobilePhone"], 20000]; //5000,5000 presumed map center please adjust
};
