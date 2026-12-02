CLASS zcl_06_filter_06 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_filter_06 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  Abbildung 122- path Expressions in ABAP SQL

SELECT FROM /DMO/i_connection_r
FIELDS AirlineID,ConnectionID, \_Airline-Name,  \_Airline-CurrencyCode
INTO TABLE @DATA(result).

out->write( result ).

*  Abbildung 123 - Chained associations(verkettet) in ABAP SQL

Select FROM /DMO/I_Connection_R

FIELDS AirlineID,ConnectionID,\_Airline-Name, \_Airline\_Currency-CurrencyISOCode
INTO TABLE @DATA(result2).

out->write( result2 ).

*  Abbildung 124 - Filtered Associations in ABAP SQL

SELECT FROM I_CURRENCY
FIELDS
  \_Text[ Language = 'E' ]-CurrencyShortName AS CurrencNameEN, " Hier mit Syntaxwarnung
          \_Text[ MANY TO ONE WHERE Language = 'D' ]-CurrencyShortName AS CurrencyNameDE

         INTO TABLE @DATA(result3).

     out->write( result3 ).
 ENDMETHOD.
ENDCLASS.
