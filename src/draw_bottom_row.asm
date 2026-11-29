.segment "FIXED_CODE0"

draw_bottom_row:

; drawing tiles
  ldx row_number

  lda PPUSTATUS
  lda row_address_hi_table,x
  sta PPUADDR
  lda row_address_lo_table,x
  sta PPUADDR

  ldx #$00
@loop:
  lda row_bottom_data,x
  sta PPUDATA
  inx
  cpx #32
  bne @loop

  lda #$01
  sta do_prep_bottom_row
  
  rts