PROGRAM get_pairs
  IMPLICIT NONE

  INTEGER :: size,j
  REAL :: sum=0, checksum=0, tolerance = 10e-5, abs_diff=0
  !declare a derived type pair
  TYPE pair
    INTEGER :: key
    REAL :: value
  END TYPE pair

  !an array of type pair
  TYPE(pair), DIMENSION(:), ALLOCATABLE::my_pairs
  
  !read-in the size of the array and allocate 
  READ(*,*) size
  ALLOCATE (my_pairs(size))

  !read in the array elements
  READ(*,*)  my_pairs(:)

  DO j=1,size
    sum = sum + my_pairs(j)%value 
  END DO

  READ(*,*) checksum


  abs_diff = abs(checksum-sum) 

  IF (abs_diff <= tolerance ) THEN
    PRINT *, "The sum matches the checksum."
    PRINT *, "The length of the array is: ", size 
  ELSE
    PRINT *, "The sum does not match the checksum."
    PRINT *, "The expected sum and the computed sum are: ", checksum, sum
  END IF


END PROGRAM get_pairs