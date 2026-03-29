extends nodeScene

@onready var label=$labelInFlow as Label
var inputText:String=""
var dataGrid:Array
@onready var kolom:  = $Control/kolom as TextEdit
@onready var baris:  = $Control/baris as HBoxContainer
@onready var element_holder:  = $elementHolder as VBoxContainer

func _ready() -> void:
	#category="OUTPUT_NODES"
	set_slot_color_left(2,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.DataGrid))
	set_slot_type_left(2,RecognizedNodes.enumBasicDataType.DataGrid)

func _eksekusi()->void:
	if workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)):
		#_blinkSlot(true,self,2,Color.YELLOW,self.get_slot_color_left(2))
		_blinkSlot(true,self,2,Color.YELLOW,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.values()[self.get_input_port_type(2)]))
		dataGrid=workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1))._return()
		label.text=str(dataGrid.size()) + " * "+str(dataGrid[0].size())
		
		for child in element_holder.get_children():
			child.queue_free()
			
		for bariss in dataGrid:
			#var barisDuplikat=baris.duplicate()
			var barisNew=HBoxContainer.new()
			barisNew.size_flags_vertical=Control.SIZE_SHRINK_BEGIN
			element_holder.add_child(barisNew)
			for kolomm in bariss:
				#var kolomDuplikat=kolom.duplicate() as TextEdit
				var kolomNew=Tools._generateNewDataGridColumn() as TextEdit
				
				kolomNew.text=str(kolomm)
				barisNew.add_child(kolomNew)
		_blinkSlot(false,workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)),2,Color.YELLOW,workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)).get_slot_color_right(2))

	else:
		dataGrid=[]
	await get_tree().process_frame
	await get_tree().process_frame
	_refreshSlot()
	self.reset_size()
	super._eksekusi()

func _refreshSlot()->void:
	if workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)):
		dataGrid=workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1))._return()
		#label.text=str(dataGrid.size()) + " * "+str(dataGrid[0].size())
	#else:
		#label.text="? - ?"

func _newConnectionsAdded(from_port:int,to_port:int) -> void:
	_refreshSlot()
	pass

func _newConnectionsDisconnected(from_port:int,to_port:int) -> void:
	_refreshSlot()
	pass
