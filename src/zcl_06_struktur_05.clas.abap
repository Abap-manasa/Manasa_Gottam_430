CLASS zcl_06_struktur_05 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_struktur_05 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  TYPES: BEGIN OF st_person_nested,

         Vorname TYPE /dmo/first_name,
         Nachname TYPE /dmo/last_name.


         INCLUDE TYPE z06_s_address as %tky .    " Oder Benannte Struktur- Sowohl über die struct or mit alias
        TYPES END OF st_person_nested.

   DATA person TYPE st_person_nested.

person-vorname = 'Manasa'.
person-nachname = 'Gottam'.
person-%tky-city = 'Rötingen'.
person-street = 'Schloßalle'.
 person-postal_code = 65931.
* person-city = 'Rötingen'.  " beiden sind möglich with tky, or diret with person
 person-country = 'DE'.


 out->write( person ).
  ENDMETHOD.
ENDCLASS.
