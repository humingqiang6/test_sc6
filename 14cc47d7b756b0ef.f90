! Função Fortran para calcular a raiz quadrada
real function calcular_raiz_quadrada(x)
    implicit none
    real, intent(in) :: x
    
    ! Verifica se o número é negativo
    if (x < 0.0) then
        write(*,*) 'Erro: Raiz quadrada de número negativo não é definida para números reais'
        calcular_raiz_quadrada = -1.0  ! Valor de erro
        return
    end if
    
    ! Calcula a raiz quadrada
    calcular_raiz_quadrada = sqrt(x)
end function calcular_raiz_quadrada

! Programa principal para testar a função
program teste_raiz_quadrada
    implicit none
    real :: numero, resultado
    
    ! Testa a função com alguns valores
    numero = 16.0
    resultado = calcular_raiz_quadrada(numero)
    write(*,*) 'Raiz quadrada de ', numero, ' = ', resultado
    
    numero = 25.0
    resultado = calcular_raiz_quadrada(numero)
    write(*,*) 'Raiz quadrada de ', numero, ' = ', resultado
    
    numero = 2.0
    resultado = calcular_raiz_quadrada(numero)
    write(*,*) 'Raiz quadrada de ', numero, ' = ', resultado
    
    ! Testa com número negativo
    numero = -4.0
    resultado = calcular_raiz_quadrada(numero)
    write(*,*) 'Raiz quadrada de ', numero, ' = ', resultado
end program teste_raiz_quadrada