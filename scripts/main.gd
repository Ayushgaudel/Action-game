extends Node


var bush_scene = preload("res://scene/bush.tscn")
var stone_scene = preload("res://scene/stone.tscn")



var obstacles_types := [bush_scene, stone_scene]
var obstacles : Array

const DINO_START_POS := Vector2i(150, 485)
const CAM_START_POS := Vector2i(576, 324)
const GROUND_Y := 600

var score : float = 0
var speed : float
const START_SPEED : float = 10.0
const MAX_SPEED : int = 25
const SPEED_MODIFIER : int = 5000
var screen_size : Vector2i
var ground_height : int
var game_running : bool
var last_obs


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_window().size
	ground_height = $ground.get_node("Sprite2D").texture.get_height()
	new_game()


func new_game():
	score += 0
	$Dino.position = DINO_START_POS
	$Dino.velocity = Vector2i(0, 0)
	
	$Camera2D.position = CAM_START_POS
	$ground.position = Vector2i(0,0) 
	speed = START_SPEED


func generate_obs():
	if obstacles.is_empty() or last_obs.position.x < $Camera2D.position.x + -100:
		var obs_type = obstacles_types[randi() % obstacles_types.size()]
		var obs = obs_type.instantiate()
		obs.body_entered.connect(_on_obstacle_hit)
		var sprite = obs.get_node("Sprite2D")
		var obs_height = sprite.texture.get_height()
		var obs_x = $Camera2D.position.x + 700
		var obs_y = GROUND_Y - obs_height * sprite.scale.y * obs.scale.y / 2
		obs.position = Vector2(obs_x, obs_y)
		last_obs = obs
		add_child(obs)
		obstacles.append(obs)
		
func _on_obstacle_hit(body):
	if body == $Dino:
		respawn()
		
func respawn():
	for obs in obstacles:
		obs.queue_free()
	obstacles.clear()
	last_obs = null 
	score = 0
	new_game


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Dino.position.x +=speed
	$Camera2D.position.x += speed
	score += speed * 0.1
	show_score()
	generate_obs()
	if obstacles.size() > 0 and obstacles[0].position.x < $Camera2D.position.x - 700:
		obstacles[0].queue_free()
		obstacles.remove_at(0)
	if $Camera2D.position.x - $ground.position.x > 1700:
		$ground.position.x += 1152

func show_score():
	$CanvasLayer.get_node("Label").text = "SCORE :" + str(score)
