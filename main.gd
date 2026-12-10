extends Node

@onready var cells := $HUD/CenterContainer/GridContainer.get_children()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("cells: ", cells.size())
	for i in cells.size():
		cells[i].pressed.connect(_on_cell.bind(i))
		
func _on_cell(i):
	print(i)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
