extends PanelContainer
class_name addNodePanelSceneClass

@onready var v_box_container: = $MarginContainer/VBoxContainer as VBoxContainer
@onready var category_extend: = $Node/categoryExtend as HBoxContainer


@export var graph:GraphEdit
@export var workspace:Workspace

func _ready() -> void:
	for category in RecognizedNodes.availableNodes.keys():
		var categoryButton:=Button.new() as Button
		var categoryExtend:=category_extend.duplicate() as HBoxContainer
		
		categoryButton.icon=load("res://assets/icons/unToggled.png")
		categoryButton.text=category
		categoryButton.toggle_mode=true
		categoryButton.pressed.connect(_categoryClicked.bind(categoryButton,categoryExtend))
		categoryButton.focus_mode=Control.FOCUS_NONE
		
		v_box_container.add_child(categoryButton)
		v_box_container.add_child(categoryExtend)
		
		#categoryExtend.show()
		#print(str(category))
		#RecognizedNodes.availableNodes.
		for button in RecognizedNodes.availableNodes.get(category).keys():
			#print(button)
			var nodeButton=Button.new() as Button
			var hierarchLabel=Label.new() as Label
			#hierarchLabel.text="└──"
			hierarchLabel.text=" >"
			hierarchLabel.size_flags_vertical=Control.SIZE_EXPAND_FILL
			nodeButton.text=button
			nodeButton.button_down.connect(Callable(self,"_nodeClicked").bind(nodeButton,categoryButton))
			categoryExtend.get_child(0).add_child(hierarchLabel)
			categoryExtend.get_child(1).add_child(nodeButton)
		#print("\n")
	
	#for node in RecognizedNodes.nodeDict.keys():
		#var newButton:=Button.new()
		#newButton.text=node
		#newButton.alignment=HORIZONTAL_ALIGNMENT_LEFT
		#newButton.button_down.connect(Callable(self,"_nodeClicked").bind(newButton))
		#v_box_container.add_child(newButton)
		
		

func _categoryClicked(btn:Button,categoryExtend:HBoxContainer=null)->void:
	#print(str(btn.button_pressed))
	btn.icon=load("res://assets/icons/toggled.png") if btn.button_pressed else load("res://assets/icons/unToggled.png")
	#print(str(btn.icon))
	if categoryExtend!=null:categoryExtend.visible=btn.button_pressed
	pass

func _nodeClicked(btn:Button,categoryButton:Button)->void:
	var slctdNode:=load(RecognizedNodes.availableNodes.get(categoryButton.text).values()[RecognizedNodes.availableNodes.get(categoryButton.text).keys().find(btn.text)]).instantiate() as nodeScene
	slctdNode.position_offset=(graph.get_global_mouse_position()/graph.zoom)+(graph.scroll_offset/graph.zoom)
	slctdNode.workspace=workspace
	slctdNode.graphEdit=graph
	#print("addNodePanel1: "+str(slctdNode.name))
	graph.add_child(slctdNode)
	workspace._refresh()
	self.hide()
	pass

#func _nodeSpawn(nodeName:StringName,nodeRef:nodeScene=null)->nodeScene:
func _pasteNode(copiedNodes:Array[nodeScene],mousePos:bool=true)->Array[nodeScene]:
	var mouse = graph.get_local_mouse_position()
	var newNodes:Array[nodeScene]=[]
	#var mouse = graph_edit.get_local_mouse_position()
	var anchor_pos = (mouse + graph.scroll_offset) / graph.zoom

	var min_pos := Vector2(INF, INF)
	var max_pos := Vector2(-INF, -INF)
	
	for node in copiedNodes:
		if node!=null:
			min_pos.x = min(min_pos.x, node.position_offset.x)
			min_pos.y = min(min_pos.y, node.position_offset.y)
			max_pos.x = max(max_pos.x, node.position_offset.x)
			max_pos.y = max(max_pos.y, node.position_offset.y)

	var old_anchor = (min_pos + max_pos) / 2.0
	
	var delta = anchor_pos - old_anchor
	for node in copiedNodes:
		if node !=null:
			var newNode:=node.duplicate() as nodeScene
			node.selected=false
			newNode.selected=true
			newNode.workspace=workspace
			newNode.graphEdit=graph
			graph.add_child(newNode)
			newNodes.append(newNode)
			
			if mousePos:
				newNode.position_offset=node.position_offset+delta
			else:
				newNode.position_offset=Vector2(node.position_offset.x+25,node.position_offset.y+25)
	workspace._refresh()
	return newNodes

func _nodeSpawn(node:nodeScene,nodeRef:nodeScene=null)->nodeScene:
	var slctdNode:nodeScene

	if nodeRef!=null:#
		slctdNode=nodeRef.duplicate()
		slctdNode.position_offset=Vector2(nodeRef.position_offset.x+15,nodeRef.position_offset.y+15)

	else:
		slctdNode=load(RecognizedNodes.availableNodes.get(RecognizedNodes.nodeCategories.get(node.title)).get(node.title)).instantiate()
		var mouse_pos = graph.get_local_mouse_position()
		#var minPos:=Vector2(INF,INF)  
		var graph_pos = (graph.get_local_mouse_position() + graph.scroll_offset) / graph.zoom

		
		slctdNode.position_offset=graph_pos

	slctdNode.workspace=workspace
	slctdNode.graphEdit=graph
	graph.add_child(slctdNode)
	workspace._refresh()
	self.hide()
	return slctdNode

func _collapseCategories()->void:
	#for categoryButton in v_box_container.get
	for category in v_box_container.get_children():
		if category is HBoxContainer:
			category.hide()
		if category is Button and category.toggle_mode:
			category.button_pressed=false
			_categoryClicked(category)
	pass
