initialization
initializeWindow: aWindowPresenter

	aWindowPresenter
		title: 'Handling MIDI events';
		initialExtent: 620 @ 480;
		whenClosedDo: [ monitor close ]