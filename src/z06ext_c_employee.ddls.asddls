extend view entity Z06_C_EMPLOYEEQUERY_PARAMETERS with 

association[1..1] to I_Country as _ZZCountryZem on $projection.ZZCountryZem = _ZZCountryZem.Country

{
   Employee.ZZTitleZem,
   Employee.ZZCountryZem,
   
    @EndUserText.label: 'FullName'
   concat_with_space(Employee.FirstName, Employee.LastName,1 )  as ZZFullNameZem,
   _ZZCountryZem.IsEuropeanUnionMember as  ZZEUBasedZem 
}
