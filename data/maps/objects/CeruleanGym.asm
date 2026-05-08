	object_const_def
	const_export CERULEANGYM_MISTY
	const_export CERULEANGYM_COOLTRAINER_F
	const_export CERULEANGYM_SWIMMER
	const_export CERULEANGYM_GYM_GUIDE

CeruleanGym_Object:
	db $3 ; border block

	def_warp_events
	warp_event  4, 13, VERMILION_GYM, 0
	warp_event  5, 13, VERMILION_GYM, 0

	def_bg_events

	def_object_events
	object_event  4, 11, SPRITE_BRUNETTE_GIRL, STAY, DOWN, TEXT_CERULEANGYM_MISTY, OPP_MISTY, 1

	def_warps_to CERULEAN_GYM
