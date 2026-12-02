CLASS zcl_06_struktur_02 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_struktur_02 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  TYPES: BEGIN OF st_address,
         street TYPE /dmo/street,
         postal_code TYPE /dmo/postal_code,
         city TYPE /dmo/city,
         country TYPE land1,
         END OF st_address.

   DATA address TYPE st_address.

   address-street = 'Schloßalle'.
   address-postal_code = 65931.
   address-city = 'Rötingen'.
   address-country = 'DE'.


 out->write( address ).
  ENDMETHOD.
ENDCLASS.
