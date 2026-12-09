layout
defaultLayout

	^ SpBoxLayout newTopToBottom
		  spacing: 5;
		  add: (SpBoxLayout newLeftToRight
				   spacing: 5;
				   add: inputLabel expand: false;
				   add: inputList;
				   yourself)
		  expand: false;
		  add: keyboard height: 110;
		  add: messageList;
		  yourself