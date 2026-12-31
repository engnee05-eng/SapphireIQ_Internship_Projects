# Amazon India orders

The workbook includes 10,000 different orders from 1 January 2024 to 30 August 2026. I used the order status to separate completed sales from the value of all orders.

## How much was delivered?

| Status | Orders | Order value (₹) |
|---|---:|---:|
| Delivered | 8,147 | 125,894,209.85 |
| Shipped | 868 | 14,246,941.40 |
| Returned | 485 | 7,960,583.45 |
| Cancelled | 500 | 7,688,159.19 |
| All | 10,000 | 155,789,893.89 |

The dashboard includes every status. Using the full amount as completed sales would overstate delivered order value by ₹29,895,684.04. The 868 shipped orders may still be delivered. I would follow them separately from the 985 cancelled or returned orders.

## How I checked the result

On **Pivots**, the Order status and Payment method slicers filter both tables and their linked PivotCharts on that sheet. Select Delivered and clear the payment filter. Both totals should show ₹125,894,209.85 in order value and ₹29,697,472.88 in profit. Clear both slicers for the full amount. The written findings below the charts always describe all 10,000 orders. Refresh All after changing SalesDataTable. The original Dashboard and Analysis sheets show their own full-data calculations.

| Delivered orders by fulfilment | Value (₹) |
|---|---:|
| Amazon (FBA) | 87,157,423.47 |
| Seller Flex | 25,626,741.92 |
| Merchant (FBM) | 13,110,044.46 |

## Conclusion

Electronics & Mobiles contributed ₹99,520,790.80, or 79.05% of delivered order value, from only 2,465 of 8,147 deliveries. A delay in this category could affect a large share of sales. I would check the value of delayed electronics orders first and then compare return rates by payment method. The 2026 data ends in August, so I would compare January to August across years.
