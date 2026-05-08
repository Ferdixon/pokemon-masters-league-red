DebugSetPokedexEntries::
IF NUM_POKEMON / 8 != 0
	ld b, NUM_POKEMON / 8
	ld a, %11111111
.loop
	ld [hli], a
	dec b
	jr nz, .loop
ENDC
IF NUM_POKEMON % 8 != 0
	ld [hl], (1 << (NUM_POKEMON % 8)) - 1
ENDC
	ret
