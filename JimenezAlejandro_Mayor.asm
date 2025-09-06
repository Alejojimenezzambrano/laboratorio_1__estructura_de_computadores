.data
    prompt_can:   .asciiz "Cantidad de numeros a comparar."
    prompt_num:    .asciiz "Digite un numero: "
    msg_res:      .asciiz "El numero mayor es: "
    error_msg:    .asciiz "Error: El numero a comparar minimo es 3 y maximo 5.\n"

.text
.globl main

main:
    # Pedimos la cantidad de números
    li $v0, 4                   # Syscall: Imprimir string
    la $a0, prompt_can     	# Cargar la dirección del mensaje
    syscall

    # Leemos la cantidad introducida por el usuario
    li $v0, 5                   # Syscall: Leer un entero
    syscall
    move $t0, $v0               # Guardamos la cantidad en el registro $t0

    # Validamos que la cantidad esté entre 3 y 5
    blt $t0, 3, mostrar_error   # Si $t0 menor a 3, saltar a mostrar_error
    bgt $t0, 5, mostrar_error   # Si $t0 mayor a 5, saltar a mostrar_error

    #Inicializamos el registro que guardará el número mayor
    # Usamos un número muy pequeño para asegurar que el primer valor ingresado sea mayor.
    li $t1, -2147483648         # $t1 guardará el número mayor. Lo inicializamos al menor entero posible.


bucle_principal: #Iniciamos el bucle
    # Pedimos que digite un número
    li $v0, 4
    la $a0, prompt_num
    syscall

    # Leemos el número
    li $v0, 5
    syscall
    move $t2, $v0  # Guardar el número recién leído en $t2

    # Comparamos el número leído $t2 con el mayor actual a $t1
    ble $t2, $t1, continuar_bucle 
    
    # si $t2 mayor a $t1. Actualizamos el mayor.
    move $t1, $t2 # El nuevo mayor es el número que acabamos de leer

continuar_bucle:
    # Restamos en el contador y repetir¿mos el bucle si no ha llegado a cero
    addi $t0, $t0, -1           # Restar 1 al contador 
    bgtz $t0, bucle_principal  

    # Resultado final
    li $v0, 4
    la $a0, msg_res
    syscall

    # Mostramos el número mayor guardado en $t1
    li $v0, 1                   # Syscall: Imprimir un entero
    move $a0, $t1               # Mover el número a imprimir al registro de argumento $a0
    syscall

    # Terminamos el programa
    j salir                     # Saltar a la etiqueta de fin

# Manejo de el error
mostrar_error:
    li $v0, 4                   # Syscall: Imprimir string
    la $a0, error_msg           # Cargar la dirección del mensaje de error
    syscall

#Salir del programa
salir:
    li $v0, 10                  # Syscall: Salir del programa
    syscall