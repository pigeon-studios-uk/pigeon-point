# Changelog

All notable changes to Pigeon Point are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html):

- **Major** versions can need changes to your configuration or other resources. Read the **Upgrade notes**.
- **Minor** versions add features without breaking existing setups.
- **Patch** versions fix bugs only.

## [Unreleased]

## [1.0.0] - 2026-11-08

First release.

### Highlights

- Point on B where the camera looks
- GTA Online's own pointing animation, synced for everyone
- Toggle or hold
- Shares B with a seatbelt key
- 23 languages

### Added

- Pointing with one key (B by default, which players can change in GTA's key bindings) or `/point`, with GTA Online's `task_mp_pointing` move network.
- The arm following the camera's pitch and heading, in third and first person, and lowering when something is in the way.
- `Config.Mode`: `'toggle'` or `'hold'`.
- The weapon put away while pointing, and stopping in vehicles, water, falls, climbs, ragdolls, death or another animation.
- `IsPointing` and `Stop` client exports.
- Key binding name in 23 languages, following ox_lib's language with `Config.Locale = 'auto'`.
- Update checker from the Pigeon Studios version registry.

[Unreleased]: https://github.com/pigeon-studios-uk/pigeon-point/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/pigeon-studios-uk/pigeon-point/releases/tag/v1.0.0
