extends nodeScene

@onready var label=$labelInFlow as Label
var inputText:String=""
var dataGridInput:Array
var r1:int=1
var operatorMin:bool=true
var constanta:int=1
var r2:int=2

func _eksekusi()->void:
	if workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)):
		_blinkSlot(true,self,2,Color.YELLOW,self.get_slot_color_left(2))
		dataGridInput=workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1))._return()

		
		_blinkSlot(false,workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)),2,Color.YELLOW,workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)).get_slot_color_right(2))

	super._eksekusi()

func _refreshSlot()->void:
	if workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)):
		dataGridInput=workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1))._return()

func _newConnectionsAdded(from_port:int,to_port:int) -> void:
	_refreshSlot()
	pass

func _newConnectionsDisconnected(from_port:int,to_port:int) -> void:
	_refreshSlot()
	pass


func _on_r_1_value_changed(value: float) -> void:
	r1=value
	print("hei")
	pass # Replace with function body.


func _on_operator_toggled(toggled_on: bool) -> void:
	print(toggled_on)
	pass # Replace with function body.


func _on_c_value_changed(value: float) -> void:
	pass # Replace with function body.


func _on_r_2_value_changed(value: float) -> void:
	print("value")
	pass # Replace with function body.


func _on_operator_pressed() -> void:
	pass # Replace with function body.
