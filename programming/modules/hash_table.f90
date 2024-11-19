MODULE hash_table
    USE hashfunc
    USE llist

    IMPLICIT NONE
    
    TYPE a_hashtable
      !the array of buckets
      TYPE(a_llist), DIMENSION(:), ALLOCATABLE :: bucket_array

      !the number of buckets !nbuckets
      INTEGER :: buckets

      CONTAINS
        PROCEDURE :: add_item
        PROCEDURE :: search_item
        PROCEDURE :: delete_table

    END TYPE a_hashtable

    INTERFACE a_hashtable
      MODULE PROCEDURE a_hashtable_val
    END INTERFACE a_hashtable

    !export the derived type and its interface
    PUBLIC :: a_hashtable
    CONTAINS

    !a member subroutine that adds an item to the my_hashtable
    SUBROUTINE add_item(self, item)
      !A procedure for adding a item of 
      !type pair to the hash table
      CLASS(a_hashtable) :: self
      TYPE(pair) :: item
      INTEGER :: hash

      !calculate the hash for the input key
      hash = inthash(item%key, self%buckets) + 1

      !call the overwrite subroutine of llist module
      CALL self%bucket_array(hash)%overwrite(item)
 
    END SUBROUTINE add_item

    !a member function that searches and returns the item which is a type pair
    !given the key i corresponding to that item
    TYPE(pair) FUNCTION search_item(self, i)

      CLASS(a_hashtable) :: self
      INTEGER, INTENT(IN) :: i
      INTEGER :: j,hash
      TYPE(pair) :: null_pair

      !the pair returned by default if not found
      null_pair%value=0.0
      null_pair%key=0
      search_item=null_pair
      j = 1
     
      !calculate the hash for the input key
      hash = inthash(i, self%buckets) + 1

      !call the search function for that linkedlist
      search_item = self%bucket_array(hash)%search(i)

    END FUNCTION search_item 
    
    !An overloaded constructor that sets the number of buckets to 
    !a power of two closest to the input integer
    !and allocate memory for a_hashtable%bucket_array to that size
    TYPE(a_hashtable) FUNCTION a_hashtable_val(i)
      INTEGER, INTENT(IN)::i

      !set the number of buckets to the nearest power of two
      a_hashtable_val%buckets = next_size(i)
      
      !allocate for that many buckets
      ALLOCATE(a_hashtable_val%bucket_array( a_hashtable_val%buckets ))

    END FUNCTION a_hashtable_val

    !a destructor
    SUBROUTINE delete_table(self)
        CLASS(a_hashtable) :: self
        INTEGER :: i

        DO i=1, self%buckets 
          CALL self%bucket_array(i)%delete_list()
        END DO

        DEALLOCATE(self%bucket_array)
    END SUBROUTINE delete_table


END MODULE hash_table