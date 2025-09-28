extends Area2D

@onready var texto = $Label
@onready var personaje = get_node("../Jugador")

var touched = false

# Called when the node enters the scene tree for the first time.
func _ready():
	body_entered.connect(_on_body_entered)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	
func _on_body_entered(body):
	if body.name == "Jugador":
		
			
		body.position.x = 88.0
		body.position.y = 259.0
