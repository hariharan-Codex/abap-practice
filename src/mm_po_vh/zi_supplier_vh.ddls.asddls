@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Supplier value help'
@Metadata.ignorePropagatedAnnotations: false // remove or set to false

@Search.searchable: true

define view entity ZI_Supplier_VH
  as select from I_Supplier
{
      @Search: { defaultSearchElement: true, fuzzinessThreshold: 0.4 }
  key Supplier,
      @Search: { defaultSearchElement: true, fuzzinessThreshold: 0.4 }
      SupplierName,
      Country,
      Region,
      CityName,
      PostalCode
} 
