extends Node3D
var game_running : bool = false
var time : float = 0.0

func _ready():
	print($Car.position)
	$TimeLabel.hide()
	$GoalLabel.hide()
	$RestartButton.hide()
	if game_running == false:
		get_tree().paused = true 

func startpressed():
	game_start()

func _on_timeout():
	time += 1.0
	$TimeLabel.text = "> " + str(time)

func goal(body: RigidBody3D):
	if body.is_in_group("Ball"):
		game_running = false
		get_tree().paused = true
		$RestartButton.show()
		$GoalLabel.show()
		$Timer.stop()
		$ColorRect.show()

func restartpressed():
	game_start()

func game_start():
	$Car/VehicleBody3D.position = Vector3(0.0, 0.0, 0.0)
	$"Soccer Ball".position = Vector3(0.0, 0.5, 5.0)
	game_running = true
	get_tree().paused = false
	$ColorRect.hide()
	$StartButton.hide()
	$RestartButton.hide()
	$GoalLabel.hide()
	$Timer.start()
	$TimeLabel.show()
