extends Node2D

@onready var oven = $".."
@onready var timer = $Timer
@onready var label = $Label
@onready var currentphase:int = 1
@export var time: int = 30 # Waiting cooldown at oven
@export var clonetime: int = 30 # This is a clone and does not change when deduction happens
@export var clonetime2: int = 20 # This is for second phase.
@export var deducttime: int = 1 # Deduct per cooldown time
signal cooldownstopped
signal phase2
# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	oven.TimerCook.connect(CrankReached)
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_timer_timeout() -> void:
	time -= deducttime
	label.text = str(time)
	if time == 0:
		timer.stop()
		time = clonetime
		cooldownstopped.emit(currentphase)
		if currentphase == 1:
			label.text = "!"
		if currentphase == 2:
			label.text = str(clonetime)
			label.hide()

func CrankReached(phase):
	print("Text received!")
	label.show()
	if phase == 1:
		currentphase = 1
		time == clonetime
		label.text = str(time)
		timer.start()
	if phase == 2:
		currentphase = 2
		print("Phase 2!")
		time = clonetime2
		label.text = str(time)
		timer.start()
		phase2.emit()
	
