@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Status'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZIV_STATUS_VH
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE( p_domain_name: 'ZD_OSTATUS' )
{
  key value_low as Status,

  case value_low
    when 'O' then 'Open'
    when 'A' then 'Accepted'
    when 'R' then 'Rejected'
  end as StatusText
}


 
