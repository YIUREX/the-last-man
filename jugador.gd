extends CharacterBody2D
@onready var vida1 = get_node("Sprite2D1")
@onready var vida2 = get_node("Sprite2D2")
@onready var vida3 = get_node("Sprite2D3")
@onready var vida4 = get_node("Sprite2D4")
@onready var vida5 = get_node("Sprite2D5")

const SPEED = 150.0
const JUMP_VELOCITY = -300.0

var LIFE = 5
var canmove = true
var left = false
var right = false


func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor() and canmove == true:
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor() and canmove == true:
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_axis("left", "right")
	if direction:
		if canmove == true:
			velocity.x = direction * SPEED
			if velocity.x > 1:
				right = true
				left = false
			if velocity.x < -1:
				left = true
				right = false
			if velocity.x <1 and velocity.x > -1:
				left = false
				right = false
		else:
			velocity.x = 0
	else:
		left = false
		right = false
		if canmove == true:
			velocity.x = move_toward(velocity.x, 0, SPEED)
		else:
			velocity.x = 0
	if right == true:
		$AnimatedSprite2D.play("caminarderecha")
	elif left == true:
		$AnimatedSprite2D.play("caminarizquierda")
	if right == false: 
		if left == false:
			$AnimatedSprite2D.play("parado")

	move_and_slide()
	
	if LIFE == 5:
		vida1.visible = true
		vida2.visible = true
		vida3.visible = true
		vida4.visible = true
		vida5.visible = true
	elif LIFE == 4:
		vida1.visible = true
		vida2.visible = true
		vida3.visible = true
		vida4.visible = true
		vida5.visible = false
	elif LIFE == 3:
		vida1.visible = true
		vida2.visible = true
		vida3.visible = true
		vida4.visible = false
		vida5.visible = false
	elif LIFE == 2:
		vida1.visible = true
		vida2.visible = true
		vida3.visible = false
		vida4.visible = false
		vida5.visible = false
	elif LIFE == 1:
		vida1.visible = true
		vida2.visible = false
		vida3.visible = false
		vida4.visible = false
		vida5.visible = false
	elif LIFE == 0:
		vida1.visible = false
		vida2.visible = false
		vida3.visible = false
		vida4.visible = false
		vida5.visible = false
		
