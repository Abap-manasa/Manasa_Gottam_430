CLASS zcl_06_parameters_abap DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_06_parameters_abap IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA(demo) = cl_abap_context_info=>get_system_date(  ).   "  Host Variable

* SELECT FROM z00_c_employeequeryp( p_date = '20261126', p_target_curr = 'USD' )  " Mit Literalen

*   SELECT FROM z00_c_employeequeryp( p_date = @demo, p_target_curr = 'JPY' )     " Mit Hostvariablen

  SELECT FROM z06_c_employeequery_parameters( p_date = @( cl_abap_context_info=>get_system_date(  ) ), p_target_curr = 'USD' )  " Mit Hostausdrücken



**   SELECT FROM z00_c_employeequeryp( p_target_curr = 'JPY' )

   FIELDS EmployeeId,
          FirstName,
          LastName,
          DepartmentDescription,
          AssistantName,
          \_Department\_Head-LastName AS HeadName,
          MonthlySalaryConverted,
          AnnualSalaryConverted,
          CurrencyCode,
          CompanyAffiliation

          INTO TABLE @DATA(result).

          out->write( result ).



  ENDMETHOD.
ENDCLASS.
