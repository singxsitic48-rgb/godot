extends Area2D

var screensize = Vector2.ZERO


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.start(randf_range(3,8))
	$AnimatedSprite2D.frame = 0


func pickup():
	$CollisionShape2D.set_deferred("disabled",true)
	var tw = create_tween().set_parallel()
	tw.tween_property(self, "scale", scale * 3, 0.3 )
	tw.tween_property(self, "modulate:a", 0.0, 0.3)
	await tw.finished
	queue_free()


func _on_timer_timeout() -> void:
	$AnimatedSprite2D.frame = 0
	$AnimatedSprite2D.play()


# [업그레이드 2] 선인장과 겹쳐서 생기면 다른 위치로 옮기기
func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("obstacles"):
		move_away_from_obstacles()

func move_away_from_obstacles():
	# 모든 선인장에서 충분히 떨어진 위치가 나올 때까지 다시 뽑기 (최대 20번)
	for attempt in 20:
		position = Vector2(
			randi_range(0, screensize.x),
			randi_range(0, screensize.y)
		)
		var safe = true
		for o in get_tree().get_nodes_in_group("obstacles"):
			if position.distance_to(o.position) < 80:
				safe = false
				break
		if safe:
			return


func _on_life_time_timeout() -> void:
	queue_free()
