CLASS zcl_06_code_pushdown DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_code_pushdown IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  Abbildung - 125- code push down
*  SELECT
*  FROM /dmo/flight
*  FIELDS carrier_id,connection_id, flight_date,
*  seats_max - seats_occupied as seats_free
*  INTO TABLE @DATA(result).
*
*  out->write( result ).

* Abbildung 127- SQL Logic in CDS View Definition-Abap read from cds
  SELECT
  FROM z06_sql_kapsel
  FIELDS CarrierId,ConnectionId, FlightDate,
  seats_free
  INTO TABLE @DATA(result).

  out->write( result ).

  ENDMETHOD.
ENDCLASS.
