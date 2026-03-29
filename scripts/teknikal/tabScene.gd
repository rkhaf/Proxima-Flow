extends Control
class_name tabScene

@export var workspace:Workspace

@onready var motherNodes: VBoxContainer = $MarginContainer/VBoxContainer/HBoxContainer/tabPanel/TAB_NODES/MarginContainer/PanelContainer/MarginContainer/HFlowContainer

#@onready var v_box_container: VBoxContainer = $MarginContainer/VBoxContainer/HBoxContainer/tabPanel/TAB_VARIABLES/MarginContainer/PanelContainer/MarginContainer/HFlowContainer/ScrollContainer/VBoxContainer
@onready var motherVariables: VBoxContainer = $MarginContainer/VBoxContainer/HBoxContainer/tabPanel/TAB_VARIABLES/MarginContainer/PanelContainer/MarginContainer/HFlowContainer/ScrollContainer/VBoxContainer
@onready var tabPanel: TabContainer = $MarginContainer/VBoxContainer/HBoxContainer/tabPanel

@onready var add_variable_window: Window = $addVariableWindow
@onready var add_variable_panel: addVariablePanel = $addVariableWindow/addVariablePanel

#@onready var add_variable_panel: addVariablePanel =$addVariableWindow/ScrollContainer/addVariablePanel
@onready var slider: PanelContainer = $MarginContainer/VBoxContainer/HBoxContainer/PanelContainer

@onready var option_variable_window:= $optionVariableWindow as Window
@onready var option_variable_panel:= $optionVariableWindow/optionVariablePanel as OptionVariablePanel

@onready var edit_variable_window:  = $editVariableWindow as Window
@onready var edit_variable_panel:  = $editVariableWindow/editVariablePanel as editVariablePanel
@onready var varDragWindow:= $varDrag as Window
@onready var varPanelDrag:  = $varDrag/AspectRatioContainer/variablePanel as variablePanel
@onready var getsetPanelWindow: Window = $getsetPanel

@export var totalVariables:Array[variablePanel]

signal runPressed()

var tempSize:Vector2=size
var dragState:bool=false
var draggedVariable:variablePanel
var resizing:bool

var totalNodes:Array[Node]

var variablePanell:PackedScene=preload("res://scenes/teknikal/variable_panel.tscn")

func _ready() -> void:
	add_variable_panel.workspace=workspace

func _on_panel_container_mouse_exited() -> void:
	if(slider.custom_minimum_size.x>10.0):
		#slider.custom_minimum_size.x=10.0
		#var tween:=get_tree().create_tween()
		#tween.tween_property(slider,"custom_minimum_size",Vector2(10.0,590.07),0.05)
		#tween.play()
		Tools._tweener(slider,"custom_minimum_size",Vector2(10.0,0),0.05)
		#mouse_default_cursor_shape = Control.CURSOR_ARROW
		pass
	pass # Replace with function body.

func _on_panel_container_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			resizing = true
		else:
			resizing = false
	elif event is InputEventMouseMotion:
		if resizing:
			#if size.x<get_viewport_rect().size.x/2:
			
			#size.x += event.relative.x
			#size.x=clampf(size.x,0,get_viewport_rect().size.x/1.5)
			
			tempSize.x += event.relative.x
			tempSize.x=clampf(tempSize.x,0,get_viewport_rect().size.x/1.5)
			if tempSize.x<=212+20 and tempSize.x>=212-20:
				size.x=212
			else:
				size.x=tempSize.x
			#print(str(tempSize.x))
			#if size.x
		else:
			Tools._tweener(slider,"custom_minimum_size",Vector2(25.0,0),0.05)
	#print("tabScene: "+str(tabPanel.size))
	#print("tabScene2: "+str(tabPanel.get_combined_minimum_size()))
	
			#mouse_default_cursor_shape = Control.CURSOR_HSIZE
		#if(event is InputEventMouseMotion):
			#if(slider.custom_minimum_size.x<=10.0):
				#var tween:=get_tree().create_tween()
				#Tools._tweener(slider,"custom_minimum_size",Vector2(25.0,590.07),0.05)
			#if(event is InputEventMouseButton and event.button_index==MOUSE_BUTTON_LEFT and event.is_pressed()):
			##if(event is InputEventMouseButton and event.button_index==MOUSE_BUTTON_LEFT and event.is_pressed()):
				##tabPanel.visible=!tabPanel.visible
				#print("yess")


func _updateVariables()->void:
	totalVariables.clear()
	for child in motherVariables.get_children():
		totalVariables.append(child)
	workspace.totalVariables=totalVariables
	pass

func _updateNodes(arr:Array[Node])->void:
	#print("terima-> ",str(arr))
	for node in motherNodes.get_children():
		node.queue_free()
	for node in arr:
		var newBtn=Button.new()
		
		newBtn.text=node.title
		newBtn.add_theme_stylebox_override("focus",StyleBoxEmpty.new())
		motherNodes.add_child(newBtn)
		newBtn.button_down.connect(Callable(self,"_nodeClicked").bind(node))

func _nodeClicked(nod:Node)->void:
	#workspace._getGraphNode(nod.name).selected=true
	workspace.focus_on_node(nod)
	pass

func _on_add_var_button_down() -> void:
	_forceCloseAllPanel()
	#add_variable_window.reset_size()
	add_variable_window.show()
	add_variable_panel._synchronize()
	#_on_add_variable_panel_synchronized()
	
	#var newVarPanel=variablePanel.instantiate()
	#motherVariables.add_child(newVarPanel)
	pass # Replace with function body.

func _on_add_variable_panel_confirmed(varName: String, varDataType: int,arrType:RecognizedNodes.enumBasicDataType,arrType2:RecognizedNodes.enumBasicDataType, varValue: Variant) -> void:
	var newVarPanel:=variablePanell.instantiate() as variablePanel
	#print("varDataType:> ",str(varDataType))
	newVarPanel._generateNew(varName, varDataType,arrType,arrType2, varValue)
	#newVarPanel.variableName=varName
	#newVarPanel.variableType=varDataType
	#newVarPanel.variableValue=varValue
	motherVariables.add_child(newVarPanel)
	newVarPanel.clickedState.connect(Callable(self,"_varPanelDragged").bind(newVarPanel))
	#newVarPanel.clickedState.connect(self._varPanelDragged)
	newVarPanel.showOption.connect(Callable(self,"_showVariableOption").bind(newVarPanel))
	add_variable_window.hide()
	_updateVariables()
	await get_tree().process_frame
	#print("created")
	pass # Replace with function body.

func _varPanelDragged(boolVal:bool,varPanel:variablePanel)->void:
	if(boolVal):
		dragState=true
		draggedVariable=varPanel
		varDragWindow.position=Vector2(get_global_mouse_position().x+5,get_global_mouse_position().y+5)
		varPanelDrag._generateNew(varPanel.variableName,varPanel.variableType,varPanel.arrayType,varPanel.arrayType2, varPanel.variableValue)
		varDragWindow.show()
		getsetPanelWindow.hide()
	else:
		var rect = Rect2(global_position, size)
		if !rect.has_point(get_global_mouse_position()):
			dragState=false
			getsetPanelWindow.show()
			getsetPanelWindow.position=get_global_mouse_position()
		varDragWindow.hide()
		
	#print(str(draggedVariable))
	pass

func _showVariableOption(varPanel:variablePanel)->void:
	#print("showOps")
	#option_variable_window.show()
	print(str(option_variable_window.visible))
	option_variable_window.visible=!option_variable_window.visible
	option_variable_panel._setTargetVariable(varPanel)
	#print("==>",str(varPanel.nameLabel.text))
	pass

func _on_add_variable_panel_cancelled() -> void:
	add_variable_window.hide()
	add_variable_panel._synchronize()
	pass # Replace with function body.

func _on_add_variable_window_close_requested() -> void:
	add_variable_window.hide()
	pass # Replace with function body.

func _on_option_variable_panel_edit_variable() -> void:
	option_variable_window.hide()
	edit_variable_window.show()
	edit_variable_panel._setData(option_variable_panel.targetedVariable)
	_updateVariables()
	edit_variable_window.size.y=edit_variable_window.get_contents_minimum_size().y
	#edit_variable_window.reset_size()
	#print("tabSceneTest1: "+str(edit_variable_window.get_contents_minimum_size()))
	pass # Replace with function body.


func _on_edit_variable_window_close_requested() -> void:
	edit_variable_window.hide()
	edit_variable_window.position=Vector2(216,60)
	pass # Replace with function body.

func _on_option_variable_window_close_requested() -> void:
	option_variable_window.hide()
	pass # Replace with function body.

func _on_edit_variable_panel_edit_confirmed(varName: String, varValue: Variant) -> void:
	#print("confirmd >>",str(varName)," - ",str(varValue))
	option_variable_panel.targetedVariable.variableName=varName
	option_variable_panel.targetedVariable.variableValue=varValue
	option_variable_panel.targetedVariable._synchronize()
	for getVarNode in option_variable_panel.targetedVariable.arrGetSetNodeCollections:
		if getVarNode!=null:
			getVarNode._setVariableTarget(option_variable_panel.targetedVariable)
	edit_variable_window.hide()
	_updateVariables()
	pass # Replace with function body.

func _on_option_variable_panel_delete_variable() -> void:
	for getVarNode in option_variable_panel.targetedVariable.arrGetSetNodeCollections:
		if getVarNode!=null:
			getVarNode._varDeleted()
	option_variable_panel.targetedVariable.queue_free()
	option_variable_window.hide()
	_updateVariables()
	pass # Replace with function body.

func _forceCloseAllPanel()->void:
	add_variable_window.hide()
	edit_variable_window.hide()
	option_variable_window.hide()
	varDragWindow.hide()
	getsetPanelWindow.hide()
	if workspace!=null:
		workspace.addNodePanelScene.hide()
		workspace.addNodePanelScene._collapseCategories()

func _input(event: InputEvent) -> void:
	#if(event is InputEventAction and event.is_action_pressed("ui_accept")):
		#for vars in workspace.totalVariables:
			#if(vars.variableName==)
	var rect = Rect2(global_position, size)
	if(event is InputEventMouseButton and event.is_pressed()):
		if rect.has_point(get_global_mouse_position()):
			_forceCloseAllPanel()
			
		
	if(dragState):
		#print('iffed')
		varDragWindow.position=Vector2(get_global_mouse_position().x+5,get_global_mouse_position().y+5)
		pass

func _on_get_button_pressed() -> void:
	#workspace._spawnNode("res://scenes/nodeScenes/variableGetSet/variableGetNode.tscn",get_global_mouse_position())
	if(draggedVariable):workspace._spawnGetVarNode(draggedVariable)
	else:print("kosong")
	draggedVariable=null
	_forceCloseAllPanel()
	pass # Replace with function body.


func _on_set_button_pressed() -> void:
	if(draggedVariable):workspace._spawnSetVarNode(draggedVariable)
	else:print("kosong")
	draggedVariable=null
	_forceCloseAllPanel()
	pass # Replace with function body.


func _on_gui_input(event: InputEvent) -> void:
	if(event is InputEventMouseButton and event.is_pressed()):
	#if(event is InputEventMouseMotion):
		#_forceCloseAllPanel()
		#print("all")
		pass
	pass # Replace with function body.


func _on_mouse_entered() -> void:
	if workspace!=null:
		workspace.pointerContext=self
	pass # Replace with function body.


func _on_mouse_exited() -> void:
	if workspace!=null:
		workspace.pointerContext=null
	pass # Replace with function body.


func _on_edit_variable_panel_edit_cancelled() -> void:
	_forceCloseAllPanel()
	pass # Replace with function body.

func _on_add_variable_panel_synchronized() -> void:
	if add_variable_panel and add_variable_window:
		await get_tree().process_frame
		add_variable_window.size=add_variable_panel.get_combined_minimum_size()
		
	pass # Replace with function body.

func _on_run_button_down() -> void:
	#print("yea bitch")
	runPressed.emit()
	pass # Replace with function body.
