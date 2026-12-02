CLASS zcl_06_flight_ex DEFINITION
  PUBLIC

  CREATE PUBLIC .

  PUBLIC SECTION.

  DATA: carrier_id TYPE /dmo/carrier_id READ-ONLY,
        connection_id TYPE /dmo/connection_id READ-ONLY,
        airport_from_id TYPE /dmo/airport_from_id READ-ONLY,
        airport_to_id TYPE /dmo/airport_to_id READ-ONLY.


METHODS get_ouput RETURNING VALUE(rt_output) TYPE string_table.

  METHODS constructor
    IMPORTING
      i_carrier_id TYPE /dmo/carrier_id
      i_connection_id TYPE /dmo/connection_id
      i_plane_type TYPE /dmo/plane_type_id


    RAISING
        cx_abap_invalid_value.

  INTERFACES if_oo_adt_classrun .

  PROTECTED SECTION.

  DATA plane_type TYPE /dmo/plane_type_id.

  PRIVATE SECTION.

ENDCLASS.



CLASS zcl_06_flight_ex IMPLEMENTATION.

  METHOD constructor.

    me->carrier_id = i_carrier_id.
    me->connection_id = i_connection_id.
    me->plane_type = i_plane_type.


  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.

TRY.

IF airport_from_id IS Not INITIAL And airport_to_id is not initial.

Select single from /dmo/connection
    FIELDS airport_from_id, airport_to_id
    where carrier_id = @me->carrier_id and connection_id = @me->connection_id
INTO (@airport_from_id, @airport_to_id ).

ENDIF.

CATCH cx_abap_invalid_value.

ENDTRY.
  ENDMETHOD.

  METHOD get_ouput.

  Append | '................................' | to rt_output.
  APPEND | Carrier: { me->carrier_id } | To rt_output.
  APPEND | Connection ID : { connection_id } | To rt_output.
  APPEND |Departure Airport:{ airport_from_id } | To rt_output.
  APPEND |Destination Airport:{ airport_to_id } | To rt_output.
  APPEND |Plane Type:{ plane_type } | To rt_output.

  ENDMETHOD.


ENDCLASS.
