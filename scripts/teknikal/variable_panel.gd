extends PanelContainer
class_name variablePanel

signal clickedState(val:bool)
signal showOption

var dataTypeLabel:Label
var nameLabel:Label
var valueLabel:Label

@onready var option: TextureButton = $MarginContainer/HBoxContainer/option

var variableName:String=""
var variableType:RecognizedNodes.enumBasicDataType
var arrayType:RecognizedNodes.enumBasicDataType
var arrayType2:RecognizedNodes.enumBasicDataType
var variableValue:Variant
var variableValueOnRun:Variant

var dragState:bool=false
var arrGetSetNodeCollections:Array[nodeScene]

#func _ready() -> void:
	#print("skoda")

func _changeValue(val:Variant)->void:
	variableValueOnRun=val
	pass

func _refresh()->void:
	#for getset in arrGetSetNodeCollections:
		#if getset!=null:
			#if getset is variableGetNode:
				#getset._initializeValue()
				#getset._refresh()
	pass

func _initialize()->void:
	dataTypeLabel=get_node("MarginContainer/HBoxContainer/dataTypeLabel") as Label
	nameLabel=get_node("MarginContainer/HBoxContainer/nameLabel") as Label
	#valueLabel=get_node("MarginContainer/HBoxContainer/valueLabel") as Label
	valueLabel=get_node("MarginContainer/HBoxContainer/ScrollContainer/valueLabel") as Label

func _setValueOnRun(value:Variant)->void:
	pass

func _getValueOnRun()->Variant:
	#print("onran di panel: ",str(variableValueOnRun))
	return variableValueOnRun

func _synchronize()->void:
	#print(RecognizedNodes.enumBasicDataTypeShort.keys()[variableType-1]," -=- ",variableType)
	#dataTypeLabel.text=str(variableType)
	match [variableType,arrayType]:
		[RecognizedNodes.enumBasicDataType.DataGrid,_]:
			print("VARIABLEPANEL: "+str(arrayType))
			dataTypeLabel.text=RecognizedNodes.enumBasicDataTypeShort.keys()[variableType]+"::"+RecognizedNodes.enumBasicDataTypeShort.keys()[arrayType]
			#dataTypeLabel.text="jomok"
		[RecognizedNodes.enumBasicDataType.Array,_]:
			print("VARIABLEPANEL: "+str(arrayType))
			dataTypeLabel.text=RecognizedNodes.enumBasicDataTypeShort.keys()[variableType]+":"+RecognizedNodes.enumBasicDataTypeShort.keys()[arrayType]
		[_,_]:
			dataTypeLabel.text=RecognizedNodes.enumBasicDataTypeShort.keys()[variableType]
			
	#if variableType==RecognizedNodes.enumBasicDataType.Array:
		#dataTypeLabel.text=RecognizedNodes.enumBasicDataTypeShort.keys()[variableType]+":"+RecognizedNodes.enumBasicDataTypeShort.keys()[arrayType]
	#else:dataTypeLabel.text=RecognizedNodes.enumBasicDataTypeShort.keys()[variableType]
	nameLabel.text=variableName
	#variableValueOnRun=variableValue
	valueLabel.text=str(variableValue)
	#print("onran::> ",str(variableValueOnRun))
	pass

func _generateNew(varName: String, varDataType: RecognizedNodes.enumBasicDataType,arrType:RecognizedNodes.enumBasicDataType,arrType2:RecognizedNodes.enumBasicDataType, varValue: Variant)->void:
	_initialize()
	#print("test: ",varName," - ", varDataType," - ", varValue)
	variableName=varName
	if varDataType in [RecognizedNodes.enumBasicDataType.Array,RecognizedNodes.enumBasicDataType.DataGrid]:
		arrayType=arrType
		#arrayType2=RecognizedNodes.enumBasicDataType.None
	#elif varDataType==RecognizedNodes.enumBasicDataType.DataGrid:
		#arrayType=arrType
	
		#if arrayType==RecognizedNodes.enumBasicDataType.Array:
			#arrayType2=arrType2
		#else:arrayType2=RecognizedNodes.enumBasicDataType.None
		
	else:arrayType=RecognizedNodes.enumBasicDataType.None
	variableType=varDataType
	variableValue=varValue
	variableValueOnRun=variableValue
	print("variablePanel1: ")
	_synchronize()
	pass

func _gui_input(event: InputEvent) -> void:
	if(event is InputEventMouseButton):
		if(event.is_pressed()):
			if(event.button_index==MOUSE_BUTTON_RIGHT):
				showOption.emit()
			elif(event.button_index==MOUSE_BUTTON_LEFT):
				clickedState.emit(true)
		elif(event.is_released()):
			clickedState.emit(false)
	#elif(event is InputEventMouseButton):
		#dragged.emit()

func _on_option_button_down() -> void:
	showOption.emit()
	pass
