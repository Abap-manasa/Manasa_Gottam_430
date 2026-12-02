CLASS zcl_06_struktur_03 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_struktur_03 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  TYPES: BEGIN OF st_person,

         Vorname TYPE /dmo/first_name,
         Nachname TYPE /dmo/last_name,

        addres TYPE z06_s_address,    " Global structure

         END OF st_person.

   DATA person TYPE st_person.

person-vorname = 'Manasa'.
person-nachname = 'Gottam'.
  person-addres-street = 'Schloßalle'.
   person-addres-postal_code = 65931.
   person-addres-city = 'Rötingen'.
   person-addres-country = 'DE'.


 out->write( person ).
  ENDMETHOD.
ENDCLASS.
