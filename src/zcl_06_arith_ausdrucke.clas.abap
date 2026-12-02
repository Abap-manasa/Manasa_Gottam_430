CLASS zcl_06_arith_ausdrucke DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_arith_ausdrucke IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  SELECT FROM /dmo/flight
  FIELDS carrier_id, connection_id,flight_date,
  seats_max - seats_occupied as seats_free,

  ( cast( seats_occupied as fltp )
  * cast( 100 AS FLTP )
  ) / CAST( seats_max AS FLTP ) AS percentage_fltp
   INTO TABLE @DATA(result).

    out->write( result ).

  ENDMETHOD.
ENDCLASS.
