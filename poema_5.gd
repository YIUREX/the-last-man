extends Area2D

@onready var texto = $Label
@onready var personaje = get_node("../Jugador")

var touched = false

# Called when the node enters the scene tree for the first time.
func _ready():
	texto.hide()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	
func _on_body_entered(body):
	if body.name == "Jugador":
		if touched == false:
			touched = true
			personaje.visible = false
			personaje.canmove = false
			
		texto.show()
	
func _on_body_exited(body):
	if body.name == "Jugador":
		texto.hide()
