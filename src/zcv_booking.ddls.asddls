@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Booking'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZCV_BOOKING
  as projection on ZIV_BOOKING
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

      BookingDate,

      @UI: {
          lineItem: [{ position: 30 }],
          identification: [{ position: 30 }]
        }

      CustomerId,

      @UI: {
          lineItem: [{ position: 40 }],
          identification: [{ position: 40 }]
        }

      CarrierId,

      @UI: {
          lineItem: [{ position: 50 }],
          identification: [{ position: 50 }]
        }

      ConnectionId,

      @UI: {
          lineItem: [{ position: 60 }],
          identification: [{ position: 60 }]
        }

      FlightDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'

      @UI: {
          lineItem: [{ position: 70 }],
          identification: [{ position: 70 }]
        }

      FlightPrice,

      @UI: {
          lineItem: [{ position: 80 }],
          identification: [{ position: 80 }]
        }

      CurrencyCode,
      /* Associations */
      _Bookingsuppl : redirected to composition child ZCV_BOOKSUPP,
      _Travel       : redirected to parent ZCV_TRAVEL
}
