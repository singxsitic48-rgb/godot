extends Area2D

var screensize = Vector2.ZERO


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.start(randf_range(3,8))
	$AnimatedSprite2D.frame = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func pickup():
	$CollisionShape2D.set_deferred("disabled",true)
	var tw = create_tween().set_parallel()
	tw.tween_property(self, "scale", scale * 3, 0.3 )
	tw.tween_property(self, "modulate", 0.0, 0.3)
	await tw.finished
	queue_free()


func _on_life_time_timeout() -> void:
	queue_free()
