CLASS zcl_06_datensets DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_datensets IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  order By (not supported in CDS views)

*SELECT FROM /dmo/customer
*       Fields customer_id,last_name, first_name
*
*ORDER BY first_name
*
*INTO TABLE @DATA(result).
*
*out->write( result ).

*  Distinct

*SELECT FROM /dmo/customer
*
*FIELDS DISTINCT
*customer_id,
*last_name,
*first_name
*
**ORDER BY first_name
*
*INTO TABLE @DATA(result).
*
*out->write( result ).

* Aggregation

*SELECT FROM /dmo/connection
*       FIELDS
*       MAX( distance ) as Maximum,
*       MIN( distance ) as Minimum,
*       SUM( distance ) as Total,
*       COUNT( * ) as count_all,
*       count( distinct airport_from_id ) as count_dist,
*       AVG( distance ) as Average
*INTO TABLE @DATA(result).
*
*out->write( result ).

* Group- BY clause  - when Fields declared and used max, min functions then Group-by is necessary

SELECT FROM /dmo/connection
       FIELDS carrier_id,connection_id,
       MAX( distance ) as Maximum,
       MIN( distance ) as Minimum,
       SUM( distance ) as Total,
       COUNT( * ) as count_all,
       count( distinct airport_from_id ) as count_dist,
       AVG( distance ) as Average

 GROUP BY carrier_id,connection_id
INTO TABLE @DATA(result).

out->write( result ).

  ENDMETHOD.
ENDCLASS.
