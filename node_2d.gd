extends Node2D

@onready var anim = $AnimationPlayer

var is_switching := false

func _process(delta):
	if is_switching:
		return

	if Input.is_action_just_pressed("right"):
		switch_animation("Walk", 1.0)

	elif Input.is_action_just_pressed("left"):
		switch_animation("Idle", 1.0)

	elif Input.is_key_pressed(KEY_SHIFT):
		switch_animation("Walk", 4.0)


func switch_animation(target_anim: String, speed: float) -> void:
	is_switching = true
	
	anim.speed_scale = 1.0
	anim.play("RESET")
	
	await anim.animation_finished
	
	anim.speed_scale = speed
	anim.play(target_anim)
	
	is_switching = false
