extends State

@export var next_state: State

func enter() -> void:
	pass
	
func exit() -> void:
	pass
	
func process_input(event: InputEvent) -> State:
	return null
	
func process_frame(delta: float) -> State:
	parent.ballCage.rotation_degrees += 60 * delta
	return null
	
func process_physics(delta: float) -> State:
	return null
