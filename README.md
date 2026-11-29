# MMC3 NES starter project version 2 (November 2026)

Intended to be a jumping off point for MMC3 based NES games.

# Notes

* The scroll seam is on row 0 in this demo, it could by be moved by rearranging row_address_hi_table, row_address_lo_table and attribs_address_lo_table. You'll also need to offset the row number that is to be rendered. For example, to put the scroll seam under the statusbar in this demo your tables would look like this:

```
row_address_hi_table:
  .byte $23,$23,$20,$20,$20,$20,$20,$20,$20,$20,$21,$21,$21,$21,$21,$21,$21,$21,$22,$22,$22,$22,$22,$22,$22,$22,$23,$23,$23,$23
row_address_lo_table:
  .byte $80,$A0,$00,$20,$40,$60,$80,$A0,$C0,$E0,$00,$20,$40,$60,$80,$A0,$C0,$E0,$00,$20,$40,$60,$80,$A0,$C0,$E0,$00,$20,$40,$60
attribs_address_lo_table:
  .byte $F8,$FF,$C0,$FF,$FF,$FF,$C8,$FF,$FF,$FF,$D0,$FF,$FF,$FF,$D8,$FF,$FF,$FF,$E0,$FF,$FF,$FF,$E8,$FF,$FF,$FF,$F0,$00,$F8,$F8
row_number_offset_table:
  .byte $1C,$1D,$00,$01,$02,$03,$04,$05,$06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B
```

* The nametable scroll upwards in this demo. One way to alter this is to decrement scroll_y as opposed to incrementing it.
* Levels are made up of 16x16 metatiles. The are 15 metatile rows per nametable or 30 rows of 8x8 tiles depending on how you look at it.
* Depending on the direction of scrolling (up/down) levels should be stored in data from row 29 to row 0 or vice versa.

# Contains basic, expandable implementations of:

* Improved, simplified scrolling code
* PRG bank switching
* CHR bank switching
* Level switching
* Status bar
* Controller input
* Scrolling scenes
* Static screens (for example, a game title screen)

![alt text](image.png)

# A note on AI contributions:

This project is intentionally written and maintained by humans. Please don't use AI coding agents or code-generation tools to modify the project. This isn't an anti-AI statement, it's simply a choice I'm making for this project. Thanks for respecting it.

# Code conventions

* File names: lowercase with underscores eg. my_code.asm.  
* Zero page variables: prefix and description with underscores eg. zp_player_x  
* Ram variables: Omit the prefix eg. player_lives  
* Label names: lowercase with underscore (verbs for routines, nouns for data) eg. load_palette, palette_data  
* Tables: lowercase with underscore, end with _table eg. sin_table  
* Constants: all caps with underscores eg. PLAYER_SPEED  
* Macros: all caps with underscores eg. LOAD_POINTER  
* Local labels: eg. @loop:  
* Hardware Registers: always name them after NES docs: rg. PPUCTRL, PPUMASK, PPUSTATUS, OAMDATA, PPUADDR, PPUDATA  
* Structured pairs: eg. zp_sprite_lo, zp_sprite_hi  
* Procedures: use verbs, lower case, underscores eg. update_player  
* Instructions: lower case eg. lda, clc  
* Pointers: use assembly time aliases eg.  
  -  ptr:    .res 2  
  -  ptr_lo = ptr  
  -  ptr_hi = ptr+1  

* Keep indexed operands tightly packed (no ascii space after ',') example:

```
lda (my_pointer),y
```

# Order of segments

General order in source files:

1. CONSTANTS
2. .segment "HEADER"
3. .segment "ZEROPAGE"
4. .segment "BSS"
5. .segment "RODATA"
6. .segment "CODE"
7. .segment "VECTORS"
8. .segment "CHR"

Do not include empty segments.

# Example makefile / how to assemble

```
begin_build:	
	echo " DEBUG build start ->"
	ca65 src/main.asm -g -o build/main.o
	ca65 ./data/stage1_data.asm -g -o build/stage1_data.o
	ca65 ./data/stage2_data.asm -g -o build/stage2_data.o
	ca65 ./data/stage3_data.asm -g -o build/stage3_data.o
	ld65 -o output.nes -C ld65.cfg build/main.o build/stage1_data.o build/stage2_data.o build/stage3_data.o --dbgfile build/output.dbg
	ld65 -C ld65.cfg -o output.nes build/main.o build/stage1_data.o build/stage2_data.o build/stage3_data.o --mapfile build/output.map
	echo "------- DEBUG build S-U-C-C-E-S-S.-------"
```