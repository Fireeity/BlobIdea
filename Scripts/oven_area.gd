extends Area2D

var entered = false
@onready var player = get_tree().get_first_node_in_group("Player")
@onready var label = $LabelPopup

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


#func _on_area_entered(area: Area2D) -> void:
	#print(area)
	#print("Area entered!")
	#


func _on_body_entered(body: Node2D) -> void:
	print(body)
	print("Body entered!")
	print(player)
	print(get_tree())
	if body.get_parent() == player:
		entered = true
		label.show()



func _on_body_exited(body: Node2D) -> void:
	print(body)
	print("Body exited!")
	if body.get_parent() == player:
		entered = false
		label.hide()

func _physics_process(delta: float):
	if entered == true:
		if Input.is_action_just_pressed("Interact"):
			print("Interacted!")
