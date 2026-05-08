	object_const_def
	const_export PEWTERGYM_BROCK
	const_export PEWTERGYM_COOLTRAINER_M
	const_export PEWTERGYM_GYM_GUIDE

PewterGym_Object:
	db $3 ; border block

	def_warp_events
	warp_event  4, 13, CERULEAN_GYM, 0
	warp_event  5, 13, CERULEAN_GYM, 0
	warp_event  5, 12, LAST_MAP, 3

	def_bg_events

	def_object_events
	object_event  4, 11, SPRITE_SUPER_NERD, STAY, DOWN, TEXT_PEWTERGYM_BROCK, OPP_BROCK, 1
		
	def_warps_to PEWTER_GYM
