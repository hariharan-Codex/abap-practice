@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales order info OData'
@Metadata.ignorePropagatedAnnotations: true

//@OData.publish: true
@UI.headerInfo: { typeName: 'Sales Order', typeNamePlural: 'Sales Orders INFO' }
@Search.searchable: true

define view entity ZCDS_SO_INFO_Odata
  as select from vbak as SO
    inner join   vbap as SOI
      on SO.vbeln = SOI.vbeln
{
      @EndUserText.label: 'Sales Order'
      @UI.lineItem: [{ position: 10, importance: #HIGH }]
      @Search: { defaultSearchElement: true }
      @UI.selectionField: [{ position: 10 }]
  key SO.vbeln  as SalesOrder,

      @EndUserText.label: 'Sales Order Item'
      @UI.lineItem: [{ position: 15, importance: #HIGH }]
      @Search: { defaultSearchElement: true }
      @UI.selectionField: [{ position: 15 }]
  key SOI.posnr as SalesOrderItem,

      @EndUserText.label: 'Sales Document Type'
      @UI.lineItem: [{ position: 20, importance: #HIGH }]
      @Search: { defaultSearchElement: true }
      @UI.selectionField: [{ position: 20 }]
      SO.auart  as SalesOrderType,

      @EndUserText.label: 'Sales Item Category'
      @UI.lineItem: [{ position: 30, importance: #HIGH }]
      @Search: { defaultSearchElement: true }
      @UI.selectionField: [{ position: 30 }]
      SOI.pstyv as SalesOrderItemCategory,

      @EndUserText.label: 'Material Group'
      @UI.lineItem: [{ position: 40, importance: #HIGH }]
      @Search: { defaultSearchElement: true }
      @UI.selectionField: [{ position: 40 }]
      SOI.matkl as MaterialGroup,

      @EndUserText.label: 'Document Date'
      @UI.lineItem: [{ position: 50, importance: #HIGH }]
      @UI.selectionField: [{ position: 50 }]
      SO.audat  as SalesOrderDate,

      @EndUserText.label: 'Material Number'
      @UI.lineItem: [{ position: 60, importance: #HIGH }]
      @UI.selectionField: [{ position: 60 }]
      @Search: { defaultSearchElement: true } //@Search: { defaultSearchElement: true, fuzzinessThreshold: 0.7 }
      @UI.identification: [{ position: 30, importance: #HIGH }]
      SOI.matnr as Material,

      @EndUserText.label: 'Batch'
      @UI.lineItem: [{ position: 70, importance: #HIGH }]
      @Search: { defaultSearchElement: true }
      @UI.selectionField: [{ position: 70 }]
      SOI.charg as Batch,

      @EndUserText.label: 'Item Type'
      @UI.lineItem: [{ position: 80, importance: #HIGH }]
      SOI.posar as SalesOrderItemType
}
