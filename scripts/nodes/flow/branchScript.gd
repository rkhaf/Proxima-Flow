extends nodeScene

@onready var labelInFlow:= $labelInFlow as Label 
@onready var checkButton:= $HBoxContainer/CheckButton as CheckButton 
@onready var lineEdit:= $HBoxContainer/LineEdit as LineEdit 

var executeNode:Array[nodeScene]=[null,null]
var value:bool=false

func _eksekusi()->void:
	
	if workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)):
		value=workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1))._return()
	else:
		value=checkButton.button_pressed
	if value:
		#print("val")
		_blinkSlot(false,self,2,Color.GREEN)
		if executeNode[0]:
			executeNode[0].set_slot_color_left(0,Color.GREEN)
			executeNode[0]._eksekusi()
			await get_tree().create_timer(0.1).timeout
			executeNode[0].set_slot_color_left(0,defSlotColor)
	else:
		#print("val2")
		_blinkSlot(false,self,3,Color.GREEN)
		if executeNode[1]:
			executeNode[1].set_slot_color_left(0,Color.GREEN)
			executeNode[1]._eksekusi()
			await get_tree().create_timer(0.1).timeout
			executeNode[1].set_slot_color_left(0,defSlotColor)

func _refreshSlot()->void:
	if !workspace._getGraphNode(workspace._getGraphNodeByPort(false,self,0)):executeNode[0]=null
	if !workspace._getGraphNode(workspace._getGraphNodeByPort(false,self,1)):executeNode[1]=null
	if workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)):

		checkButton.hide()
		lineEdit.show()
		labelInFlow.text="if ( {0} ):".format([workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1))._return()])
	else:

		checkButton.show()
		lineEdit.hide()
		labelInFlow.text="if ( {0} ):".format([checkButton.button_pressed])
	pass

func _newConnectionsAdded(_from_port:int,_to_port:int) -> void:
	executeNode[_from_port]=workspace._getGraphNode(workspace._getGraphNodeByPort(false,self,_from_port))
	print("cnnct")
	_refreshSlot()
	pass

func _newConnectionsDisconnected(_from_port:int,_to_port:int) -> void:
	executeNode[_from_port]=null
	print("dscnt")
	_refreshSlot()
	pass


func _on_check_button_pressed() -> void:
	_refreshSlot()
	pass # Replace with function body.

#func _physics_process(delta: float) -> void:
	#if workspace._getGraphNode(workspace._getGraphNodeByPort(false,self,0)):
		#$Label.text=str(workspace._getGraphNode(workspace._getGraphNodeByPort(false,self,0)))
	#else:$Label.text="null"
