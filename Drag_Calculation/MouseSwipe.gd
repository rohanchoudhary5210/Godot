extends Node2D

var startpos : Vector2
var endpos : Vector2

var start_time := 0
var end_time := 0

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index==MOUSE_BUTTON_LEFT:
			if event.pressed:
				startpos=event.position
				start_time=Time.get_ticks_msec()
			else:
				endpos=event.position
				end_time=Time.get_ticks_msec()
				print("Movement from",startpos," to ", endpos)
