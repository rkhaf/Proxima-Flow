extends nodeScene
class_name variableSetNode

@onready var varNameLabel: = $VBoxContainer/varNameLabel as RichTextLabel
@onready var warning:= $warning as Label

@onready var elements_container:= $VBoxContainer/VBoxContainer/elementsContainer as PanelContainer
@onready var element:= $Node/element as PanelContainer

@onready var dynamic_panel:  = $VBoxContainer/VBoxContainer/dynamicPanel as PanelContainer
@onready var valueInputBoolean:= $VBoxContainer/VBoxContainer/dynamicPanel/valueInputBoolean as  CheckButton 
@onready var valueInputNumeric:= $VBoxContainer/VBoxContainer/dynamicPanel/valueInputNumeric as  SpinBox 
@onready var valueInputString:= $VBoxContainer/VBoxContainer/dynamicPanel/valueInputString as  LineEdit 
@onready var add_element_button:  = $VBoxContainer/addElementButton as Button

var deletedVariable:bool=false
var targetVarPanel:variablePanel=null
var connectedInputNode:nodeScene=null

func _setVal()->void:
	match targetVarPanel.variableType:
		RecognizedNodes.enumBasicDataType.Integer:targetVarPanel.variableValueOnRun=valueInputNumeric.value
		RecognizedNodes.enumBasicDataType.Float:targetVarPanel.variableValueOnRun=valueInputNumeric.value
		RecognizedNodes.enumBasicDataType.String:targetVarPanel.variableValueOnRun=valueInputString.text
		RecognizedNodes.enumBasicDataType.Boolean:targetVarPanel.variableValueOnRun=valueInputBoolean.button_pressed
		RecognizedNodes.enumBasicDataType.Array:
			if targetVarPanel.arrayType==RecognizedNodes.enumBasicDataType.Array:pass
			else:
				targetVarPanel.variableValueOnRun=_getArrVal()
	targetVarPanel._initialize()
	targetVarPanel._refresh()
	pass

func _eksekusi()->void:
	#targetVarPanel.variableValue
	#targetVarPanel.variableValueOnRun=targetVarPanel.variableValue
	_setVal()
	#targetVarPanel._refresh()
	#print(":::>> ",str(targetVarPanel.variableValueOnRun))
	super._eksekusi()
	pass

func _varDeleted()->void:
	#varNameLabel.text="deletedVariable"
	varNameLabel.text="[s]"+str(varNameLabel.text)
	varNameLabel.modulate=Color.RED
	deletedVariable=true
	warning.show()
	pass

func _getArrVal()->Array:
	var tempArr:Array
	if targetVarPanel.variableType==RecognizedNodes.enumBasicDataType.Array:
		if targetVarPanel.arrayType==RecognizedNodes.enumBasicDataType.Array:pass
		else:
			for element in elements_container.get_child(0).get_children():
				if targetVarPanel.arrayType==RecognizedNodes.enumBasicDataType.Integer:
					tempArr.append(int(element.get_child(0).get_child(1).value))
				pass
	return tempArr

func _lockInput(lock:bool=true)->void:
	if lock:
		for child in elements_container.get_child(0).get_children():
			if targetVarPanel.arrayType==RecognizedNodes.enumBasicDataType.Integer:
				child.get_child(0).get_child(1).editable=false
				child.get_child(0).get_child(0).hide()
	
	pass

func _setVariableTarget(varPanel:variablePanel)->void:
	varNameLabel.text=varPanel.variableName
	targetVarPanel=varPanel
	match varPanel.variableType:
		RecognizedNodes.enumBasicDataType.Integer,RecognizedNodes.enumBasicDataType.Float:#int
			dynamic_panel.show()
			add_element_button.hide()
			valueInputNumeric.show()
			valueInputBoolean.hide()
			valueInputString.hide()
			if varPanel.variableType==RecognizedNodes.enumBasicDataType.Integer:
				self.set_slot_color_left(2,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.Integer))
			else:
				self.set_slot_color_left(2,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.Float))
			#pass
		#RecognizedNodes.enumBasicDataType.Float:#flt
			#valueInputNumeric.show()
			#valueInputBoolean.hide()
			#valueInputString.hide()
			#self.set_slot_color_left(2,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.Float))
			#pass
		RecognizedNodes.enumBasicDataType.String:#str
			dynamic_panel.show()
			add_element_button.hide()
			valueInputNumeric.hide()
			valueInputBoolean.hide()
			valueInputString.show()
			self.set_slot_color_left(2,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.String))
			pass
		RecognizedNodes.enumBasicDataType.Boolean:#bool
			dynamic_panel.show()
			add_element_button.hide()
			valueInputNumeric.hide()
			valueInputBoolean.show()
			valueInputString.hide()
			self.set_slot_color_left(2,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.Boolean))
			pass
		RecognizedNodes.enumBasicDataType.Array:#Array
			#print(str(varPanel.variableValueOnRun))
			dynamic_panel.hide()
			add_element_button.show()
			self.set_slot_type_left(2,RecognizedNodes.enumBasicDataType.Array)
			self.set_slot_color_left(2,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.Array))
			for child in elements_container.get_child(0).get_children():
				if child!=null:
					child.queue_free()
			_refresh()
			if varPanel.arrayType==RecognizedNodes.enumBasicDataType.Array:pass
			else:
				for value in varPanel.variableValueOnRun:
					var newElement:=element.duplicate()
					elements_container.get_child(0).add_child(newElement)
					newElement.show()
					match varPanel.arrayType:
						RecognizedNodes.enumBasicDataType.Integer:
							var newSpinbox:=SpinBox.new() as SpinBox
							newSpinbox.value=value
							newSpinbox.allow_greater=true
							newSpinbox.allow_lesser=true
							newSpinbox.step=1
							newSpinbox.set_h_size_flags(Control.SIZE_EXPAND_FILL)
							newElement.get_child(0).add_child(newSpinbox)
							#elements_container.get_child(0).add_child(newElement)
							newElement.get_child(0).get_child(0).pressed.connect(Callable(newElement,"queue_free"))
							newElement.get_child(0).get_child(0).pressed.connect(Callable(self,"_refresh"))

						RecognizedNodes.enumBasicDataType.Float:
							var newSpinbox:=SpinBox.new() as SpinBox
							newSpinbox.value=value
							newSpinbox.allow_greater=true
							newSpinbox.allow_lesser=true
							newSpinbox.step=0.1
							newSpinbox.set_h_size_flags(Control.SIZE_EXPAND_FILL)
							newElement.get_child(0).add_child(newSpinbox)
							#elements_container.get_child(0).add_child(newElement)
							newElement.get_child(0).get_child(0).pressed.connect(Callable(newElement,"queue_free"))
							newElement.get_child(0).get_child(0).pressed.connect(Callable(self,"_refresh"))
							
						RecognizedNodes.enumBasicDataType.String:
							var newTextEdit=TextEdit.new() as TextEdit
							newTextEdit.set_placeholder(". . .")
							newTextEdit.text=value
							newElement.get_child(0).add_child(newTextEdit)
							newTextEdit.size_flags_horizontal=Control.SIZE_EXPAND_FILL
							newTextEdit.scroll_fit_content_height=true
							newElement.get_child(0).get_child(0).pressed.connect(Callable(newElement,"queue_free"))
							newElement.get_child(0).get_child(0).pressed.connect(Callable(self,"_refresh"))
							
						RecognizedNodes.enumBasicDataType.Boolean:
							var newCheckButton=CheckButton.new() as CheckButton
							newCheckButton.text="true/false:"
							newCheckButton.button_pressed=value
							newCheckButton.size_flags_horizontal=Control.SIZE_EXPAND_FILL
							newElement.get_child(0).add_child(newCheckButton)
							newElement.get_child(0).get_child(0).pressed.connect(Callable(newElement,"queue_free"))
							newElement.get_child(0).get_child(0).pressed.connect(Callable(self,"_refresh"))
	_refresh()
	pass

func _refresh()->void:
	await get_tree().create_timer(0.01).timeout
	if connectedInputNode:
		_lockInput()
		workspace._getGraphNode(connectedInputNode.name).global_position+=Vector2(1,1)
	self.size.y=self.get_minimum_size().y
	pass

#func _physics_process(delta: float) -> void:
	#self.size.y=self.get_minimum_size().y

func _on_add_element_button_pressed() -> void:
	var newElement=element.duplicate()
	if targetVarPanel.arrayType==RecognizedNodes.enumBasicDataType.Array:pass
	else:
		elements_container.get_child(0).add_child(newElement)
		match targetVarPanel.arrayType:
			RecognizedNodes.enumBasicDataType.Integer:
				var newSpinbox:=SpinBox.new() as SpinBox
				newSpinbox.allow_greater=true
				newSpinbox.allow_lesser=true
				newSpinbox.step=1
				newSpinbox.set_h_size_flags(Control.SIZE_EXPAND_FILL)
				newElement.get_child(0).add_child(newSpinbox)
				#elements_container.get_child(0).add_child(newElement)
				newElement.get_child(0).get_child(0).pressed.connect(Callable(newElement,"queue_free"))
				newElement.get_child(0).get_child(0).pressed.connect(Callable(self,"_refresh"))

			RecognizedNodes.enumBasicDataType.Float:
				var newSpinbox:=SpinBox.new() as SpinBox
				newSpinbox.allow_greater=true
				newSpinbox.allow_lesser=true
				newSpinbox.step=0.1
				newSpinbox.set_h_size_flags(Control.SIZE_EXPAND_FILL)
				newElement.get_child(0).add_child(newSpinbox)
				#elements_container.get_child(0).add_child(newElement)
				newElement.get_child(0).get_child(0).pressed.connect(Callable(newElement,"queue_free"))
				newElement.get_child(0).get_child(0).pressed.connect(Callable(self,"_refresh"))
				
			RecognizedNodes.enumBasicDataType.String:
				var newTextEdit=TextEdit.new() as TextEdit
				newTextEdit.set_placeholder(". . .")
				newElement.get_child(0).add_child(newTextEdit)
				newTextEdit.size_flags_horizontal=Control.SIZE_EXPAND_FILL
				newTextEdit.scroll_fit_content_height=true
				newElement.get_child(0).get_child(0).pressed.connect(Callable(newElement,"queue_free"))
				newElement.get_child(0).get_child(0).pressed.connect(Callable(self,"_refresh"))
				
			RecognizedNodes.enumBasicDataType.Boolean:
				var newCheckButton=CheckButton.new() as CheckButton
				newCheckButton.text="true/false:"
				newCheckButton.size_flags_horizontal=Control.SIZE_EXPAND_FILL
				newElement.get_child(0).add_child(newCheckButton)
				newElement.get_child(0).get_child(0).pressed.connect(Callable(newElement,"queue_free"))
				newElement.get_child(0).get_child(0).pressed.connect(Callable(self,"_refresh"))
	_refresh()
	pass # Replace with function body.

func _newConnectionsAdded(_from_port:int,_to_port:int) -> void:
	#print("fromport: ",str(workspace._getGraphNodeByPort(true,self,_to_port)))
	connectedInputNode=workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,_to_port))
	#_setVariableTarget(connectedInputNode)
	if connectedInputNode is variableGetNode:
		_setVariableTarget(connectedInputNode._returnVarPanel())
	_refresh()
	
	#_setVariableTarget(.selectedVariable)
	pass # Replace with function body.

func _newConnectionsDisconnected(_from_port:int,_to_port:int)->void:
	#print("nodeScene: ",str(_port))
	connectedInputNode=null
	_refresh()
	pass
