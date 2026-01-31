//spawnsaver system for ALiVE by Blackhawk Thunderpause

//spawnsaver tags
call compile preprocessFileLineNumbers 'scripts\spawnsaver.sqf';	//tags to make stuff work

//Server spawnsaver cleanup
[] execVM "scripts\spawnsavertick.sqf";	//server message 
