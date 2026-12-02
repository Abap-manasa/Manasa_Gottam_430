CLASS zcl_06_employee_insert DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_employee_insert IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  "Mitarbeiterdaten

*    DATA(lv_employee_id) =
*      CONV z00_employee_id( '000400' ).
*
*    DATA(lv_department_id) =
*      conv z00_department_id( 'ADMIN' ).
*
*    DATA(lv_first_name) = 'Rita'.
*    DATA(lv_last_name)  = 'Breidenbach'.
*
*
*    "Prüfen, ob Abteilung existiert
*
*    SELECT SINGLE FROM z00depment
*      FIELDS id
*      WHERE id = @lv_department_id
*      INTO @DATA(lv_found_department).
*
*
*    IF sy-subrc <> 0.
*          out->write(
*        |INSERT ABGELEHNT: Abteilung { lv_department_id } existiert nicht!| ).
*
*    RETURN.
*
*    ENDIF.
*
*    "Mitarbeiter einfügen
*
*    INSERT z00employ FROM @(
*      VALUE #(
*        employee_id   = lv_employee_id
*        first_name    = lv_first_name
*        last_name     = lv_last_name
*        department_id = lv_department_id ) ).
*
*    "Ergebnis
*
*    IF sy-subrc = 0.
*
*      out->write(
*        |Mitarbeiter { lv_employee_id } erfolgreich angelegt.| ).
*    ELSE.
*      out->write( 'Fehler beim Einfügen!' ).
*    ENDIF.
*

*     For deleting Records

Delete FROM z06employ
where employee_id = '000300'.

 IF sy-subrc = 0.

      out->write(
        |Mitarbeiter  wurde erfolgreich gelöscht.| ).
    ELSE.
      out->write( 'Fehler beim Löschen!' ).
    ENDIF.

  ENDMETHOD.
ENDCLASS.
