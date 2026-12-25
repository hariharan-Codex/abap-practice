@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel request with status'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZI_TravelRequestStatus as select from ztravel_req
{
  key travel_id     as TravelID,
      employee_name as EmployeeName,
      destination   as Destination,
      start_date    as StartDate,
      end_date      as EndDate,
      purpose       as Purpose,
      case status when 'A' then 'Approved'
                  when 'R' then 'Rejected'
                  else 'Pending' end as StatusText,
      case status when 'A' then 3      // green
                  when 'R' then 1      // red
                  else 2 end         as Criticality,
      @Semantics.amount.currencyCode: 'Currency'
      total_est     as TotalEstimated,
      currency      as Currency
}
