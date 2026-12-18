addi x2, x0, 1
addi x5, x0, 1
addi x4, x0, 128

if:
    sb x0, 0xFF(x0)
    lb x1, 0xFF(x0)
    and x3, x2, x1
    beq x3, x0, if

animacao:
    sb x5, 0xFF(x0)
    lb x1, 0xFF(x0)
    and x3, x2, x1
    beq x3, x0, if
    slli x5, x5, 1
    bge x5, x4, restart

    beq x0, x0, animacao

restart:
    addi x5, x0, 1
    beq x0, x0, if
