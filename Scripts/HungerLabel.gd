extends Node2D

const templatetext = "Hunger: "
@export var hungertime: int = 100
@export var clonehungertime: int = 100 # Like original hungertime but does not move from deduction
@export var deduction: int = 1 # Deducts it from hungertime
@onready var oven: Node2D = get_node("/root/Node2D/Stove/OvenArea")
@onready var timer = $Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(oven)
	oven.ChangeHungerText.connect(RevertHunger)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func updatetext() -> void:
	$Label.text = templatetext + str(hungertime)

func _on_timer_timeout() -> void:
	print("Timeout")
	if hungertime > 0:
		hungertime -= deduction
	updatetext()

func RevertHunger():
	print("Reverted Hunger")
	hungertime = clonehungertime
	timer.stop()
	timer.start()
	updatetext()
	
