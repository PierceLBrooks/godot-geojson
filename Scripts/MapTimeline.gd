extends MarginContainer

var data_file_paths = []
var data_file_path = 0
var left = false
var right = false
var wheel = false
@export var coord_scale = 100000000
@export var child: ColorRect = null
@export var label: RichTextLabel = null

func _ready():
	data_file_paths.append(["world_bc123000", "123000 BC"])
	data_file_paths.append(["world_bc10000", "10000 BC"])
	data_file_paths.append(["world_bc8000", "8000 BC"])
	data_file_paths.append(["world_bc5000", "5000 BC"])
	data_file_paths.append(["world_bc4000", "4000 BC"])
	data_file_paths.append(["world_bc3000", "3000 BC"])
	data_file_paths.append(["world_bc2000", "2000 BC"])
	data_file_paths.append(["world_bc1500", "1500 BC"])
	data_file_paths.append(["world_bc1000", "1000 BC"])
	data_file_paths.append(["world_bc700", "700 BC"])
	data_file_paths.append(["world_bc500", "500 BC"])
	data_file_paths.append(["world_bc400", "400 BC"])
	data_file_paths.append(["world_bc323", "323 BC"])
	data_file_paths.append(["world_bc300", "300 BC"])
	data_file_paths.append(["world_bc200", "200 BC"])
	data_file_paths.append(["world_bc100", "100 BC"])
	data_file_paths.append(["world_bc1", "1 BC"])
	data_file_paths.append(["world_100", "100 AD"])
	data_file_paths.append(["world_200", "200 AD"])
	data_file_paths.append(["world_300", "300 AD"])
	data_file_paths.append(["world_400", "400 AD"])
	data_file_paths.append(["world_500", "500 AD"])
	data_file_paths.append(["world_600", "600 AD"])
	data_file_paths.append(["world_700", "700 AD"])
	data_file_paths.append(["world_800", "800 AD"])
	data_file_paths.append(["world_900", "900 AD"])
	data_file_paths.append(["world_1000", "1000 AD"])
	data_file_paths.append(["world_1100", "1100 AD"])
	data_file_paths.append(["world_1200", "1200 AD"])
	data_file_paths.append(["world_1279", "1279 AD"])
	data_file_paths.append(["world_1300", "1300 AD"])
	data_file_paths.append(["world_1400", "1400 AD"])
	data_file_paths.append(["world_1492", "1492 AD"])
	data_file_paths.append(["world_1500", "1500 AD"])
	data_file_paths.append(["world_1530", "1530 AD"])
	data_file_paths.append(["world_1600", "1600 AD"])
	data_file_paths.append(["world_1650", "1650 AD"])
	data_file_paths.append(["world_1700", "1700 AD"])
	data_file_paths.append(["world_1715", "1715 AD"])
	data_file_paths.append(["world_1783", "1783 AD"])
	data_file_paths.append(["world_1800", "1800 AD"])
	data_file_paths.append(["world_1815", "1815 AD"])
	data_file_paths.append(["world_1880", "1880 AD"])
	data_file_paths.append(["world_1900", "1900 AD"])
	data_file_paths.append(["world_1914", "1914 AD"])
	data_file_paths.append(["world_1920", "1920 AD"])
	data_file_paths.append(["world_1930", "1930 AD"])
	data_file_paths.append(["world_1938", "1938 AD"])
	data_file_paths.append(["world_1945", "1945 AD"])
	data_file_paths.append(["world_1960", "1960 AD"])
	data_file_paths.append(["world_1994", "1994 AD"])
	data_file_paths.append(["world_2000", "2000 AD"])
	data_file_paths.append(["world_2010", "2010 AD"])
	if child != null:
		child.label = label

func _input(event):
	var input = false
	#print(str(event))
	if label != null:
		if len(label.text) == 0:
			label.text = data_file_paths[data_file_path][1]
	if event is InputEventKey:
		match event.keycode:
			KEY_LEFT:
				if event.pressed:
					if not left:
						left = true
						input = true
						data_file_path -= 1
						if data_file_path < 0:
							data_file_path = len(data_file_paths)-1
				else:
					left = false
			KEY_RIGHT:
				if event.pressed:
					if not right:
						right = true
						input = true
						data_file_path += 1
						if data_file_path >= len(data_file_paths):
							data_file_path = 0
				else:
					right = false
	elif event is InputEventMouseButton:
		if not wheel:
			if event.button_index == MouseButton.MOUSE_BUTTON_WHEEL_UP:
				coord_scale *= 10
				wheel = true
				input = true
			elif event.button_index == MouseButton.MOUSE_BUTTON_WHEEL_DOWN:
				if (coord_scale > 10):
					coord_scale /= 10
					wheel = true
					input = true
	if input:
		if child != null:
			remove_child(child)
			child.queue_free()
		child = ColorRect.new()
		child.set_script(load("res://Scripts/MapGenerator.gd"))
		child.data_file_path = "res://Data/"+data_file_paths[data_file_path][0]+".geojson"
		child.coord_scale = coord_scale
		child.label = label
		child.color = Color("#8800ff")
		add_child(child)
		if label != null:
			label.text = data_file_paths[data_file_path][1]
			remove_child(label)
			add_child(label)
		print(data_file_paths[data_file_path][1])

func _process(delta):
	pass
