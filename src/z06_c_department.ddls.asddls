@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Abteilung consumtion'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z06_C_DEPARTMENT as select from Z06_R_DEPARTMENT
{
    key Id,
    Description,
    HeadId,
    AssistantId,
//    CreatedBy,
//    CreatedAt,
//    LocalLastChangedBy,
//    LocalLastChangedAt,
//    LastChangedAt,
//    /* Associations */
//    _Assistent,
//    _Head,
/* for retrieving result sets correctly when used path expressions we will use Group By clause */
    max(_Employee.BirthDate) as youngster  /*latest birthday date*/
    
}
group by
    Id,
    Description,
    HeadId,
    AssistantId

