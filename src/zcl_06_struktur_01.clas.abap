CLASS zcl_06_struktur_01 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_struktur_01 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  TYPES: BEGIN OF st_name,
         Vorname TYPE /dmo/first_name,
         Nachname TYPE /dmo/last_name,
         END OF st_name.

   DATA name TYPE st_name.

   name-vorname = 'Manasa'.
   name-nachname = 'Gottam'.

DATA name2 TYPE z06_s_name.

   name2-vorname = 'Manasa'.
   name2-nachname = 'Gottam'.
   out->write( name ).
 out->write( name2 ).
  ENDMETHOD.
ENDCLASS.
