@AbapCatalog: {
    dataMaintenance: #RESTRICTED,
    viewEnhancementCategory: [ #PROJECTION_LIST ],
    extensibility: {
    dataSources: [ 'Employee' ],
    elementSuffix: 'ZEM'
} }
//@AccessControl.authorizationCheck: #NOT_ALLOWED  // it doesnt allow access control check
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Mitarbeiter CDS'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #D,
    sizeCategory: #M,
    dataClass: #MASTER
}
define view entity Z06_R_EMPLOYEE
  as select from z06employ as Employee
  
  association [1..1] to Z06_R_DEPARTMENT as _Department
  on $projection.DepartmentId = _Department.Id 
{
  key employee_id           as                    EmployeeId,
      first_name            as                    FirstName,
      last_name             as                    LastName,
      birth_date            as                    BirthDate,
      entry_date            as                    EntryDate,
      department_id         as                    DepartmentId,
      //    annual_salary as AnnualSalary,
      //    currency_code as CurrencyCode,
      //      /* is commenting from to end - in between text */

     @Semantics.amount.currencyCode: 'CurrencyCode'
      annual_salary         as AnnualSalary,
      @EndUserText.label: 'Währungsschlüssel'
      currency_code         as CurrencyCode,
      created_by            as CreatedBy,
      created_at            as CreatedAt,
      local_last_changed_by as LocalLastChangedBy,
      local_last_changed_at as LocalLastChangedAt,
      last_changed_at       as LastChangedAt,
      _Department
}
