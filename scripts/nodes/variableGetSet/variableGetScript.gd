extends nodeScene
class_name variableGetNode

@onready var select_variable_option:= $VBoxContainer/selectVariableOption as OptionButton
@onready var varNameLabel: = $VBoxContainer/RichTextLabel as RichTextLabel
@onready var warning:= $warning as Label


#var selectedVar2:StringName

#var variables:Array[variablePanel]
#var selectedVar:variablePanel
var deletedVariable:bool=false
var selectedVariable:variablePanel=null
@export var getOutputArr:Array=[null,null,null]

func _ret()->Variant:
	return getOutputArr[2]

func _eksekusi()->void:
	#_refresh()
	#_synchronize()
	pass

func _varDeleted()->void:
	#varNameLabel.text="deletedVariable"
	varNameLabel.text="[s]"+str(varNameLabel.text)
	varNameLabel.modulate=Color.RED
	deletedVariable=true
	warning.show()
	pass

func _initializeValue()->void:
	selectedVariable.variableValueOnRun=selectedVariable.variableValue
	pass

func _refresh()->void:
	#selectedVariable.variableValueOnRun=selectedVariable.variableValue
	#getOutputArr[2]=selectedVariable.variableValueOnRun
	getOutputArr[2]=selectedVariable._getValueOnRun()
	pass

func _return()->Variant:
	#_initializeValue()
	super._return()
	_refresh()
	#print("onran di get: ",str(selectedVariable.variableValueOnRun))
	#selectedVariable._synchronize()
	return getOutputArr[2]

func _returnVarPanel()->variablePanel:
	return selectedVariable

func _setVariableTarget(varPanel:variablePanel)->void:
	selectedVariable=varPanel
	varNameLabel.text=varPanel.variableName
	getOutputArr[2]=varPanel.variableValueOnRun
	match varPanel.variableType:
		RecognizedNodes.enumBasicDataType.Integer:#int
			self.set_slot_color_right(2,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.Integer))
			self.set_slot_type_right(2,RecognizedNodes.enumBasicDataType.Integer)
			pass
		RecognizedNodes.enumBasicDataType.Float:#flt
			self.set_slot_color_right(2,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.Float))
			self.set_slot_type_right(2,RecognizedNodes.enumBasicDataType.Float)
			pass
		RecognizedNodes.enumBasicDataType.String:#str
			self.set_slot_color_right(2,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.String))
			self.set_slot_type_right(2,RecognizedNodes.enumBasicDataType.String)
			pass
		RecognizedNodes.enumBasicDataType.Boolean:#bool
			self.set_slot_color_right(2,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.Boolean))
			self.set_slot_type_right(2,RecognizedNodes.enumBasicDataType.Boolean)
			pass
		RecognizedNodes.enumBasicDataType.Array:
			self.set_slot_color_right(2,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.Array))
			self.set_slot_type_right(2,RecognizedNodes.enumBasicDataType.Array)
		RecognizedNodes.enumBasicDataType.DataGrid:
			self.set_slot_color_right(2,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.DataGrid))
			self.set_slot_type_right(2,RecognizedNodes.enumBasicDataType.DataGrid)
	pass

#func _physics_process(_delta: float) -> void:
	#$Label2.text="onrun: "+str(selectedVariable.variableValueOnRun) + " - orval: "+str(selectedVariable.variableValue)+ " - ret: "+str(getOutputArr[2])
