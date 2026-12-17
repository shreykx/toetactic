extends Node
signal moved(index: int, mark: String)

@onready var cells := $HUD/CenterContainer/GridContainer.get_children()
@onready var retry_btn := 	$HUD/Control/CenterContainer/HBoxContainer/Button
@onready var moves_label: Label = get_tree().root.find_child("MovesLabel", true, false)
@onready var exit_panel := $HUD/CenterContainer2

var turn := 0 # turn shifts so players move one by one!
var vs_computer := false
const MARKS := ["O", "X"]
var game := {
	"winner": null,
	"moves": 0
}
const WIN_POS := [
	[0,1,2],[3,4,5],[6,7,8],
	[0,3,6],[1,4,7],[2,5,8],
	[0,4,8],[2,4,6]
]

func _check_winner() -> String:
	for line in WIN_POS:
		var a: String = cells[line[0]].get_child(0).text
		if a=="":
			continue
		if a== cells[line[1]].get_child(0).text and a == cells[line[2]].get_child(0).text:
			return a
	for c in cells:
		if c.get_child(0).text == "":
			return ""
	return "draw"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	retry_btn.visible = false
	print("cells: ", cells.size())
	for i in cells.size():
		cells[i].pressed.connect(_on_cell.bind(i))
	retry_btn.pressed.connect(_on_retry)
	print("moves_label = ", moves_label, " path = ", moves_label.get_path() if moves_label else "not found")


func _on_retry() -> void:
	_reset_board()

func _on_cell(i):
	var rtl: RichTextLabel = cells[i].get_child(0)
	if rtl.text!="":
		return
	if vs_computer and turn !=0:
		return
	var mark: String = MARKS[turn]
	rtl.text = mark
	_pop(rtl)
	moved.emit(i, mark)
	game["moves"] += 1
	moves_label.text = "moves: " + str(game["moves"])
	_update_retry()
	turn = 1 - turn
	# check winner
	var w := _check_winner()
	if w != "":
		game["winner"] = w
		exit_panel.show_winner(w, game["moves"], vs_computer)
		return
	# end check winner 
	if vs_computer and turn == 1:
		await get_tree().create_timer(0.4).timeout
		_computer_move()

func mark_cell(i):
	pass

func _computer_move() -> void:
	"""This part of code helps the computer make a move. Currently, It's just randomly picking an empty box."""
	var free: Array = []
	for i in cells.size():
		if cells[i].get_child(0).text == "":
			free.append(i)
	if free.is_empty():
		return
	var pick: int = free.pick_random()
	cells[pick].get_child(0).text = MARKS[1]
	game["moves"] += 1
	moves_label.text = "moves: " + str(game["moves"])
	_pop(cells[pick].get_child(0))
	moved.emit(pick, MARKS[1])
	turn = 0
	var w := _check_winner()
	if w != "":
		game["winner"] = w
		exit_panel.show_winner(w, game["moves"], vs_computer)

func _pop(rtl: RichTextLabel) -> void:
	rtl.modulate.a = 0.0
	rtl.pivot_offset = rtl.size / 2
	rtl.scale = Vector2(0.5, 0.5)
	var t := create_tween()
	t.tween_property(rtl, "scale", Vector2(1.3, 1.3), 0.12).set_ease(Tween.EASE_OUT)
	t.tween_property(rtl, "scale", Vector2.ONE, 0.1)
	create_tween().tween_property(rtl, "modulate:a", 1.0, 0.15)

func set_vs_computer(on: bool) -> void:
	if on == vs_computer:
		return
	vs_computer = on
	_reset_board()

func _reset_board() -> void:
	for c in cells:
		c.get_child(0).text = ""
	turn = 0
	game["winner"] = null
	game["moves"] = 0
	retry_btn.visible = false
	moves_label.text = "moves: 0"
	retry_btn.visible = false



func _update_retry() -> void:
	retry_btn.visible = game["moves"] > 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
