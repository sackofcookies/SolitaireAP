@tool
extends Control
class_name Placeable

@onready
var childContainer: Container = $childContainer

var suit: SolitaireManager.suits = SolitaireManager.suits.SUITLESS

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _get_configuration_warnings() -> PackedStringArray:
	childContainer = get_node("childContainer")
	if childContainer:
		return []
	return ["This node must have a Container child named childContainer."]

func get_next() -> Placeable:
	if childContainer.get_children().is_empty():
		return null
	return childContainer.get_children()[0]

func get_last_child() -> Placeable:
	var temp = get_next()
	if temp:
		return temp.get_last_child()
	return self

func add_last(data: Placeable):
	self.get_last_child().childContainer.add_child(data)

func get_first() -> Placeable:
	if get_parent().get_parent() is Placeable:
		return get_parent().get_parent().get_first()
	return self

func check_sequence() -> bool:
	var curr = self
	while curr != null:
		if !curr.get_next().can_place(curr):
			return false
		curr = curr.get_next()
	return true
		
#this should be overridden
func get_color() -> SolitaireManager.colors:
	return SolitaireManager.colors.COLORLESS

#region placing

#this should be overridden for the specific rules
func can_place(data: Placeable) -> bool:
	return true

# if this is a slot, this should be overridden
func can_place_slot(data: Placeable) -> bool:
	return true

func _can_drop_data(at_position: Vector2, data: Variant) -> bool:
	if data == self or data.is_ancestor_of(self) or !childContainer.get_children().is_empty():
		return false

	return data.can_place(self) and self.get_first().can_place_slot(data)

func _drop_data(at_position: Vector2, data: Variant) -> void:
	data.set_modulate(Color(1,1,1,1))
	data.get_parent().remove_child(data)
	self.childContainer.add_child(data)

#endregion


