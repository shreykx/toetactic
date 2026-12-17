extends CenterContainer

var winner := ""
var moves := 0

@onready var close_btn = $PanelContainer/VBoxContainer/MarginContainer/VBoxContainer/PanelContainer/Button
@onready var title = $PanelContainer/VBoxContainer/MarginContainer/VBoxContainer/VBoxContainer2/RichTextLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	pass # Replace with function body.

func _on_pressed_close_btn():
	visible = false
	var board = get_tree().current_scene
	if board and board.has_method("_reset_board"):
		board._reset_board()
	print("closed pressed")
	pass

func show_winner(w: String, m: int, v: bool) -> void:
	title.text =  "winner: %s \nmoves: %d \ngame type: %s" % ["draw" if w=="draw" else w, m, "computer" if v else "multiplayer"]
	visible = true
	return

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
