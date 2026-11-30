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
	screensize = get_viewport().get_visible_rect().size
	$Player.screensize = screensize


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if playing and get_tree().get_nodes_in_group("coins").size() == 0:
		$Level.play
		level = level + 1
		time_left = time_left + 5
		spawn_coins()
		$PowerupTimer.wait_time = randf_range(2, 5)
		$PowerupTimer.start()


func new_game():
	playing = true
	level = 1
	level = 0 
	score = 0
	time_left = playtime
	$Player.start()
	$Player.show()
	$GameTimer.start()
	$HUD.update_score(score)
	$HUD.update_timer(time_left)
	spawn_coins()
	
func spawn_coins():
	for i in level + 4:
		var c = coin_scene.instantiate()
		add_child(c)
		c.screensize = screensize
		c.position = Vector2(
			randi_range(0, screensize.x),
			randi_range(0, screensize.y),
		)

func _on_player_pickup(t) -> void:
	match t:
		"coin":
			score = score + 10
			$HUD.update_score(score)
		"powerup":
			time_left = time_left + 5
			$HUD.update_timer(time_left)



func _on_game_timer_timeout() -> void:
	time_left = time_left - 1
	$HUD.update_timer(time_left)
	if time_left <= 0:
		pass 
		# game_over()

func game_over():
	playing = false
	$GameTimer.stop()
	get_tree().call_group("coins", "queue_free")
	$HUD.show_game_over()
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
	pass # Replace with function body.


func _on_player_hurt() -> void:
	pass # Replace with function body.


func _on_coin_finished() -> void:
	pass # Replace with function body.
