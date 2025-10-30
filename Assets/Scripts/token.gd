extends Node2D

@export var bob_speed: float = 3.0 # Adjust for faster/slower bobbing
@export var bob_amount: float = 3.0 # Adjust for higher/lower bobbing
var initial_y: float # Stores the object's starting Y position

func _ready():
	initial_y = position.y # For Node2D

func _process(delta):
	# Calculate the bobbing offset
	var bob_offset = sin(Time.get_ticks_msec() / 1000.0 * bob_speed) * bob_amount

	# Apply the offset to the object's position
	position.y = initial_y + bob_offset # For Node2D
