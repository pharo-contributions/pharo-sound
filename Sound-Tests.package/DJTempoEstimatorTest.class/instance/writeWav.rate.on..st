helpers
writeWav: samples rate: aRate on: aStream
	"Minimal 16-bit mono PCM WAV. The DJ generators only write sines."

	| dataSize le16 le32 |
	le16 := [ :n |
		        aStream
			        nextPut: (n bitAnd: 255);
			        nextPut: ((n bitShift: -8) bitAnd: 255) ].
	le32 := [ :n |
		        le16
			        value: (n bitAnd: 16rFFFF);
			        value: ((n bitShift: -16) bitAnd: 16rFFFF) ].
	dataSize := samples size * 2.
	aStream nextPutAll: 'RIFF' asByteArray.
	le32 value: 36 + dataSize.
	aStream nextPutAll: 'WAVEfmt ' asByteArray.
	le32 value: 16.
	le16
		value: 1;
		value: 1.
	le32
		value: aRate;
		value: aRate * 2.
	le16
		value: 2;
		value: 16.
	aStream nextPutAll: 'data' asByteArray.
	le32 value: dataSize.
	samples do: [ :each | le16 value: (((each max: -1.0) min: 1.0) * 32767) rounded ]