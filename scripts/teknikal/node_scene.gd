extends GraphNode
class_name nodeScene

#@export var category:String=""

var workspace:Workspace=null
var graphEdit:GraphEdit=null
var nextNode:Array[nodeScene]=[null]

#const defSlotColor:=Color8(159,159,159,255)

#signal _newConnectionsAdded(to_port:int)

func _return()->Variant:
	for conn in graphEdit.get_connection_list():
		#print(str(conn.from_node))
		#if workspace._getGraphNode(conn.from_node).get_input_port_type(conn.from_port)!=0 or workspace._getGraphNode(conn.to_node).get_output_port_type(conn.to_port)!=0:
		if workspace._getGraphNode(conn.from_node)==self and self.get_output_port_type(conn.from_port)!=0:
			#_blinkSlot(true,self,0,Color.YELLOW,self.get_slot_color_left(0))
			#_blinkSlot(true,self,conn.from_port,Color.YELLOW,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.values()[self.get_output_port_type(0)]))
			#_blinkSlot(false,self,conn.from_port,Color.YELLOW,Color.WHEAT)
			_blinkSlot(false,self,conn.from_port,Color.YELLOW,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.values()[self.get_output_port_type(conn.from_port)]))

			#print("nodeSceneTest1: "+str(self.get_output_port_type(conn.from_port)))
			#print("nodeSceneTest2: "+str(RecognizedNodes.enumBasicDataType.keys()[self.get_output_port_type(conn.from_port)]))
			#print("nodeSceneTest3: "+str(RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.values()[self.get_output_port_type(conn.from_port)])))
			#print(str(workspace._getGraphNode(workspace._getGraphNodeByPort(false,self,conn.from_port))))
			
			#_blinkSlot(true,workspace._getGraphNode(workspace._getGraphNodeByPort(false,self,conn.from_port)),conn.to_port,Color.YELLOW,Color.WHEAT)
			_blinkSlot(true,workspace._getGraphNode(workspace._getGraphNodeByPort(false,self,conn.from_port)),conn.to_port,Color.YELLOW,RecognizedNodes.dictColorSlot.get(RecognizedNodes.enumBasicDataType.values()[workspace._getGraphNode(workspace._getGraphNodeByPort(false,self,conn.from_port)).get_input_port_type(conn.to_port)]))

		#if workspace._getGraphNode(conn.to_node)==self and self.get_input_port_type(conn.to_port)!=0:
			#_blinkSlot(true,self,conn.to_port,Color.YELLOW,Color.WHEAT)
			#print("nodeSceneToNode: "+str(self))
		#print("nodeScenePrint1: "+str(self)+" / "+str(self.get_input_port_type(conn.to_port))+" / "+str(self.get_output_port_type(conn.from_port)))
	return null

func _init() -> void:
	self.mouse_entered.connect(_on_mouse_entered)
	self.mouse_exited.connect(_on_mouse_exited)

func _getNodeInput(port:int)->nodeScene:
	return workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,port))

func _blinkSlot(leftSide:bool,node:nodeScene,slot:int,color:Color,colorAfter:Color=RecognizedNodes.dictColorSlot.get(0))->void:
	#temp=colorAfter
	match leftSide:
		false:
			#node.set_slot_color_right(slot,color)
			node.set_slot_color_right(node.get_output_port_slot(slot),color)
			#node.get_input_port_slot(slot)
			await get_tree().create_timer(0.1).timeout
			#node.set_slot_color_right(slot,colorAfter)
			node.set_slot_color_right(node.get_output_port_slot(slot),colorAfter)
		true:
			#node.set_slot_color_left(slot,color)
			node.set_slot_color_left(node.get_input_port_slot(slot),color)
			await get_tree().create_timer(0.1).timeout
			#node.set_slot_color_left(slot,colorAfter)
			node.set_slot_color_left(node.get_input_port_slot(slot),colorAfter)
	#node.set_slot_color_right(slot,color)
	#await get_tree().create_timer(0.1).timeout
	#node.set_slot_color_right(slot,defSlotColor)
	pass 

func _eksekusi()->void:
	#self.set_slot_color_right(0,Color.GREEN)
	_blinkSlot(false,self,0,Color.GREEN)
	#print("NodeScene, Node Skrg: "+str(self.name))
	if(nextNode[0]):
		_blinkSlot(true,nextNode[0],0,Color.GREEN)
		#nextNode[0].set_slot_color_left(0,Color.GREEN)
		nextNode[0]._eksekusi()
		await get_tree().create_timer(0.1).timeout
		#nextNode[0].set_slot_color_left(0,RecognizedNodes.dictColorSlot.values()[0])
	#await get_tree().create_timer(0.1).timeout
	#self.set_slot_color_right(0,defSlotColor)

func _newConnectionsAdded(_from_port:int,_to_port:int) -> void:
	#print("nodeScene: ",str(to_port))
	pass # Replace with function body.

func _newConnectionsDisconnected(_from_port:int,_to_port:int)->void:
	#print("nodeScene: ",str(_port))
	pass

func _on_mouse_entered() -> void:
	if workspace!=null:
		workspace.pointerContext=self
	pass # Replace with function body.

func _on_mouse_exited() -> void:
	if workspace!=null:
		workspace.pointerContext=null
	pass # Replace with function body.
