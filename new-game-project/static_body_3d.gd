extends StaticBody3D

@export var max_health: int = 3
var health: int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health = max_health

func take_damage(amount: int) -> void:
	health -= amount
	print("Tree health: ", health)
	if health <= 0:
		break_tree()
		

@onready var tree: MeshInstance3D = $".."
@onready var wood_pile: MeshInstance3D = $"../../WoodPile"
@onready var stump: MeshInstance3D = $"../../Stump"


func break_tree() -> void:
	if tree:
		tree.queue_free()
		wood_pile.visible = true
		stump.visible = true
		
	
