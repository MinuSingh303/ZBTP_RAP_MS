@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Booking Supplement'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCV_BOOKSUPP
  as projection on ZIV_BOOKSUPP
{
  key TravelId,

      @UI: {
          lineItem: [{ position: 10 }],
          identification: [{ position: 10 }]
        }

  key BookingId,

      @UI: {
          lineItem: [{ position: 20 }],
          identification: [{ position: 20 }]
        }

  key BookingSupplementId,

      @UI: {
          lineItem: [{ position: 30 }],
          identification: [{ position: 30 }]
        }

      SupplementId,
      @Semantics.amount.currencyCode: 'CurrencyCode'

      @UI: {
          lineItem: [{ position: 40 }],
          identification: [{ position: 40 }]
        }

      Price,

      @UI: {
          lineItem: [{ position: 50 }],
          identification: [{ position: 50 }]
        }

      CurrencyCode,
      /* Associations */
      _Travel  : redirected to ZCV_TRAVEL,
      _Booking : redirected to parent ZCV_BOOKING
}
