.segment "FIXED_CODE0"

draw_attributes:
  ldx row_number

  lda PPUSTATUS
  lda #$23 ; high byte of attribs address for this nametable
  sta PPUADDR
  lda attribs_address_lo_table,x
  sta PPUADDR

  ldx #$00
@loop:
  lda attrib_data,x
  sta PPUDATA
  inx
  cpx #8
  bne @loop

  lda #$01
  sta do_prep_attrib
  
  rts