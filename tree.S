// by Spark703
.global _start

.section .data

// write char from a0
.macro write_char
sd a0, 0(sp)
li  a0, 1
mv a1, sp
addi  a2, zero, 1
addi  a7, zero, 64
ecall
.endm

.section .text

print_space:
mv s10, a0
li s2, 0
1:
addi s2, s2, 1
beq s2, s10, 2f
li a0, 32 //space
write_char
j 1b
2:
ret

rand:
addi s9, s9, -179
mul t0, s9, s9
li t2, 78939 //random number
mul t1, s9, t2
add s9, s9, t0
add s9, s9, t1
li t0, 43857 //random number
add s9, s9, t0
li t0, 2305843009213693951 //2^61-1 (prime)
rem s9, s9, t0
mv a0, s9
ret

_start:
mv s11, ra

li s9, 0 //seed
ld s8, 16(sp)
gen:
ld s7, 0(s8)
li t0, 255
and s7, t0, s7
beq s7, zero, start
add s9, s9, s7
mv a0, s7
write_char
call rand
addi s8, s8, 1
j gen

start:
li a0, 58 // ":"
write_char
li a0, 10 // \n
write_char
li a0, 10 // \n
write_char

call rand
li t0, 7
remu s0, s9, t0
addi s0, s0, 7
//li s0, 10 // mid of tree
mv s1, s0 //free space now

//star
addi a0, s0, -2
call print_space
li a0, 95 // "_"
write_char
li a0, 47 // "/"
write_char
li a0, 92 // "\"
write_char
li a0, 95 // "_"
write_char

addi a0, s0, -2
call print_space
li a0, 10 // \n
write_char

addi a0, s0, -2
call print_space
li a0, 124 // "|"
write_char
li a0, 47 // "/"
write_char
li a0, 92 // "\"
write_char
li a0, 124 // "|"
write_char

addi a0, s0, -2
call print_space

2:
li a0, 10 // \n
write_char
addi s1, s1, -1
call rand
li t0, 5
remu t1, s9, t0
bne t1, zero, 4f
addi t0, s0, -4
bgt s1, t0, 4f
addi s1, s1, 3

4:
beq s1, zero, end
li s2, 0 //pos

left:
addi s2, s2, 1
beq s2, s0, right
blt s2, s1, 1f
call rand
li t0, 2
sll t0, s0, t0
remu t0, s9, t0
//mv a0, t0
//write_int
blt t0, s2, 3f 
li a0, 47 // "/"
write_char
j left

3:
li a0, 79 // "O"
write_char
j left

1:
li a0, 32 //space
write_char
j left

right:
addi s2, s2, -1
beq s2, zero, 2b
blt s2, s1, 1f
call rand
li t0, 2
sll t0, s0, t0
remu t0, s9, t0
blt t0, s2, 3f 

li a0, 92 // "\"
write_char
j right

1:
li a0, 32 //space
write_char
j right

3:
li a0, 79 // "O"
write_char
j right

end:
call rand
li t0, 7
remu s1, s9, t0
addi s1, s1, 1

1:
beq s1, zero, return
addi a0, s0, -2
call print_space
li a0, 124 // "|"
write_char
li a0, 124 // "|"
write_char

li a0, 124 // "|"
write_char
li a0, 124 // "|"
write_char

addi a0, s0, -2
call print_space
li a0, 10 // \n
write_char
addi s1, s1, -1
j 1b

return:
li a0, 0
li a7, 93
mv ra, s11
ecall
ret

