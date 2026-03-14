extends nodeScene

@onready var linedit=$HBoxContainer/LineEdit as LineEdit
var inputText:String=""

#func _input(event: InputEvent) -> void:
	#if event.is_action_pressed("ui_cancel"):
		##print("1>> ",str(workspace._getGraphNodeByPort(self,1)))
		##print("???>> ",str(workspace._getGraphNode(workspace._getGraphNodeByPort(self,1))))
		#print("???>> ",str(graphEdit.get_connection_list()))
		#if workspace._getGraphNode(workspace._getGraphNodeByPort(self,1)):
			#print("val: ",workspace._getGraphNode(workspace._getGraphNodeByPort(self,1)).getOutputArr[2])
		#else:
			#print(str(workspace))
			#print(str(workspace._getGraphNodeByPort(self,1)))

func _eksekusi()->void:
	#print("troia ",str(workspace._getGraphNode(workspace._getGraphNodeByPort(self,1)).getOutputArr[2]))
	#print("inputText: ",str(inputText)," linedit: ",str(linedit.get_text()))
	#print("eks1:> ",str(workspace._getGraphNode(workspace._getGraphNodeByPort(self,1))._return()))
	#print("eks3:> ",str(workspace._getGraphNode(workspace._getGraphNodeByPort(self,1)).valueA+workspace._getGraphNode(workspace._getGraphNodeByPort(self,1)).valueB))
	#print("eks2:> ",str(workspace._getGraphNode(workspace._getGraphNodeByPort(self,1))))
	#inputText=linedit.get_text()
	if workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)):
		#inputText=linedit.text
		#linedit.text="<- input"
		#print("detected")
		#print("???////>> ",str(get_slot_color_left(2)))
		_blinkSlot(true,self,2,Color.YELLOW,self.get_slot_color_left(2))
		#workspace.printing_module_scene._addLog(str(workspace._getGraphNode(workspace._getGraphNodeByPort(self,1)).getOutputArr[2]))
		workspace.printing_module_scene._addLog(str(workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1))._return()))
		_blinkSlot(false,workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)),2,Color.YELLOW,workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)).get_slot_color_right(2))
	else:
		#print("else")
		if inputText:
			if linedit.get_text()!=inputText:
				#print("sama")
				inputText=linedit.get_text()
			else:
				linedit.set_text(inputText)
			#else:print("gk sama")
		else:inputText=linedit.get_text()
		#linedit.text=inputText
		workspace.printing_module_scene._addLog(inputText)
	#print("input> ",str(inputText))
	super._eksekusi()
	#print("exec end")

func _refreshSlot()->void:
	if workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)):
		#print(str(workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1))))
		#inputText=linedit.text
		#linedit.text="<- input"
		linedit.set_text("")
		linedit.set_placeholder("<- a")
		linedit.set_editable(false)
	else:
		if inputText:linedit.set_text(inputText)
		else:inputText=linedit.get_text()
		linedit.set_placeholder("a")
		linedit.set_editable(true)
#
#func _refreshSlot2(node:nodeScene,port:int,inputText:String,lineEdit:LineEdit)->void:
	#if workspace._getGraphNode(workspace._getGraphNodeByPort(node,port)):
		##inputText=linedit.text
		##linedit.text="<- input"
		#lineEdit.set_text("")
		#lineEdit.set_placeholder("<- a")
		#lineEdit.set_editable(false)
	#else:
		#if inputText:lineEdit.set_text(inputText)
		#else:inputText=lineEdit.get_text()
		#lineEdit.set_placeholder("a")
		#lineEdit.set_editable(true)

func _newConnectionsAdded(from_port:int,to_port:int) -> void:
	_refreshSlot()
	pass

func _newConnectionsDisconnected(from_port:int,to_port:int) -> void:
	_refreshSlot()
	pass
