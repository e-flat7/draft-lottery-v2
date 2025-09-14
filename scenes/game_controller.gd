class_name GameController
extends Node2D

@export var stateMachine: StateMachine
@export var ballCage: Node2D

@export var numberOfTeams: int = 24
@export var oneBallPerTeam: bool = true

@export var Balls: Node2D
@export var BallScene: PackedScene = preload("res://scenes/ball.tscn")

func _enter_tree():
	stateMachine.init(self)

func _process(delta):
	stateMachine.process_frame(delta)
	
func _physics_process(delta):
	stateMachine.process_physics(delta)
	
func _unhandled_input(event):
	stateMachine.process_input(event)
