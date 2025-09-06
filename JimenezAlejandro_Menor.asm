.data
    prompt_can:   .asciiz "Cantidad de numeros a comparar: "
    prompt_num:   .asciiz "Digite un numero:\n"
    msg_res:      .asciiz "El numero menor es: "
    error_msg:    .asciiz "Error: El numero a comparar minimo es 3 y maximo 5.\n"

.text
.globl main

main:
    # Pedimos la cantidad de numeros
    li $v0, 4
    la $a0, prompt_can
    syscall

    # Leemos la cantidad
    li $v0, 5
    syscall
    move $t0, $v0        # Guardamos cantidad en $t0

    # Validamos rango [3,5]
    blt $t0, 3, mostrar_error
    bgt $t0, 5, mostrar_error

    # Inicializamos el registro que guarda el menor
    li $t1, 2147483647   # mayor entero posible

bucle_principal:
    # Pedir numero
    li $v0, 4
    la $a0, prompt_num
    syscall

    # Leer numero
    li $v0, 5
    syscall
    move $t2, $v0

    # Comparar con el menor actual
    bge $t2, $t1, continuar_bucle  # si t2 mayor o igual a  t1, no cambiar, si t2 menor a t1, actualizar menor
    move $t1, $t2

continuar_bucle:
    addi $t0, $t0, -1
    bgtz $t0, bucle_principal

    # Mostrar resultado
    li $v0, 4
    la $a0, msg_res
    syscall

    li $v0, 1
    move $a0, $t1
    syscall

    j salir

mostrar_error:
    li $v0, 4
    la $a0, error_msg
    syscall
    j salir

salir:
    li $v0, 10
    syscall
