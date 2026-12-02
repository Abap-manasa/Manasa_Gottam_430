@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'View on View - Employee consumption'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
                        serviceQuality: #D,
                        sizeCategory: #M,
                        dataClass: #MASTER
                     }
define view entity Z06_C_EMPLOYEE as select from Z06_R_EMPLOYEE
{
    key EmployeeId,
    FirstName,
    LastName,
    BirthDate,
    EntryDate,
    DepartmentId,
  @Semantics.amount.currencyCode: 'currencycode'
    AnnualSalary,
    CurrencyCode,
    CreatedBy,
    CreatedAt,
    LocalLastChangedBy,
    LocalLastChangedAt,
    LastChangedAt,
    /* Path Expression -to read field Depment Description from the association target and adds it to its own element list */
   // _Department.Description,
    _Department._Head.LastName as Manager,  /* here lastname alread in consumtion view, so to uniform give Alias name */
    _Department._Assistent.LastName as SecondManager
}
