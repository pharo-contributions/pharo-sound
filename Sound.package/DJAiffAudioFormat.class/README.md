AIFF binary layout:
- `FORM` header (big-endian throughout)
- `COMM` chunk — channels, sample frames, bit depth, 80-bit sample rate
- Text chunks: `NAME` → title, `AUTH` → artist, `ANNO` → comment