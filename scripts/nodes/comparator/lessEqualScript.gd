extends comparisonNode

func _return()->bool:
	_refresh()
	super._return()
	return (valueA<=valueB)

func _refresh()->void:
	super._refresh()
	#_lockSlot(true,aFixed,a,"a",_getNodeInput(0)._return()) if _getNodeInput(0) else _lockSlot(false,aFixed,a,"a",valueA)
	#_lockSlot(true,bFixed,b,"b",_getNodeInput(1)._return()) if _getNodeInput(1) else _lockSlot(false,bFixed,b,"b",valueB)
	labelInFlow.text="return ( {0} <= {1} )".format([valueA,valueB]) if compareType.selected==1 else "return ( {0} <= {1} )".format([int(valueA),int(valueB)])
	pass
