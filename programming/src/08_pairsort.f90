PROGRAM sort_key
    USE list_tools
    IMPLICIT NONE
  
    INTEGER :: size
  
    !an array of type pair
    TYPE(pair), DIMENSION(:), ALLOCATABLE::my_pairs
    
    !read-in the size of the array and allocate 
    READ(*,*) size
    ALLOCATE (my_pairs(size))
  
    !read in the array elements
    READ(*,*) my_pairs(:)

    IF (is_sorted_pair(my_pairs,ascending,by_value)) THEN
      PRINT *, "The array of pairs is ascending by value."
    ELSE
      PRINT *, "The array of pairs is NOT ascending by value."
    END IF 
   

  
    IF (is_sorted_pair(my_pairs,descending,by_key)) THEN
        PRINT *, "The array of pairs is descending by key."
      ELSE
        PRINT *, "The array of pairs is NOT descending by key."
    END IF
  
    !Deallocate the numbers
    DEALLOCATE(my_pairs)

  END PROGRAM sort_key