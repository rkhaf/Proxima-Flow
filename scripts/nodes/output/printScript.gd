extends nodeScene

@onready var linedit=$HBoxContainer/LineEdit as LineEdit
var inputText:String=""

func _eksekusi()->void:
	if workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)):
		_blinkSlot(true,self,2,Color.YELLOW,self.get_slot_color_left(2))
		workspace.printing_module_scene._addLog(str(workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1))._return()))
		_blinkSlot(false,workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)),2,Color.YELLOW,workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)).get_slot_color_right(2))
	else:
		if inputText:
			if linedit.get_text()!=inputText:
				inputText=linedit.get_text()
			else:
				linedit.set_text(inputText)
		else:inputText=linedit.get_text()
		workspace.printing_module_scene._addLog(inputText)
	super._eksekusi()


func _refreshSlot()->void:
	if workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)):
		linedit.set_text("")
		linedit.set_placeholder("<- a")
		linedit.set_editable(false)
	else:
		if inputText:linedit.set_text(inputText)
		else:inputText=linedit.get_text()
		linedit.set_placeholder("a")
		linedit.set_editable(true)

func _newConnectionsAdded(from_port:int,to_port:int) -> void:
	_refreshSlot()
	pass

func _newConnectionsDisconnected(from_port:int,to_port:int) -> void:
	_refreshSlot()
	pass
