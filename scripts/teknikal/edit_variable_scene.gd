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
@onready var mother2DElements: VBoxContainer = $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/arrayElements/VBoxContainer

@onready var elementTemplate: PanelContainer = $Node/element

@onready var value_input_boolean: CheckButton = $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/dynamicPanel/valueInputBoolean
@onready var value_input_numeric: SpinBox = $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/dynamicPanel/valueInputNumeric
@onready var value_input_string: LineEdit = $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/dynamicPanel/valueInputString

@onready var addElementButton: Button = $MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/addElementButton

@onready var _2d_array_size: HBoxContainer = $"MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/2dArraySize"
@onready var x_size: SpinBox = $"MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/2dArraySize/xSize"
@onready var y_size: SpinBox = $"MarginContainer/PanelContainer/MarginContainer/HBoxContainer/VBoxContainer2/2dArraySize/ySize"


var inputtedDataName:String
var selectedDataType:RecognizedNodes.enumBasicDataType
var selectedArrayDataType:RecognizedNodes.enumBasicDataType
#var selectedArrayDataType2:RecognizedNodes.enumBasicDataType
var inputtedValue:Variant
var copiedValue:Variant
var dataGridSize:Array[int]=[0,0]

@onready var workspace:=$"../.." as Workspace

func _setData(varPanel:variablePanel)->void:
	inputtedDataName=varPanel.variableName
	selectedDataType=varPanel.variableType
	selectedArrayDataType=varPanel.arrayType
	#selectedArrayDataType2=varPanel.arrayType2
	inputtedValue=varPanel.variableValue
	if((selectedDataType==RecognizedNodes.enumBasicDataType.DataGrid) and (inputtedValue is Array)):
		dataGridSize[0]=inputtedValue.size()
		x_size.value=dataGridSize[0]
		dataGridSize[1]=inputtedValue[0].size()
		y_size.value=dataGridSize[1]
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
	match(selectedDataType):
		RecognizedNodes.enumBasicDataType.Integer, RecognizedNodes.enumBasicDataType.Float:
			#value
			dynamicPanel.show()
			value_input_numeric.show()
			value_input_boolean.hide()
			value_input_string.hide()
			
			motherElements.hide()
			addElementButton.hide()
			
			_2d_array_size.hide()
			
			value_input_numeric.value=inputtedValue
			if selectedDataType==RecognizedNodes.enumBasicDataType.Integer:
				value_input_numeric.step=1
			else:value_input_numeric.step=0.1
				

		#RecognizedNodes.enumBasicDataType.Float:
			#dynamicPanel.show()
			#value_input_numeric.show()
			#value_input_boolean.hide()
			#value_input_string.hide()
			#
			#motherElements.hide()
			#addElementButton.hide()
			#
			#_2d_array_size.hide()
			#
			#value_input_numeric.value=inputtedValue
			#value_input_numeric.step=0.1

		RecognizedNodes.enumBasicDataType.String:
			dynamicPanel.show()
			value_input_numeric.hide()
			value_input_boolean.hide()
			value_input_string.show()
			
			motherElements.hide()
			addElementButton.hide()
			
			_2d_array_size.hide()
			
			value_input_string.text=inputtedValue

		RecognizedNodes.enumBasicDataType.Boolean:
			dynamicPanel.show()
			value_input_numeric.hide()
			value_input_boolean.show()
			value_input_string.hide()
			
			motherElements.hide()
			addElementButton.hide()
			
			_2d_array_size.hide()
			
			value_input_boolean.button_pressed=inputtedValue
		
		RecognizedNodes.enumBasicDataType.Array:
			dynamicPanel.hide()
			for element in motherElements.get_child(0).get_children():
				if element is PanelContainer:
					element.queue_free()
			motherElements.show()
			addElementButton.show()
			_2d_array_size.hide()
			for element in inputtedValue:
				#print(str(element))
				var newElement=elementTemplate.duplicate() as PanelContainer
				newElement.show()
				motherElements.get_child(0).add_child(newElement)
				match selectedArrayDataType:
					RecognizedNodes.enumBasicDataType.Integer:
						var newSpinbox:=Tools._generateNewSpinbox(true,true,int(element)) as SpinBox
						newElement.get_child(0).get_child(0).pressed.connect(Callable(newElement,"queue_free"))
						newElement.get_child(0).add_child(newSpinbox)
						
					RecognizedNodes.enumBasicDataType.Float:
						var newSpinbox:=Tools._generateNewSpinbox(false,true,float(element)) as SpinBox
						newElement.get_child(0).get_child(0).pressed.connect(Callable(newElement,"queue_free"))
						newElement.get_child(0).add_child(newSpinbox)
						
					RecognizedNodes.enumBasicDataType.String:
						var newTextbox:=Tools._generateNewTextEdit() as TextEdit
						newTextbox.text=str(element)
						newElement.get_child(0).get_child(0).pressed.connect(Callable(newElement,"queue_free"))
						newElement.get_child(0).add_child(newTextbox)
						
					RecognizedNodes.enumBasicDataType.Boolean:
						var newCheckbox:=Tools._generatedNewCheckButton() as CheckButton
						#var newTextbox:=Tools._generateNewTextEdit() as TextEdit
						newCheckbox.button_pressed=bool(element)
						newElement.get_child(0).get_child(0).pressed.connect(Callable(newElement,"queue_free"))
						newElement.get_child(0).add_child(newCheckbox)

			value_input_numeric.hide()
			value_input_boolean.hide()
			value_input_string.hide()
			await get_tree().process_frame
			await get_tree().process_frame
			self.queue_sort()
			if(self.get_parent() is Window):self.get_parent().reset_size()

		RecognizedNodes.enumBasicDataType.DataGrid:
			dynamicPanel.hide()
			for element in mother2DElements.get_children():
				if element is HBoxContainer:
					element.queue_free()
			motherElements.show()
			addElementButton.hide()
			_2d_array_size.show()
			print("size0: "+str(dataGridSize[0]))
			print("size1: "+str(dataGridSize[1]))
			for baris in range(dataGridSize[0]):
			#for baris in inputtedValue:
				var newHbox:=HBoxContainer.new()
				mother2DElements.add_child(newHbox)
				#for kolom in baris:
				for kolom in range(dataGridSize[1]):
					match selectedArrayDataType:
						RecognizedNodes.enumBasicDataType.Integer:
							var newSpinbox:=Tools._generateNewSpinbox(true,true) as SpinBox
							#newSpinbox.value=int(kolom)
							if(inputtedValue.size()<dataGridSize[0] or inputtedValue[0].size()<dataGridSize[1]):
								newSpinbox.value=0
							else:
								newSpinbox.value=int(inputtedValue[baris][kolom])
							newHbox.add_child(newSpinbox)
						RecognizedNodes.enumBasicDataType.Float:
							var newSpinbox:=Tools._generateNewSpinbox(false,true) as SpinBox
							#newSpinbox.value=int(kolom)
							if(inputtedValue.size()<dataGridSize[0] or inputtedValue[0].size()<dataGridSize[1]):
								newSpinbox.value=0
							else:
								newSpinbox.value=float(inputtedValue[baris][kolom])
							newHbox.add_child(newSpinbox)
						RecognizedNodes.enumBasicDataType.String:
							var newTextbox:=Tools._generateNewTextEdit() as TextEdit
							if(inputtedValue.size()<dataGridSize[0] or inputtedValue[0].size()<dataGridSize[1]):
								newTextbox.text=""
							else:
								newTextbox.text=str(inputtedValue[baris][kolom])
							newHbox.add_child(newTextbox)
						RecognizedNodes.enumBasicDataType.Boolean:
							var newCheckbox:=Tools._generatedNewCheckButton() as CheckButton
							#newTextbox.text=str(inputtedValue[baris][kolom])
							if(inputtedValue.size()<dataGridSize[0] or inputtedValue[0].size()<dataGridSize[1]):
								newCheckbox.button_pressed=false
							else:
								newCheckbox.button_pressed=bool(inputtedValue[baris][kolom])
							newHbox.add_child(newCheckbox)


			value_input_numeric.hide()
			value_input_boolean.hide()
			value_input_string.hide()
			await get_tree().process_frame
			await get_tree().process_frame
			self.queue_sort()
			if(self.get_parent() is Window):self.get_parent().reset_size()
			
func _on_confirm_button_button_down() -> void:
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
					for element in motherElements.get_child(0).get_children():
						if element is PanelContainer:
							var elementValueNode=element.get_child(0).get_child(1)
							match selectedArrayDataType:
								RecognizedNodes.enumBasicDataType.Integer:
									if elementValueNode:
										tempArr.append(int(elementValueNode.value))
								RecognizedNodes.enumBasicDataType.Float:
									if elementValueNode:
										tempArr.append(float(elementValueNode.value))
								RecognizedNodes.enumBasicDataType.String:
									if elementValueNode:
										tempArr.append(str(elementValueNode.text))
								RecognizedNodes.enumBasicDataType.Boolean:
									if elementValueNode:
										tempArr.append(bool(elementValueNode.button_pressed))
					editConfirmed.emit(inputtedDataName,tempArr)
					
				RecognizedNodes.enumBasicDataType.DataGrid:
					var tempArrBaris:Array
					var tempArrKolom:Array
					#print("christiandior "+str(RecognizedNodes.enumBasicDataType.keys()[selectedArrayDataType]))
					for boxes in mother2DElements.get_children():
						if(boxes is HBoxContainer):
							for element in boxes.get_children():
								#print("hanse: "+str(element))
								match selectedArrayDataType:
									RecognizedNodes.enumBasicDataType.Integer:
										var asumsi:=element as SpinBox
										tempArrKolom.append(int(asumsi.value))
									RecognizedNodes.enumBasicDataType.Float:
										var asumsi:=element as SpinBox
										tempArrKolom.append(float(asumsi.value))
									RecognizedNodes.enumBasicDataType.String:
										var asumsi:=element as TextEdit
										tempArrKolom.append(str(asumsi.text))
									RecognizedNodes.enumBasicDataType.Boolean:
										var asumsi:=element as CheckButton
										#print("asumsi: "+str(asumsi))
										tempArrKolom.append(bool(asumsi.button_pressed))
										
							tempArrBaris.append(tempArrKolom.duplicate())
							tempArrKolom.clear()
					#print(str(tempArrBaris))
					editConfirmed.emit(inputtedDataName,tempArrBaris)
			#print("test2: ",inputtedDataName," - ", selectedDataType," - ", value_input_numeric.value)
			_clearStats()
		else:workspace.printing_module_scene._addLogSystem("Nama variabel tidak valid")
	else:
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
			var newSpinbox=Tools._generateNewSpinbox(true,true) as SpinBox
			newElement.get_child(0).add_child(newSpinbox)
		RecognizedNodes.enumBasicDataType.Float:
			var newSpinbox=Tools._generateNewSpinbox(false,true) as SpinBox
			newElement.get_child(0).add_child(newSpinbox)
		RecognizedNodes.enumBasicDataType.String:
			#var newSpinbox=Tools._generateNewSpinbox(true,true) as SpinBox
			var newTextbox:=Tools._generateNewTextEdit() as TextEdit
			newElement.get_child(0).add_child(newTextbox)
		RecognizedNodes.enumBasicDataType.Boolean:
			var newCheckbox:=Tools._generatedNewCheckButton() as CheckButton
			#var newSpinbox=Tools._generateNewSpinbox(true,true) as SpinBox
			newElement.get_child(0).add_child(newCheckbox)
	pass # Replace with function body.

func _on_x_size_value_changed(value: float) -> void:
	dataGridSize[0]=int(value)
	print("value: "+str(value))
	_synchronize()
	pass # Replace with function body.
 
func _on_y_size_value_changed(value: float) -> void:
	dataGridSize[1]=int(value)
	_synchronize()
	pass # Replace with function body.
