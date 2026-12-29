;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;                               ;
; APPLE II SSC FIRMWARE         ;
;                               ;
;   BY LARRY KENYON             ;
;                               ;
;    -JANUARY 1981-             ;;;;;;;;;;;;;;
;                                            ;
; (C) COPYRIGHT 1981 BY APPLE COMPUTER, INC. ;
;                                            ;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;                               ;
; CF00 SPACE                    ;
;                               ;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

        ORG $CF00

;;;;;;;;
; BOOT ;
;;;;;;;;
BOOT    LDA #$01        ; SMARTPORT FIRMWARE
        STA BANKSET
        JMP BOOT1

PDBOOT  LDA #$01        ; SMARTPORT FIRMWARE
        STA BANKSET
        JMP BOOT2

;;;;;;;;;;;;;;;;;;
; COMMON HANDLER ;
;;;;;;;;;;;;;;;;;;
COMMON  LDA #$01        ; SMARTPORT FIRMWARE
        STA BANKSET
        JMP SWITCH

;;;;;;;;;;;;;;;
; COMMON QUIT ;
;;;;;;;;;;;;;;;
QUIT    STA BANKCLR
        LDA MSLOT       ; ACTIVE SLOT ROM HI BYTE ($CN)
        PHA
        LDA #<(EXITBOT-1)
        PHA
        RTS             ; DEACTIVATE $CFFF IN SLOT ROM BEFORE RETURNING

QUITDISK
        STA BANKCLR
        PHA             ; SAVE RETURN CODE A
        LDA MSLOT       ; ACTIVE SLOT ROM HI BYTE ($CN)
        PHA
        LDA #<(EXITDSK-1)
        PHA
        RTS             ; RETURN TO EXITDISK IN SLOT ROM

;;;;;;;;;;;;;;;;;;;;;;;
; READ 512-BYTE BLOCK ;
;;;;;;;;;;;;;;;;;;;;;;;

RDBLOCK LDA #$02        ; READ 1. PAGE CODE
        STA BANKSET
        JSR $C800
        LDA #$03        ; READ 2. PAGE CODE
        STA BANKSET
        JSR $C800
        LDA #$01        ; SMARTPORT FIRMWARE
        STA BANKSET
        RTS

;;;;;;;;;;
; CONFIG ;
;;;;;;;;;;
CFG     LDA #$01        ; SMARTPORT FIRMWARE
        STA BANKSET
        JSR CFGHDLR
        JMP QUIT

        .RES $D000-*
