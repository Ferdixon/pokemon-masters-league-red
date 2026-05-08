	object_const_def
	const_export FUCHSIAGYM_KOGA
	const_export FUCHSIAGYM_ROCKER1
	const_export FUCHSIAGYM_ROCKER2
	const_export FUCHSIAGYM_ROCKER3
	const_export FUCHSIAGYM_ROCKER4
	const_export FUCHSIAGYM_ROCKER5
	const_export FUCHSIAGYM_ROCKER6
	const_export FUCHSIAGYM_GYM_GUIDE

FuchsiaGym_Object:
	db $3 ; border block

	def_warp_events
	warp_event  4, 17, FIGHTING_DOJO, 1
	warp_event  5, 17, FIGHTING_DOJO, 1

	def_bg_events

	def_object_events
	object_event  4, 15, SPRITE_KOGA, STAY, DOWN, TEXT_FUCHSIAGYM_KOGA, OPP_KOGA, 1

	def_warps_to FUCHSIA_GYM
