# Changelog

## v0.2.8

- **Controller menus work alongside every other mod**: **L3 + R3** opens the newest mod's "VIper Mods" picker even when older mods are installed, and while any mod menu is open the game gets no controller or menu-key input at all (B no longer punches, D-pad up no longer opens the phone) until you let go of the buttons. Native DualSense under every runtime, LARP included (VIper 707533a1).

## v0.2.7

- **Controller menus**: this mod's menu now works with a controller, a native DualSense included. Press **L3 + R3** to open it (with several mods, pick it in the "VIper Mods" list); the D-pad or left stick moves, A / Cross selects, B / Circle goes back, LB / RB change pages, and L3 + R3 closes it. `[viper] pad_menu = false` in its settings turns this off (VIper aa18256e).

## v0.2.6

- **Mission enemies get marked.** While a mission runs, every ped the mission owns that isn't on
  your side is marked, even before the fight starts (mission enemies often get their weapons and
  hostility only then, so the mod used to see nobody, as in "Check Out" outside the hotel).
- Hostility is now checked both ways: how a ped treats you, and how the game makes you treat it.
- **Block Close Spawns never stalls a mission.** It no longer removes or kills peds a running
  mission owns; the mission spawns them because it needs them. If spawns keep coming anyway
  (8 blocked in 20 seconds), blocking pauses for 2 minutes and tells you.
- The mod's log now notes when a mission starts or ends, and gives a short scan summary every
  10 seconds, to help with bug reports.

## v0.2.5

- **Fix: no more crash when the menu opens.** The previous release was built on a VIper menu change (text that shrinks to fit) that made the game crash with a "device removed" error whenever this mod's menu opened. The menu is back to the VIper 0.2.24 one; your keys and settings are kept (VIper 8711262f).

## v0.2.4

- Built on VIper framework 9d713180: menu text that is too long now shrinks, then ends in "…".
- No change to what the mod does or to its keys.

## v0.2.3

- Repository created from the VIper monorepo (`mods/examples/enemy-marker`). Same behaviour as the
  store's v0.2.3.
