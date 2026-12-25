@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales overview - consumption'
@Metadata.ignorePropagatedAnnotations: true

@UI.presentationVariant: [{ qualifier: 'Latest',
  sortOrder: [{ by: 'OrderDate', direction: #DESC }],
  visualizations: [{ type: #AS_LINEITEM }] }]
  
define view entity ZC_SalesOverview
  as select from ZI_SalesOverview
{
      @UI.lineItem: [{ position: 10 }]
      @EndUserText.label: 'Sales Order'
  key SalesOrder,
      @UI: { lineItem: [{ position: 20 }], selectionField: [{ position: 10 }] }
      @EndUserText.label: 'Order Date'
      OrderDate,
      @UI.selectionField: [{ position: 20 }]
      @EndUserText.label: 'Customer'
      Customer,
      @UI.lineItem: [{ position: 30 }, { qualifier: 'ByCustomer', position: 10 }]
      @EndUserText.label: 'Customer Name'
      CustomerName,
      @UI.lineItem: [{ position: 40 }, { qualifier: 'ByCustomer', position: 20 }]
      @EndUserText.label: 'Net Value'
      @Semantics.amount.currencyCode: 'Currency'
      @Aggregation.default: #SUM
      NetValue,
      Currency
}
