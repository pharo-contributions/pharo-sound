# pharo-sound

**MIDI, audio file reading and tempo detection for Pharo.**

pharo-sound is a small Pharo library for working with music and audio data. It
gives you:

- **MIDI**: a modern API for MIDI input and output, built on
  [PortMidi](https://github.com/PortMidi/portmidi)
- **Audio file readers**: WAV and AIFF headers, metadata and samples
- **Tempo detection**: estimates the BPM and the beat phase of a track

It targets **Pharo 14**. To synthesise and process sound, use the libraries
listed under [Related projects](#related-projects). For graphical tools, see
CoypuIDE (built with Bloc).

## Installation

```smalltalk
Metacello new
	baseline: 'PharoSound';
	repository: 'github://lucretiomsp/pharo-sound:main';
	load.
```

To load only one part, use a group: `load: #( 'Core' )` for audio files and
tempo, or `load: #( 'MIDI' )`.

For MIDI you also need the PortMidi C library on your system:

- **macOS:** `brew install portmidi`
- **Linux:** `apt install libportmidi-dev`
- **Windows:** put `portmidi.dll` where the VM can find it

## MIDI

The design is inspired by the MIDI classes in [JUCE](https://juce.com). It is
split into two packages:

- **`MIDI-Core`**: does not depend on any platform. Every MIDI message is its
  own class (`MIDINoteOn`, `MIDIControlChange`, `MIDIPitchBend`, `MIDISysEx`,
  `MIDIClock`, …). `MIDIStreamParser` turns raw bytes into these messages, and
  `MIDIMessageHandler` and `MIDIMessageVisitor` let you react to each kind of
  message.
- **`MIDI-PortMidi`**: the uFFI backend. It provides devices, input and output
  ports, virtual ports, scheduled sending, input filters and errors you can
  catch.

```smalltalk
"List the devices"
MIDIDeviceInfo all.

"Send a note"
out := MIDIOutput named: 'IAC Driver Bus 1'.
out send: (MIDINoteOn key: 60 velocity: 100 channel: 1).
out send: (MIDINoteOff key: 60 channel: 1).

"Create a virtual port that other apps can connect to (macOS, Linux)"
synth := MIDIOutput createVirtual: 'Pharo'.

"Receive messages"
in := MIDIInput default.
in whenMessageDo: (MIDIMessageHandler new
	on: MIDINoteOn do: [ :note | note noteName traceCr ];
	on: MIDIControlChange do: [ :cc | cc value traceCr ];
	yourself).
```

More documentation: [PortMidiApi.md](PortMidiApi.md), [doc/MIDI.md](doc/MIDI.md),
[doc/MIDI-Guide.md](doc/MIDI-Guide.md),
[doc/Tutorial-HandlingMidiEvents.md](doc/Tutorial-HandlingMidiEvents.md).

## Audio file readers

`DJAudioFormat` gives every audio file format the same interface. This follows
JUCE's `AudioFormat`. The available formats are:

- `DJWavAudioFormat`: WAV (RIFF), including `LIST/INFO` metadata
- `DJAiffAudioFormat`: AIFF, including `NAME`, `AUTH` and `ANNO` metadata

Reading a header gives you a `DJAudioFileInfo`. It holds the sample rate, the
number of channels, the bit depth, the length, the duration, and metadata
(title, artist…).

```smalltalk
file := '/path/to/track.wav' asFileReference.

"Detect the format from the file extension and read the header"
info := DJAudioFormat new readInfoFromFile: file.
info sampleRate. info numChannels. info bitsPerSample.
info durationInSeconds. info title. info artist.

"Read the samples, mixed down to mono, as a Float32Array in -1.0 .. 1.0"
format := DJAudioFormat new formats detect: [ :each | each canHandleFile: file ].
samples := format readSamplesFrom: file info: info.
```

## Tempo detection

Tempo detection runs offline, in two steps:

1. `DJOnsetEnvelope` turns the mono samples into an onset strength envelope.
   The envelope is high wherever the energy rises.
2. `DJTempoEstimator` autocorrelates that envelope to find the tempo. A prior
   centred on 120 BPM helps it pick the right tempo when half or double the
   tempo would also match. It then refines the period over many beats, which
   makes the BPM very precise.

```smalltalk
"From a file"
estimator := DJTempoEstimator onFile: '/path/to/track.aiff'.
estimator bpm.
estimator phaseInSeconds.    "time of the first beat"

"From samples you already have"
envelope := DJOnsetEnvelope on: samples rate: 44100.
(DJTempoEstimator on: envelope) bpm.

"Limit the search range"
(DJTempoEstimator new minBpm: 70; maxBpm: 180; computeFrom: envelope; yourself) bpm.
```

Neither class depends on a UI, so they can be tested without a window: see
`Sound-Tests`, which uses synthetic signals.

FFT-based spectral analysis is planned. The package also contains the `FFT`
and `FWT` (fast wavelet transform) classes.

## Packages

| Package | Contents |
|---|---|
| `MIDI-Core` | MIDI messages, stream parser, handlers and visitors |
| `MIDI-PortMidi` | PortMidi backend: devices, ports, session |
| `MIDI-Tests` | MIDI tests, including a loopback test |
| `Sound` | Audio file formats, onset envelope, tempo estimator, FFT/FWT |
| `Sound-Tests` | Onset and tempo tests |
| `PortMidiDemo` | Earlier uFFI MIDI work |

## Related projects

- [Phausto](https://github.com/lucretiomsp/phausto): sound synthesis and DSP
  in Pharo through Faust
- [PhucK](https://github.com/lucretiomsp/Phuck): ChucK in Pharo
- [CoypuIDE](https://github.com/pharo-graphics/CoypuIDE): Bloc-based tools for live coding music in Pharo

## History

pharo-sound started as a port of Squeak's sound system (about 1998–2003). In
2026 it was modernised:

- the old synthesis classes and the Morphic user interface were removed
- the MIDI API was rewritten
- WAV support and tempo detection were added

See [doc/2026-Modernisation.md](doc/2026-Modernisation.md) and
[SOUND-COMPARISON.md](SOUND-COMPARISON.md).

## License

MIT
