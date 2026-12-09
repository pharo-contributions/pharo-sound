initialization
connectPresenters

	inputList whenSelectedItemChangedDo: [ :device | monitor selectInput: device ].
	monitor whenEntryAddedDo: [ :announcement | self refreshMessages ] for: self.
	monitor selectInput: inputList selectedItem