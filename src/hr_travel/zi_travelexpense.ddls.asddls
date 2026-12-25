@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel expense'
@Metadata.ignorePropagatedAnnotations: true


define view entity ZI_TravelExpense as select from ztravel_exp
{
  key travel_id    as TravelID,
  key exp_item     as ExpenseItem,
      expense_type as ExpenseType,
      description  as Description,
      @Semantics.amount.currencyCode: 'Currency'
      amount       as Amount,
      currency     as Currency
}  
