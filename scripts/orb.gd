extends Area2D

enum Kind { CRYSTAL, BOMB }

signal picked_up(orb)

@export var kind: Kind = Kind.CRYSTAL
@export var fall_speed: float = 180.0
@export var spin: float = 1.2

@onready var _halo: Polygon2D = $Halo
@onready var _hull: Polygon2D = $Hull
@onready var _core: Polygon2D = $Core

var _dead := false


func _ready() -> void:
	if kind == Kind.BOMB:
		spin = -spin * 1.5
		_paint(Color(1.0, 0.33, 0.44), Color(1.0, 0.85, 0.88))
	body_entered.connect(_on_body_entered)


func is_bomb() -> bool:
	return kind == Kind.BOMB


func _physics_process(delta: float) -> void:
	position.y += fall_speed * delta
	rotation += spin * delta

	if position.y > get_viewport_rect().end.y + 60.0:
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if _dead or not body.is_in_group("player"):
		return
	_dead = true
	picked_up.emit(self)


func _paint(hull: Color, core: Color) -> void:
	_halo.color = Color(hull.r, hull.g, hull.b, 0.12)
	_hull.color = hull
	_core.color = core
