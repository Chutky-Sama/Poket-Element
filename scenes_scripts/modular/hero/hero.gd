extends CharacterBody2D
class_name Hero

var level:int = 0 
var nam : String = ''
var inventory = {}

@export var velocidad: float = 300.0 
var destino: Vector2 = Vector2.ZERO   

func _ready():
	destino = global_position  

func _input(event):
	
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		destino = get_global_mouse_position() 

func _physics_process(delta):

	var direccion = (destino - global_position).normalized()
	var distancia = global_position.distance_to(destino)
	
	if distancia > 5.0:
		velocity = direccion * velocidad
	else:
		velocity = Vector2.ZERO
	
	move_and_slide()