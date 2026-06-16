extends Node

var points := 0

var mouse_input_right := false
var mouse_input_left := false

func _input(event:InputEvent) -> void:
	if event is InputEventMouseButton:
		
		if event.button_index == MOUSE_BUTTON_RIGHT:
			if mouse_input_right == false:
				mouse_input_right = true
			elif mouse_input_right:
				mouse_input_right = false
				
		if event.button_index == MOUSE_BUTTON_LEFT:
			if mouse_input_left == false:
				mouse_input_left = true
			elif mouse_input_left:
				mouse_input_left = false
