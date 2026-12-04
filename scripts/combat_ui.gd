extends Control

@export var inv: Inventory
@export var burger: InvItem
@export var apple: InvItem

var key = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var invBtn = %ItmBtn
	var popup = invBtn.get_popup()
	popup.id_pressed.connect(subtract_itens)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func add_items() -> void:
	if (inv.itens.size() == 0):
		%ItmBtn.get_popup().add_item("<Empty>")
	else:
		while (key < inv.itens.size()):
			%ItmBtn.get_popup().add_icon_item(inv.itens[key].texture,str(inv.itens[key].name) + " " + str(inv.itens[key].quantity))
			key+=1
	key = 0

func subtract_itens(id):
	if (inv.itens.size() > 0):
		if (inv.itens[id].quantity >1):
			inv.itens[id].quantity -= 1
		else: inv.itens.remove_at(id)
	
func buy_item(item):
	var a = inv.itens.find(item)
	if (a == -1):
		inv.itens.append(item)
	else:
		inv.itens[a].quantity += 1

func _on_bapp_pressed() -> void:
	buy_item(apple)

func _on_bbur_pressed() -> void:
	buy_item(burger)

func _on_itm_btn_toggled(toggled_on: bool) -> void:
	if (toggled_on):
		add_items()
	else: %ItmBtn.get_popup().clear()
	
