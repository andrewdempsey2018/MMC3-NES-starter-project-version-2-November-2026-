.segment "FIXED_CODE0"
prepare_top_row:

  lda #0
  sta metatile_counter
  ldx #0
@loop:
  ldy metatile_counter
  lda (tile_ptr),y
  asl a
  tay
  lda (metatile_top_ptr),y
  sta row_top_data,x
  iny
  inx
  lda (metatile_top_ptr),y
  sta row_top_data,x
  inc metatile_counter
  inx
  cpx #32
  bne @loop

  lda #$00
  sta do_prep_top_row
  
  rts