@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Session variables- image 142'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z06_SESSION_VARIABLEN as select from /DMO/I_Flight
{
    key AirlineID,
    key ConnectionID,
    key FlightDate,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    Price,
    CurrencyCode,
    PlaneType,
    MaximumSeats,
    OccupiedSeats,
    
    /*session variables*/
    _Currency._Text[1: Language = $session.system_language ].CurrencyName,   
    
    /* Associations */
    _Airline,
    _Connection,
    _Currency
}
where /DMO/I_Flight.FlightDate > $session.system_date
