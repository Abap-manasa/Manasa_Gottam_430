CLASS zcl_06_datumsverab DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_datumsverab IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  select from /dmo/travel
  FIELDS customer_id,begin_date, end_date,

  is_valid( begin_date ) As valid,
  add_days( begin_date, 7 ) As add_7_days,
  days_between( begin_date,end_date ) as duration,

  extract_month( begin_date ) As Month,
  weekday( begin_date ) as weekday

  INTO TABLE @DATA(result).

   out->write( result ).

  ENDMETHOD.
ENDCLASS.
