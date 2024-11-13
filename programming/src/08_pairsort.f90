PROGRAM sort_key
    USE list_tools
    IMPLICIT NONE
  
    INTEGER :: size,j
  
    !an array of type pair
    TYPE(pair), DIMENSION(:), ALLOCATABLE::my_pairs
    
    !read-in the size of the array and allocate 
    READ(*,*) size
    ALLOCATE (my_pairs(size))
  
    !read in the array elements
    READ(*,*)  my_pairs(:)
  

    ! Call check if the array read is ascending by value 
    IF (is_sorted_pair(my_pairs,ascending, by_value)) THEN
      PRINT *, "The array of pairs is sorted in ascending by value."
    ELSE
      PRINT *, "The array is not ascending by value."
    END IF

    IF (is_sorted_pair(my_pairs,descending, by_key)) THEN
        PRINT *, "The array of pairs is sorted in descending by key."
      ELSE
        PRINT *, "The array is not descending by key."
    END IF
  
    !Deallocate the numbers
    DEALLOCATE(my_pairs)

  END PROGRAM sort_key