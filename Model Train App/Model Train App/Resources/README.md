# Assets.xcassets — Setup Guide

Xcode manages this folder. You do not edit it manually.
Use the Xcode Asset Catalog editor instead.

## Recommended Color Sets to Create First

Create these in Xcode under Assets.xcassets → New Color Set.
Name them exactly as shown — they'll be referenced in AppColors.swift (Phase 4).

| Name              | Purpose                              |
|-------------------|--------------------------------------|
| AccentColor       | Primary tint / interactive elements  |
| Background        | Main screen background               |
| SecondaryBackground | Cards, grouped list backgrounds    |
| PrimaryText       | Main body text                       |
| SecondaryText     | Subtitles, captions, placeholders    |
| Separator         | Divider lines, borders               |
| Destructive       | Delete / warning actions             |
| Success           | Confirmation / completion states     |

## Recommended Image Sets

| Name              | Purpose                              |
|-------------------|--------------------------------------|
| AppIcon           | App icon (required by Xcode)         |
| LaunchImage       | Optional launch screen graphic       |

## Tips

- Always supply 1x, 2x, and 3x for image assets.
- Use "Appearances → Any, Dark" on color sets to support Dark Mode.
- Set "Render As → Template Image" on icons used with `.foregroundStyle()`.
