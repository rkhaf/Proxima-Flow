extends nodeScene
class_name comparisonNode

var dataHolded:String="null"

var colorInt:=Color8(218,144,0)
var colorFloat:=Color8(76,191,0)
var colorFloInt:=Color8(179,165,0)

var compareType:OptionButton
var labelInFlow:Label

var b:SpinBox
var a:SpinBox

var aFixed:LineEdit
var bFixed:LineEdit

var valueA:float=0
var valueB:float=0

func _ready() -> void:
	compareType=$HBoxContainer3/compareType as OptionButton
	labelInFlow=$HBoxContainer3/labelInFlow as Label
	a=$HBoxContainer/a as SpinBox
	b=$HBoxContainer2/b as SpinBox
	aFixed=$HBoxContainer/aFixed as LineEdit
	bFixed=$HBoxContainer2/bFixed as LineEdit
	_changeType(true,0,RecognizedNodes.enumBasicDataType.Integer)
	_changeType(true,1,RecognizedNodes.enumBasicDataType.Integer)
	_refresh()


func _return()->Variant:
	return false
	
func _input(_event: InputEvent) -> void:
	pass
	
func _refresh()->void:
	if _getNodeInput(0):
		_lockSlot(true,aFixed,a,"a",_getNodeInput(0)._return())
	else:
		if valueA!=a.value:valueA=a.value
		_lockSlot(false,aFixed,a,"a",valueA)
	
	if _getNodeInput(1):
		_lockSlot(true,bFixed,b,"b",_getNodeInput(1)._return())
	else:
		if valueB!=b.value:valueB=b.value
		_lockSlot(false,bFixed,b,"b",valueB)
	#if compareType.selected==0:_changeType(false,0,RecognizedNodes.enumBasicDataType.Integer)
	#else:_changeType(false,0,RecognizedNodes.enumBasicDataType.Float)

func _lockSlot(lock:bool,lineedit:LineEdit,spinbox:SpinBox,variableAB:String,value:float)->void:
	match lock:
		true:
			lineedit.show()
			spinbox.hide()
		false:
			lineedit.hide()
			spinbox.show()
	match variableAB:
		"a":valueA=value
		"b":valueB=value
	pass

func _changeType(leftSide:bool,port:int,type:RecognizedNodes.enumBasicDataType)->void:
	##bwt ngeganti warna sma type slot
	if leftSide:
		self.set_slot_type_left(port+2,type)
		self.set_slot_color_left(port+2,RecognizedNodes.dictColorSlot.get(type))
	else:
		self.set_slot_type_right(port+2,type)
		self.set_slot_color_right(port+2,RecognizedNodes.dictColorSlot.get(type))
	#print(str(leftSide)," - ",str(port)," - ",str(self.get_input_port_type(port)," - ",str(self.get_input_port_color(port))))

func _newConnectionsAdded(_from_port:int,_to_port:int) -> void:
	#print("comparison: ",str(self)," - ",str(from_port)," - ",str(to_port))
	_refresh()
	pass # Replace with function body.

func _newConnectionsDisconnected(_from_port:int,_to_port:int)->void:
	#print("comparison: ",str(self)," - ",str(_to_port))
	match _to_port:
		0:valueA=a.value
		1:valueB=b.value
	_refresh()
	pass

func _on_a_value_changed(value: float) -> void:
	valueA=value
	_refresh()
	pass # Replace with function body.

func _on_b_value_changed(value: float) -> void:
	valueB=value
	_refresh()
	pass # Replace with function body.

func _on_dragged(_from: Vector2, _to: Vector2) -> void:
	_refresh()
	pass # Replace with function body.


func _disconnectCable(node:comparisonNode,port:int)->void:
	#print("diskonek")
	#workspace._on_graph_edit_disconnection_request(node.name,port,workspace._getGraphNodeByPort(node,port),2)
	graphEdit.disconnect_node(workspace._getGraphNodeByPort(true,node,port),workspace._getPortsByNodeConnection(node.name,port,true),node.name,port)
	#print(str(workspace._getGraphNodeByPort(node,port)))
	#workspace._getPortsByNodeConnection(self.name,0,true)
	pass

func _on_compare_type_item_selected(_index: int) -> void:
	#print("kepilih: ",str(_index))
	match compareType.selected:
		0:
			_changeType(true,0,RecognizedNodes.enumBasicDataType.Integer)
			_changeType(true,1,RecognizedNodes.enumBasicDataType.Integer)
			a.step=1
			b.step=1
		1:
			_changeType(true,0,RecognizedNodes.enumBasicDataType.Float)
			_changeType(true,1,RecognizedNodes.enumBasicDataType.Float)
			a.step=0.0001
			b.step=0.0001
	_disconnectCable(self,0)
	_disconnectCable(self,1)
	_refresh()
	#print("\n")
	pass
