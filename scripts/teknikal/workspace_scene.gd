extends Control
class_name Workspace

const ADD_VARIABLE_SCENE = preload("res://scenes/teknikal/addVariableScene.tscn")

@onready var addNodePanelScene: PanelContainer = $VBoxContainer/Control/Node/AddNodePanelScene
@onready var graph_edit: GraphEdit = $VBoxContainer/Control/GraphEdit
#@onready var runButton: Button = $PanelContainer/HBoxContainer/ru
@onready var printing_module_scene:= $VBoxContainer/Control/Node/printingModuleScene as PrintingModule
#@onready var add_variable_panel:= $Node/addVariablePanel as addVariablePanel


#@onready var tab: AspectRatioContainer = $Node/tab

@export var tab:tabScene

var totalVariables:Array[variablePanel]
var pointerContext:Node=null

#func _input(event: InputEvent) -> void:
	#$Node/Label.text=str(graph_edit.scroll_offset)
	#$Node/Label.text=str(graph_edit.zoom)

func _ready() -> void:
	#add_variable_panel.workspace=self
	_refresh()
	pass

func focus_on_node(node: Node) -> void:
	
	
	#var rect:Rect2=$Label.get_rect()
	#var rect2:Rect2=node.get_rect()
	#if node is nodeScene:
		##print("hel yea")
		#$Node/Label.text=str(rect.get_area())+" - "+str(node.global_position)
		#print(str(rect.has_point(node.global_position)))
	#if rect.has_area():
		#pass
	
	#var min_x = INF
	#var min_y = INF
	#var max_x = -INF
	#var max_y = -INF
	#
	#var pos = node.position_offset
	#var size = node.get_size()  # ukuran GraphNode
	#min_x = min(min_x, pos.x)
	#min_y = min(min_y, pos.y)
	#max_x = max(max_x, pos.x + size.x)
	#max_y = max(max_y, pos.y + size.y)
	#
	#var center = Vector2((min_x + max_x) / 2, (min_y + max_y) / 2)
	#graph_edit.zoom=1.210
	#graph_edit.scroll_offset = center - graph_edit.get_size() / (2 * graph_edit.zoom)
	
	#var visible_rect = Rect2(graph_edit.scroll_offset, graph_edit.get_size())
	#var center_pos = visible_rect.position + visible_rect.size / 2
	#center_pos -= node.size / 2
	#node.offset = center_pos
	#print("focusing")
	#print("node pos: ",str(node.position_offset))
	#graph_edit.zoom=1.5
	#graph_edit.scroll_offset=Vector2(node.position_offset.x/(graph_edit.scroll_offset.x/graph_edit.zoom),node.position_offset.y/graph_edit.scroll_offset.y)
	#graph_edit.scroll_offset=Vector2(node.position_offset.x+(32*node.position_offset.x),node.position_offset.y-(32*node.position_offset.y))
	if node == null:
		return

	# Dapatkan ukuran viewport dan posisi node
	#var viewport_size = graph_edit.get_viewport_rect().size
	#var node_rect = node.get_rect()
	
	# Hitung posisi tengah node
	#var node_center = node.global_position + node_rect.size / 2.0

	# Geser kamera GraphEdit ke tengah node
	#graph_edit.scroll_offset = (node_center * graph_edit.zoom) - viewport_size / 2.0
	#graph_edit.scroll_offset = node.global_position

#func _input(event: InputEvent) -> void:
	#if event.is_action_pressed("ui_cancel"):_getGraphNodeByPort()
	#if(addNodePanelScene.visible):
		##if(event is InputEventMouseButton and event.button_index==MOUSE_BUTTON_RIGHT and event.is_pressed()):
			##_gui_input(event)
		#
		#if(event is InputEventMouseButton and event.button_index==MOUSE_BUTTON_LEFT and event.is_pressed()):
			#addNodePanelScene.hide()

#func _gui_input(event: InputEvent) -> void:
	#if(event is InputEventMouseButton and event.button_index==MOUSE_BUTTON_RIGHT and event.is_pressed()):
		#addNodePanelScene.visible=!addNodePanelScene.visible
		#addNodePanelScene.global_position=Vector2(get_global_mouse_position().x+5,get_global_mouse_position().y+5)

#func _input(event: InputEvent) -> void:
	#if(event is InputEventMouseButton and event.button_index==MOUSE_BUTTON_RIGHT and event.is_pressed()):
		#addNodePanelScene.visible=!addNodePanelScene.visible
		#addNodePanelScene.global_position=get_global_mouse_position()
	#pass
func _getGraphNode(nodeName:StringName)->nodeScene:
	for child in graph_edit.get_children():
		if child is nodeScene and child.name == nodeName:
			return child
	return null

func _getPortsByNodeConnection(byNode:StringName,byPort:int,leftSide:bool)->int:
	for conn in graph_edit.get_connection_list():
		if conn.from_node==_getGraphNodeByPort(true,_getGraphNode(byNode),byPort) and conn.to_node==byNode:
			#print("node hasil search: ",str(conn.from_node)," port dari node tsb: ",str(conn.from_port))
			if leftSide:return conn.from_port
			else:return conn.to_port
	return -1

func _getGraphNodeByPort(leftSide:bool,node:nodeScene,port:int)->StringName:
	for conn in graph_edit.get_connection_list():
		#print(str(conn))
		if leftSide:
			if conn.to_node==node.name and conn.to_port==port:
			#print("get>> ",str(conn.from_node))
				return conn.from_node
		else:
			if conn.from_node==node.name and conn.from_port==port:
				#print("/// ",str(conn.to_node))
				return conn.to_node
			pass
		#return "null"
	return "null"

#func _getGraphNodeByNode(node:nodeScene)->void:
	#for child in graph_edit.get_children():
		#if child is nodeScene and child.
	#pass

func get_input_count(node_name: String, input_port: int) -> int:
	return graph_edit.get_connection_list().filter(func(conn):return conn.to_node == node_name and conn.to_port == input_port).size()

func get_output_count(node_name: String, output_port: int) -> int:
	return graph_edit.get_connection_list().filter(func(conn):return conn.from_node == node_name and conn.from_port == output_port).size()

func _testLabelAdd()->void:
	var tempStr:String=""
	for con in graph_edit.get_connection_list():
		tempStr+=str("\n"+str(con))
	$testLabel.text=tempStr

func _on_graph_edit_connection_request(from_node: StringName, from_port: int, to_node: StringName, to_port: int) -> void:
	var connections = graph_edit.get_connection_list()
	#print("\nworkspaceScene, 1")
	if(!to_node==from_node):
		#print("tahap1")
		for conn in connections:
			#print("workspaceScene, 5, "+str(conn.to_node)+" = "+str(to_node)+str(from_port)+" = "+str(to_port))
			if((get_output_count(from_node,from_port)>0 and (_getGraphNode(from_node).get_input_port_type(from_port)==0 and _getGraphNode(to_node).get_input_port_type(to_port)==0))):
			#if((get_output_count(from_node,from_port)>0 and (from_port==0 and to_port==0))):
				#print("tahap2")
				#print(str(_getGraphNode(to_node).get_input_port_type(to_port)))
				#print(str(str(conn.to_node)," - ",str(conn.to_port)))
				if (conn.from_node==from_node):# or conn.to_node==to_node):
					#print("workspaceScene, 2")
					#print(str(conn.from_node)," - ",str(conn.from_node)," - ",str(conn.to_node)," - ",str(conn.to_port))
					#print(str(conn))
					#print("fromNode: ",str(from_node)," toNode: ",str(to_node))
					#print("tahap3",str(conn.from_node)," - ",str(from_node))
					graph_edit.disconnect_node(conn.from_node, conn.from_port, conn.to_node, conn.to_port)
			#if( ((conn.to_node==to_node) and (from_port==to_port)) or ( (from_port==to_port)) ):
			if((conn.to_node==to_node) and (from_port==to_port)):
				print("yes")
				#print("workspaceScene, 4, "+str(conn.to_node)+" = "+str(to_node)+" = "+str(from_port)+" = "+str(to_port))
				#print("workspaceScene, 4 "+str(_getGraphNode(conn.from_node)))
				_getGraphNode(conn.from_node).nextNode=null
			if conn.to_node == to_node and conn.to_port == to_port: #auto diskonek klo inputnya ganda
				#print("tahap4")
				#print("workspaceScene, 3 "+str(_getGraphNode(conn.from_node)))
				#print(str(_getPortsByNodeConnection(to_node,)))
				_getGraphNode(from_node).nextNode=null
				graph_edit.disconnect_node(conn.from_node, conn.from_port, conn.to_node, conn.to_port)
		graph_edit.connect_node(from_node, from_port, to_node, to_port)
		#print(from_node, from_port, to_node, to_port)
		_getGraphNode(from_node).nextNode=_getGraphNode(to_node)
		_getGraphNode(from_node)._newConnectionsAdded(from_port,to_port)
		_getGraphNode(to_node)._newConnectionsAdded(from_port,to_port)
		#$testLabel.text=str(graph_edit.get_connection_list())
		_testLabelAdd()

func _on_graph_edit_disconnection_request(from_node: StringName, from_port: int, to_node: StringName, to_port: int) -> void:
	#print("discReq")
	graph_edit.disconnect_node(from_node, from_port, to_node, to_port)
	_getGraphNode(from_node).nextNode=null
	_getGraphNode(from_node)._newConnectionsDisconnected(from_port,to_port)
	_getGraphNode(to_node)._newConnectionsDisconnected(from_port,to_port)
	#$testLabel.text=str(graph_edit.get_connection_list())
	_testLabelAdd()
	#print(">>>> ",str(_getGraphNode(from_node).nextNode))

func _on_graph_edit_node_selected(_node: Node) -> void:
	#print(str(node.position_offset)," << asd")
	pass # Replace with function body.

func _on_graph_edit_popup_request(at_position: Vector2) -> void:
	#tab._forceCloseAllPanel()
	if(pointerContext==null):
		addNodePanelScene.visible=!addNodePanelScene.visible
		addNodePanelScene.global_position=Vector2(at_position.x+5,at_position.y+5)
	pass # Replace with function body.

func _on_graph_edit_delete_nodes_request(nodes: Array[StringName]) -> void:
	for node in nodes:
		_getGraphNode(node).queue_free()
	await get_tree().create_timer(0.01).timeout
	_refresh()

func _refresh()->void:
	tab._updateNodes(graph_edit.get_children().filter(func(drs):return drs.name!="_connection_layer"))
	#print(str(graph_edit.get_children().filter(func(drs):return drs.name!="_connection_layer" and not drs.is_queued_for_deletion())))
	
	pass


#func _on_run_button_down() -> void:
	##print(str(graph_edit.get_connection_list()))
	#if(_runCheck()):
		#for child in graph_edit.get_children():
			#if child.name=="startNode":
				#child._eksekusi()
	#pass # Replace with function body.

func _runCheck()->bool:
	for child in graph_edit.get_children():
		if child is variableGetNode:
			if child.deletedVariable:
				printing_module_scene._addLogSystem("Terdapat node getVariable yang tidak valid.")
				return false
			else:
				child._initializeValue()
				child._refresh()
				#return true
	return true


#func _on_graph_edit_connection_drag_started(from_node: StringName, from_port: int, is_output: bool) -> void:
	##print(str(_getGraphNode(from_node).get_output_port_type(from_port)))
	#pass # Replace with function body.


func _on_graph_edit_gui_input(event: InputEvent) -> void:
	#print(str(event))
	if(event is InputEventMouseButton):
		if(event is InputEventMouseButton and event.pressed and event.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN,MOUSE_BUTTON_LEFT,MOUSE_BUTTON_MIDDLE]):
			addNodePanelScene.hide()
			tab._forceCloseAllPanel()
	#if((event is InputEventMouseButton and (event.button_index==MOUSE_BUTTON_LEFT or event.button_index==MOUSE_BUTTON_MIDDLE) and event.is_pressed())):
		##or event is InputEventMouseMotion and event.):
		#addNodePanelScene.hide()
	#elif(event is InputEventMouseButton and event.button_index==MOUSE_BUTTON_MIDDLE and event.is_pressed()):
		#addNodePanelScene.hide()
	pass # Replace with function body.

#func _spawnNode(nodePath:String,_pos:Vector2=Vector2(0,0),_nodeObj:nodeScene=null)->void:
	#var node:=load(nodePath).instantiate() as nodeScene
	#node.position_offset=(graph_edit.get_global_mouse_position()/graph_edit.zoom)+(graph_edit.scroll_offset/graph_edit.zoom)
	#graph_edit.add_child(node)
	#pass

func _spawnGetVarNode(varPanel:variablePanel)->void:
	var node:=load("res://scenes/nodeScenes/variableGetSet/variableGetNode.tscn").instantiate() as variableGetNode
	graph_edit.add_child(node)
	varPanel.arrGetSetNodeCollections.append(node)
	node._setVariableTarget(varPanel)
	node.position_offset=(graph_edit.get_global_mouse_position()/graph_edit.zoom)+(graph_edit.scroll_offset/graph_edit.zoom)
	node.workspace=self
	_refresh()
	pass

func _spawnSetVarNode(varPanel:variablePanel)->void:
	var node:=load("res://scenes/nodeScenes/variableGetSet/variableSetNode.tscn").instantiate() as variableSetNode
	graph_edit.add_child(node)
	varPanel.arrGetSetNodeCollections.append(node)
	node._setVariableTarget(varPanel)
	node.position_offset=(graph_edit.get_global_mouse_position()/graph_edit.zoom)+(graph_edit.scroll_offset/graph_edit.zoom)
	node.workspace=self
	_refresh()
	pass


func _on_language_options_item_selected(index: int) -> void:
	match index:
		0:TranslationServer.set_locale("en")
		1:TranslationServer.set_locale("id")
		2:TranslationServer.set_locale("ig")
	pass # Replace with function body.


func _on_tab_run_pressed() -> void:
	if(_runCheck()):
		#print(str(graph_edit.connections))
		for child in graph_edit.get_children():
			if child.name=="startNode":
				child._eksekusi()
	pass # Replace with function body.
