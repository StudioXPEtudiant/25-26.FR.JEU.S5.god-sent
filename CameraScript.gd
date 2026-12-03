extends Camera3D

@onready var Player=get_node("../Player")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print_debug(Player,"fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.global_position=Player.global_position+Vector3(0,10,0)
	self.rotation=Vector3(-90,0,0)
	
	pass
