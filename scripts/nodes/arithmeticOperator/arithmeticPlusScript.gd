extends comparisonNode

func _return()->Variant:
	_refresh()
	super._return()
	return int((valueA+valueB)) if compareType.selected==0 else (valueA+valueB)

func _refresh()->void:
	super._refresh()
	if compareType.selected==0:_changeType(false,0,RecognizedNodes.enumBasicDataType.Integer)
	else:_changeType(false,0,RecognizedNodes.enumBasicDataType.Float)
	labelInFlow.text="return ( {0} + {1} )".format([valueA,valueB]) if compareType.selected==1 else "return ( {0} + {1} )".format([int(valueA),int(valueB)])
	pass
