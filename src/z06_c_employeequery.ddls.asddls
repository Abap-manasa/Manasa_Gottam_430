@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: ' Employee (Query)'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z06_C_EMPLOYEEQUERY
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
      /* Associations */
     _Department
}
