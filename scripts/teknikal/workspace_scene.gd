extends Control
class_name Workspace

const ADD_VARIABLE_SCENE = preload("res://scenes/teknikal/addVariableScene.tscn")

@onready var addNodePanelScene: = $VBoxContainer/Control/Node/AddNodePanelScene as addNodePanelSceneClass
@onready var graph_edit: GraphEdit = $VBoxContainer/Control/GraphEdit
@onready var printing_module_scene:= $VBoxContainer/Control/Node/printingModuleScene as PrintingModule
@export var tab:tabScene

var totalVariables:Array[variablePanel]
var pointerContext:Node=null
var selectedNodes:Array[nodeScene]=[]

var mappingNode:Dictionary={}
var clipboardNodes:Array[nodeScene]=[]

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
	if not _node in selectedNodes:
		selectedNodes.append(_node)
	pass # Replace with function body.

func _on_graph_edit_node_deselected(_node: Node) -> void:
	if _node in selectedNodes:
		selectedNodes.erase(selectedNodes.get(selectedNodes.find(_node)))
	pass # Replace with function body.

#func _input(event: InputEvent) -> void:
	#print(str(selectedNodes))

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
	#print("\n------------\n")
	for node in graph_edit.get_children():
		if(node is nodeScene):
			#print("yea "+str(node))
			#node.nextNode.clear()
			for portIndex in range(len(node.nextNode)):
				node.nextNode[portIndex]=null;
	#print("\n//////"+str(graph_edit.get_connection_list())+"//////\n")
	for conn in graph_edit.get_connection_list():
		var nodeSkrg:=_getGraphNode(conn.get("from_node")) as nodeScene
		var portSkrg:int=int(conn.get("from_port"))
		var nodeTarget:=_getGraphNode(conn.get("to_node")) as nodeScene
		var portTarget:int=int(conn.get("to_port"))
		
		if nodeSkrg.get_output_port_type(portSkrg)==0 and nodeTarget.get_input_port_type(portTarget)==0:
			nodeSkrg.nextNode[portSkrg]=nodeTarget
			#print("=====\n"+str(nodeSkrg))
			#print(str(nodeSkrg.nextNode))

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
	node.graphEdit=graph_edit
	_refresh()
	pass

func _spawnSetVarNode(varPanel:variablePanel)->void:
	var node:=load("res://scenes/nodeScenes/variableGetSet/variableSetNode.tscn").instantiate() as variableSetNode
	graph_edit.add_child(node)
	varPanel.arrGetSetNodeCollections.append(node)
	node._setVariableTarget(varPanel)
	node.position_offset=(graph_edit.get_global_mouse_position()/graph_edit.zoom)+(graph_edit.scroll_offset/graph_edit.zoom)
	node.workspace=self
	node.graphEdit=graph_edit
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


func _on_exit_pressed() -> void:
	get_tree().quit()
	pass # Replace with function body.


func _on_graph_edit_copy_nodes_request() -> void:
	clipboardNodes=selectedNodes.duplicate()

func _on_graph_edit_paste_nodes_request(mousePos:bool=true) -> void:
	mappingNode.clear()
	var newNodes:Array[nodeScene]=addNodePanelScene._pasteNode(clipboardNodes,mousePos)
	var tempOfFreedObjects:Array[int]=[]
	#print("newNodes: "+str(newNodes))
	print("clipboardNodesOld: "+str(clipboardNodes))
	#print("mappingNode: "+str(mappingNode))
	for index in range(len(clipboardNodes)-1,-1,-1):
		#print("element: "+str(clipboardNodes[index])+" valid?: "+str(is_instance_valid(clipboardNodes[index])))
		if is_instance_valid(clipboardNodes[index])==false:
			clipboardNodes.remove_at(index)
			#tempOfFreedObjects.append(index)

	print("clipboardNodesNew: "+str(clipboardNodes))
	for index in range(len(clipboardNodes)):
		#if len(newNodes)==len(clipboardNodes):
		#print(str(is_instance_valid(clipboardNodes[index])))
		if is_instance_valid(clipboardNodes[index]):
			#print("clipboardIndex: "+str(clipboardNodes[index]))
			#print("newNodesIndex: "+str(newNodes[index]))
			mappingNode[clipboardNodes[index]]=newNodes[index]
		else:clipboardNodes.erase(index)
	#print("clipboardNodes: "+str(clipboardNodes))
	#print("newNodes: "+str(newNodes))
	
	
	for conn in graph_edit.get_connection_list():
		var fromNode:=_getGraphNode(conn.from_node)
		var toNode:=_getGraphNode(conn.to_node)

		if fromNode in clipboardNodes and toNode in clipboardNodes:
			#var newFrom:nodeScene=null
			#if mappingNode[fromNode]!=null:
				#newFrom = mappingNode[fromNode]
			print(str(mappingNode)+" = "+str(fromNode))
			var newFrom := mappingNode[fromNode] as nodeScene
			var newTo := mappingNode[toNode] as nodeScene
			fromNode.selected=false
			toNode.selected=false
			newFrom.selected=true
			newTo.selected=true
			
			graph_edit.connect_node(newFrom.name,conn.from_port,newTo.name,conn.to_port)
	#mappingNode.clear()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		$testLabel.text=str(mappingNode)

#func _on_graph_edit_paste_nodes_request(refPos:bool=false) -> void:
	#mappingNode.clear()
	#if len(clipboardNodes)<=1:
		#addNodePanelScene._nodeSpawnAndMove(clipboardNodes)
		##for node in clipboardNodes:
			##var newNode:nodeScene=null
			##if refPos:
				##newNode=addNodePanelScene._nodeSpawn(node,node) as nodeScene
			##else:
				##newNode=addNodePanelScene._nodeSpawn(node,null) as nodeScene
			##mappingNode[node]=newNode
		##
		##for conn in graph_edit.get_connection_list():
			##var fromNode:=_getGraphNode(conn.from_node)
			##var toNode:=_getGraphNode(conn.to_node)
##
			##if fromNode in clipboardNodes and toNode in clipboardNodes:
				##var newFrom := mappingNode[fromNode] as nodeScene
				##var newTo := mappingNode[toNode] as nodeScene
				##fromNode.selected=false
				##toNode.selected=false
				##newFrom.selected=true
				##newTo.selected=true
				##
				##graph_edit.connect_node(newFrom.name,conn.from_port,newTo.name,conn.to_port)
	#else:
		#addNodePanelScene._nodeSpawnAndMove(clipboardNodes)

#func _input(event: InputEvent) -> void:
	#print("Copied: "+str(clipboardNodes)+" = Selected: "+str(selectedNodes))

func _on_graph_edit_duplicate_nodes_request() -> void:
	_on_graph_edit_copy_nodes_request()
	_on_graph_edit_paste_nodes_request(false)
	pass

#func _on_graph_edit_duplicate_nodes_request() -> void:
	#if len(selectedNodes)>0:
		#print("=====\nworkspaceScene, nodeTerseleksi: "+str(selectedNodes))
		##for conn in graph_edit.has_connections()
		#var koneksi:Array[Dictionary]=[]
		#
		##print(str(graph_edit.get_connection_list()))
		##print(str(self.name))
		#for node in selectedNodes:
			#if node!=null:
				#var asser:=node as nodeScene
				#for conn in graph_edit.get_connection_list():
					#if conn.from_node==node.name:
						#koneksi.append(conn)
				#var newNode:= addNodePanelScene._nodeSpawn(node,node) as nodeScene
				#selectedNodes[selectedNodes.find(node)]=newNode
			#for child in graph_edit.get_children():
				#if child is nodeScene:
					#if child in selectedNodes:
						#child.selected=true
					#else:
						#child.selected=false

#func _input(event: InputEvent) -> void:
	#print(str(selectedNodes))
