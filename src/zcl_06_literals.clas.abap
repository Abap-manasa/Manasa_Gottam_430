CLASS zcl_06_literals DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_literals IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  SELECT FROM /dmo/flight
  FIELDS 'Hello' As Charakter,  " Typ c
          '4711' AS character2, " Typ c
            1 AS integer1,        " Typ i
          -1 AS integer2,        " Typ i
          256 AS integer3,       " Typ i
         32768 AS integer4,      " Typ i
         '1.5' AS float1         " Typ c

     INTO TABLE @DATA(result).

    out->write( result ).
  ENDMETHOD.
ENDCLASS.
