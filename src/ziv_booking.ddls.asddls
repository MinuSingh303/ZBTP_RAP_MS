@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Booking'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZIV_BOOKING as select from /dmo/booking
  association to parent ZIV_TRAVEL as _Travel on $projection.TravelId = _Travel.TravelId
  composition [0..*] of ZIV_BOOKSUPP      as _Bookingsuppl
{
  key travel_id       as TravelId,
  key booking_id      as BookingId,
      booking_date    as BookingDate,
      customer_id     as CustomerId,
      carrier_id      as CarrierId,
      connection_id   as ConnectionId,
      flight_date     as FlightDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      flight_price    as FlightPrice,
      currency_code   as CurrencyCode,
      _Bookingsuppl,
      _Travel
}
