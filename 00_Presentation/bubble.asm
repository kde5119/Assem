.386
.model flat, c
.stack 4096

includelib kernel32.lib
includelib libcmt.lib
includelib libvcruntime.lib
includelib libucrt.lib
includelib legacy_stdio_definitions.lib

EXTERN printf:PROC
EXTERN scanf:PROC

.data
    arr         DWORD 5, 3, 8, 1, 4
    arrSize     = ($ - arr) / 4

    msgIn       BYTE "입력: ", 0
    msgProc     BYTE "정렬 과정: ", 0
    msgOut      BYTE "결과: ", 0
    fmtNum      BYTE "%d ", 0
    fmtNewLine  BYTE 10, 0

.code
main PROC
    ; 1. 초기 배열 출력
    push OFFSET msgIn
    call printf
    add esp, 4
    call PrintArray

    ; 2. 정렬 과정 안내 출력
    push OFFSET msgProc
    call printf
    add esp, 4
    call PrintNewLine

    ; 3. 버블 정렬 루프 (외부 루프: arrSize - 1 회 반복)
    mov ecx, arrSize
    dec ecx

OuterLoop:
    push ecx                ; 외부 루프 카운터 백업
    mov esi, 0              ; 배열 인덱스 (0부터 시작)

InnerLoop:
    mov eax, arr[esi*4]     ; 현재 요소 arr[i]
    mov ebx, arr[esi*4 + 4] ; 다음 요소 arr[i+1]
    cmp eax, ebx
    jle NoSwap              ; arr[i] <= arr[i+1] 이면 교환 생략

    ; 두 요소 교환 (Swap)
    mov arr[esi*4], ebx
    mov arr[esi*4 + 4], eax

    ; 교환이 발생할 때마다 현재 배열 상태 출력
    call PrintArray

NoSwap:
    inc esi
    loop InnerLoop

    pop ecx                 ; 외부 루프 카운터 복원
    loop OuterLoop

    ; 4. 최종 결과 출력
    push OFFSET msgOut
    call printf
    add esp, 4
    call PrintArray

    ; 5. C 런타임으로 정상 복귀하며 프로그램 종료 (반환값 0)
    xor eax, eax
    ret
main ENDP

PrintArray PROC
    pushad
    mov ecx, arrSize
    mov esi, 0
PrintLoop:
    push ecx
    push arr[esi*4]
    push OFFSET fmtNum
    call printf
    add esp, 8
    pop ecx
    inc esi
    loop PrintLoop
    call PrintNewLine
    popad
    ret
PrintArray ENDP

PrintNewLine PROC
    pushad
    push OFFSET fmtNewLine
    call printf
    add esp, 4
    popad
    ret
PrintNewLine ENDP

END