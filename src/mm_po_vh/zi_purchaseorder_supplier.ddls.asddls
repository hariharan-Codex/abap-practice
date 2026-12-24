@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase order with names'
@Metadata.ignorePropagatedAnnotations: false // remove or set to false

define view entity ZI_PurchaseOrder_Supplier

  as select from ZI_PURCHASEORDER
  association [0..1] to I_Supplier        as _Supplier
    on $projection.Supplier = _Supplier.Supplier
    
  association [0..1] to I_PurchasingGroup as _Group
    on $projection.PurchasingGroup = _Group.PurchasingGroup
{
  key PurchaseOrder,
      PurchaseOrderDate,
      Supplier,
      _Supplier.SupplierName,
      
      CompanyCode,
      PurchasingOrganization,
      PurchasingGroup,
      _Group.PurchasingGroupName
}
