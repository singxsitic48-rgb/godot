extends Node

@export var coin_scene : PackedScene
@export var powerup_scene : PackedScene
@export var playtime = 30

var level
var score
var time_left
var screensize
var playing = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	screensize = get_viewport().get_visible_rect().size
	$Player.screensize = screensize
	$Player.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# 코인을 다 먹으면 다음 레벨
	if playing and get_tree().get_nodes_in_group("coins").size() == 0:
		level = level + 1
		time_left = time_left + 5
		$HUD.update_timer(time_left)
		spawn_coins()
		$PowerupTimer.wait_time = randf_range(5, 10)
		$PowerupTimer.start()


func new_game():
	playing = true
	level = 1
	score = 0
	time_left = playtime
	$Player.start()
	$Player.show()
	$GameTimer.start()
	$HUD.update_score(score)
	$HUD.update_timer(time_left)
	spawn_coins()


func spawn_coins():
	$LevelSound.play()
	for i in level + 4:
		var c = coin_scene.instantiate()
		# [업그레이드 3] 레벨마다 첫 번째 코인은 빨간 코인
		if i == 0:
			c.is_red = true
		add_child(c)
		c.screensize = screensize
		c.position = Vector2(
			randi_range(0, screensize.x),
			randi_range(0, screensize.y),
		)


func _on_player_pickup(t) -> void:
	match t:
		"coin":
			$CoinSound.play()
			score = score + 10
			$HUD.update_score(score)
		"red_coin":
			# [업그레이드 3] 빨간 코인: 점수 + 캐릭터 속도 랜덤 변경
			$CoinSound.play()
			score = score + 10
			$HUD.update_score(score)
			$Player.speed = randi_range(150, 600)
			$HUD.show_message("Speed " + str(int($Player.speed)))
		"powerup":
			$PowerupSound.play()
			time_left = time_left + 5
			$HUD.update_timer(time_left)


func _on_game_timer_timeout() -> void:
	time_left = time_left - 1
	$HUD.update_timer(time_left)
	if time_left <= 0:
		game_over()


func game_over():
	$EndSound.play()
	playing = false
	$GameTimer.stop()
	$PowerupTimer.stop()
	get_tree().call_group("coins", "queue_free")
	get_tree().call_group("powerups", "queue_free")
	$HUD.show_game_over(score)
	$Player.die()


func _on_powerup_timer_timeout() -> void:
	var p = powerup_scene.instantiate()
	add_child(p)
	p.screensize = screensize
	p.position = Vector2(
		randi_range(0, screensize.x),
		randi_range(0, screensize.y)
	)


func _on_hud_start_game() -> void:
	new_game()


func _on_player_hurt() -> void:
	game_over()
