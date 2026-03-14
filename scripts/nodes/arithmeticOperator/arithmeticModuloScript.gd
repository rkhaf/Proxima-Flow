extends comparisonNode

func _return()->Variant:
	_refresh()
	return (int(valueA)%int(valueB)) if compareType.selected==0 else (fmod(valueA,valueB))

func _refresh()->void:
	super._refresh()
	if compareType.selected==0:_changeType(false,0,RecognizedNodes.enumBasicDataType.Integer)
	else:_changeType(false,0,RecognizedNodes.enumBasicDataType.Float)
	labelInFlow.text="return ( {0} % {1} )".format([valueA,valueB]) if compareType.selected==RecognizedNodes.enumBasicDataType.Integer else "return ( {0} / {1} )".format([int(valueA),int(valueB)])
	pass
