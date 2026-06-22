@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Travel'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZCV_TRAVEL
provider contract transactional_query
as projection on ZIV_TRAVEL
{
key TravelId,
AgencyId,
CustomerId,
BeginDate,
EndDate,
CurrencyCode,
Description,
OverallStatus,
CreatedBy,
CreatedAt,
LastChangedBy,
LastChangedAt,
/* Associations */
_Booking : redirected to composition child ZCV_BOOKING

}
