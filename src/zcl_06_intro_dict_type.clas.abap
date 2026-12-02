CLASS zcl_06_intro_dict_type DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_intro_dict_type IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*All objects in package /LRN/S4D430_INTRO have a name that starts with /LRN/S4D430_IND


DATA name TYPE zcl_06_vehicle_inheritance_01=>fs_attribute.

DATA employee_id TYPE z06employ-employee_id.



DATA var1 TYPE /LRN/S4D430_IND_CDS_View.  "cds view as type

DATA var2 TYPE /lrn/s4d430_ind.        " DB table as type

DATA var3 TYPE /lrn/s4d430_ind_ttype.  "  table type- standrad table

DATA var4 TYPE /lrn/s4d430_ind_delem.  " dataelement

DATA var5 TYPE /lrn/s4d430_ind_struct.  " struktur

SELECT FROM /LRN/S4D430_IND_CDS_View

           FIELDS *
           INTO TABLE @DATA(result).

 DATA pries TYPE /DMO/FLIGHT_PRICE.  " 2*n-1 will work for numbers n= 16, 2*9-1

 out->write( result ).

  ENDMETHOD.
ENDCLASS.
