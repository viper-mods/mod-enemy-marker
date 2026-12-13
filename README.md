# Enemy, Cop & Gang Radar Marker

Scan and mark all hostile enemies, cops/SWAT/LEO, gang members, mission enemies, and guard/attack dogs (K9) within 25m–150m with color-coded minimap blips AND universal 3D-projected Scaleform overhead markers (works on Darner, LARP & VIctory — visible through cover and in Focus!). Finds enemies by the game's own hostility in both directions (how they treat you and how you treat them), combat tasks, weapons, squad/vehicle propagation, and during a mission every mission ped that isn't on your side, even before the fight starts. 200ms rescans. Block Close Spawns anti-ambush blocker (Off / Despawn / Auto-Neutralize, 15m–75m radius) stops surprise pop-in reinforcements after blowing gang safes; it never touches a running mission's own peds and pauses for 2 minutes when spawns keep coming, so a mission can always carry on. Damaged/shot peds are never despawned. The HUD movie is built from `movie/` (see `movie/build.sh`).

A [VIper](https://github.com/viper-community/viper) mod for GTA VI. Install it from the mod store
in the VIper launcher.

## Building

```sh
rustup target add x86_64-pc-windows-msvc
cargo build --release --locked
```

The DLL is `target/x86_64-pc-windows-msvc/release/viper_enemy_marker.dll`.

## Releasing

Bump `version` in `Cargo.toml`, add a `## v<version>` section to `CHANGELOG.md`, and merge the
change into `main` through a pull request. GitHub Actions builds and attests the DLL, and the
VIper marketplace publishes it after its checks. See
[docs/mod-repos.md](https://github.com/viper-community/viper/blob/main/docs/mod-repos.md).

Don't edit `.github/` or `CODEOWNERS`: they come from the VIper template.

## License

GPL-3.0-or-later. See `LICENSE`.

## Credits

- **NymphOoManiac | Matthias** (`@nymphoomaniac`, [Discord](https://discord.com/users/389491576524767233)) — original mod request & playtesting
