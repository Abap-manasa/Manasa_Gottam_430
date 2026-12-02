CLASS zcl_06_struktur_04 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_struktur_04 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  TYPES: BEGIN OF st_person_nested,

         Vorname TYPE /dmo/first_name,
         Nachname TYPE /dmo/last_name.


         INCLUDE TYPE z06_s_address .
        TYPES END OF st_person_nested.


   DATA person TYPE st_person_nested.


*DATA person TYPE z06_include_name_address.  " direct with structure

person-vorname = 'Manasa'.
person-nachname = 'Gottam'.
person-street = 'Schloßalle'.
 person-postal_code = 65931.
 person-city = 'Rötingen'.
 person-country = 'DE'.


 out->write( person ).
  ENDMETHOD.
ENDCLASS.
