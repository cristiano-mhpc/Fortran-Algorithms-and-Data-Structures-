MODULE list_types

  PUBLIC pair, node
  !declare a derived type pair
  TYPE pair
    INTEGER :: key
    REAL :: value
  END TYPE pair
  

  TYPE node
    TYPE(pair) :: data
    TYPE(node), POINTER :: next => NULL()
  END TYPE node



END MODULE list_types