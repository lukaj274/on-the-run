extends Node2D

@export var original:Node2D
@export var player:CharacterBody2D
@export var ground:StaticBody2D
@export var obstacles:Array[PackedScene]
@export var timer:Timer
@export var camera:Camera2D
@export var stopwatch:Timer
@export var score_text: Label

var offset
var second:Node2D
var spawn
var camera_offset
var started_before = false
var time:float
var running:bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	camera_offset = player.position.x - camera.position.x
	offset = player.position.x - ground.position.x


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	ground.position.x = player.position.x - offset
	camera.position.x = player.position.x - camera_offset
	if running:
		score_text.text = "%.1f" % time
	else:
		score_text.text = "Last score: %.1f" % IsGameOver.last_score


func _on_duplicate_trigger_body_entered(body: Node2D) -> void:
	print("player entered")
	var new = original.duplicate()
	new.position += Vector2(2225, 0)
	add_child(new)
	move_child(new, 0)
	if !(second == null): second.queue_free()
	second = original
	original = new

func _on_spawn_timer_timeout() -> void:
	spawn = player.position.x + 1000
	var new_obstacle = obstacles[0].instantiate()
	new_obstacle.position = Vector2(spawn, 484)
	add_child(new_obstacle)
	timer.wait_time = (randf_range(0.33, 1.25))


func _on_player_ready_for_end() -> void:
	IsGameOver.is_game_over = false
	stopwatch.stop()
	running = false
	IsGameOver.last_score = time
	get_tree().reload_current_scene()

func _on_player_ready_for_start() -> void:
	if !started_before:
		stopwatch.start()
		timer.start()
		running = true

func _on_timer_timeout() -> void:
	time += 0.1
