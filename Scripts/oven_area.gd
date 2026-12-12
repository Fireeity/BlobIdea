extends Area2D

var entered = false
var pressed = false
var cooldown = false
var player_is_inside = false
var phase: int = 1 # This is for the phase. Phase 1 = Rotate. Phase 2 = You only have to Click
@onready var player = get_tree().get_first_node_in_group("Player")
@onready var label = $LabelPopup
@onready var timerlabel = $TimerLabel
@onready var ovencrank = $"../../OvenCrank"
signal TimerCook # Use this signal so the timer would be activated
signal ChangeHungerText # Use this signal so the hunger text would be changed

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ovencrank.MaxCrank.connect(CrankReached)
	timerlabel.cooldownstopped.connect(CooldownStopped)
	timerlabel.phase2.connect(phase2)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


#func _on_area_entered(area: Area2D) -> void:
	#print(area)
	#print("Area entered!")
	#

func enter_or_exit(enter: bool) -> void:
	if cooldown == false: 
			if enter == true:
				entered = true
				label.show()
			else:
				entered = false
				pressed = false
				label.hide()
				ovencrank.hide()

func _on_body_entered(body: Node2D) -> void:
	print(body)
	print("Body entered!")
	print(player)
	print(get_tree())
	if body.get_parent() == player:
		player_is_inside = true
		enter_or_exit(true)



func _on_body_exited(body: Node2D) -> void:
	print(body)
	print("Body exited!")
	if body.get_parent() == player:
		player_is_inside = false
		enter_or_exit(false)
	

func _physics_process(delta: float):
	if entered == true:
		if Input.is_action_just_pressed("Interact"):
			if cooldown == false:
				if pressed == false:
					pressed = true
					print("Interacted!")
					if phase == 1:
						ovencrank.show()
					else:
						print("Interacted at Phase 2")
						CrankReached()
						TimerCook.emit(phase)
				else:
					pressed = false
					print("Interact Ended!")
					ovencrank.hide()

func CrankReached():
	print("Crank signal has been received")
	cooldown = true
	entered = false
	pressed = false
	ovencrank.hide()
	label.hide()
	timerlabel.show()
	print(phase)
	if phase == 1:
		TimerCook.emit(phase)
	
func CooldownStopped(currentphase):
	print("Cooldown Stopped!")
	print(phase)
	if currentphase == 2:
		print("Cooldown Stopped: Phase 2")
		#pressed = false # Bc crankreached is off
		#entered = false # Bc crankedreached is off
		phase = 1
	elif currentphase == 1:
		print("Cooldown Stopped: Phase 1")
		phase += 1
	cooldown = false
	print(entered)
	print(pressed)
	print(player_is_inside)
	if player_is_inside == true:
		enter_or_exit(true)
	else:
		enter_or_exit(false)
	
func phase2():
	print("On Phase 2!")
	ChangeHungerText.emit()
	
	
