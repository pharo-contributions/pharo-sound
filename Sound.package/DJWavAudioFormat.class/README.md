I read WAV (RIFF) files and return a DJAudioFileInfo.
 
 WAV binary layout (little-endian throughout):
   RIFF : container header
   fmt : audioFormat(LE16), channels(LE16), sampleRate(LE32), byteRate(LE32), blockAlign(LE16), bitsPerSample(LE16)
   LIST/INFO : optional metadata: INAM (title), IART (artist)
   data : audio samples; size used to compute lengthInSamples
 
 Inspired by JUCE's WavAudioFormat.