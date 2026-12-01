extends CharacterBody2D

@export var Speed: float
@export var Player:NodePath
@export var Hp: int

func _ready():
	$Timer.start()

func _physics_process(delta):
	var direction = to_local($NavigationAgent2D.get_next_path_position()).normalized()
	var NewVelocity = delta * Speed * direction * 1000
	if $NavigationAgent2D.avoidance_enabled:
		$NavigationAgent2D.set_velocity(NewVelocity)
	move_and_slide()


func _on_navigation_agent_2d_velocity_computed(safe_velocity):
	velocity = safe_velocity


func _on_timer_timeout():
	$NavigationAgent2D.target_position = get_node(Player).global_position


func _on_area_2d_area_entered(area):
	Hp -= 1
	if Hp <= 0:
		Manager.Points += 10
		queue_free()
