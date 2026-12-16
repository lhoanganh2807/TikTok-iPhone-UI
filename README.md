# TikTok-iPhone-UI

A rootless jailbreak tweak project targeting **TikTok only** on iPadOS.

## Goal
Make the **entire TikTok app** use an iPhone-style interface on iPad—not only the For You/video feed, but also Profile, Inbox, Search, and Settings where the app exposes separate iPad layouts.

## Target environment
- iPadOS 16.5.1
- Dopamine 2 / ElleKit (rootless)
- TikTok bundle ID: `com.ss.iphone.ugc.Ame`
- Package architecture: `iphoneos-arm` (arm64)

## Current status: diagnostic bootstrap
Version 0.1.0 only establishes the Theos/rootless project and a bundle filter for TikTok. It logs a diagnostic message when loaded. **It does not yet alter the UI.**

This is intentional: forcing `UIUserInterfaceIdiom`, size classes, or trait collections blindly can leave mixed layouts or break navigation. The actual implementation must be based on the exact TikTok IPA/build and its view-controller/layout classes.

## Build
The GitHub Actions workflow builds a rootless DEB and uploads it as an artifact.

## Required for the UI implementation
Provide the exact TikTok IPA currently installed, or at minimum its version and build number. The IPA lets us inspect the app's frameworks, class names, and layout logic before choosing targeted hooks.

## Install (after a successful build)
Install the generated DEB from the GitHub Actions artifact using Sileo. The diagnostic package is not the finished iPhone-layout tweak.
