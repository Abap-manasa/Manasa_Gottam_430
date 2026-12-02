@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: ' Employee (Query)'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z06_C_EMPLOYEEQUERY_CASE_EX
  as select from Z06_R_EMPLOYEE
{
  key EmployeeId,
      FirstName,
      LastName,
      BirthDate,
      EntryDate,
      DepartmentId,
      _Department.Description as DepartmentDescription,
      _Department._Assistent.LastName as AssistantName,
      
      case EmployeeId
           when _Department.HeadId then 'H'
           when _Department.AssistantId then 'A'
       else ''
       end as EmployeeRole,
       
       @EndUserText.label: 'Monthly Salary'
       @Semantics.amount.currencyCode: 'currencycode'
       cast( AnnualSalary as abap.fltp ) / 12.0 as MonthlySalary,
       CurrencyCode,
      /* Associations */
     _Department
}
