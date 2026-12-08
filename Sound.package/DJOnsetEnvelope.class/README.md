I reduce a mono sample array to an onset strength envelope: one non-negative value per hop of `hopSize` source samples, high where energy rises.

I am the input to **DJTempoEstimator**. I am Bloc-free and take a plain _Float32Array_, so I am testable headless against synthetic signals.

Method: mean square per hop, log, half-wave-rectified first difference.
The log makes me respond to relative rises, so a quiet intro and a loud drop contribute comparably. The rectification discards decays, which carry no onset information.

I answer frames size = hops - 1, since a difference needs two hops.