@AbapCatalog: {
    dataMaintenance: #RESTRICTED,
    viewEnhancementCategory: [ #PROJECTION_LIST ],
    extensibility: {
    dataSources: [ 'Employee' ],
    elementSuffix: 'ZEM'
    } }
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: ' Employee (Query)'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity Z06_C_EMPLOYEEQUERY_PARAMETERS
with parameters 

     p_target_curr: /dmo/currency_code,
     @Environment.systemField:#SYSTEM_DATE
     p_date :  abap.dats   
     
  as select from Z06_R_EMPLOYEE as Employee
{
  key EmployeeId,
      FirstName,
   LastName,
      BirthDate,
      EntryDate,
      DepartmentId,
      _Department.Description as DepartmentDescription,
//      _Department._Assistent.LastName as AssistantName,
      concat_with_space(_Department._Assistent.FirstName, _Department._Assistent.LastName ,1 ) 
      as AssistantName,
      
      case EmployeeId
           when _Department.HeadId then 'H'
           when _Department.AssistantId then 'A'
       else ''
       end as EmployeeRole,
       
@EndUserText.label: 'AnnualSalary'
       
      
//      cast( 'USD' as /dmo/currency_code ) as CurrencyCodeUSD,

   $parameters.p_target_curr as Currencycode,
   
      @Semantics.amount.currencyCode: 'CurrencyCode'
      currency_conversion( amount => AnnualSalary, 
                           source_currency => CurrencyCode, 
                           target_currency => $projection.Currencycode, 
                           exchange_rate_date => $parameters.p_date, error_handling => 'SET_TO_NULL' ) as AnnualSalaryConverted,
                           
      @EndUserText.label: 'Monthly Salary (Übung 14 )'
      @Semantics.amount.currencyCode: 'CurrencyCode'
      
      cast( ( cast ( $projection.AnnualSalaryConverted as abap.fltp ) / 12.0 ) as abap.curr( 10,2 ) ) as MonthlySalaryConverted,

    /*Date function*/
      division( dats_days_between( EntryDate, $session.system_date ), 365,1 ) as CompanyAffiliation,
      /* Associations */
     _Department
}
