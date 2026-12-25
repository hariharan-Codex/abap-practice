@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales overview - interface'
@Metadata.ignorePropagatedAnnotations: true


define view entity ZI_SalesOverview
  as select from vbak
    left outer join kna1 on kna1.kunnr = vbak.kunnr
{
  key vbak.vbeln as SalesOrder,
      vbak.audat as OrderDate,
      vbak.kunnr as Customer,
      kna1.name1 as CustomerName,
      
      @Semantics.amount.currencyCode: 'Currency'
      vbak.netwr as NetValue,
      vbak.waerk as Currency
}
