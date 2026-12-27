    DEVICE ZXSPECTRUM48
    ORG $8000

ATTR_BASE   EQU $5800
SCREEN_BASE EQU $4000
SPRITE_Y    EQU 12          ; fila de atributos (0..23)

start:
    ei                      ; ¡Interrupciones activadas para que HALT funcione!
    ld a, 1                 ; borde azul
    out ($FE), a

    ; Limpiar atributos (32x24 = 768 bytes) -> tinta blanca sobre negro
    ld hl, ATTR_BASE
    ld de, ATTR_BASE + 1
    ld bc, 767
    ld (hl), %00000111
    ldir

    ; Limpiar zona de píxeles (6144 bytes)
    ld hl, SCREEN_BASE
    ld de, SCREEN_BASE + 1
    ld bc, 6143
    ld (hl), 0
    ldir

    ld b, 0                 ; columna X inicial (0..31)
    ld c, 1                 ; dirección: 1 = derecha, -1 = izquierda

bucle_frame:
    halt                    ; ahora sí espera 1/50 de segundo y continúa

    ; Borrar bloque anterior
    ld a, b
    call borrar_bloque

    ; Actualizar posición X (0..31) con rebote
    ld a, b
    add a, c
    cp 32
    jr nz, check_min
    ld c, -1
    ld a, 30
    jr guardar_x
check_min:
    cp 255
    jr nz, guardar_x
    ld c, 1
    ld a, 1
guardar_x:
    ld b, a

    ; Pintar bloque en la nueva posición
    call pintar_bloque

    jr bucle_frame

; ---------------------------------------------------------
; Calcula dirección de atributo: HL = ATTR_BASE + SPRITE_Y*32 + A
; ---------------------------------------------------------
calc_attr_addr:
    ld hl, ATTR_BASE + (SPRITE_Y * 32)
    ld d, 0
    ld e, a
    add hl, de
    ret

; ---------------------------------------------------------
; Calcula dirección de píxel (fila 0 de la celda):
; para SPRITE_Y = 12 -> tercio 1 ($4800), fila 4 (4*32 = $80)
; HL = $4880 + A
; ---------------------------------------------------------
calc_pixel_addr:
    ld hl, $4880
    ld d, 0
    ld e, a
    add hl, de
    ret

borrar_bloque:
    push bc
    push af
    call calc_attr_addr
    ld (hl), %00000111      ; atributo normal
    pop af
    call calc_pixel_addr
    xor a                   ; 0 = píxeles borrados
    ld b, 8
.loop_b:
    ld (hl), a
    inc h                   ; siguiente línea de píxel dentro del carácter
    djnz .loop_b
    pop bc
    ret

pintar_bloque:
    push bc
    push af
    call calc_attr_addr
    ld (hl), %01000110      ; BRIGHT + tinta amarilla sobre negro
    pop af
    call calc_pixel_addr
    ld a, %11111111         ; bloque sólido 8x8
    ld b, 8
.loop_p:
    ld (hl), a
    inc h                   ; siguiente línea de píxel dentro del carácter
    djnz .loop_p
    pop bc
    ret

    SAVESNA "build/juego.sna", start
