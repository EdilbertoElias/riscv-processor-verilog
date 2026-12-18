addi x2, x0, 1 

if:
sb x0,0xFF(x0) 
lb x1, 0xFF(x0) 
and x3, x2, x1 
beq x3, x0, if


animacao:
addi x4, x0, 1 
sb x4, 0xFF(x0)
lb x1, 0xFF(x0) 
and x3, x2, x1 
beq x3, x0, if

addi x4, x0, 2 
sb x4, 0xFF(x0)
lb x1, 0xFF(x0) 
and x3, x2, x1 
beq x3, x0, if

addi x4, x0, 4 
sb x4, 0xFF(x0)
lb x1, 0xFF(x0) 
and x3, x2, x1 
beq x3, x0, if

addi x4, x0, 8 
sb x4, 0xFF(x0)
lb x1, 0xFF(x0) 
and x3, x2, x1 
beq x3, x0, if

addi x4, x0, 16 
sb x4, 0xFF(x0)
lb x1, 0xFF(x0) 
and x3, x2, x1 
beq x3, x0, if

addi x4, x0, 32
sb x4, 0xFF(x0)
lb x1, 0xFF(x0) 
and x3, x2, x1 
beq x3, x0, if

addi x4, x0, 64
sb x4, 0xFF(x0)
lb x1, 0xFF(x0) 
and x3, x2, x1 
beq x3, x0, if

addi x4, x0, 128
sb x4, 0xFF(x0)
lb x1, 0xFF(x0) 
and x3, x2, x1 
beq x3, x0, if

addi x4, x0, 0 
sb x4, 0xFF(x0)
beq x0, x0, if
