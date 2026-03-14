extends PanelContainer
class_name OptionVariablePanel

@export var editVariableNode:editVariablePanel

var targetedVariable:variablePanel

signal editVariable
signal deleteVariable
signal addGet
signal addSet

func _setTargetVariable(target:variablePanel)->void:
	targetedVariable=target

func _on_edit_var_button_button_down() -> void:
	editVariable.emit()
	#editVariableNode.show()
	#editVariableNode._setData(targetedVariable)
	pass # Replace with function body.

func _on_delete_var_button_button_down() -> void:
	deleteVariable.emit()
	pass # Replace with function body.

func _on_get_var_button_button_down() -> void:
	addGet.emit()
	pass # Replace with function body.

func _on_set_var_button_button_down() -> void:
	addSet.emit()
	pass # Replace with function body.
