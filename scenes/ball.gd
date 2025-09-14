class_name Ball
extends RigidBody2D

var teamID: int = 0
var colour: Color = Color.WHITE

func init(newTeamID: int = 0, newColour: Color = Color.WHITE):
	teamID = newTeamID
	colour = Color8(randi_range(128,255), randi_range(128,255), randi_range(128,255))
	
	modulate = colour
	randomize_position()
	
func randomize_position():
	position += Vector2(randi_range(0, 300), randi_range(0, 300))
