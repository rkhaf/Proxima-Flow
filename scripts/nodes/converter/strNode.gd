extends convertor

func _return()->String:
	_refreshSlot()
	super._return()
	if workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,0)):
		#print("strNode1: returning...")
		return str(workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,0))._return())
	return ""

#@onready var linedit:=$HBoxContainer/intInp as LineEdit
#@onready var label_in_flow: = $HBoxContainer2/labelInFlow as Label

#@onready var option_button:= $HBoxContainer2/OptionButton as OptionButton

#var varName:String=""
