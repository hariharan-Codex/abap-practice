@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Practice flight view'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZI_PRACTICE_FLIGHT
  as select from /dmo/flight
{
  key carrier_id     as CarrierId,
  key connection_id  as ConnectionId,
  key flight_date    as FlightDate,
      plane_type_id  as PlaneType,
      seats_max      as SeatsMax,
      seats_occupied as SeatsOccupied
}
