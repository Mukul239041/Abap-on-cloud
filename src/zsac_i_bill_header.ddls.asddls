@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root Entity of Billing Header'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZSAC_I_BILL_HEADER 
as select from zsac_bill_header
{
    key bill_id as BillId,
    bill_type as BillType,
    bill_date as BillDate,
    customer_id as CustomerId,
    @Semantics.amount.currencyCode: 'currency'
    net_amount as NetAmount,
    currency as Currency,
    sales_org as SalesOrg,
    created_by as CreatedBy,
    created_at as CreatedAt,
    last_changed_by as LastChangedBy,
    last_changed_at as LastChangedAt,
    local_last_changed_at as LocalLastChangedAt
}
