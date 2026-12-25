@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel request'
@Metadata.ignorePropagatedAnnotations: true

@UI.headerInfo: { typeName: 'Travel Request', typeNamePlural: 'Travel Requests',
                  title: { value: 'TravelID' } }
                  
define view entity ZC_TravelRequest as select from ZI_TravelRequestStatus
  association [0..*] to ZC_TravelExpense as _Expense
    on $projection.TravelID = _Expense.TravelID 
{
      @UI.facet: [
        { id: 'Trip', type: #IDENTIFICATION_REFERENCE, label: 'Trip Details', position: 10 },
        { id: 'Exp', type: #LINEITEM_REFERENCE, label: 'Expenses', targetElement: '_Expense', position: 20 } ]
      @UI: { lineItem: [{ position: 10 }], selectionField: [{ position: 10 }] }
      @EndUserText.label: 'Travel ID'
  key TravelID,
  
      @UI: { lineItem: [{ position: 20 }], selectionField: [{ position: 20 }] }
      @EndUserText.label: 'Employee'
      EmployeeName,
      @UI: { lineItem: [{ position: 30 }], selectionField: [{ position: 30 }] }
      @EndUserText.label: 'Destination'
      Destination,
      @UI.identification: [{ position: 10 }]
      StartDate,
      @UI.identification: [{ position: 20 }]
      EndDate,
      @UI.identification: [{ position: 30 }]
      @EndUserText.label: 'Purpose'
      Purpose,
      @UI: { lineItem: [{ position: 40, criticality: 'Criticality' }], selectionField: [{ position: 40 }] }
      @EndUserText.label: 'Status'
      StatusText,
      @UI.hidden: true
      Criticality,
      @UI.lineItem: [{ position: 50 }]
      @EndUserText.label: 'Total Estimated'
      @Semantics.amount.currencyCode: 'Currency'
      TotalEstimated,
      Currency,
      _Expense
}
