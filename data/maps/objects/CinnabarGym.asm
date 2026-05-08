	object_const_def
	const_export CINNABARGYM_BLAINE
	const_export CINNABARGYM_SUPER_NERD1
	const_export CINNABARGYM_SUPER_NERD2
	const_export CINNABARGYM_SUPER_NERD3
	const_export CINNABARGYM_SUPER_NERD4
	const_export CINNABARGYM_SUPER_NERD5
	const_export CINNABARGYM_SUPER_NERD6
	const_export CINNABARGYM_SUPER_NERD7
	const_export CINNABARGYM_GYM_GUIDE

CinnabarGym_Object:
	db $2e ; border block

	def_warp_events
	warp_event 16, 17, LORELEIS_ROOM, 2
	warp_event 17, 17, LORELEIS_ROOM, 2

	def_bg_events

	def_object_events
	object_event 16, 15, SPRITE_MIDDLE_AGED_MAN, STAY, DOWN, TEXT_CINNABARGYM_BLAINE, OPP_BLAINE, 1

	def_warps_to CINNABAR_GYM
