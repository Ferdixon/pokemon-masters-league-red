	object_const_def
	const_export CELADONGYM_ERIKA
	const_export CELADONGYM_COOLTRAINER_F1
	const_export CELADONGYM_BEAUTY1
	const_export CELADONGYM_COOLTRAINER_F2
	const_export CELADONGYM_BEAUTY2
	const_export CELADONGYM_COOLTRAINER_F3
	const_export CELADONGYM_BEAUTY3
	const_export CELADONGYM_COOLTRAINER_F4

CeladonGym_Object:
	db $3 ; border block

	def_warp_events
	warp_event  4, 17, FUCHSIA_GYM, 0
	warp_event  5, 17, FUCHSIA_GYM, 0

	def_bg_events

	def_object_events
	object_event  4, 11, SPRITE_SILPH_WORKER_F, STAY, DOWN, TEXT_CELADONGYM_ERIKA, OPP_ERIKA, 1

	def_warps_to CELADON_GYM
