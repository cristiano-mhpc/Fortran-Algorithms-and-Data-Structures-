PROGRAM readfloat
  IMPLICIT NONE
    
! declare variables 
  REAL :: sum=0.0, checksum=0.0
  INTEGER :: size, j
  REAL, DIMENSION(:), ALLOCATABLE::numbers
    
! read-in the size of the array and allocate 
  READ(*,*) size
  ALLOCATE (numbers(size))
      
! read in the array elements with a do-loop
  READ(*,*) numbers(:)
    
  DO j=1,size
    sum = sum + numbers(j) 
  END DO
    
  READ(*, *) checksum
    
  IF (checksum == sum) THEN
  PRINT *, "The sum matches the checksum."
  PRINT *, "The length of the array is: ", size 
  ELSE
  PRINT *, "The sum does not match the checksum."
  PRINT *, "The expected sum and the computed sum are: ", checksum, sum
  END IF
    
! Deallocate numbers
  DEALLOCATE(numbers)
    
    
END PROGRAM readfloat