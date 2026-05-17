-- =========================================================
-- Inventory Stock View
-- Purpose:
-- Aggregate stock quantity by item and combine
-- location / item master information for reporting.
-- =========================================================

CREATE OR REPLACE VIEW inventory_stock_view AS

SELECT
    SQ.warehouse_code      AS warehouse_code,     -- Warehouse
    LM.location_code       AS location_code,      -- Location
    SQ.item_code           AS item_code,          -- Item Code
    IM.item_name           AS item_name,          -- Item Name
    IM.specification       AS specification,      -- Specification
    SQ.stock_quantity      AS stock_quantity      -- Stock Quantity

FROM
(
    -- Aggregate stock quantity by warehouse and item
    SELECT
        warehouse_code,
        item_code,
        SUM(stock_quantity) AS stock_quantity

    FROM
        inventory_transaction_view

    GROUP BY
        warehouse_code,
        item_code

) SQ

LEFT OUTER JOIN
    location_master LM

ON
       SQ.warehouse_code = LM.warehouse_code
   AND SQ.item_code      = LM.item_code
   AND LM.delete_flag    = 0

LEFT OUTER JOIN
    item_master IM

ON
    SQ.item_code = IM.item_code
;

-- =========================================================
-- Column Comments
-- =========================================================

COMMENT ON COLUMN inventory_stock_view.warehouse_code
IS 'Warehouse';

COMMENT ON COLUMN inventory_stock_view.location_code
IS 'Location';

COMMENT ON COLUMN inventory_stock_view.item_code
IS 'Item Code';

COMMENT ON COLUMN inventory_stock_view.item_name
IS 'Item Name';

COMMENT ON COLUMN inventory_stock_view.specification
IS 'Specification';

COMMENT ON COLUMN inventory_stock_view.stock_quantity
IS 'Stock Quantity';
