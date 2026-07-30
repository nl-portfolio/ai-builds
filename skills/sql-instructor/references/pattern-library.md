# Pattern Library

Fast SQL writing is really fast *pattern recognition*: seeing a problem and
knowing within seconds which template applies. This is the library of the
patterns that cover most DataLemur and analyst-interview questions. Use it two
ways: name the pattern when a problem matches one of these, and have the student
call the pattern before writing any SQL.

Each entry gives the tell (how to recognize it), the canonical PostgreSQL shape,
and the trap that catches people. Sample data in explanations should stay tiny.

## Table of contents

1. Filter and aggregate (GROUP BY + HAVING)
2. Conditional aggregation (CASE / FILTER)
3. Top-N per group (window ranking)
4. Latest row per group
5. Running total / moving window
6. Self-join for pairs and consecutive rows
7. Rank with ties (RANK / DENSE_RANK)
8. Period-over-period (LAG / LEAD)
9. Bridging many-to-many
10. NULL and division safety

---

## 1. Filter and aggregate

**Tell:** "total / average / count per X, where the group meets some condition."
**Shape:**
```sql
SELECT grp, SUM(metric) AS total
FROM t
WHERE row_level_condition        -- filters rows
GROUP BY grp
HAVING SUM(metric) > threshold;   -- filters groups
```
**Trap:** putting a group condition in `WHERE` (does not exist yet) or a row
condition in `HAVING` (works but scans more). Row filter -> WHERE; group filter
-> HAVING.

## 2. Conditional aggregation

**Tell:** "how many / how much of X that are also Y," or pivoting categories into
columns.
**Shape (Postgres `FILTER`, cleaner than CASE):**
```sql
SELECT
    COUNT(*) FILTER (WHERE status = 'paid')    AS paid_count,
    SUM(amount) FILTER (WHERE region = 'West') AS west_total
FROM t;
```
**Trap:** `COUNT(CASE WHEN cond THEN 1 END)` counts non-NULLs and works, but
`COUNT(*)` inside it counts everything. Prefer `FILTER` in Postgres for clarity.

## 3. Top-N per group

**Tell:** "the top 3 products *per* category," "highest-paid employee *in each*
department."
**Shape:**
```sql
SELECT *
FROM (
    SELECT t.*,
           ROW_NUMBER() OVER (PARTITION BY grp ORDER BY metric DESC) AS rn
    FROM t
) ranked
WHERE rn <= 3;
```
**Trap:** you cannot filter on a window function in the same `WHERE` where it is
defined; it needs a subquery or CTE wrapper. Choose `ROW_NUMBER` (no ties),
`RANK`, or `DENSE_RANK` deliberately.

## 4. Latest row per group

**Tell:** "each customer's most recent order," "current status per ticket."
**Shape (Postgres `DISTINCT ON` is the idiomatic tool):**
```sql
SELECT DISTINCT ON (customer_id) customer_id, order_id, ordered_at
FROM orders
ORDER BY customer_id, ordered_at DESC;
```
**Trap:** `DISTINCT ON` requires the `ORDER BY` to start with the same columns as
the `DISTINCT ON` list. The alternative is the row-number pattern from #3.

## 5. Running total / moving window

**Tell:** "cumulative revenue by day," "7-day moving average."
**Shape:**
```sql
SELECT day, amount,
       SUM(amount) OVER (ORDER BY day
                         ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total
FROM daily;
```
**Trap:** forgetting the frame. Without `ROWS BETWEEN ...`, the default frame
(`RANGE ... CURRENT ROW`) can behave unexpectedly with duplicate order keys. For
a moving average use `ROWS BETWEEN 6 PRECEDING AND CURRENT ROW`.

## 6. Self-join for pairs and consecutive rows

**Tell:** "pairs of X that share Y," "days where value rose versus the day
before" (before window functions are allowed).
**Shape:**
```sql
SELECT a.id, b.id
FROM t a
JOIN t b ON a.group_key = b.group_key
        AND a.id < b.id;          -- a.id < b.id avoids self-pairs and duplicates
```
**Trap:** `a.id <> b.id` gives every pair twice (A-B and B-A). Use `<` to get
each pair once. For consecutive rows, `LAG`/`LEAD` (#8) is usually cleaner.

## 7. Rank with ties

**Tell:** "the 2nd highest salary," "dense ranking of scores."
**Shape:**
```sql
SELECT DISTINCT metric,
       DENSE_RANK() OVER (ORDER BY metric DESC) AS rnk
FROM t;
```
**Trap:** "2nd highest" with duplicates: `RANK` skips numbers after ties
(1,1,3), `DENSE_RANK` does not (1,1,2). "Nth distinct value" almost always wants
`DENSE_RANK`.

## 8. Period-over-period

**Tell:** "month-over-month growth," "difference from the previous row."
**Shape:**
```sql
SELECT month, revenue,
       revenue - LAG(revenue) OVER (ORDER BY month) AS mom_change
FROM monthly;
```
**Trap:** the first row's `LAG` is NULL, so its change is NULL. Decide whether to
show it, `COALESCE` it, or filter it. Partition by entity when comparing within
groups: `LAG(revenue) OVER (PARTITION BY product ORDER BY month)`.

## 9. Bridging many-to-many

**Tell:** three-plus tables, a linking table in the middle (orders to products
via order_items).
**Shape:**
```sql
SELECT c.name, p.name
FROM customers c
JOIN orders o      ON o.customer_id = c.id
JOIN order_items i ON i.order_id    = o.id
JOIN products p    ON p.id          = i.product_id;
```
**Trap:** joining through a fan-out then aggregating without care double-counts.
Sketch the ER chain (see visual-toolkit section 2) and check the grain after
each join.

## 10. NULL and division safety

**Tell:** ratios, percentages, averages that might divide by zero or hit NULLs.
**Shape:**
```sql
SELECT
    grp,
    SUM(num)::numeric / NULLIF(SUM(den), 0) AS ratio   -- NULLIF avoids /0
FROM t
GROUP BY grp;
```
**Trap:** integer division truncates in Postgres (`5/2 = 2`); cast with
`::numeric`. `NULL` in arithmetic propagates to `NULL`; `COUNT(col)` skips NULLs
while `COUNT(*)` does not. These small things silently produce wrong numbers.
