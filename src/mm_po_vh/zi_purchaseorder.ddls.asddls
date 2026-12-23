@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase order - basic'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZI_PURCHASEORDER
  as select from I_PurchaseOrder
{
  key PurchaseOrder,
      PurchaseOrderDate,
      Supplier,
      CompanyCode,
      PurchasingOrganization,
      PurchasingGroup
}
