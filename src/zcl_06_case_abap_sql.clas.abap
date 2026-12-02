CLASS zcl_06_case_abap_sql DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_case_abap_sql IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
*  SELECT SINGLE FROM /dmo/connection
*             FIELDS '20261110' AS CHAR_8,
*
*             CAST( '20261110' AS CHAR( 4 ) ) AS char_4,
*             CAST( '20261110' AS FLTP ) AS fltp,
*             CAST( '20261110' AS DEC( 10,2 ) ) AS dec_10_2,
*             CAST( '20261110' AS INT4 ) AS integer,
*             CAST( '20261110' AS DATS ) AS date
*
*
*             INTO @DATA(ls_demo).
*
*     Out->write( ls_demo ).


SELECT FROM /dmo/customer
         FIELDS customer_id,
                title,
         CASE title
              WHEN 'Mr.' THEN 'Herr'
              WHEN 'Mrs.' THEN 'Frau'
              ELSE ' '
         END AS title_DE

     WHERE country_code = 'AT'
     INTO TABLE @DATA(result_simple).

     out->write( result_simple ).

  ENDMETHOD.
ENDCLASS.
