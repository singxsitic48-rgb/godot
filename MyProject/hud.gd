extends CanvasLayer

signal start_game

func update_score(v) :
	$MarginContainer/Score.text = str(v)
	
func update_timer(v) :
	$MarginContainer/Time.text = str(v)

func show_message(t) :
	$Message.text = t
	$Message.show()
	$Timer.start()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	$Message.hide()


func _on_start_pressed() -> void:
	$Start.hide()
	$Message.hide()
	start_game.emit()
	
func show_game_over():
	show_message("Game Over")
	await $Timer.timerout
	$Start.show()
	$Message.text = "coin Dash"
	$Message.show()
