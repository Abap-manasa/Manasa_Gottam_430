@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Union All in CDS'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z06_UNION_ALL as select from  /DMO/I_Carrier
{
   @EndUserText.label: 'Kategorie'
   key 'Airline' as type,
    key AirlineID as ID, 
   Name
}
where CurrencyCode = 'GBP'

union all
select from /DMO/I_Airport
{

 key 'Airport' as type,
   key AirportID as ID,
   Name
}
where City = 'London'
