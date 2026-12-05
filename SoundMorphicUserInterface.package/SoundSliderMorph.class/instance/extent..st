geometry
extent: aPoint
	"Old SimpleSliderMorph clients ask for very thin sliders (e.g. 100@2); keep the thumb usable."

	super extent: aPoint x @ (aPoint y max: 12)