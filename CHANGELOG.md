# Changelog

## Fork 1.9.2 (CageTV/combat-ai-ng)

- Builds on alandtse's CommonLibSSE-NG, so one DLL loads on Skyrim 1.6.1170 and 1.7.x (`ng.cmake`).
- Spell and staff users keep the vanilla caster movement by default (`DriveCasters = false`): no CPR backoff, retreat, circling, advancing, feint or jump for them. A spell or staff in either hand now counts as a caster; before, only a spell being cast right now did, so an idle mage received melee CPR circling and advancing.
- Jump evasion launches the actor only after the dodge really started, and never an actor that is in the air, flying, swimming, mounted, casting, ragdolled or dead. A refused dodge no longer leaves the actor with an upward launch and a stuck `EnhancedCombatAI_Jump` flag.
- CPR retreat and backoff variables are not rewritten every tick; one write is held for `CPRHoldSeconds` (0.75).
- Debug log: one `Action:` line per executed decision (actor, action id, success, caster, distance).

## Recent Updates

### Action Types
- ✅ Added `ActionType::Jump` - Jump evasion for ranged attacks (uses dodge system with OAR)
- ✅ Added `ActionType::Backoff` - Back away when target casting/drawing bow
- ✅ Added `ActionType::Advancing` - Close distance when too far (CPR advancing)

### Decision System
- ✅ Added tie-breaking system for decisions with same priority
- ✅ All decisions now have intensity values
- ✅ Improved decision selection with context awareness (health, distance, intensity)

### Performance
- ✅ Added per-actor processing throttling (each actor has own timer)
- ✅ Optimized BFCO state management (removed redundant resets)
- ✅ Timer cleanup integrated with actor cleanup

### Detection
- ✅ Added bow drawing detection (`isDrawingBow` in TargetState)
- ✅ Enhanced casting detection

### Integration
- ✅ Improved CPR integration (disabling conflicting behaviors before enabling new ones)
- ✅ Optimized BFCO integration (explicit flag setting instead of full reset)
- ✅ Jump action uses dodge system with animation replacement support (OAR)

### Bug Fixes
- ✅ Fixed Windows macro conflicts (min/max/clamp) in Config.cpp, ActorStateObserver.cpp, CombatStyleEnhancer.cpp
- ✅ Fixed CombatStyleEnhancer to use correct TESCombatStyle fields (powerAttackBlockingMult, meleeScoreMult)
- ✅ Fixed decision matrix logic (floating-point comparisons, priority handling)
- ✅ Fixed mutually exclusive action handling in CombatStyleEnhancer (if-else chains)
- ✅ Fixed debug logging to show all possible decisions
- ✅ Fixed std::format typo (was std:format)
- ✅ Fixed CombatDirector::Update() call from hooks (timer-based approach)

### Combat Style Enhancements
- ✅ Added support for Advancing action in AggressiveStyle
- ✅ Added support for Backoff action in DefensiveStyle
- ✅ Improved action priority adjustments based on combat style multipliers

### Code Quality
- ✅ Improved intensity value calculations for all action types
- ✅ Better distance-based intensity for Backoff and Advancing
- ✅ Enhanced CPR behavior conflict resolution
