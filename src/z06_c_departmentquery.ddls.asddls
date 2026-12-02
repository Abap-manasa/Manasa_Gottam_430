@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Process Data Sets in CDS Views- Übung 16'
@Metadata.ignorePropagatedAnnotations: true

define view entity Z06_C_DepartmentQuery
 with parameters  
     p_target_curr : /dmo/currency_code,
     @EndUserText.label: 'Date of evaluation'
     @Environment.systemField: #SYSTEM_DATE
     p_date        : abap.dats
     
  as select from Z06_C_EMPLOYEEQUERY_INPUT_PAR
  ( 
                 p_target_curr: $parameters.p_target_curr, 
                    p_date: $parameters.p_date 
                
   )  as e  right outer join Z06_R_DEPARTMENT as d
     on e.DepartmentId = d.Id  /* using right outer join*/
{
  
      d.Id,
    d.Description,
      
       avg( e.CompanyAffiliation  as abap.dec(11,1) ) as AverageAffiliation,
       @Semantics.amount.currencyCode: 'CurrencyCodeUSD'
        sum( e.AnnualSalaryConverted ) as TotalSalary,
        e.CurrencyCodeUSD
}
group by
    d.Id,
    d.Description,
    e.CurrencyCodeUSD



