CLASS zcl_06_int_table_01 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_int_table_01 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  TYPES: Begin OF st_person_deep,

         Vorname TYPE /dmo/first_name,
         Nachname TYPE /dmo/last_name,

         adresse TYPE  z06t_addresses,

         END OF st_person_deep.

*  DATA person TYPE st_person_deep.

  DATA person TYPE z06_global_name_address.

    person-name-first_name = 'Stefan'.
    person-name-last_name = 'Breidenbach'.
    person-address = value #( street = 'SAP-Allee 29'
                               city = 'St.Leon-Rot'
                               postal_code = '65931'
                               country     = 'DE' ) .




   out->write( person ).

  ENDMETHOD.
ENDCLASS.
