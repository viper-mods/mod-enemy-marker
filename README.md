# Enemy, Cop & Gang Radar Marker

Scan and mark all hostile enemies, cops/SWAT/LEO, gang members, mission enemies, and guard/attack dogs (K9) within 25m–150m with color-coded minimap blips AND universal 3D-projected Scaleform overhead markers (works on Darner, LARP & VIctory — visible through cover and in Focus!). Includes hostile squad/vehicle propagation, 200ms rescans, and Block Close Spawns anti-ambush blocker (Off / Despawn / Auto-Neutralize, 15m–75m radius) to stop surprise pop-in reinforcements after blowing gang safes. v0.2.3 fixes an edge case where shooting a newly-seen ped could trigger ambush despawn (now tracks initial health and permanently exempts any damaged/shot ped + protects all live peds within 150m from known_peds eviction). The HUD movie is built from `movie/` (see `movie/build.sh`).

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
