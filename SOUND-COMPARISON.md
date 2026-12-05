# pharo-sound vs Phausto vs Phuck

A comparison of the legacy Squeak `Sound` package in this repository with
[Phausto](https://github.com/lucretiomsp/phausto) and
[Phuck](https://github.com/lucretiomsp/Phuck), written to decide what to keep
in pharo-sound.

## 1. How the Sound package is implemented

`Sound` is Squeak's sound system from about 1998–2003, mostly by John Maloney
and Dan Ingalls, ported to Pharo. Package sizes:

- **Sound**: 44 classes
- **SoundMorphicUserInterface**: 23 classes
- **PortMidiDemo**: 32 classes. Newer uFFI MIDI work with a separate design.

> **Note:** in the Pharo 14 image, `Sound` makes no sound. The only output
> driver loaded is `NullSoundDriver`, so `play` mixes the samples and then
> throws them away. None of the C plugins it was written for (`FFTPlugin`,
> `SoundGenerationPlugin`, `SoundCodecPrims`, `ADPCMCodecPlugin`, `SoundPlugin`)
> showed up in the VM's module list, so everything runs on the slower Smalltalk
> fallback code.

### 1.1 Output: Player → Driver → Sink

```
AbstractSound>>play
  → SoundPlayer class>>playSound:         (class-side singleton facade)
  → SoundDriver current mainSoundSink     (picks a SoundDriver subclass; only NullSoundDriver exists)
  → SoundSink>>resumePlaying:quickStart:  (adds the sound to activeSounds)
```

`SoundSink>>mixingProcessLoop` is a Pharo `Process` that loops forever and
paces itself with `Delay`. On each pass it:

1. clears a `SoundBuffer`
2. asks every active sound to `playSampleCount:into:startingAt:`
3. normalises the result by the master volume
4. sends it on with `doEnqueueAudioBuffer:count:`, which is where a real driver
   would hand the buffer to the OS

`BaseSoundSystem` holds the global settings. `SoundRecorder` and
`SoundInputStream` handle input through primitives in the old `SoundPlugin`.

### 1.2 Sample format: `SoundBuffer`

A variable-layout array of **16-bit integers**, with stereo samples interleaved
L R L R. Everything is fixed-point:

- volumes run from 0 to `ScaleFactor`
- clipping is done by hand at ±32767

### 1.3 Synthesis: the `AbstractSound` tree (pull model)

Each sound implements
`mixSampleCount:into:startingAt:leftVol:rightVol:`, which adds its samples into
the shared buffer. `playSampleCount:…` cuts the work into blocks at the control
rate and calls `doControl` between blocks, which is how envelopes get updated.

- **Generators:**
  - `FMSound` (wavetable + FM), with the presets `FMBassoonSound`,
    `FMClarinetSound` and `BusySignal`
  - `PluckedSound` (Karplus-Strong)
  - `SampledSound`, `LoopedSampledSound`, `SampledInstrument`
  - `StreamingMonoSound`
  - `RestSound`
- **Combinators:** `MixedSound`, `SequentialSound`, `QueueSound`,
  `RepeatingSound`, `ReverbSound`
- **Envelopes:** `Envelope`, `VolumeEnvelope`, `PitchEnvelope`, `RandomEnvelope`
- Hot loops are written in Slang. Each one starts with a
  `<primitive: ... module: 'SoundGenerationPlugin'>` line, and the Smalltalk
  body below it only runs if the primitive fails.
- About 55 class-side methods on `AbstractSound` are demos or sound-library
  helpers (`bachFugue`, `majorScale`, `dial:`, `coffeeCupClink`, …).

### 1.4 Codecs and files

- **Codecs:** `SoundCodec` with `ADPCMCodec`, `GSMCodec`, `MuLawCodec` and
  `WaveletCodec` (which uses `FWT`, a wavelet transform). `CompressedSoundData`
  wraps their output. All of them expect C plugins.
- **Files:** `AIFFFileReader`,
  `SampledSound class>>fromWaveFileNamed:` (a minimal WAV reader),
  `SunAudioFileWriter` (.au) and `SoundBuffer>>saveAsAIFFFileSamplingRate:on:`.

### 1.5 Analysis: `FFT`

A classic in-place radix-2 Cooley–Tukey FFT on `Float32Array`
(`realData` and `imagData`). It has:

- a precomputed sine table and bit-reversal permutation table
- a Hamming or triangular window
- `transformForward:` for forward and inverse transforms
- `transformDataFrom:startingAt:`, which returns magnitudes for the lower half
  of the spectrum

**Check:** a 1024-point FFT of a sine wave at bin 64 peaks at index 65, which is
correct (1-based). It takes about 8 ms in pure Smalltalk.

**Limits:**
- sizes must be a power of 2
- 32-bit floats only
- the API changes internal state instead of returning a result
- it returns magnitudes only

**Used by:** `SpectrumAnalyzerMorph`, `SonogramMorph`,
`SampledSound>>sonogramMorph:…`, `LoopedSampledSound>>fftWindowSize:startingAt:`.

### 1.6 SoundMorphicUserInterface

Squeak-era widgets: `EnvelopeEditorMorph`, `PianoKeyboardMorph` and
`MIDIPianoKeyboardMorph`, `ScorePlayerMorph`, `PianoRollScoreMorph`,
`SpectrumAnalyzerMorph`, `RecordingControlsMorph`, `CodecDemoMorph`, … Several
of them can't work because the Squeak `ScorePlayer` and `MIDISynth` classes were
never ported. PortMidiDemo uses only `MIDIPianoKeyboardMorph`.

## 2. The core difference

- **pharo-sound** does the DSP in Smalltalk, or in C plugins that are missing,
  and pushes samples through a driver layer that has no real driver.
- **Phausto** and **Phuck** use Pharo as the language you write in, and a
  native engine does the audio. Pharo builds a description of the sound, hands
  it to C over uFFI, and never handles individual samples in real time.

That second approach is the right one: Pharo's garbage collector and process
scheduler can't be trusted with an audio callback. Phuck's `phuck.h` states the
rule directly: *"nothing ever calls back into Pharo … keeps the audio thread
away from the image."*

## 3. Side-by-side comparison

| | **pharo-sound (Sound)** | **Phausto** | **Phuck** |
|---|---|---|---|
| Origin | Squeak, about 1998–2003 | Active (about 1750 commits) | Newer (about 110 commits) |
| Engine | Smalltalk mixing loop plus missing C plugins | **libfaust** (Faust compiler, LLVM JIT), bundled per platform | **libchuck** inside a C shim `libphuck` (`phuck.cpp`, ~220 lines) |
| Who runs the audio thread | A Pharo `Process` with a `Delay` (`SoundSink>>mixingProcessLoop`) | Native: `PhaustoDynamicEngine`, platform renderer, buffer size and sample rate set at init | Native: RtAudio in libphuck (`phuck_audio_start`), or Pharo drives it block by block (`phuck_run`) |
| Actual sound output | **None** (only `NullSoundDriver`) | Yes | Yes |
| Sample format | 16-bit integers, fixed-point, clipping by hand | Float (Faust) | Float (ChucK) |
| How you describe sound | `AbstractSound` subclasses that write into a buffer | Unit-generator objects (94 direct `UnitGenerator` subclasses, plus filters, physical models, effects…). `=>` and `+` combine them, `asBox` feeds the **Faust Box API** (`BoxAPI`, 59 FFI calls) and `asDsp` creates a `DSP`. Raw Faust strings also work (`DSP create:`). | PhuckLang: `Ck*` objects (`CkSinOsc`, `CkLPF`, `CkADSR`, `CkChugen`, `CkShred`…) joined with `=>`. `asPhuck` **generates ChucK source**, compiled by `PhuckVM run:`. Raw ChucK strings also work. |
| Live control | Envelopes inside the mixing loop | Faust UI parameters (`sliderFor:`, parameter store, announcer) | ChucK globals (`setValue:parameter:`, `CkSlider`), events sent to ChucK, polled event counters coming back, async getters |
| Sequencing / time | `SequentialSound`, `QueueSound` | Pulse-based UGens (`Pulsen`, LFOs) inside the graph | Sample-accurate ChucK time: `ckEvery:`, `CkShred loop:` |
| Instruments / samples | FM presets, `SampledInstrument` | Large Faust library (physical models, modal percussion, formant, Casio CZ…), `PhTX81Z` FM synth, `TurboSamples` | `Turbo*` voices (Acid, FM2Op, Kick99, Reese…), `ZdSampler`, `ZdLoopPlayer` |
| WAV reading | `SampledSound class>>fromWaveFileNamed:`, `AIFFFileReader` | `PhWavReader` (package `PhAudioWavReader`) | ChucK `SndBuf` (`CkSndBuf`) |
| FFT / analysis | **`FFT` class** (pure Smalltalk, ~8 ms / 1024 points) | Done in Faust (`analyzers.lib`, e.g. `Fft_Spectral_Level_demo`) | Done in ChucK. Waveforms read back with `PhuckVM>>scopeInto:` |
| Export | AIFF / .au writers | JUCE, Bela, Cmajor exporters | — |
| MIDI | — (PortMidiDemo next to it) | `isMIDI` on `DSP`, MIDI-aware UIs | — |
| Tests | None in Sound | 58 test classes | 7 test classes |
| Uses old Sound classes? | — | **No** (the one "FFT" match is Faust's analyzer) | **No** |

## 4. What this means for pharo-sound

1. **Nothing in Phausto or Phuck depends on the Sound package.** It can be
   removed, or cut down to almost nothing, without breaking either one.
2. **Everything Sound offers is already done better by a native engine:**
   - synthesis (`AbstractSound` and its subclasses)
   - mixing and output (`SoundPlayer`, `SoundDriver`, `SoundSink`)
   - envelopes, reverb, sequencing
   - the codecs
   - the Morphic UIs
3. **`FFT` is the only part with real value of its own.** It fills a gap that
   neither engine covers: **analysis in Pharo, not in real time**. For example:
   - spectra of a `PhuckVM>>scopeInto:` buffer
   - spectra of a WAV loaded with `PhWavReader`
   - spectra for a Bloc or Roassal visualisation

   It is worth moving into its own small package (e.g. `PhFFT`) with a
   functional API (`FFT forward: aFloatArray` → complex or magnitude arrays),
   maybe in Float64, so that both Phausto and Phuck can depend on it.
4. **WAV reading is duplicated:** keep `PhWavReader` and drop
   `SampledSound class>>fromWaveFileNamed:` and `AIFFFileReader`.
5. **PortMidiDemo** is modern uFFI work and worth keeping. Its one tie to the
   old code is `MIDIPianoKeyboardMorph`, which needs a small replacement widget.

## 5. Keep / remove summary

| Verdict | What |
|---|---|
| **Keep** | `FFT` (extract into its own package and modernise the API); `PortMidiDemo` |
| **Maybe salvage** | `Envelope` and subclasses (small and self-contained); `PluckedSound` and `FMSound` as reference algorithms only; `MIDIPianoKeyboardMorph` until it is replaced |
| **Remove** | Output path (`SoundPlayer`, `SoundDriver`, `SoundSink`, `SoundSource`, `BaseSoundSystem`, `SoundRecorder`, `SoundInputStream`, `Null*`); codecs, `CompressedSoundData` and `FWT`; `SunAudioFileWriter`, `AIFFFileReader`; the `SoundBuffer` 16-bit model; the `AbstractSound` hierarchy and its demo/library methods; nearly all of SoundMorphicUserInterface |

## 6. Suggested direction

Make **pharo-sound** contain only:

- `PortMidiDemo` (MIDI over uFFI)
- an extracted `FFT` package

Then delete `Sound` and `SoundMorphicUserInterface`, rewriting the piano-keyboard
morph first so PortMidiDemo keeps working.
