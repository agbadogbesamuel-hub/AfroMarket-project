-- ================================================================
-- VUES POUR LES ANALYSES BUSINESS
-- ================================================================

-- ===== VUE 1) CA MENSUEL (EN EUR) =====

CREATE VIEW v_revenue_monthly AS
SELECT
  substr(order_date, 1, 7) AS year_month,    -- Format 'YYYY-MM'
  COUNT(order_id) AS num_orders,
  SUM(order_total_eur) AS revenue_eur,
  AVG(order_total_eur) AS avg_order_eur
FROM orders
GROUP BY year_month
ORDER BY year_month;


-- ===== VUE 2) TOP PRODUITS PAR REVENU =====

CREATE VIEW v_top_products AS
SELECT
  l.product_id,
  p.name,
  p.category,
  SUM(l.line_total_eur) AS revenue_eur,
  SUM(l.quantity) AS qty_sold,
  AVG(l.unit_price) AS avg_price_eur
FROM order_lines l
JOIN products p ON l.product_id = p.product_id
GROUP BY l.product_id
ORDER BY revenue_eur DESC;

-- ===== VUE 3) CLIENTS FIDÈLES (LIFETIME VALUE) =====

CREATE VIEW v_top_customers AS
SELECT
  o.customer_id,
  c.name,
  c.country,
  COUNT(o.order_id) AS orders_count,
  SUM(o.order_total_eur) AS lifetime_value,
  AVG(o.order_total_eur) AS avg_order_value,
  MIN(o.order_date) AS first_order_date,
  MAX(o.order_date) AS last_order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY o.customer_id
ORDER BY lifetime_value DESC
LIMIT 50;


-- ===== VUE 4) RETOURS PAR PRODUIT =====

CREATE VIEW v_returns_by_product AS
SELECT
  r.product_id,
  p.name,
  p.category,
  COUNT(r.return_id) AS num_returns,
  SUM(r.refund_amount_eur) AS refund_total_eur,
  AVG(r.refund_amount_eur) AS avg_refund_eur
FROM returns r
JOIN products p ON r.product_id = p.product_id
GROUP BY r.product_id
ORDER BY refund_total_eur DESC;

-- ================================================================
-- FIN DES VUES
-- ================================================================