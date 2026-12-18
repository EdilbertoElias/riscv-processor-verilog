addi x3, x0, 1
init:
lb x1, 0xFF(x0)
and x2, x1, x3 
slt x4, x2, x3
sb x4, 0xFF(x0)
beq x0, x0, init


