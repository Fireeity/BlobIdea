extends Label

const templatetext = "Hunger: "
@export var hungertime: int = 100
@export var deduction: int = 1 # Deducts it from hungertime

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func updatetext() -> void:
	$".".text = templatetext + str(hungertime)

func _on_timer_timeout() -> void:
	print("Timeout")
	hungertime -= deduction
	updatetext()
	
