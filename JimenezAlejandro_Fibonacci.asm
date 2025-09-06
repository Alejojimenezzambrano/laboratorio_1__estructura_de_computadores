.data
    prompt_n:   .asciiz "Ingrese cuantos numeros de la serie Fibonacci desea generar: "
    msg_res:    .asciiz "\nSerie Fibonacci: "
    msg_sum:    .asciiz "\nLa suma de la serie es: "

.text
.globl main

main:
    # Pedimos cantidad de numeros
    li $v0, 4
    la $a0, prompt_n
    syscall

    li $v0, 5
    syscall
    move $t0, $v0     # Guardar N

    # Inicializar valores
    li $t1, 0         # F(0)
    li $t2, 1         # F(1)
    li $t3, 0         # Contador
    li $t4, 0         # Suma total

    # Imprimir mensaje serie
    li $v0, 4
    la $a0, msg_res
    syscall

fibo_loop:
    beq $t3, $t0, fin_fibo   # si contador == N, salir

    # Imprimir numero actual (t1)
    li $v0, 1
    move $a0, $t1
    syscall

    # Imprimir un espacio
    li $v0, 11
    li $a0, 32       # ASCII ' '
    syscall

    # Sumar a la acumulada
    add $t4, $t4, $t1

    # Calcular siguiente numero
    add $t5, $t1, $t2   # t5 = t1 + t2
    move $t1, $t2       # t1 = t2
    move $t2, $t5       # t2 = t5

    # Incrementar contador
    addi $t3, $t3, 1
    j fibo_loop

fin_fibo:
    # Mostrar suma
    li $v0, 4
    la $a0, msg_sum
    syscall

    li $v0, 1
    move $a0, $t4
    syscall

    # Salir
    li $v0, 10
    syscall
