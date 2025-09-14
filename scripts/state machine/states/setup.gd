extends State

@export var next_state: State

func enter() -> void:
	for team in range(parent.numberOfTeams):
		
		if parent.oneBallPerTeam:
			var newBall: Ball = parent.BallScene.instantiate()
			newBall.init(team)
			parent.Balls.add_child(newBall)
			continue
		
		for ball in range(team - 8):
			if ball < 0:
				continue
			var newBall: Ball = parent.BallScene.instantiate()
			newBall.init(team)
			parent.Balls.add_child(newBall)
	
func exit() -> void:
	pass
	
func process_input(event: InputEvent) -> State:
	if event.is_action("ui_left"):
		return next_state
	return null
	
func process_frame(delta: float) -> State:
	parent.ballCage.rotation_degrees += 60 * delta
	return null
	
func process_physics(delta: float) -> State:
	return null
