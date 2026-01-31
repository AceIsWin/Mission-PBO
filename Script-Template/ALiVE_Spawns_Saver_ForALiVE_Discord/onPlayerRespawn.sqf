//spawnsaver system for ALiVE by Blackhawk Thunderpause

player addEventHandler ["Killed", { 
 params ["_unit", "_corpse"];
  _corpse = getPosATL _unit;
if (true) then {
[ _unit, _corpse ] remoteExec[ "TAG_fnc_savespawns", 2 ];
};
_unit removeEventHandler ["Killed", _thisEventHandler];
}];
