extends PanelContainer
class_name editVariablePanel

signal editConfirmed(varName:String,varValue:Variant)
signal editCancelled

#@onready var varNameLabel:= $MarginContainer/PanelContainer/MarginContainer/VBoxContainer/HBoxContainer/LineEdit as LineEdit
#@onready var value_input_boolean:= $MarginContainer/PanelContainer/MarginContainer/VBoxContainer/HBoxContainer3/dynamicPanel/valueInputBoolean  as CheckButton
#@onready var value_input_numeric:= $MarginContainer/PanelContainer/MarginContainer/VBoxContainer/HBoxContainer3/dynamicPanel/valueInputNumeric as SpinBox
#@onready var value_input_string:= $MarginContainer/PanelContainer/MarginContainer/VBoxContainer/HBoxContainer3/dynamicPanel/valueInputString as LineEdit
@onready var varNameLabel: LineEdit = $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/LineEdit
@onready var dynamicPanel: PanelContainer = $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/dynamicPanel

@onready var motherElements: PanelContainer = $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/arrayElements
@onready var elementTemplate: PanelContainer = $Node/element

@onready var value_input_boolean: CheckButton = $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/dynamicPanel/valueInputBoolean
@onready var value_input_numeric: SpinBox = $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/dynamicPanel/valueInputNumeric
@onready var value_input_string: LineEdit = $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/dynamicPanel/valueInputString

@onready var addElementButton: Button = $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/addElementButton


var inputtedDataName:String
var selectedDataType:RecognizedNodes.enumBasicDataType
var selectedArrayDataType:RecognizedNodes.enumBasicDataType
var selectedArrayDataType2:RecognizedNodes.enumBasicDataType
var inputtedValue:Variant
var copiedValue:Variant

@onready var workspace:=$"../.." as Workspace

func _setData(varPanel:variablePanel)->void:
	inputtedDataName=varPanel.variableName
	selectedDataType=varPanel.variableType
	selectedArrayDataType=varPanel.arrayType
	selectedArrayDataType2=varPanel.arrayType2
	inputtedValue=varPanel.variableValue
	#copiedValue=varPanel
	#varPanel._initialize()
	#print("setdata> ",str(inputtedDataName))
	#print("setdata2> ",str(varPanel.variableName))

	#inputtedValue
	#inputtedDataName=name
	#selectedDataType=dataType
	_synchronize()
	pass


func _synchronize()->void:
	varNameLabel.text=inputtedDataName
	#print("sync>>",str(inputtedDataName))
	#value_input_boolean
	#inputtedDataName=varNameLabel.text
	match(selectedDataType):
		RecognizedNodes.enumBasicDataType.Integer:
			#value
			dynamicPanel.show()
			value_input_numeric.show()
			value_input_boolean.hide()
			value_input_string.hide()
			
			motherElements.hide()
			addElementButton.hide()
			
			value_input_numeric.value=inputtedValue
			value_input_numeric.step=1

		RecognizedNodes.enumBasicDataType.Float:
			dynamicPanel.show()
			value_input_numeric.show()
			value_input_boolean.hide()
			value_input_string.hide()
			
			motherElements.hide()
			addElementButton.hide()
			
			value_input_numeric.value=inputtedValue
			value_input_numeric.step=0.1

		RecognizedNodes.enumBasicDataType.String:
			dynamicPanel.show()
			value_input_numeric.hide()
			value_input_boolean.hide()
			value_input_string.show()
			
			motherElements.hide()
			addElementButton.hide()
			
			value_input_string.text=inputtedValue

		RecognizedNodes.enumBasicDataType.Boolean:
			dynamicPanel.show()
			value_input_numeric.hide()
			value_input_boolean.show()
			value_input_string.hide()
			
			motherElements.hide()
			addElementButton.hide()
			
			value_input_boolean.button_pressed=inputtedValue
		
		RecognizedNodes.enumBasicDataType.Array:
			dynamicPanel.hide()
			#print("editVariable:> ",str(motherElements.get_child(0)))
			for element in motherElements.get_child(0).get_children():
				if element is PanelContainer:
					element.queue_free()
			if selectedArrayDataType2==RecognizedNodes.enumBasicDataType.Array:
				pass
			else:
				motherElements.show()
				addElementButton.show()
				
				for element in inputtedValue:
					print(str(element))
					var newElement=elementTemplate.duplicate() as PanelContainer
					newElement.show()
					motherElements.get_child(0).add_child(newElement)
					match selectedArrayDataType:
						RecognizedNodes.enumBasicDataType.Integer:
							var newSpinbox=SpinBox.new() as SpinBox
							newSpinbox.set_allow_greater(true)
							newSpinbox.set_allow_lesser(true)
							newSpinbox.set_h_size_flags(Control.SIZE_EXPAND_FILL)
							newSpinbox.set_step(1)
							newSpinbox.value=int(element)
							newElement.get_child(0).get_child(0).pressed.connect(Callable(newElement,"queue_free"))
							newElement.get_child(0).add_child(newSpinbox)
					pass
				
				value_input_numeric.hide()
				value_input_boolean.hide()
				value_input_string.hide()

func _on_confirm_button_button_down() -> void:
	#print("<",str(workspace))
	inputtedDataName=varNameLabel.text
	if len(inputtedDataName)>0:
		if inputtedDataName.is_valid_identifier():
			value_input_numeric.apply()
			match(selectedDataType):
				RecognizedNodes.enumBasicDataType.Integer:editConfirmed.emit(inputtedDataName,value_input_numeric.value)
				RecognizedNodes.enumBasicDataType.Float:editConfirmed.emit(inputtedDataName,value_input_numeric.value)
				RecognizedNodes.enumBasicDataType.String:editConfirmed.emit(inputtedDataName,value_input_string.text)
				RecognizedNodes.enumBasicDataType.Boolean:editConfirmed.emit(inputtedDataName,value_input_boolean.button_pressed)
				RecognizedNodes.enumBasicDataType.Array:
					var tempArr:Array
					if selectedArrayDataType==RecognizedNodes.enumBasicDataType.Array:
						pass
					else:
						for element in motherElements.get_child(0).get_children():
							if element is PanelContainer:
								var elementValueNode=element.get_child(0).get_child(1)
								match selectedArrayDataType:
									RecognizedNodes.enumBasicDataType.Integer:
										if elementValueNode:
											#print(str(elementValueNode.value))
											tempArr.append(int(elementValueNode.value))
										#tempArr.append(element.get_child(0).get_child(1).value)
						#print(str(tempArr))
						editConfirmed.emit(inputtedDataName,tempArr)
			#print("test2: ",inputtedDataName," - ", selectedDataType," - ", value_input_numeric.value)
			_clearStats()
		else:workspace.printing_module_scene._addLogSystem("Nama variabel tidak valid")
	else:
		#if(workspace==null):
			#workspace=self.get_parent().get_parent()
		#print("prnt ",str(self.get_parent().get_parent()))
		#print(">",str(workspace))
		#print(">>",str(workspace.printing_module_scene))
		workspace.printing_module_scene._addLogSystem("Nama variabel tidak boleh kosong")
	pass # Replace with function body.

func _clearStats()->void:
	inputtedDataName=""
	selectedDataType=0
	varNameLabel.text=""
	value_input_numeric.value=0
	value_input_string.text=""
	value_input_boolean.button_pressed=false
	pass


func _on_cancel_button_button_down() -> void:
	editCancelled.emit()
	pass # Replace with function body.


func _on_add_element_button_pressed() -> void:
	var newElement=elementTemplate.duplicate() as PanelContainer
	motherElements.get_child(0).add_child(newElement)
	newElement.show()
	match selectedArrayDataType:
		RecognizedNodes.enumBasicDataType.Integer:
			var newSpinbox=SpinBox.new() as SpinBox
			newSpinbox.set_allow_greater(true)
			newSpinbox.set_allow_lesser(true)
			newSpinbox.set_h_size_flags(Control.SIZE_EXPAND_FILL)
			newSpinbox.set_step(1)
			newElement.get_child(0).add_child(newSpinbox)
	pass # Replace with function body.
