extends Node2D

@export var speed = 40.0

var direction = Vector2.ZERO
var screen_size = Vector2.ZERO
var margin = 50.0
var is_walking = false
var action_timer = 0.0
var dragging = false
var drag_offset = Vector2.ZERO

@onready var sprite = $AnimatedSprite2D

func _ready():
	screen_size = get_viewport_rect().size
	position = Vector2(200, 200)
	sprite.position = Vector2.ZERO
	sprite.visible = true
	
	randomize()
	
	is_walking = false
	direction = Vector2.ZERO
	action_timer = randf_range(3.0, 8.0)
	
	sprite.play("idle_cat")
	
func _process(delta):
		if dragging:
			return
			
		action_timer -= delta
		
		if action_timer <= 0:
			if is_walking:
				is_walking = false
				direction = Vector2.ZERO
				action_timer = randf_range(3.0, 8.0)
				sprite.play("idle_cat")
				
			else:
				is_walking = true
				direction = Vector2.RIGHT
				action_timer = randf_range(2.0, 5.0)
				sprite.play("jumping")
				
		if is_walking:
			position.x += direction.x * speed * delta
			
			if  position.x < margin:
				direction = Vector2.RIGHT
				
			elif position.x > screen_size.x - margin:
				direction = Vector2.LEFT
				
			sprite.flip_h = direction.x < 0
			
func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				dragging = true
				drag_offset = get_global_mouse_position() - position
			else:
				dragging = false
				
	if event is InputEventMouseMotion and dragging:
		position = get_global_mouse_position() - drag_offset
