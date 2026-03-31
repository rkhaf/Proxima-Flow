extends nodeScene
class_name convertor

@export var labelInFlow:Label=null
@export var lineEdit:LineEdit=null
@export var option_button:OptionButton=null

@export var type:RecognizedNodes.enumBasicDataType=RecognizedNodes.enumBasicDataType.Integer

#var inputText:String=""

func _ready() -> void:
	if option_button!=null:
		for index in range(len(RecognizedNodes.enumBasicDataTypeShort.keys())):
			if RecognizedNodes.enumBasicDataType.keys()[index]!=RecognizedNodes.enumBasicDataType.keys()[type] and RecognizedNodes.enumBasicDataType.keys()[index]!=RecognizedNodes.enumBasicDataType.keys()[0]:
				option_button.add_item(str(RecognizedNodes.enumBasicDataTypeShort.keys()[index]))
				#print(str(RecognizedNodes.enumBasicDataTypeShort.keys()[index]))
			pass

	if lineEdit!=null:
		lineEdit.set_text("")
		lineEdit.set_placeholder("<- a")
		lineEdit.set_editable(false)

	set_slot_color_left(0,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.values()[RecognizedNodes.enumBasicDataTypeShort.get(option_button.get_item_text(option_button.selected))]))
	set_slot_color_right(0,RecognizedNodes.dictColorSlot.get(type))
	set_slot_type_left(0,RecognizedNodes.enumBasicDataType.values()[RecognizedNodes.enumBasicDataTypeShort.get(option_button.get_item_text(option_button.selected))])
	set_slot_type_right(0,RecognizedNodes.enumBasicDataType.values()[type])

func _eksekusi()->void:
	if (lineEdit!=null) and (labelInFlow!=null):
		if workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,0)):
			_blinkSlot(true,self,1,Color.YELLOW,self.get_slot_color_left(1))
			#workspace.printing_module_scene._addLog(str(workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1))._return()))
			_blinkSlot(false,workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,0)),0,Color.YELLOW,workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,0)).get_slot_color_right(0))
		super._eksekusi()

func _refreshSlot()->void:
	if (lineEdit!=null) and (labelInFlow!=null):
		if workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,0)):
			if !workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,0)).get_output_port_type(workspace._getPortsByNodeConnection(self.name,0,true))==RecognizedNodes.enumBasicDataType.values()[RecognizedNodes.enumBasicDataTypeShort.get(option_button.get_item_text(option_button.selected))]:
				workspace.graph_edit.disconnect_node(workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,0)).name,workspace._getPortsByNodeConnection(self.name,0,true),self.name,0)
				labelInFlow.text="str(a)"
			if workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,0)) is variableGetNode:
				var ref:=workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,0)).selectedVariable as variablePanel
				labelInFlow.text="str("+str(ref.variableName)+")"
		else:
			labelInFlow.text="str(a)"
		

		set_slot_color_left(0,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.values()[RecognizedNodes.enumBasicDataTypeShort.get(option_button.get_item_text(option_button.selected))]))
		set_slot_color_right(0,RecognizedNodes.dictColorSlot.get(type))
		set_slot_type_left(0,RecognizedNodes.enumBasicDataType.values()[RecognizedNodes.enumBasicDataTypeShort.get(option_button.get_item_text(option_button.selected))])
		set_slot_type_right(0,RecognizedNodes.enumBasicDataType.values()[type])

func _return()->Variant:
	super._return()
	#if workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,0)):
		#_blinkSlot(true,self,0,Color.YELLOW,self.get_slot_color_left(0))
	#_blinkSlot(false,self,0,Color.YELLOW,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.values()[self.get_output_port_type(0)]))
	return null

func _newConnectionsAdded(_zZfrom_port:int,_zZto_port:int) -> void:
	_refreshSlot()
	pass

func _newConnectionsDisconnected(_zZfrom_port:int,_zZto_port:int) -> void:
	
	_refreshSlot()
	pass


func _on_option_button_item_selected(_zZindex: int) -> void:
	_refreshSlot()
