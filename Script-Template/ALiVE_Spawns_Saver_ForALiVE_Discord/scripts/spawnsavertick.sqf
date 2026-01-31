//spawnsaver system for ALiVE by Blackhawk Thunderpause
//every 30mins trigger clean up for savespawns

while {true} do {
sleep 10;
[] remoteExec[ "TAG_fnc_deletespawns", 2 ];
sleep 1800;																									//60mins
};
