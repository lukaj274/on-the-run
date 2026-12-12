extends Node2D

@export var original:Node2D
@export var player:CharacterBody2D
@export var ground:StaticBody2D

var offset
var second:Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	offset = player.position.x - ground.position.x


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	ground.position.x = player.position.x - offset


func _on_duplicate_trigger_body_entered(body: Node2D) -> void:
	print("player entered")
	var new = original.duplicate()
	new.position += Vector2(2225, 0)
	add_child(new)
	move_child(new, 0)
	if !(second == null): second.queue_free()
	second = original
	original = new
