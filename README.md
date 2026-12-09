# UIKit + QuartzCore 60Hz (Dopamine / rootless)

Target: iPhone 7 (arm64), iOS 15.8.8, Dopamine rootless.

## What it does
- Makes `CADisplayLink` request 60 FPS when created.
- Overrides later `preferredFramesPerSecond` changes to 60.
- Reapplies the request when the display link is added to a run loop.

## Important limitation
iPhone 7 already has a 60 Hz display. This tweak cannot raise the panel's physical refresh rate,
force every app to render at 60 FPS, or prevent frame drops caused by CPU/GPU load, thermal
throttling, battery state, or app-specific frame pacing. It only controls the public
`CADisplayLink` preference.

## Build
This is a Theos rootless project. The GitHub Actions workflow needs a valid Theos setup action.
For a local Theos installation:

```sh
export THEOS_PACKAGE_SCHEME=rootless
make package
```

The resulting `.deb` will be in `packages/`.
Install the package with your Dopamine-compatible package manager.
