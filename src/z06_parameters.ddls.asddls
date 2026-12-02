@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Using Parameters from Z06_parameters_use'
@Metadata.ignorePropagatedAnnotations: false
define view entity Z06_PARAMETERS 

with parameters
/* ABAP runtime will automatically supply the 
parameter with the value of the related system field, in case no other value is provided by the 
consumer.*/
@Environment.systemField:#SYSTEM_LANGUAGE
Language             : spras,
@Environment.systemField: #SYSTEM_DATE

BeginWithFlightdate  :  /dmo/flight_date

as select from Z06_PARAMETERS_USE
  (
   DemoCurrency : 'EUR',
   
   FreeOccupied : 'X',
   
   Language     : $parameters.Language,
   
   FirstFlightDate: $parameters.BeginWithFlightdate
   
  )

{
    key AirlineID,
    key ConnectionID,
    key FlightDate,
    MaximumSeats,
    OccupiedSeats,
    Target_curr,
    FreeSeats,
    PriceConverted,
    CurrencyNam
}
