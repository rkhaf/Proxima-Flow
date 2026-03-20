extends Control
class_name Workspace

const ADD_VARIABLE_SCENE = preload("res://scenes/teknikal/addVariableScene.tscn")

@onready var addNodePanelScene: PanelContainer = $VBoxContainer/Control/Node/AddNodePanelScene
@onready var graph_edit: GraphEdit = $VBoxContainer/Control/GraphEdit
@onready var printing_module_scene:= $VBoxContainer/Control/Node/printingModuleScene as PrintingModule
@export var tab:tabScene

var totalVariables:Array[variablePanel]
var pointerContext:Node=null

func _ready() -> void:
	_refresh()
	pass

func focus_on_node(node: Node) -> void:
	if node == null:
		return

func _getGraphNode(nodeName:StringName)->nodeScene:
	for child in graph_edit.get_children():
		if child is nodeScene and child.name == nodeName:
			return child
	return null

func _getPortsByNodeConnection(byNode:StringName,byPort:int,targetLeftSide:bool)->int:
	for conn in graph_edit.get_connection_list():
		if conn.from_node==_getGraphNodeByPort(true,_getGraphNode(byNode),byPort) and conn.to_node==byNode:
			#print("node hasil search: ",str(conn.from_node)," port dari node tsb: ",str(conn.from_port))
			if targetLeftSide:return conn.from_port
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
	if(!to_node==from_node):
		for conn in connections:
			if(((_getGraphNode(from_node).get_output_port_type(from_port)==0 and _getGraphNode(to_node).get_input_port_type(to_port)==0))):
				if (conn.from_port==from_port and conn.from_node==from_node):
					graph_edit.disconnect_node(conn.from_node, conn.from_port, conn.to_node, conn.to_port)
			if conn.to_node == to_node and conn.to_port == to_port:
				#if(str(_getGraphNode(conn.values()[0]).name)=="branchNode"):
					#_getGraphNode(conn.values()[0]).executeNode[absi(_getPortsByNodeConnection(conn.to_node,conn.from_port,false))]=null
				#_getGraphNode(conn.values()[0]).nextNode=null
				graph_edit.disconnect_node(conn.from_node, conn.from_port, conn.to_node, conn.to_port)
		graph_edit.connect_node(from_node, from_port, to_node, to_port)
		
		#_getGraphNode(from_node).nextNode=_getGraphNode(to_node)
		_getGraphNode(from_node)._newConnectionsAdded(from_port,to_port)
		_getGraphNode(to_node)._newConnectionsAdded(from_port,to_port)
		#_testLabelAdd()
		_refresh()

func _on_graph_edit_disconnection_request(from_node: StringName, from_port: int, to_node: StringName, to_port: int) -> void:
	graph_edit.disconnect_node(from_node, from_port, to_node, to_port)
	#_getGraphNode(from_node).nextNode=null
	_getGraphNode(from_node)._newConnectionsDisconnected(from_port,to_port)
	_getGraphNode(to_node)._newConnectionsDisconnected(from_port,to_port)
	#_testLabelAdd()
	_refresh()

func _on_graph_edit_node_selected(_node: Node) -> void:

	pass # Replace with function body.

func _on_graph_edit_popup_request(at_position: Vector2) -> void:

	if(pointerContext==null):
		addNodePanelScene.visible=!addNodePanelScene.visible
		addNodePanelScene.global_position=Vector2(at_position.x+5,at_position.y+5)

func _on_graph_edit_delete_nodes_request(nodes: Array[StringName]) -> void:
	for node in nodes:
		_getGraphNode(node).queue_free()
	await get_tree().create_timer(0.01).timeout
	_refresh()

func _analyzeFlow()->void:
	print("\n------------\n")
	for node in graph_edit.get_children():
		if(node is nodeScene):
			#print("yea "+str(node))
			#node.nextNode.clear()
			for portIndex in range(len(node.nextNode)):
				node.nextNode[portIndex]=null;
	for conn in graph_edit.get_connection_list():
		var nodeSkrg:=_getGraphNode(conn.get("from_node")) as nodeScene
		var portSkrg:int=int(conn.get("from_port"))
		var nodeTarget:=_getGraphNode(conn.get("to_node")) as nodeScene
		var portTarget:int=int(conn.get("to_port"))
		
		nodeSkrg.nextNode[portSkrg]=nodeTarget

func _refresh()->void:
	tab._updateNodes(graph_edit.get_children().filter(func(drs):return drs.name!="_connection_layer"))
	pass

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

func _on_graph_edit_gui_input(event: InputEvent) -> void:

	if(event is InputEventMouseButton):
		if(event is InputEventMouseButton and event.pressed and event.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN,MOUSE_BUTTON_LEFT,MOUSE_BUTTON_MIDDLE]):
			addNodePanelScene.hide()
			tab._forceCloseAllPanel()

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
		_analyzeFlow()
		#print(str(graph_edit.connections))
		for child in graph_edit.get_children():
			if child.name=="startNode":
				child._eksekusi()
				pass
	pass # Replace with function body.
