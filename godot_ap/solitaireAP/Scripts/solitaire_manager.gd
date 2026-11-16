extends Node

		
enum suits {
	SLOT,
	SUITLESS,
	HEARTS,
	DIAMONDS,
	SPADES,
	CLUBS
}

enum colors {
	SLOT,
	COLORLESS,
	RED,
	BLACK
}


var recievedItems: Dictionary = {}


signal deathlink(source: String, cause: String, json: Dictionary)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Archipelago.connected.connect(_on_connected)

func _on_connected(conn, json):
	Archipelago.conn.obtained_item.connect(_on_obtained_item)
	Archipelago.conn.deathlink.connect(_on_deathlink)

func _on_deathlink(source: String, cause: String, json: Dictionary):
	deathlink.emit(source, cause, json)



func _on_obtained_item(item: NetworkItem):
	if !recievedItems.has(item.id):
		recievedItems.set(item.id, 0)
	recievedItems.set(item.id, recievedItems.get(item.id) + 1)
		


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
