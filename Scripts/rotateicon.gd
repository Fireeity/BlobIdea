extends Node2D

@onready var node_2d: Node2D = $"."
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var area_2d: Area2D = $Area2D
signal MaxCrank # Signal that is used when the crank is 11

var is_dragging: bool = false
var mouse_click: bool = false

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.is_pressed():
				is_dragging = true
			else:
				is_dragging = false
				mouse_click = false
				sprite_2d.reparent(node_2d)
				if sprite_2d.global_rotation_degrees > 85:
					print("Cranked to 11!") # This means PHASE 1 of Cooking is Done!
					MaxCrank.emit()
					sprite_2d.global_rotation_degrees = -90
					is_dragging = false
					mouse_click = false
	
	if is_dragging == true and mouse_click == true:
		area_2d.look_at(get_global_mouse_position())
		sprite_2d.reparent(area_2d)

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.is_pressed():
				mouse_click = true

func _process(delta: float) -> void:
	#set_rotation_degrees(max(min(90, get_rotation_degrees()), -90))
	sprite_2d.global_rotation_degrees = clamp(sprite_2d.global_rotation_degrees, -90, 90)
	#print(sprite_2d.global_rotation_degrees)
	#print(is_dragging)
	#print(mouse_click)
