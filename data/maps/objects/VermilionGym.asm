	object_const_def
	const_export VERMILIONGYM_LT_SURGE
	const_export VERMILIONGYM_GENTLEMAN
	const_export VERMILIONGYM_SUPER_NERD
	const_export VERMILIONGYM_SAILOR
	const_export VERMILIONGYM_GYM_GUIDE

VermilionGym_Object:
	db $3 ; border block

	def_warp_events
	warp_event  4, 17, CELADON_GYM, 0
	warp_event  5, 17, CELADON_GYM, 0

	def_bg_events

	def_object_events
	object_event  4, 11, SPRITE_ROCKER, STAY, DOWN, TEXT_VERMILIONGYM_LT_SURGE, OPP_LT_SURGE, 1

	def_warps_to VERMILION_GYM
