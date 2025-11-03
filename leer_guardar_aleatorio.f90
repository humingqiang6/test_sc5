program leer_guardar_aleatorio
    implicit none
    character(len=100) :: input_filename = 'datos_entrada.txt'
    character(len=100) :: output_filename
    character(len=1000) :: line
    integer :: input_unit, output_unit
    integer :: i, ios
    real :: rand_val
    
    ! Abrir archivo de entrada
    open(newunit=input_unit, file=input_filename, status='old', iostat=ios)
    if (ios /= 0) then
        print *, 'Error: No se pudo abrir el archivo de entrada: ', trim(input_filename)
        stop
    end if
    
    ! Generar un nombre de archivo aleatorio
    call random_seed()
    call random_number(rand_val)
    write(output_filename, '(A,I0,A)') 'salida_', int(rand_val * 1000000), '.txt'
    
    ! Abrir archivo de salida
    open(newunit=output_unit, file=output_filename, status='replace', iostat=ios)
    if (ios /= 0) then
        print *, 'Error: No se pudo crear el archivo de salida: ', trim(output_filename)
        close(input_unit)
        stop
    end if
    
    print *, 'Leyendo de: ', trim(input_filename)
    print *, 'Guardando en: ', trim(output_filename)
    
    ! Leer línea por línea y escribir en el archivo de salida
    do
        read(input_unit, '(A)', iostat=ios) line
        if (ios /= 0) exit  ! Fin del archivo o error
        write(output_unit, '(A)') trim(line)
    end do
    
    ! Cerrar archivos
    close(input_unit)
    close(output_unit)
    
    print *, 'Datos copiados exitosamente al archivo: ', trim(output_filename)

end program leer_guardar_aleatorio