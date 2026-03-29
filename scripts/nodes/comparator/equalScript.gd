extends comparisonNode

func _return()->bool:
	_refresh()
	super._return()
	#print(str(valueAStr))
	#print(str(valueBStr))
	return (str(valueAStr)==str(valueBStr))

func _ready() -> void:
	super._ready()
	aStr=$HBoxContainer/aStr
	bStr=$HBoxContainer2/bStr
	pass

func _refresh()->void:
	super._refresh()
	#_lockSlot(true,aFixed,a,"a",_getNodeInput(0)._return()) if _getNodeInput(0) else _lockSlot(false,aFixed,a,"a",valueA)
	#_lockSlot(true,bFixed,b,"b",_getNodeInput(1)._return()) if _getNodeInput(1) else _lockSlot(false,bFixed,b,"b",valueB)
	match compareType.selected:
		0:labelInFlow.text="return ( {0} == {1} )".format([int(valueA),int(valueB)])
		1:labelInFlow.text="return ( {0} == {1} )".format([float(valueA),float(valueB)])
		2:labelInFlow.text="return ( {0} == {1} )".format([str(valueAStr),str(valueBStr)])
	#labelInFlow.text="return ( {0} == {1} )".format([valueA,valueB]) if compareType.selected==1 else "return ( {0} == {1} )".format([int(valueA),int(valueB)])
	pass


func _on_line_edit_text_changed(new_text: String) -> void:
	valueAStr=aStr.text
	pass # Replace with function body.


func _on_b_str_text_changed(new_text: String) -> void:
	valueBStr=bStr.text
	pass # Replace with function body.
