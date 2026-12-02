CLASS zcl_06_string_verkettung DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_string_verkettung IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  SELECT FROM /dmo/customer
  FIELDS customer_id, last_name,first_name,
  street && ',' && ' ' && postal_code && ' ' && city As adresse_expr,

 Concat( street, concat_with_space( ',',
                        concat_with_space( postal_code,
                                           upper( city ), 1 ), 1 ) ) as adress_func

   INTO TABLE @DATA(result).

   out->write( result ).



  ENDMETHOD.
ENDCLASS.
