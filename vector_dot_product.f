C     Subroutine to calculate the dot product of two vectors
      SUBROUTINE DOT_PRODUCT_VEC(A, B, N, RESULT)
      IMPLICIT NONE
      INTEGER N, I
      REAL A(N), B(N), RESULT
      
      RESULT = 0.0
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
      
      RETURN
      END
      
C     Example program to demonstrate the dot product subroutine
      PROGRAM TEST_DOT_PRODUCT
      IMPLICIT NONE
      INTEGER N
      PARAMETER (N = 3)
      REAL VEC1(N), VEC2(N), DOT_RESULT
      INTEGER I
      
C     Initialize test vectors
      VEC1(1) = 1.0
      VEC1(2) = 2.0
      VEC1(3) = 3.0
      
      VEC2(1) = 4.0
      VEC2(2) = 5.0
      VEC2(3) = 6.0
      
C     Calculate dot product
      CALL DOT_PRODUCT_VEC(VEC1, VEC2, N, DOT_RESULT)
      
C     Print result
      PRINT *, 'Vector 1: '
      DO I = 1, N
        PRINT *, VEC1(I)
      END DO
      
      PRINT *, 'Vector 2: '
      DO I = 1, N
        PRINT *, VEC2(I)
      END DO
      
      PRINT *, 'Dot product: ', DOT_RESULT
      
      STOP
      END