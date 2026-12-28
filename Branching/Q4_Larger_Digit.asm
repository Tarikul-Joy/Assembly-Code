.MODEL SMALL
.STACK 100H

.DATA
MSG DB "Enter two digits: $"
RESULT DB 0AH,0DH, "Larger digit: $"

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 9
    LEA DX, MSG
    INT 21H

    MOV AH, 1
    INT 21H
    MOV BL, AL

    MOV AH, 1
    INT 21H
    MOV CL, AL

    CMP BL, CL
    JAE FIRST

    MOV DL, CL
    JMP PRINT

FIRST:
    MOV DL, BL

PRINT:
    MOV AH, 9
    LEA DX, RESULT
    INT 21H

    MOV AH, 2
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN