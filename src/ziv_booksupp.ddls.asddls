@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Booking Supplement'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZIV_BOOKSUPP as select from /dmo/book_suppl
  association to parent ZIV_BOOKING as _Booking on  $projection.TravelId  = _Booking.TravelId
                                                and $projection.BookingId = _Booking.BookingId
  association [1..1] to ZIV_TRAVEL  as _Travel         on  $projection.TravelId = _Travel.TravelId
{

  key travel_id            as TravelId,
  key booking_id            as BookingId,
  key booking_supplement_id as BookingSupplementId,
      supplement_id         as SupplementId,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      price                 as Price,
      currency_code         as CurrencyCode,
      _Travel,
      _Booking
}
