extends MeshInstance3D

var health = 100
@onready var texto = $"../Label"


# Called when the node enters the scene tree for the first time.

	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	
	texto.text = str(health)
	
	if Input.is_action_just_pressed("action"):
		texto.modulate = Color.CRIMSON
		health -= 10
		if health > 50:
			print("you are healthy")
		elif health <= 0:
			print("YOU DIED")
	else:
		texto.modulate = Color.WHITE
	
	
	
		
