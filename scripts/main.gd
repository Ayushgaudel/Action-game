extends Node


var bush_scene = preload("res://scene/bush.tscn")
var stone_scene = preload("res://scene/stone.tscn")

var tree_scene = preload("res://scene/tree.tscn")

var obstacles_types := [bush_scene, stone_scene, tree_scene]
var obstacles : Array









const DINO_START_POS := Vector2i(150, 485)
const CAM_START_POS := Vector2i(576, 324)

var score : float = 0
var speed : float
const START_SPEED : float = 10.0
const MAX_SPEED : int = 25
const SPEED_MODIFIER : int = 5000
var screen_size : Vector2i
var game_running : bool
var last_obs


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	new_game()


func new_game():
	score += 0
	$Dino.position = DINO_START_POS
	$Dino.velocity = Vector2i(0, 0)
	
	$Camera2D.position = CAM_START_POS
	$ground.position = Vector2i(0,0) 
	speed = START_SPEED


func generate_obs():
	if obstacles.is_empty():
		var obs_type = obstacles_types[randi() % obstacles_types.size()]
		var obs 
		obs = obs_type.instantiate()
		last_obs = obs
		add_child(obs)
		obstacles.append(obs)




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Dino.position.x +=speed
	$Camera2D.position.x += speed
	score += speed * 0.001
	show_score()
	
	if $Camera2D.position.x - $ground.position.x > 1700:
		$ground.position.x += 1152

func show_score():
	$CanvasLayer.get_node("Label").text = "SCORE :" + str(score)
