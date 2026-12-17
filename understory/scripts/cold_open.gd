extends Node2D
## Throwaway cold-open prototype. Answers: "does the dark run → Em → exit beat feel playable?"
## Reuses the accepted movement script; no spec-locked rules live here.

const LEVEL_WIDTH: float = 5200.0
const START: Vector2 = Vector2(80.0, 600.0)
const EM_START: Vector2 = Vector2(3050.0, 552.0)

var t: float = 0.0
var found_em: bool = false
var finished: bool = false
var em_near: bool = false
var goal_near: bool = false
var respawn: Vector2 = START

var player: CharacterBody2D
var camera: Camera2D
var em: Node2D
var em_body: Polygon2D
var em_glow: Polygon2D
var em_outer: Polygon2D
var em_zone: Area2D
var goal_zone: Area2D
var objective: Label
var prompt: Label
var dark_start: ColorRect
var dark_mid: ColorRect
var dark_end: ColorRect
var far: Node2D
var mid: Node2D
var motes: Array = []


func _ready() -> void:
	_build_hud()
	_build_background()
	_build_world()
	_build_darkness()
	_build_em()
	_build_goal()
	_build_player()
	_build_zones()
	_reset()


func _physics_process(delta: float) -> void:
	t += delta

	if Input.is_action_just_pressed("restart"):
		_reset()

	if Input.is_action_just_pressed("interact") and em_near and not found_em:
		found_em = true
		respawn = Vector2(EM_START.x - 140.0, START.y)
		_update_ui()

	_update_em(delta)
	_update_motes()
	_update_darkness(delta)
	_update_parallax()

	if player.global_position.y > 920.0:
		player.global_position = respawn
		player.velocity = Vector2.ZERO


# ---------------------------------------------------------------- build helpers

func poly(parent: Node, node_name: String, points: Array, color: Color, z: int = 0) -> Polygon2D:
	var p := Polygon2D.new()
	p.name = node_name
	p.polygon = PackedVector2Array(points)
	p.color = color
	p.z_index = z
	parent.add_child(p)
	return p


func label(parent: Node, node_name: String, text: String, color: Color, x: float, y: float, w: float, h: float) -> Label:
	var l := Label.new()
	l.name = node_name
	l.text = text
	l.offset_left = x
	l.offset_top = y
	l.offset_right = x + w
	l.offset_bottom = y + h
	l.add_theme_color_override("font_color", color)
	parent.add_child(l)
	return l


func rect_shape(w: float, h: float) -> RectangleShape2D:
	var shape := RectangleShape2D.new()
	shape.size = Vector2(w, h)
	return shape


func add_static(parent: Node, node_name: String, pos: Vector2, w: float, h: float, color: Color, moss: Color) -> StaticBody2D:
	var body := StaticBody2D.new()
	body.name = node_name
	body.position = pos
	body.z_index = 1

	var col := CollisionShape2D.new()
	col.name = "CollisionShape2D"
	col.shape = rect_shape(w, h)
	body.add_child(col)

	var hw: float = w * 0.5
	var hh: float = h * 0.5
	poly(body, "Visual", [
		Vector2(-hw, -hh + 3), Vector2(-hw * 0.55, -hh - 3), Vector2(hw * 0.2, -hh - 1),
		Vector2(hw, -hh + 4), Vector2(hw - 2, hh), Vector2(-hw + 3, hh),
	], color, 1)
	poly(body, "Shade", [
		Vector2(hw * 0.1, -hh), Vector2(hw, -hh + 4), Vector2(hw - 2, hh), Vector2(hw * 0.1, hh),
	], Color(0, 0, 0, 0.12), 2)
	poly(body, "Moss", [
		Vector2(-hw, -hh + 2), Vector2(-hw * 0.6, -hh - 4), Vector2(-hw * 0.1, -hh - 1),
		Vector2(hw * 0.5, -hh - 5), Vector2(hw, -hh + 3), Vector2(hw * 0.55, -hh + 8),
		Vector2(0, -hh + 5), Vector2(-hw * 0.5, -hh + 8),
	], moss, 2)
	poly(body, "Rim", [
		Vector2(-hw + 2, -hh + 4), Vector2(-hw * 0.55, -hh - 1), Vector2(hw * 0.2, -hh + 1), Vector2(hw - 2, -hh + 5),
		Vector2(hw * 0.2, -hh + 4), Vector2(-hw * 0.5, -hh + 2),
	], Color(0.75, 0.86, 0.66, 0.18), 3)
	parent.add_child(body)
	return body


func add_mote(parent: Node, node_name: String, pos: Vector2, phase: float) -> void:
	var holder := Node2D.new()
	holder.name = node_name
	holder.position = pos
	holder.z_index = 9
	poly(holder, "Halo", circle_points(15.0, 10), Color(1.0, 0.88, 0.55, 0.12), 9)
	poly(holder, "Core", circle_points(4.0, 8), Color(1.0, 0.96, 0.78, 0.85), 10)
	parent.add_child(holder)
	motes.append({"node": holder, "phase": phase})


func circle_points(radius: float, segments: int) -> Array:
	var pts: Array = []
	for i in range(segments):
		var a: float = TAU * float(i) / float(segments)
		pts.append(Vector2(cos(a) * radius, sin(a) * radius))
	return pts


func set_rect_alpha(rect: ColorRect, alpha: float) -> void:
	var c: Color = rect.color
	c.a = alpha
	rect.color = c


# ---------------------------------------------------------------- build world

func _build_hud() -> void:
	var hud := CanvasLayer.new()
	hud.name = "HUD"
	hud.layer = 10
	add_child(hud)

	label(hud, "State", "state: idle", Color(0.84, 0.9, 0.84, 0.95), 16, 12, 1000, 70)
	objective = label(hud, "Objective", "Find the light.", Color(0.95, 0.9, 0.7, 0.95), 16, 46, 900, 40)
	prompt = label(hud, "Prompt", "", Color(1.0, 0.94, 0.74, 1.0), 16, 656, 900, 40)


func _build_background() -> void:
	far = Node2D.new()
	far.name = "Far"
	add_child(far)
	mid = Node2D.new()
	mid.name = "Mid"
	add_child(mid)
	var fg := Node2D.new()
	fg.name = "Foreground"
	fg.z_index = 20
	add_child(fg)

	poly(far, "Sky", [
		Vector2(0, 0), Vector2(LEVEL_WIDTH, 0), Vector2(LEVEL_WIDTH, 760), Vector2(0, 760),
	], Color(0.035, 0.06, 0.075, 1.0), -30)
	# Soft light shaft near the exit.
	poly(far, "ExitLight", [
		Vector2(4520, 0), Vector2(5000, 0), Vector2(5200, 760), Vector2(4380, 760),
	], Color(0.65, 0.78, 0.55, 0.07), -29)

	_band(far, "CanopyFar", 185.0, 34.0, 220.0, Color(0.08, 0.14, 0.14, 0.98), -25)
	_band(far, "CanopyMid", 255.0, 30.0, 190.0, Color(0.06, 0.12, 0.12, 0.98), -24)
	_band(mid, "CanopyNear", 340.0, 22.0, 170.0, Color(0.09, 0.17, 0.15, 0.55), -18)

	var x: float = 0.0
	while x < LEVEL_WIDTH:
		var w: float = 38.0 + fmod(x, 53.0)
		var col := Color(0.1, 0.14, 0.13, 0.86) if int(x) % 620 < 310 else Color(0.085, 0.12, 0.115, 0.86)
		poly(far, "Trunk%d" % int(x), [
			Vector2(x, 0), Vector2(x + w * 0.6, -8), Vector2(x + w, 0),
			Vector2(x + w + 14, 760), Vector2(x - 12, 760),
		], col, -23)
		# Root flare
		poly(far, "Root%d" % int(x), [
			Vector2(x - 30, 700), Vector2(x + 20, 620), Vector2(x + w - 10, 620), Vector2(x + w + 40, 720), Vector2(x - 20, 760),
		], Color(0.08, 0.11, 0.1, 0.55), -22)
		x += 290.0

	x = 90.0
	while x < LEVEL_WIDTH:
		var sag: float = 120.0 + fmod(x, 90.0)
		poly(mid, "Vine%d" % int(x), [
			Vector2(x, 0), Vector2(x + 8, 0), Vector2(x + 18, sag * 0.55), Vector2(x + 10, sag),
			Vector2(x + 2, sag), Vector2(x - 6, sag * 0.55),
		], Color(0.18, 0.29, 0.23, 0.42), -17)
		# Leaf clump
		poly(mid, "Leaf%d" % int(x), [
			Vector2(x + 6, sag - 10), Vector2(x + 34, sag + 8), Vector2(x + 14, sag + 30), Vector2(x - 10, sag + 8),
		], Color(0.18, 0.34, 0.24, 0.28), -16)
		x += 230.0

	# Foreground silhouettes for depth (no collision).
	var fx: float = 180.0
	while fx < LEVEL_WIDTH - 200.0:
		poly(fg, "Fg%d" % int(fx), [
			Vector2(fx, 760), Vector2(fx + 20, 520), Vector2(fx + 50, 420), Vector2(fx + 90, 520), Vector2(fx + 110, 760),
		], Color(0.02, 0.035, 0.035, 0.55), 20)
		fx += 760.0


func _band(parent: Node, node_name: String, base_y: float, amp: float, step: float, color: Color, z: int) -> void:
	var pts: Array = []
	var x: float = 0.0
	while x <= LEVEL_WIDTH:
		var y: float = base_y + sin(x * 0.0031) * amp + sin(x * 0.0107) * amp * 0.45
		pts.append(Vector2(x, y))
		x += step
	pts.append(Vector2(LEVEL_WIDTH, 760))
	pts.append(Vector2(0, 760))
	poly(parent, node_name, pts, color, z)


func _build_world() -> void:
	var world := Node2D.new()
	world.name = "World"
	add_child(world)

	# Ground segments. Gaps are 150–160 px: run-jump readable, no glide required.
	ground(world, "GroundStart", 0.0, 1100.0, 620.0)
	ground(world, "GroundAfterFall", 1250.0, 1900.0, 650.0)
	ground(world, "GroundToEm", 2060.0, 3300.0, 620.0)
	ground(world, "GroundExit", 3450.0, LEVEL_WIDTH, 600.0)

	# Intro obstacle lesson: bump, jump, crouch. Collision heights are tuned for the
	# accepted 44 px stand / 26 px crouch shapes.
	add_static(world, "TrunkBump", Vector2(430, 585), 44, 70, Color(0.22, 0.17, 0.13, 1), Color(0.32, 0.46, 0.3, 0.9))
	var trunk := world.get_node("TrunkBump")
	poly(trunk, "Knot", [Vector2(-6, -6), Vector2(6, -10), Vector2(10, 4), Vector2(-2, 10)], Color(0.16, 0.12, 0.1, 0.7), 2)

	add_static(world, "MossLog", Vector2(740, 603), 120, 34, Color(0.26, 0.2, 0.15, 1), Color(0.35, 0.52, 0.33, 0.9))
	var logn := world.get_node("MossLog")
	poly(logn, "Ring", [Vector2(-58, -8), Vector2(-46, -18), Vector2(-34, -8), Vector2(-46, 10)], Color(0.34, 0.27, 0.2, 0.6), 2)

	add_static(world, "LowRoot", Vector2(1060, 565), 180, 30, Color(0.23, 0.18, 0.14, 1), Color(0.29, 0.42, 0.28, 0.85))
	var root := world.get_node("LowRoot")
	poly(root, "HangA", [Vector2(-60, 15), Vector2(-54, 15), Vector2(-56, 56), Vector2(-62, 50)], Color(0.2, 0.28, 0.22, 0.6), 2)
	poly(root, "HangB", [Vector2(30, 15), Vector2(36, 15), Vector2(34, 48), Vector2(28, 42)], Color(0.18, 0.26, 0.21, 0.55), 2)

	# Small world labels: layout teaches, text only names the verb.
	label(world, "BumpTag", "bump", Color(0.78, 0.82, 0.74, 0.7), 408, 516, 90, 30).z_index = 3
	label(world, "JumpTag", "jump", Color(0.78, 0.82, 0.74, 0.7), 716, 552, 90, 30).z_index = 3
	label(world, "CrouchTag", "crouch", Color(0.78, 0.82, 0.74, 0.7), 1020, 508, 120, 30).z_index = 3

	# Snapped lamp-line at the start: the inciting break, shown not told.
	poly(world, "SnappedLine", [
		Vector2(120, 210), Vector2(230, 246), Vector2(350, 232), Vector2(360, 238),
		Vector2(232, 256), Vector2(122, 218),
	], Color(0.35, 0.4, 0.33, 0.55), 2)
	poly(world, "DeadLamp", [
		Vector2(300, 232), Vector2(320, 228), Vector2(330, 250), Vector2(310, 256),
	], Color(0.5, 0.46, 0.3, 0.45), 3)

	# Breadcrumb lights. Visual only — no collectible/progression state.
	var mote_nodes := Node2D.new()
	mote_nodes.name = "Motes"
	add_child(mote_nodes)
	for i in range(11):
		var mx: float = 270.0 + float(i) * 430.0
		var lift: float = 60.0 if (i == 4 or i == 7 or i == 9) else 0.0
		var my: float = 560.0 - lift
		add_mote(mote_nodes, "Mote%d" % i, Vector2(mx, my), float(i) * 0.7)


func ground(parent: Node, node_name: String, x0: float, x1: float, top_y: float) -> void:
	var w: float = x1 - x0
	var h: float = 90.0
	add_static(parent, node_name, Vector2((x0 + x1) * 0.5, top_y + h * 0.5), w, h,
		Color(0.14, 0.2, 0.16, 1), Color(0.3, 0.46, 0.31, 0.95))

	var hw: float = w * 0.5
	var deco := Node2D.new()
	deco.name = node_name + "Deco"
	deco.position = Vector2((x0 + x1) * 0.5, top_y + 45.0)
	deco.z_index = 3

	# Underside soil shadow.
	poly(deco, "Under", [
		Vector2(-hw, -10), Vector2(hw, -10), Vector2(hw - 20, 50), Vector2(-hw + 30, 50),
	], Color(0.08, 0.12, 0.11, 0.9), 0)

	# Leaf litter / moss lip.
	var x: float = -hw + 18.0
	var i := 0
	while x < hw - 24.0:
		var yoff: float = -40.0 + sin(x * 0.03) * 2.0
		var c := Color(0.32, 0.5, 0.32, 0.86) if i % 2 == 0 else Color(0.26, 0.42, 0.28, 0.82)
		poly(deco, "Leaf%d" % i, [
			Vector2(x, yoff), Vector2(x + 16, yoff - 7), Vector2(x + 36, yoff - 1), Vector2(x + 20, yoff + 5),
		], c, 3)
		if i % 3 == 0:
			poly(deco, "Tuft%d" % i, [
				Vector2(x + 10, yoff), Vector2(x + 14, yoff - 16), Vector2(x + 18, yoff),
			], Color(0.42, 0.62, 0.38, 0.55), 3)
		x += 54.0
		i += 1

	# Small hanging roots from the underside.
	x = -hw + 70.0
	i = 0
	while x < hw - 70.0:
		poly(deco, "Hang%d" % i, [
			Vector2(x, -10), Vector2(x + 5, -10), Vector2(x + 4, 18 + fmod(x, 22.0)), Vector2(x - 1, 18 + fmod(x, 22.0)),
		], Color(0.18, 0.22, 0.18, 0.5), 1)
		x += 140.0
		i += 1

	parent.add_child(deco)


func _build_darkness() -> void:
	dark_start = ColorRect.new()
	dark_start.name = "DarkStart"
	dark_start.offset_right = 2400.0
	dark_start.offset_bottom = 760.0
	dark_start.color = Color(0.01, 0.02, 0.03, 0.58)
	dark_start.z_index = 6
	add_child(dark_start)

	dark_mid = ColorRect.new()
	dark_mid.name = "DarkMid"
	dark_mid.offset_left = 2400.0
	dark_mid.offset_right = 3600.0
	dark_mid.offset_bottom = 760.0
	dark_mid.color = Color(0.01, 0.02, 0.03, 0.34)
	dark_mid.z_index = 6
	add_child(dark_mid)

	dark_end = ColorRect.new()
	dark_end.name = "DarkEnd"
	dark_end.offset_left = 3600.0
	dark_end.offset_right = LEVEL_WIDTH
	dark_end.offset_bottom = 760.0
	dark_end.color = Color(0.02, 0.03, 0.03, 0.07)
	dark_end.z_index = 6
	add_child(dark_end)


func _build_em() -> void:
	em = Node2D.new()
	em.name = "Em"
	em.position = EM_START
	em.z_index = 9
	add_child(em)

	em_outer = poly(em, "GlowOuter", circle_points(86.0, 12), Color(1.0, 0.86, 0.5, 0.05), 9)
	em_glow = poly(em, "Glow", circle_points(46.0, 12), Color(1.0, 0.9, 0.55, 0.18), 10)
	em_body = poly(em, "Body", [
		Vector2(-10, 0), Vector2(0, -7), Vector2(10, 0), Vector2(0, 7),
	], Color(1.0, 0.93, 0.72, 0.95), 11)
	poly(em_body, "Core", [Vector2(-3, 0), Vector2(0, -3), Vector2(3, 0), Vector2(0, 3)],
		Color(1.0, 0.99, 0.9, 1.0), 12)

	em_zone = Area2D.new()
	em_zone.name = "InteractZone"
	var shape := CircleShape2D.new()
	shape.radius = 76.0
	var col := CollisionShape2D.new()
	col.shape = shape
	em_zone.add_child(col)
	em.add_child(em_zone)


func _build_goal() -> void:
	var goal := Node2D.new()
	goal.name = "Goal"
	goal.position = Vector2(4800.0, 540.0)
	goal.z_index = 4
	add_child(goal)

	poly(goal, "Shaft", [
		Vector2(-80, -260), Vector2(80, -260), Vector2(150, 220), Vector2(-150, 220),
	], Color(0.85, 0.92, 0.75, 0.12), 4)
	poly(goal, "Leaves", [
		Vector2(-170, -220), Vector2(-40, -260), Vector2(90, -230), Vector2(180, -250),
		Vector2(140, -190), Vector2(0, -200), Vector2(-140, -180),
	], Color(0.36, 0.56, 0.36, 0.55), 5)
	label(goal, "ExitTag", "CROWN", Color(0.9, 0.95, 0.82, 0.8), -60, -250, 140, 36).z_index = 6

	goal_zone = Area2D.new()
	goal_zone.name = "Zone"
	var col := CollisionShape2D.new()
	col.shape = rect_shape(150.0, 220.0)
	goal_zone.add_child(col)
	goal.add_child(goal_zone)

	var kill := Area2D.new()
	kill.name = "KillZone"
	kill.position = Vector2(LEVEL_WIDTH * 0.5, 1000.0)
	var kcol := CollisionShape2D.new()
	kcol.shape = rect_shape(LEVEL_WIDTH + 400.0, 200.0)
	kill.add_child(kcol)
	add_child(kill)
	kill.body_entered.connect(_on_kill)


func _build_player() -> void:
	player = CharacterBody2D.new()
	player.name = "Player"
	player.position = START
	player.set_script(preload("res://scripts/player.gd"))

	var stand := CollisionShape2D.new()
	stand.name = "StandShape"
	stand.position = Vector2(0, -2)
	stand.shape = rect_shape(20, 44)
	player.add_child(stand)

	var crouch := CollisionShape2D.new()
	crouch.name = "CrouchShape"
	crouch.position = Vector2(0, 7)
	crouch.shape = rect_shape(20, 26)
	crouch.disabled = true
	player.add_child(crouch)

	var head := RayCast2D.new()
	head.name = "HeadCheck"
	head.position = Vector2(0, -10)
	head.target_position = Vector2(0, -28)
	head.enabled = true
	player.add_child(head)

	var body := poly(player, "Body", [
		Vector2(-10, -24), Vector2(10, -24), Vector2(12, 20), Vector2(-12, 20),
	], Color(0.82, 0.86, 0.92, 1.0), 3)
	poly(body, "Cloak", [
		Vector2(-10, -10), Vector2(-2, -14), Vector2(2, -8), Vector2(-8, 20), Vector2(-14, 16),
	], Color(0.34, 0.44, 0.5, 0.9), 3)
	poly(body, "Eye", [
		Vector2(2, -14), Vector2(8, -14), Vector2(8, -10), Vector2(2, -10),
	], Color(0.1, 0.12, 0.16, 1.0), 4)
	poly(body, "Wing", [
		Vector2(-8, -4), Vector2(-28, -10), Vector2(-34, -2), Vector2(-26, 8), Vector2(-10, 6),
	], Color(0.62, 0.82, 0.7, 0.85), 4).visible = false

	camera = Camera2D.new()
	camera.name = "Camera2D"
	camera.position = Vector2(0, -40)
	camera.zoom = Vector2(1.0, 1.0)
	camera.limit_left = 0
	camera.limit_right = int(LEVEL_WIDTH)
	camera.limit_top = 0
	camera.limit_bottom = 760
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 8.0
	player.add_child(camera)

	player.z_index = 4
	add_child(player)


func _build_zones() -> void:
	em_zone.body_entered.connect(_on_em_entered)
	em_zone.body_exited.connect(_on_em_exited)
	goal_zone.body_entered.connect(_on_goal_entered)
	goal_zone.body_exited.connect(_on_goal_exited)


func _on_em_entered(body: Node2D) -> void:
	if body == player:
		em_near = true
		_update_ui()


func _on_em_exited(body: Node2D) -> void:
	if body == player:
		em_near = false
		_update_ui()


func _on_goal_entered(body: Node2D) -> void:
	if body == player:
		goal_near = true
		if found_em:
			finished = true
		_update_ui()


func _on_goal_exited(body: Node2D) -> void:
	if body == player:
		goal_near = false
		_update_ui()


func _on_kill(body: Node2D) -> void:
	if body == player:
		player.global_position = respawn
		player.velocity = Vector2.ZERO


# ---------------------------------------------------------------- runtime

func _update_em(delta: float) -> void:
	if found_em:
		var facing: float = -1.0 if player.velocity.x < -10.0 else 1.0
		var target: Vector2 = player.global_position + Vector2(-34.0 * facing, -24.0 + sin(t * 3.0) * 3.0)
		em.global_position = em.global_position.lerp(target, clampf(delta * 5.5, 0.0, 1.0))
		var pulse: float = 0.9 + 0.1 * sin(t * 2.6)
		em_glow.color = Color(1.0, 0.9, 0.55, 0.30 * pulse)
		em_outer.color = Color(1.0, 0.86, 0.5, 0.13 * pulse)
		em_body.color = Color(1.0, 0.94, 0.76, 1.0)
		em_glow.scale = Vector2(1.2, 1.2) * pulse
		em_outer.scale = Vector2(1.35, 1.35) * pulse
		return

	var dist: float = absf(player.global_position.x - em.global_position.x)
	var closeness: float = clampf(1.0 - dist / 620.0, 0.0, 1.0)
	var pulse: float = 0.72 + 0.28 * sin(t * 3.2)
	var alpha: float = (0.06 + closeness * 0.24) * pulse
	var s: float = 0.65 + closeness * 0.75
	em.position.y = EM_START.y + sin(t * 2.3) * 5.0
	em_glow.color = Color(1.0, 0.9, 0.55, alpha)
	em_outer.color = Color(1.0, 0.86, 0.5, alpha * 0.55)
	em_body.color = Color(1.0, 0.93, 0.72, 0.35 + closeness * 0.65)
	em_glow.scale = Vector2(s, s)
	em_outer.scale = Vector2(s * 1.2, s * 1.2)


func _update_motes() -> void:
	for m in motes:
		var node: Node2D = m["node"]
		var phase: float = m["phase"]
		var a: float = 0.18 + 0.22 * (0.5 + 0.5 * sin(t * 2.0 + phase))
		var halo: Polygon2D = node.get_node("Halo")
		var core: Polygon2D = node.get_node("Core")
		halo.color = Color(1.0, 0.88, 0.55, a)
		core.color = Color(1.0, 0.96, 0.78, 0.55 + a)
		node.scale = Vector2(0.9 + a * 0.5, 0.9 + a * 0.5)


func _update_darkness(delta: float) -> void:
	if not found_em:
		return
	set_rect_alpha(dark_start, lerpf(dark_start.color.a, 0.34, delta * 1.4))
	set_rect_alpha(dark_mid, lerpf(dark_mid.color.a, 0.18, delta * 1.4))
	set_rect_alpha(dark_end, lerpf(dark_end.color.a, 0.02, delta * 1.4))


func _update_parallax() -> void:
	var cx: float = camera.global_position.x
	far.position.x = cx * 0.14
	mid.position.x = cx * 0.3
	var fg := get_node_or_null("Foreground")
	if fg != null:
		fg.position.x = -cx * 0.06


func _update_ui() -> void:
	if finished:
		objective.text = "Crown ahead — cold open complete. R to restart."
	elif found_em:
		objective.text = "Em joined. Follow the light to the opening."
	else:
		objective.text = "Find the light."

	if found_em:
		prompt.text = ""
	elif em_near:
		prompt.text = "E: reach toward the light"
	elif goal_near:
		prompt.text = "The opening is still dark — find Em."
	else:
		prompt.text = ""


func _reset() -> void:
	found_em = false
	finished = false
	em_near = false
	goal_near = false
	respawn = START
	player.global_position = START
	player.velocity = Vector2.ZERO
	em.global_position = EM_START
	set_rect_alpha(dark_start, 0.58)
	set_rect_alpha(dark_mid, 0.34)
	set_rect_alpha(dark_end, 0.07)
	_update_ui()
