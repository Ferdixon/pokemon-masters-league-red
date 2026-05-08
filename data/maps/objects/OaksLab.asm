object_const_def
	const_export OAKSLAB_RIVAL
	const_export OAKSLAB_CHARMANDER_POKE_BALL
	const_export OAKSLAB_SQUIRTLE_POKE_BALL
	const_export OAKSLAB_BULBASAUR_POKE_BALL
	const_export OAKSLAB_OAK1
	const_export OAKSLAB_POKEDEX1
	const_export OAKSLAB_POKEDEX2
	const_export OAKSLAB_OAK2
	const_export OAKSLAB_GIRL
	const_export OAKSLAB_SCIENTIST1
	const_export OAKSLAB_SCIENTIST2

OaksLab_Object:
	db $3 ; border block

	def_warp_events
	warp_event  4, 11, VIRIDIAN_GYM, 1
	warp_event  5, 11, VIRIDIAN_GYM, 1
	warp_event  5,  4, LAST_MAP, 3

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_OAK, STAY, DOWN, TEXT_OAKSLAB_OAK1, OPP_PROF_OAK, 1

	def_warps_to OAKS_LAB
