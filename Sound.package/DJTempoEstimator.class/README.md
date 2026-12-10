I estimate a tempo, and a beat phase, from a DJOnsetEnvelope.

I smooth the envelope slightly, autocorrelate it over the lags corresponding to minBpm..maxBpm, weight each lag by a log-normal prior centred on 120 BPM to break octave ambiguity, and take the strongest, interpolated parabolically.

I then refine that period by autocorrelating at 4, 16, 64... beats: a lag of m beats pins the period m times more finely, so the error shrinks about fourfold per step and reaches a few thousandths of a BPM on a full track. Every frame votes at every lag, so off-beat hats cannot capture the estimate the way they capture a fit through the peak nearest each predicted beat.

Phase is the first beat, in envelope frames: I fold the whole envelope at the refined period and take the bin where the beats pile up. It is not a full beat grid: I assume one constant tempo for the whole track.

I answer nil for bpm when the envelope is too short to autocorrelate.

Narrowing minBpm..maxBpm is the same lever rekordbox exposes as its BPM range preference, and it is the most effective fix for an octave error, or for a busy track read at three or five sixteenths instead of four.