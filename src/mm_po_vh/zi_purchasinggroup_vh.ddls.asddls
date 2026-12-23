@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchasing group value help'
@Metadata.ignorePropagatedAnnotations: true


@ObjectModel.resultSet.sizeCategory: #XS

define view entity ZI_PurchasingGroup_VH
  as select from I_PurchasingGroup
  
{
  @ObjectModel.text.element: ['PurchasingGroupName']
  key PurchasingGroup,
      PurchasingGroupName
}
