extends logicalOperationNode

func _return()->bool:
	_refresh()
	return (valueA and valueB)

func _refresh()->void:
	_lockSlot(true,aFixed,a,"a",_getNodeInput(0)._return()) if _getNodeInput(0) else _lockSlot(false,aFixed,a,"a",a.button_pressed)
	_lockSlot(true,bFixed,b,"b",_getNodeInput(1)._return()) if _getNodeInput(1) else _lockSlot(false,bFixed,b,"b",b.button_pressed)
	labelInFlow.text="return ( {0} and {1} )".format([valueA,valueB])
