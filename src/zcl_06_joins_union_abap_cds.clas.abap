CLASS zcl_06_joins_union_abap_cds DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_06_JOINS_UNION_ABAP_CDS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Inner Join
*SELECT FROM /dmo/carrier as a
*INNER JOIN /dmo/connection as c
*on a~carrier_id = c~carrier_id
*
*FIELDS a~carrier_id,
*       connection_id as carrier_name,
*       airport_from_id,
*       airport_to_id
*
*INTO TABLE @DATA(result).
*
*out->write( result ).

* Union

SELECT FROM /dmo/i_carrier
       FIELDS
       'Airline' as type,
       AirlineID as ID,
       Name
where CurrencyCode = 'GBP'
 UNION ALL

SELECT FROM /dmo/i_airport
FIELDS
'Airport' as type,
AirportID as ID,
Name

WHERE City = 'London'
  INTO TABLE @DATA(result).
  out->write( result ).


  ENDMETHOD.
ENDCLASS.
