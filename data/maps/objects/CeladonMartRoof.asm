	object_const_def
	const_export CELADONMARTROOF_SUPER_NERD
	const_export CELADONMARTROOF_LITTLE_GIRL

CeladonMartRoof_Object:
	db $42 ; border block

	def_warp_events
	warp_event 10,  2, PEWTER_GYM, 2
	warp_event 15,  2, LAST_MAP, 3

	def_bg_events
	bg_event 10,  1, TEXT_CELADONMARTROOF_VENDING_MACHINE1
	bg_event 11,  1, TEXT_CELADONMARTROOF_VENDING_MACHINE2
	bg_event 12,  2, TEXT_CELADONMARTROOF_VENDING_MACHINE3
	bg_event 13,  2, TEXT_CELADONMARTROOF_CURRENT_FLOOR_SIGN

	def_object_events
	object_event 14,  4, SPRITE_COOLTRAINER_M, STAY, DOWN, TEXT_CELADONMARTROOF_SUPER_NERD, OPP_COOLTRAINER_M, 1
	
	def_warps_to CELADON_MART_ROOF
