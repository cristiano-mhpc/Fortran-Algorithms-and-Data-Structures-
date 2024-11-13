MODULE list_types
  PUBLIC pair
  !declare a derived type pair
  TYPE pair
    INTEGER :: key
    REAL :: value
  END TYPE pair

END MODULE