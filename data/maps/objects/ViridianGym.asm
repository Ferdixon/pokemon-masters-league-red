	object_const_def
	const_export VIRIDIANGYM_GIOVANNI
	const_export VIRIDIANGYM_COOLTRAINER_M1
	const_export VIRIDIANGYM_HIKER1
	const_export VIRIDIANGYM_ROCKER1
	const_export VIRIDIANGYM_HIKER2
	const_export VIRIDIANGYM_COOLTRAINER_M2
	const_export VIRIDIANGYM_HIKER3
	const_export VIRIDIANGYM_ROCKER2
	const_export VIRIDIANGYM_COOLTRAINER_M3
	const_export VIRIDIANGYM_GYM_GUIDE
	const_export VIRIDIANGYM_REVIVE

ViridianGym_Object:
	db $3 ; border block

	def_warp_events
	warp_event 16, 17, HALL_OF_FAME, 1
	warp_event 17, 17, HALL_OF_FAME, 1

	def_bg_events

	def_object_events
	object_event 16, 15, SPRITE_GIOVANNI, STAY, DOWN, TEXT_VIRIDIANGYM_GIOVANNI, OPP_GIOVANNI, 3

	def_warps_to VIRIDIAN_GYM
