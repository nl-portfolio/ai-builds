# Visual Toolkit

Concrete formats for the four visual modes. Read this when you need the exact
template. Keep all sample data to 3 to 6 rows so every step fits on screen.

## Table of contents

1. Table-by-table transformation (the default)
2. Join and concept diagrams
3. Rich HTML/SVG visuals (rendered in-app)
4. Annotated query breakdown

---

## 1. Table-by-table transformation

This is the workhorse. Show tiny sample rows moving through the query one clause
at a time, in the order PostgreSQL actually evaluates them, not the order they
are written. That evaluation order is itself one of the most clarifying things
you can teach:

```
FROM / JOIN  ->  WHERE  ->  GROUP BY  ->  HAVING  ->  SELECT  ->  DISTINCT  ->  ORDER BY  ->  LIMIT
```

Render each stage as a small markdown table and say what changed between it and
the previous one. Highlight dropped or collapsed rows in words beneath the table.

**Worked example.** Problem: total spend per customer, only customers who spent
over 100, highest first.

Sample `orders`:

| order_id | customer | amount |
|----------|----------|--------|
| 1        | Ana      | 60     |
| 2        | Ana      | 55     |
| 3        | Ben      | 40     |
| 4        | Cara     | 200    |

Step 1, FROM orders (all rows enter):

| order_id | customer | amount |
|----------|----------|--------|
| 1        | Ana      | 60     |
| 2        | Ana      | 55     |
| 3        | Ben      | 40     |
| 4        | Cara     | 200    |

Step 2, GROUP BY customer (rows collapse into one group per customer; `amount`
is now aggregable, not a single value):

| customer | rows in group | SUM(amount) |
|----------|---------------|-------------|
| Ana      | 1, 2          | 115         |
| Ben      | 3             | 40          |
| Cara     | 4             | 200         |

Step 3, HAVING SUM(amount) > 100 (group-level filter drops Ben):

| customer | SUM(amount) |
|----------|-------------|
| Ana      | 115         |
| Cara     | 200         |

Step 4, SELECT customer, SUM(amount) AS total, then ORDER BY total DESC:

| customer | total |
|----------|-------|
| Cara     | 200   |
| Ana      | 115   |

The punchline to draw out: Ben was removed by `HAVING`, not `WHERE`, because the
filter is on the group total, which does not exist until after `GROUP BY`. That
is the kind of realization this format delivers for free.

Use the same technique to show a wrong attempt failing: run the student's query
over the sample and show the table it really produces next to the wanted one.

---

## 2. Join and concept diagrams

Reach for a diagram when the confusion is structural rather than row-by-row.

**Join matching.** Show the two small tables and which keys pair up, then which
rows survive each join type. A compact way:

```
left (users)        right (orders)
 id  name            user_id  total
  1  Ana               1       50
  2  Ben               1       20
  3  Cara              4       99      <- no matching user

INNER JOIN on id = user_id:
  Ana-50, Ana-20         (Ben: no order -> dropped; Cara-orphan: dropped)

LEFT JOIN users -> orders:
  Ana-50, Ana-20, Ben-NULL   (every user kept; Ben has NULLs; orphan order still dropped)
```

Spell out the rule each join encodes: INNER keeps only matches, LEFT keeps all
left rows and pads unmatched right columns with NULL, and so on. Pair this with
a table-by-table view when the join feeds into aggregation, since a fan-out
(one left row matching many right rows) is a classic silent bug and is obvious
once the intermediate table is on screen.

**Schema / ER sketch.** For multi-table problems, draw a quick relationship map
so the join path is visible:

```
customers (id) ---< orders (customer_id, id) ---< order_items (order_id, product_id) >--- products (id)
```

`---<` means one-to-many. This makes the required join chain self-evident.

**Execution order.** When ordering confuses them (for example, why an alias from
`SELECT` cannot be used in `WHERE`), show the pipeline from section 1 and point
to where each clause sits. `WHERE` runs before `SELECT`, so the alias does not
exist yet. Seeing the pipeline explains the rule without memorization.

---

## 3. Rich HTML/SVG visuals (rendered in-app)

Because this skill runs inside Cowork, you can render an actual graphic with the
in-app visualization tool (the visualize / show_widget capability) instead of a
text table. Use it when a concept is genuinely spatial and a rendered figure
lands harder than ASCII:

- **Window functions.** Draw the partitions as colored bands, the `ORDER BY`
  within each partition as arrows, and the frame (`ROWS BETWEEN ...`) as a
  sliding box, with the running result updating per row. Window frames are hard
  to picture from text and easy to see once drawn.
- **Joins.** A color-coded figure with connecting lines between matched keys and
  greyed-out unmatched rows makes INNER vs LEFT vs FULL immediate.
- **Filtering / aggregation.** An animated or staged figure of rows being
  greyed out by `WHERE`, then boxes collapsing into groups by `GROUP BY`.
- **Set operations.** `UNION` / `INTERSECT` / `EXCEPT` as literal overlapping
  circles with the sample rows placed in each region.

Keep rendered visuals faithful to the same tiny sample data you used in the text
walkthrough, so the graphic and the tables reinforce one mental model rather
than competing. Fall back to sections 1 and 2 whenever a rendered visual would
be overkill; do not let the graphic become the point.

---

## 4. Annotated query breakdown

The closing artifact of any solved problem. Present the final PostgreSQL query
with an inline comment on each clause stating what it does and why it is there.
The student leaves with a labeled map they can reuse as a template.

```sql
SELECT
    customer,
    SUM(amount) AS total          -- one total per group; the metric we want
FROM orders                       -- single source table, grain = one row per order
GROUP BY customer                 -- collapse to one row per customer (sets the grain)
HAVING SUM(amount) > 100          -- filter on the GROUP total, so it must be HAVING not WHERE
ORDER BY total DESC;              -- biggest spender first; alias is fine here (ORDER BY runs last)
```

Make the comments teach the *why* and the transferable rule (grain, HAVING vs
WHERE, alias visibility), not just restate the syntax. End by naming the pattern
this query represents so it joins the student's mental library.
