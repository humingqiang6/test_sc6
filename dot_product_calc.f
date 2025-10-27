C     Subroutine to calculate the dot product of two vectors
      SUBROUTINE DOT_PRODUCT_VEC(A, B, N, RESULT)
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
      
      RESULT = 0.0
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
      
      RETURN
      END
      
C     Example program demonstrating the use of the subroutine
      PROGRAM TEST_DOT_PRODUCT
      INTEGER N
      PARAMETER (N = 5)
      REAL VEC1(N), VEC2(N), DOT_RES
      
C     Initialize test vectors
      DATA VEC1 /1.0, 2.0, 3.0, 4.0, 5.0/
      DATA VEC2 /2.0, 3.0, 4.0, 5.0, 6.0/
      
C     Call the subroutine to calculate dot product
      CALL DOT_PRODUCT_VEC(VEC1, VEC2, N, DOT_RES)
      
C     Print the result
      PRINT *, 'Dot product result: ', DOT_RES
      
      STOP
      END