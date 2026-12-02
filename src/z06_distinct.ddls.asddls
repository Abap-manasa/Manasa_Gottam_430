@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Distinct'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z06_DISTINCT as select distinct from /dmo/customer
{
    key customer_id as CustomerId,
    first_name as FirstName,
    last_name as LastName
   
}
