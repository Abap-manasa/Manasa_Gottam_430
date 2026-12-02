@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Filter1'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z06_C_FILTER1 as select from /DMO/I_Connection_R
{
    key AirlineID,
    key ConnectionID,
    min(_Flight.FlightDate ) as FirstFlightDate,
    /* applying filter*/
    min(_Flight[ OccupiedSeats > MaximumSeats ].FlightDate ) as UeberbuchterFlug
 
//    DepartureAirport,
//    DestinationAirport,
//    DepartureTime,
//    ArrivalTime,
//    Distance,
//    DistanceUnit,
//    /* Associations */
//    _Airline,
//    _Flight
}
group by
    AirlineID,
    ConnectionID
