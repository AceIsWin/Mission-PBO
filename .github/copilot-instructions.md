# Arma 3 Mission Script Repository - AI Copilot Instructions

## Repository Overview
This is an **Arma 3 mission script repository** containing reusable mission templates and systems. Content consists of:
- **PBO files**: Pre-packaged Arma 3 missions (compressed archives)
- **Script templates**: Modular systems designed for reuse in custom missions
  - `ALiVE_Spawns_Saver_ForALiVE_Discord/`: Persistence system for ALiVE mod dynamic spawns
  - `Recruit_AI_Script.Stratis/`: Infantry recruitment/squad management system

## Language & Syntax
**Primary Language: SQF (Arma 3 Scripting Language)**
- File extensions: `.sqf`, `.ext`, `.fsm`
- Non-scripting: `.paa` (Arma texture format), `.sqm` (mission data)

### Key SQF Patterns Used
1. **Event Handler Registration** (`description.ext`):
   ```ext
   class Extended_Init_EventHandlers {
     class ItemClassName {
       init = "_this call (compile preprocessFileLineNumbers 'path\script.sqf')";
     };
   };
   ```

2. **Server/Client Checks** (all scripts start with execution guards):
   ```sqf
   if !( isServer ) exitWith { _this remoteExec[ "functionName", 2 ] };  // Redirect to server
   if(isDedicated) exitWith{};  // Skip on dedicated servers
   if(not local player) exitWith{};  // Verify local execution
   ```

3. **Function Registration** (global namespace functions):
   ```sqf
   TAG_fnc_functionName = {
     params ["_param1", "_param2"];
     // Implementation
   };
   ```

4. **Public Variables for Client-Server Communication**:
   ```sqf
   "publicVarName" addPublicVariableEventHandler { _data = _this select 1; };
   ```

## Critical Architecture Patterns

### 1. **Mission Initialization Hierarchy**
- `description.ext` → defines dialogs, event handlers, includes
- `initServer.sqf` → server-side setup, spawns background tasks
- `initPlayerLocal.sqf` → per-player initialization (runs on each client)
- Object init fields → triggers specific scripts (e.g., addAction handlers)

### 2. **AI Recruitment System** (`Recruit_AI_Script.Stratis/`)
**Data Flow**: Player action → Dialog UI → Queue system → FSM lifecycle management

- **Dynamic vs Static Lists**: 
  - Default: `bon_dynamic_list = true` auto-builds unit lists from player's `vehicleClass`
  - Override: Set to `false` and customize `recruitable_units_static.sqf`
- **Queuing Mechanism**: Units don't spawn instantly; `bon_recruit_queue` manages sequential creation
- **Unit Lifecycle**: FSM state machine (`unit_lifecycle.fsm`) manages unit states (init → alive → dead/dismissed)
- **Max Units**: Enforced via `bon_max_units_allowed` variable

### 3. **Spawn Persistence System** (`ALiVE_Spawns_Saver_ForALiVE_Discord/`)
**Purpose**: Save/restore ALiVE dynamically-spawned units across mission restarts

- Uses invisible "Item_MobilePhone" objects as spawn markers
- **Key Functions**:
  - `TAG_fnc_savespawns`: Creates marker at unit position on spawn
  - `TAG_fnc_cleanspawns`: Removes markers near specific unit (300m radius)
  - `TAG_fnc_deletespawns`: Full wipe (assumes map center at 5000,5000)

## Development Workflows

### Adding Scripts to Missions
1. Copy template folder into mission root
2. Add `description.ext` includes for dialogs
3. Add initialization line to `initServer.sqf` or object init field:
   ```sqf
   [] execVM "path\to\script.sqf";
   ```

### Customization Points
- **Recruitment**: Modify `recruitable_units_static.sqf` for custom unit lists
- **Spawn Markers**: Adjust spawn radius (300m) in `cleanspawns.sqf` or wipe center coords (5000,5000)
- **Queue Timing**: Edit `sleep` delays in `recruit.sqf` to speed up/slow down unit creation

### Testing & Debugging
- Use `hint` for player notifications (parsing allows formatting)
- `parseText` enables colored output: `format["<t color='#ff9900'>text</t>"]`
- Execution guards ensure proper client/server context (prevents errors)

## Code Style & Conventions

### Naming Conventions
- **Global Functions**: Prefix with namespace tag (`TAG_fnc_` or `bon_`)
- **Global Variables**: Prefix with tag (`bon_max_units_allowed`, `TAG_fnc_*`)
- **Local Variables**: Lowercase with underscores (`_newunit`, `_corpse`)

### File Organization
- Scripts grouped by system: `/scripts/` for utilities, `/dialog/` for UI
- Related scripts in same directory (`init.sqf` + supporting scripts)
- Reusable systems isolated in self-contained folders

### Comments & Documentation
- Attribution required (original author + modifier name/date)
- README.txt files document installation & customization
- Inline comments explain non-obvious logic (e.g., queue position math)

## Integration Points

### ALiVE Framework Integration
- Requires ALiVE mod for dynamic spawn functionality
- Hooks into unit spawn events via `description.ext` event handlers
- Persists data across ALiVE-managed mission saves

### Multiplayer Considerations
- `remoteExec` sends commands to server when called from clients
- Cleanup on player disconnect handled via FSM (see `unit_lifecycle.fsm`)
- Public variable events ensure all clients synchronized

## Key Files to Reference
- [initServer.sqf](Script-Template/ALiVE_Spawns_Saver_ForALiVE_Discord/initServer.sqf) - Server initialization pattern
- [recruit.sqf](Script-Template/Recruit_AI_Script.Stratis/bon_recruit_units/recruit.sqf) - Queuing & spawning pattern
- [unit_lifecycle.fsm](Script-Template/Recruit_AI_Script.Stratis/bon_recruit_units/unit_lifecycle.fsm) - FSM state management
- [README.txt](Script-Template/Recruit_AI_Script.Stratis/bon_recruit_units/README.txt) - Feature documentation

## Common Pitfalls
1. **Forgetting server checks**: Always verify execution context (server vs client)
2. **Instant spawning**: Use queues for sequential unit creation to avoid performance hits
3. **Hardcoded map centers**: "5000,5000" assumes specific map - verify before using
4. **Missing includes**: Dialog systems require `#include` statements in `description.ext`
