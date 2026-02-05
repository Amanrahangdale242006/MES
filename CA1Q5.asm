ORG 0000H

; -------- Initialize RAM 40H–5FH with new values --------
    MOV 40H, #0A1H
    MOV 41H, #0FFH
    MOV 42H, #22H
    MOV 43H, #33H
    MOV 44H, #0FFH
    MOV 45H, #44H
    MOV 46H, #0FFH
    MOV 47H, #55H
    MOV 48H, #66H
    MOV 49H, #0FFH
    MOV 4AH, #77H
    MOV 4BH, #0FFH
    MOV 4CH, #88H
    MOV 4DH, #99H
    MOV 4EH, #0FFH
    MOV 4FH, #0AAH
    MOV 50H, #0FFH
    MOV 51H, #0BBH
    MOV 52H, #0CCH
    MOV 53H, #0FFH
    MOV 54H, #0DDH
    MOV 55H, #0EEH
    MOV 56H, #0FFH
    MOV 57H, #0FFH
    MOV 58H, #0FFH
    MOV 59H, #0FFH
    MOV 5AH, #0FFH
    MOV 5BH, #0FFH
    MOV 5CH, #0FFH
    MOV 5DH, #0FFH
    MOV 5EH, #0FFH
    MOV 5FH, #0FFH

; -------- In-place compaction logic --------
    MOV R0, #40H
    MOV R1, #40H

SCAN:
    MOV A, @R0
    CJNE A, #0FFH, STORE
    SJMP NEXT

STORE:
    MOV @R1, A
    INC R1

NEXT:
    INC R0
    CJNE R0, #60H, SCAN

FILL:
    MOV A, #00H
    MOV @R1, A
    INC R1
    CJNE R1, #60H, FILL

END
