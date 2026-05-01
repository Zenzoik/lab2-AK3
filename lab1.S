.global lab1
.syntax unified
.cpu cortex-m4
.thumb

#define A #4
#define B #3
#define C #2

lab1:
    push {lr}

    mov r0, A      // a
    mov r1, B      // b
    mov r2, C      // c

    bl test_var

    pop {pc}

test_var:
    push {lr}

    mul r3, r0, r1     // r3 = a * b
    cmp r3, #10

    bge greater_equal

less:
    mul r4, r3, r2     // (a*b)*c
    b end_test

greater_equal:
    orr r5, r0, r1     // a | b
    mul r4, r5, r2     // (a|b)*c

end_test:
    pop {pc}
