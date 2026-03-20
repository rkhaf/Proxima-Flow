extends GraphNode
class_name nodeScene

var workspace:Workspace=null
var graphEdit:GraphEdit=null
var nextNode:Array[nodeScene]=[null]

const defSlotColor:=Color8(159,159,159,255)

#signal _newConnectionsAdded(to_port:int)

func _init() -> void:
	self.mouse_entered.connect(_on_mouse_entered)
	self.mouse_exited.connect(_on_mouse_exited)

func _getNodeInput(port:int)->nodeScene:
	return workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,port))

func _blinkSlot(leftSide:bool,node:nodeScene,slot:int,color:Color,colorAfter:Color=defSlotColor)->void:
	#temp=colorAfter
	match leftSide:
		false:
			node.set_slot_color_right(slot,color)
			await get_tree().create_timer(0.1).timeout
			node.set_slot_color_right(slot,colorAfter)
		true:
			node.set_slot_color_left(slot,color)
			await get_tree().create_timer(0.1).timeout
			node.set_slot_color_left(slot,colorAfter)
	#node.set_slot_color_right(slot,color)
	#await get_tree().create_timer(0.1).timeout
	#node.set_slot_color_right(slot,defSlotColor)
	pass 

func _eksekusi()->void:
	#self.set_slot_color_right(0,Color.GREEN)
	_blinkSlot(false,self,0,Color.GREEN)
	#print("NodeScene, Node Skrg: "+str(self.name))
	if(nextNode[0]):
		nextNode[0].set_slot_color_left(0,Color.GREEN)
		nextNode[0]._eksekusi()
		await get_tree().create_timer(0.1).timeout
		nextNode[0].set_slot_color_left(0,defSlotColor)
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
