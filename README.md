# ThePacer

Dedicated to every machine that ever made sound dance across a room. Seven panning machines, each modelled on *how* a
piece of history moved sound, not just a pan pot with a different LFO. VST3 and standalone (JUCE 8.0.12), by Umberfield.

| Machine | After | What it does |
|---|---|---|
| **Rotation Table '58** | the rotating loudspeaker table of the late-50s electronic studios | A directional speaker turns between two microphones. There is no pan pot: the level follows the beam (**BEAM**), the cone sits off the axis, so its distance to each mic changes and you get real Doppler (**DOPPLER**, up to ~50 cents at 2 Hz), and each mic hears it darker as it turns away. |
| **Space Desk '51** | the first gesture-controlled spatialiser (a performer's hand moving through induction coils) | Every cycle the "hand" heads somewhere new, carried by an arm's inertia (**INERTIA**) with a little tremor (**TREMOR**). Moves front/back as well as left/right. |
| **Quad Joystick '67** | the joystick quad panners of late-60s concert rigs | Circle, figure 8, square or swing paths around four speakers, folded to stereo. Sound behind you is quieter and darker (**REAR CUE**). |
| **Pedal Pan '76** | 70s auto-pan / phaser stompboxes | A ramp wave on the left output and a triangle on the right, with a 4-stage phaser in front (**PHASER** amount, **FEEDBACK**). |
| **Opto Pan** | lamp-and-photocell panners | The LFO lights a lamp facing two photocells: quick to light, slow to die, slower to let go. **LAMP** goes from fast LED to lazy bulb, **MEMORY** is the cell's hangover. |
| **VCA Pan '72** | modular synth panning | An LFO and its inverse into two VCAs: sine, triangle, square, saw up/down, sample & hold, smooth random, with **SLEW**. |
| **Trigger Pan '81** | early-80s triggered rack panners | Hits over **THRESHOLD** are counted; after **COUNTER** (1–8) hits the sound glides to the other side over **SWEEP** (0.25–20 s) and **CLAMP** holds it there. With clamp off, an LFO pans and your playing **PUSH**es it. **SYMMETRY** makes left-to-right and right-to-left glide at different speeds. |

Shared controls: **SPEED** (0.02–20 Hz) or **SYNC** to host tempo and bar position (4 bars … 1/32, dotted, triplet),
**DEPTH**, **SYMMETRY** (unequal halves of the cycle), **OFFSET** (where the motion is centred), **DANCE** (louder playing moves
up to 4× faster), **RETRIGGER** (each hit restarts the cycle), **REVERSE**, **PAN LAW** (−3 / −4.5 / −6 dB),
**INPUT** (mono sum, stereo balance, stereo rotate), **MIX**, **OUTPUT**, **BYPASS** (click-free). The display shows the room
from above, with the listener in the middle and the sound and its trail moving around them. In the rotation table you see
the table turning and its beam. 19 presets.

Mono or stereo in, stereo out. No latency. Plugin code `TPcr`.

## Presets
The bar at the top of the window lists the factory presets and **Your presets**. **<** and **>** step through them. **Save** asks for
a name and stores all the current settings in `Documents / Umberfield Presets / ThePacer` (a small `.ufxpreset` file, safe to copy to another
computer); **Delete** moves one of your presets to the trash, and **Open the presets folder** shows them. The same presets appear in
the ThePacer built into The Workshop.

## Build

```
cmake -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release --parallel
ctest --test-dir build -C Release --output-on-failure
```

GitHub Actions (`.github/workflows/build.yml`) builds Windows, macOS and Linux and makes the Windows installer
(`installer/ThePacer.iss`, VST3 to Common Files\VST3, standalone to Program Files).

## Tests (`tests/DspTest.cpp`, JUCE-free)

Pan laws exact (+3.01 / +4.52 / +6.02 dB hard side, unity centre). VCA direction (83:1 at the extremes). Tempo lock
(position matches the beat). Rotation table Doppler: 0.6 cents with the cone on the axis, 52 cents off it at 2 Hz.
Opto asymmetry: 39 ms up against 461 ms down. Trigger counter: stays after 1 hit, flips after 2. Space-desk motion is
smooth and in range. Mix 0 is bit-exact dry. Random settings on every machine and every input mode stay finite and bounded.

Independent design. The machine names describe eras and techniques. No other maker's product names or branding are used.

## Installing (Windows, Mac and Linux)

Every push builds all three on GitHub. Open the run under **Actions** and download from its artifacts:

- **ThePacer-Windows** (from *Build*): run `ThePacer-Setup.exe`. The VST3 goes to `C:\Program Files\Common Files\VST3\Umberfield Audio`, the app to
  `C:\Program Files\Umberfield Audio`, with a Desktop shortcut if you want one.
  A copy from before the Umberfield Audio folder is removed. The bare VST3 is in the download too.
- **ThePacer-Mac** (from *Build Mac*): open `ThePacer-Mac.pkg`, for Intel and Apple Silicon, macOS 11 or later. It installs the VST3, the Audio
  Unit (Logic, GarageBand), and the app in *Applications / Umberfield Audio* with a Desktop shortcut if you want one. It is not signed with an Apple developer account, so the first time macOS
  blocks it: open *System Settings > Privacy & Security* and click *Open Anyway*.
- **ThePacer-Linux** (from *Build*): unpack `ThePacer-Linux.tar.gz` and run `./install.sh`. The VST3 goes to `~/.vst3/Umberfield Audio`, the app to
  the applications menu, with a Desktop shortcut if you want one.
  `./install.sh --uninstall` removes it. Built on Ubuntu 24.04 (needs glibc 2.39 or later).

## Bookends

The strip along the bottom puts the two amplifiers of Umberto's hand-built pedal around the whole plugin: a MOSFET booster with a
fixed 5k resistor in front and a Fetzer Valve JFET stage behind, with a volume knob ahead of the JFET. It is off by default and then a plain wire, so songs
saved before it sound the same. **Volume** at 0 dB is as loud as without Bookends; higher is louder and warmer. Switched on, the
two stages add about one sample of delay (0.02 ms), which is not reported to the host. Factory presets leave the strip as it is.
