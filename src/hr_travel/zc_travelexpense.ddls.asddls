@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Expense lines'
define view entity ZC_TravelExpense
  as select from ZI_TravelExpense
{
  key TravelID,
  key ExpenseItem,
      @UI.lineItem: [{ position: 20 }]
      @EndUserText.label: 'Expense Type'
      ExpenseType,
      @UI.lineItem: [{ position: 30 }]
      @EndUserText.label: 'Description'
      Description,
      @UI.lineItem: [{ position: 40 }]
      @Semantics.amount.currencyCode: 'Currency'
      Amount,
      Currency
}
