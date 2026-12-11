extends Label

@onready var toggle_btn: CheckButton = $"../CheckButton"
var is_on: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	modulate = Color.RED
	toggle_btn.pressed.connect(_on_toggle_button_pressed)

func _on_toggle_button_pressed() -> void:
	is_on = !is_on
	get_tree().current_scene.set_vs_computer(is_on)
	if is_on:
		self.modulate = Color.GREEN
	else:
		self.modulate = Color.RED

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
