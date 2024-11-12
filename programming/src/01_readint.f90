PROGRAM readint
IMPLICIT NONE

! declare variables 
  INTEGER :: size, j, sum=0, checksum=0
  INTEGER, DIMENSION(:), ALLOCATABLE::numbers

! read-in the size of the array and allocate 
  READ(*,*) size
  ALLOCATE (numbers(size))
  
! read in the array elements with a do-loop
  READ(*,*) numbers(:)

  DO j=1,size
    !READ(*, *) numbers(j)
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

  !CLOSE(1)
  DEALLOCATE(numbers)


END PROGRAM readint

