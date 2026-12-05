I am the abstract base for all audio format readers.

I define the interface that every concrete format (AIFF, WAV, MP3) must implement:
- fileExtensions — the file extensions this format handles
- formatName     — human-readable name e.g. ''AIFF''
- readInfoFrom:  — parse a file and return a DJAudioFileInfo

I also provide canHandleFile: as a concrete method that checks the file extension
against fileExtensions — subclasses do not need to override it.

Inspired by JUCE''s AudioFormat class.