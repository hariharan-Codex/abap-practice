@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Order Overview'
@Metadata.ignorePropagatedAnnotations: false // remove or set to false

@Search.searchable: true
@UI.headerInfo: { typeName: 'Purchase Order', typeNamePlural: 'Purchase Orders' }

define view entity ZC_PurchaseOrder
  as select from ZI_PurchaseOrder_Supplier
{
      @Search: { defaultSearchElement: true, fuzzinessThreshold: 0.4 }
      @UI.lineItem: [{ position: 10 }]
  key PurchaseOrder,

      @EndUserText.label: 'PO Date'
      @UI.lineItem: [{ position: 20 }]
      PurchaseOrderDate,

      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_Supplier_VH', element: 'Supplier' } }]
      @UI.selectionField: [{ position: 10 }]
      @UI.lineItem: [{ position: 30 }]
      Supplier,

      @UI.lineItem: [{ position: 35 }]
      SupplierName,

      @UI.lineItem: [{ position: 40 }]
      CompanyCode,

      @UI.lineItem: [{ position: 50 }]
      PurchasingOrganization,

      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_PurchasingGroup_VH', element: 'PurchasingGroup' } }]
      @ObjectModel.text.element: ['PurchasingGroupName']
      @UI.selectionField: [{ position: 20 }]
      @UI.lineItem: [{ position: 60 }]
      PurchasingGroup,

      PurchasingGroupName
}
