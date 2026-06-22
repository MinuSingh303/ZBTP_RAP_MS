@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'View entity for Travel'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZIV_TRAVEL as select from /dmo/a_travel_d

composition [0..*] of ZIV_BOOKING as _Booking
{
     key travel_id    as TravelId,
      agency_id       as AgencyId,
      customer_id     as CustomerId,
      begin_date      as BeginDate,
      end_date        as EndDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      booking_fee     as BookingFee,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      total_price     as TotalPrice,
      currency_code   as CurrencyCode,
      description     as Description,
      overall_status  as OverallStatus,
      @Semantics.user.createdBy: true
      local_created_by      as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      local_created_at      as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      local_last_changed_by as LastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LastChangedAt,
      _Booking
}
