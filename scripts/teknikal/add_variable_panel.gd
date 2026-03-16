extends PanelContainer
class_name addVariablePanel

signal synchronized
signal cancelled
signal confirmed(varName:String,varDataType:RecognizedNodes.enumBasicDataType,arrType:RecognizedNodes.enumBasicDataType,arrType2:RecognizedNodes.enumBasicDataType, varValue)

var selectedDataType:RecognizedNodes.enumBasicDataType
var selectedArrayDataType:RecognizedNodes.enumBasicDataType
#var selectedArrayDataType2:RecognizedNodes.enumBasicDataType
var inputtedDataName:String
var arrayValues:Array

@onready var name_label:= $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer/nameLabel as Label
@onready var data_type_label:= $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer/dataTypeLabel as Label

@onready var array_type_label:= $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer/arrayTypeLabel as Label
@onready var array_type_label_2:= $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer/arrayTypeLabel2 as Label

@onready var value_label:= $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer/valueLabel as Label

@onready var nameValue:= $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/LineEdit as LineEdit
@onready var option_button:= $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/OptionButton as OptionButton

@onready var varNameLabel:= $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/LineEdit as LineEdit
@onready var array_option:= $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/arrayOption as OptionButton
@onready var array_option_2:= $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/arrayOption2 as OptionButton

@onready var dynamic_panel:= $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/dynamicPanel as PanelContainer
@onready var _2d_array_size:= $"MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/2dArraySize" as HBoxContainer

@onready var x_size:= $"MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/2dArraySize/xSize" as SpinBox
@onready var y_size:= $"MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/2dArraySize/ySize" as SpinBox


@onready var add_element_button:= $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/addElementButton as Button

@onready var motherElements:= $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/arrayElements/VBoxContainer as VBoxContainer
@onready var element:= $Node/element as PanelContainer


@onready var value_input_boolean:= $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/dynamicPanel/valueInputBoolean as CheckButton
@onready var value_input_numeric:= $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/dynamicPanel/valueInputNumeric as SpinBox
@onready var value_input_string:= $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/dynamicPanel/valueInputString as LineEdit

var workspace:Workspace


func _ready() -> void:
	for data in RecognizedNodes.enumBasicDataType:
		#print(RecognizedNodes.enumBasicDataType.keys()[0])
		#print(data)
		if data!=RecognizedNodes.enumBasicDataType.keys()[0]:
			option_button.add_item(data)
			if data!=RecognizedNodes.enumBasicDataType.keys()[5] and data!=RecognizedNodes.enumBasicDataType.keys()[6]:
				array_option.add_item(data)
				#array_option_2.add_item(data)
				pass
	_synchronize()

func _on_line_edit_text_changed(_new_text: String) -> void:
	_synchronize(false)
	
func _on_option_button_item_selected(_index: int) -> void:
	_synchronize()

func _synchronize(resetValue:bool=true)->void:
	synchronized.emit()
	#print("synced")
	selectedDataType=option_button.selected+1
	selectedArrayDataType=array_option.selected+1
	#selectedArrayDataType2=array_option_2.selected+1
	inputtedDataName=varNameLabel.text
	match(selectedDataType):
		RecognizedNodes.enumBasicDataType.Integer:
			value_input_numeric.show()
			value_input_boolean.hide()
			value_input_string.hide()
			add_element_button.hide()
			motherElements.hide()
			dynamic_panel.show()
			array_option.hide()
			array_type_label.hide()
			array_option_2.hide()
			array_type_label_2.hide()
			_2d_array_size.hide()
			value_input_numeric.rounded=true
			value_input_numeric.step=1

		RecognizedNodes.enumBasicDataType.Float:
			value_input_numeric.show()
			value_input_boolean.hide()
			value_input_string.hide()
			motherElements.hide()
			add_element_button.hide()
			dynamic_panel.show()
			array_option.hide()
			array_type_label.hide()
			array_option_2.hide()
			array_type_label_2.hide()
			_2d_array_size.hide()
			value_input_numeric.rounded=false
			value_input_numeric.step=0.1

		RecognizedNodes.enumBasicDataType.String:
			value_input_numeric.hide()
			value_input_boolean.hide()
			value_input_string.show()
			motherElements.hide()
			add_element_button.hide()
			dynamic_panel.show()
			array_option.hide()
			array_type_label.hide()
			array_option_2.hide()
			array_type_label_2.hide()
			_2d_array_size.hide()

		RecognizedNodes.enumBasicDataType.Boolean:
			value_input_numeric.hide()
			value_input_boolean.show()
			value_input_string.hide()
			motherElements.hide()
			add_element_button.hide()
			dynamic_panel.show()
			array_option.hide()
			array_type_label.hide()
			array_option_2.hide()
			array_type_label_2.hide()
			_2d_array_size.hide()

		RecognizedNodes.enumBasicDataType.Array:
			name_label.custom_minimum_size=Vector2(0,27)
			data_type_label.custom_minimum_size=Vector2(0,21)
			value_label.custom_minimum_size=Vector2(0,25)
			
			dynamic_panel.hide()
			array_option.show()
			array_type_label.show()
			#if !selectedArrayDataType==RecognizedNodes.enumBasicDataType.Array:add_element_button.show()
			#else:add_element_button.hide()
			motherElements.show()
			_2d_array_size.hide()
			add_element_button.show()
			array_type_label_2.hide()
			array_option_2.hide()
			if resetValue:
				for child in motherElements.get_children():
					if child!=null:child.queue_free()
					
		RecognizedNodes.enumBasicDataType.DataGrid:
			array_option.show()
			array_type_label.show()
			add_element_button.hide()
			_2d_array_size.show()
			dynamic_panel.hide() 
			motherElements.show()
			if resetValue:
				for child in motherElements.get_children():
					if child!=null:child.queue_free()
				for x in range(x_size.value):
					var newHbox=HBoxContainer.new() as HBoxContainer
					motherElements.add_child(newHbox)
					for y in range(y_size.value):
						match selectedArrayDataType:
							RecognizedNodes.enumBasicDataType.Integer:
								var newSpinbox=Tools._generateNewSpinbox(true) as SpinBox
								newHbox.add_child(newSpinbox)

							RecognizedNodes.enumBasicDataType.Float:
								var newSpinbox=Tools._generateNewSpinbox() as SpinBox
								newHbox.add_child(newSpinbox)

							RecognizedNodes.enumBasicDataType.String:
								var newTextEdit=Tools._generateNewTextEdit("-") as TextEdit
								newHbox.add_child(newTextEdit)

							RecognizedNodes.enumBasicDataType.Boolean:
								var newChecker=Tools._generatedNewCheckButton() as CheckButton
								newHbox.add_child(newChecker)
	await get_tree().process_frame
	await get_tree().process_frame
	self.queue_sort()
	if(self.get_parent() is Window):self.get_parent().reset_size()
	
func _getArrayValue()->Array:
	var tempArr:Array
	#print("ADD_VARIABLE_PANEL_TEST1: "+str(RecognizedNodes.enumBasicDataTypeShort.keys()[selectedDataType]))
	if selectedDataType==RecognizedNodes.enumBasicDataType.Array:
		for child in motherElements.get_children():
			if child.get_child(0).get_child(1) is SpinBox:
				if child.get_child(0).get_child(1).step==1:tempArr.append(int(child.get_child(0).get_child(1).value))
				else:tempArr.append(child.get_child(0).get_child(1).value)
			elif child.get_child(0).get_child(1) is CheckButton:
				tempArr.append(child.get_child(0).get_child(1).button_pressed)
			elif child.get_child(0).get_child(1) is TextEdit:
				tempArr.append(child.get_child(0).get_child(1).text)
		#print("ADD_VARIABLE_PANEL_TEST2: "+str(tempArr))
		return tempArr
	elif selectedDataType==RecognizedNodes.enumBasicDataType.DataGrid:
		var curColumn:int=0
		var curRows:int=0
		var tempArrStorage:Array
		for kolom in motherElements.get_children():
			curColumn=kolom.get_index()
			if kolom is HBoxContainer:
				for baris in kolom.get_children():
					match selectedArrayDataType:
						RecognizedNodes.enumBasicDataType.Integer:
							tempArrStorage.append(int(baris.value))
						RecognizedNodes.enumBasicDataType.Float:
							tempArrStorage.append(float(baris.value))
						RecognizedNodes.enumBasicDataType.String:
							tempArrStorage.append(baris.text)
						RecognizedNodes.enumBasicDataType.Boolean:
							tempArrStorage.append(baris.button_pressed)
				tempArr.append(tempArrStorage.duplicate())
				tempArrStorage.clear()
		#print("ADD_VARIABLE_PANEL_TEST3: "+str(tempArr))
		return tempArr
	return []

func _on_confirm_button_button_down() -> void:
	if len(inputtedDataName)>0:
		if inputtedDataName.is_valid_identifier():
			value_input_numeric.apply()
			if workspace!=null:
				for vars in workspace.totalVariables:
					if vars!=null:
						if vars.variableName==inputtedDataName:
							workspace.printing_module_scene._addLogSystem("Nama variabel sudah dipakai")
							return

			match(selectedDataType):
				RecognizedNodes.enumBasicDataType.Integer:confirmed.emit(inputtedDataName,selectedDataType,selectedArrayDataType,RecognizedNodes.enumBasicDataType.None, value_input_numeric.value)
				RecognizedNodes.enumBasicDataType.Float:confirmed.emit(inputtedDataName,selectedDataType,selectedArrayDataType,RecognizedNodes.enumBasicDataType.None, value_input_numeric.value)
				RecognizedNodes.enumBasicDataType.String:confirmed.emit(inputtedDataName,selectedDataType,selectedArrayDataType,RecognizedNodes.enumBasicDataType.None, value_input_string.text)
				RecognizedNodes.enumBasicDataType.Boolean:confirmed.emit(inputtedDataName,selectedDataType,selectedArrayDataType,RecognizedNodes.enumBasicDataType.None, value_input_boolean.button_pressed)
				RecognizedNodes.enumBasicDataType.Array:confirmed.emit(inputtedDataName,selectedDataType,selectedArrayDataType,RecognizedNodes.enumBasicDataType.None,_getArrayValue())
				RecognizedNodes.enumBasicDataType.DataGrid:confirmed.emit(inputtedDataName,selectedDataType,selectedArrayDataType,RecognizedNodes.enumBasicDataType.None,_getArrayValue())
					#if selectedArrayDataType==RecognizedNodes.enumBasicDataType.Array:
						#confirmed.emit(inputtedDataName,selectedDataType,selectedArrayDataType,selectedArrayDataType2,_getArrayValue())
					#else:confirmed.emit(inputtedDataName,selectedDataType,selectedArrayDataType,RecognizedNodes.enumBasicDataType.None,_getArrayValue())
			_clearStats()
		else:workspace.printing_module_scene._addLogSystem("Nama variabel tidak valid")
	else:workspace.printing_module_scene._addLogSystem("Nama variabel tidak boleh kosong")

func _on_cancel_button_button_down() -> void:
	cancelled.emit()
	_clearStats()

func _clearStats()->void:
	inputtedDataName=""
	selectedDataType=RecognizedNodes.enumBasicDataType.Integer
	varNameLabel.text=""
	option_button.select(0)
	value_input_numeric.value=0
	value_input_string.text=""
	value_input_boolean.button_pressed=false

func _on_add_element_button_pressed() -> void:
	var newElement=element.duplicate() as PanelContainer
	var elementDeleteButton=newElement.get_child(0).get_child(0) as Button
	newElement.show()
	motherElements.add_child(newElement)
	match selectedArrayDataType:
		RecognizedNodes.enumBasicDataType.Integer:
			var newSpinbox=Tools._generateNewSpinbox(true,true) as SpinBox
			newElement.get_child(0).add_child(newSpinbox)
			elementDeleteButton.pressed.connect(Callable(newElement,"queue_free"))
			
		RecognizedNodes.enumBasicDataType.Float:
			var newSpinbox=Tools._generateNewSpinbox() as SpinBox
			newElement.get_child(0).add_child(newSpinbox)
			elementDeleteButton.pressed.connect(Callable(newElement,"queue_free"))
			
		RecognizedNodes.enumBasicDataType.String:
			var newTextEdit=Tools._generateNewTextEdit() as TextEdit
			newElement.get_child(0).add_child(newTextEdit)
			elementDeleteButton.pressed.connect(Callable(newElement,"queue_free"))
			
		RecognizedNodes.enumBasicDataType.Boolean:
			var newCheckButton=Tools._generatedNewCheckButton() as CheckButton
			newElement.get_child(0).add_child(newCheckButton)
			elementDeleteButton.pressed.connect(Callable(newElement,"queue_free"))

func _on_size_value_changed(value: float) -> void:
	_synchronize()
	synchronized.emit()
