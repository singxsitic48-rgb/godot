extends Area2D

signal pickup
signal hurt
@export var speed: float = 300
var vel = Vector2.ZERO
var screensize = Vector2(480, 720)
var base_speed: float = 300


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	base_speed = speed


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	vel = Input.get_vector("ui_left", "ui_right","ui_up","ui_down")
	position = position + vel * speed * delta
	position.x = clamp(position.x,0,screensize.x)
	position.y = clamp(position.y,0,screensize.y)
	
	if vel.length() > 0:
		$AnimatedSprite2D.animation = "run"
	else:
		$AnimatedSprite2D.animation = "idle"

	if vel.x !=0 :
		$AnimatedSprite2D.flip_h = vel.x < 0 
func start():
	set_process(true)
	speed = base_speed  # 새 게임마다 원래 속도로
	position = screensize / 2
	$AnimatedSprite2D.animation = "idle"
func die():
	$AnimatedSprite2D.animation = "hurt"
	set_process(false)
	

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("coins"):
		area.pickup()
		if area.is_red:
			pickup.emit("red_coin")
		else:
			pickup.emit("coin")
	if area.is_in_group("powerups"):
		area.pickup()
		pickup.emit("powerup")
	if area.is_in_group("obstacles"):
		hurt.emit()
		die()
