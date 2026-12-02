@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS with Input Parameters'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z06_PARAMETERS_USE
with parameters 

//TargetCurrency : waers,
 DemoCurrency : /dmo/currency_code,
@EndUserText.label: 'x für freie Plätze, space for occupied'
FreeOccupied : abap.char( 1 ),
Language     : spras,
@EndUserText.label: 'only consider flights afterthis Date '
FirstFlightDate : /dmo/flight_date

 as select from /DMO/I_Flight
{
    key AirlineID,
    key ConnectionID,
    key FlightDate,
    
    MaximumSeats,
    OccupiedSeats,
   
   /* 1st step initialize parametrs*/
    
  $parameters.DemoCurrency as Target_curr,
    
//   $parameters.FreeOccupied as Seats,
//    
//    $parameters.Language as Languagr_1,
//    
//    $parameters.FirstFlightDate as FirstFlightDate_1,
    
    /*2nd step  calculations */
    
    case $parameters.FreeOccupied
    when 'x' then MaximumSeats - OccupiedSeats
    else OccupiedSeats
    end as FreeSeats,
    
     @Semantics.amount.currencyCode: 'Target_curr'
      currency_conversion( amount => Price, 
                           source_currency => CurrencyCode, 
                           target_currency => $projection.Target_curr, 
                           exchange_rate_date => $session.user_date, error_handling => 'SET_TO_NULL' ) as PriceConverted, 

_Currency._Text[ 1:Language = $parameters.Language ].CurrencyName as CurrencyNam 
      
            
//    /* Associations */
//    _Airline,
//    _Connection
   
}
where /DMO/I_Flight.FlightDate > $parameters.FirstFlightDate
