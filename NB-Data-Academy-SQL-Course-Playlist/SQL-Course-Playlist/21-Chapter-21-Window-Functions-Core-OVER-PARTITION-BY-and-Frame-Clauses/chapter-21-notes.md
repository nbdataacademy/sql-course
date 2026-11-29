# Chapter 21: Window Functions Core: OVER(), PARTITION BY & Frame Clauses

- **Playlist:** Complete Beginner SQL Course
- **Module / Stage:** #7 Aggregations & Window Functions
- **Level:** Intermediate
- **Core Concepts:** Why GROUP BY collapses rows while OVER() keeps every row intact, splitting independent windows with PARTITION BY, and sliding ROWS BETWEEN window frames.
- **Estimated Duration:** 12:43
- **Scenes / Diagrams:** 8

## Visual Scenes & Timestamps

- `00:00` — **Scene 1: Introduction & Everyday Analogy**
- `02:08` — **Scene 2: Core Concept & Mental Model**
- `03:42` — **Scene 3: Step-by-Step Syntax & Execution**
- `05:32` — **Scene 4: Row-by-Row Visual Trace**
- `07:09` — **Scene 5: Engine Internals & Edge Cases**
- `08:24` — **Scene 6: Real-World Business Workflow**
- `09:49` — **Scene 7: Common Mistakes & Best Practices**
- `11:07` — **Scene 8: Chapter Recap & Next Steps**

## Key Takeaways

- Window functions calculate across related rows while preserving every original row
- PARTITION BY splits data into independent calculation buckets like mini GROUP BYs
- Adding ORDER BY inside OVER defaults the frame to RANGE UNBOUNDED PRECEDING
- Use ROWS BETWEEN for exact physical row sliding frames like 7-day moving averages

## Full Lesson Narration & Script

### Scene 1: Introduction & Everyday Analogy

In our Complete Beginner SQL Course playlist, our next chapter is Chapter 21—Aggregations & Window Functions. Under this chapter, we are covering 3 key sections: Why GROUP BY collapses rows while OVER() keeps every row intact, splitting independent windows with PARTITION BY, sliding ROWS BETWEEN window frames. And Today's topic is: Window Functions Core: OVER(), PARTITION BY & Frame Clauses. Even if you have zero prior technical background or have never written a single query before, you are going to understand both the theory and the hands-on practical implementation clearly step by step. Think about standing in line and looking at the total score of your own team (PARTITION BY) without leaving your spot in the line (OVER). At first glance it feels simple, yet as soon as thousands of transactions start arriving every hour, small misunderstandings create big reporting errors. Here is the exact challenge we are solving today: Understanding Window Functions from zero: OVER(), PARTITION BY, ORDER BY, and sliding ROWS BETWEEN window frames. Look at the whiteboard diagram on your screen. On the left we have our Data Analyst and Data Engineer working with our sample table called Orders, containing row 1 with order_id 1 and category Tech, row 2 with order_id 2 and category Tech, row 3 with order_id 3 and category Home. On the right side sits the real business goal we want to achieve cleanly and reliably. Throughout the next 60 minutes, we will trace every single row, examine the exact syntax and internals, build a real working solution, and review the common mistakes beginners make so you feel completely confident using Window Functions Core: OVER(), PARTITION BY & Frame Clauses in real company projects and interviews.

### Scene 2: Core Concept & Mental Model

Now let us build a rock-solid mental model for Window Functions Core: OVER(), PARTITION BY & Frame Clauses. Look carefully at our whiteboard diagram. On the left side is our source dataset, Orders, organized cleanly with columns order_id, category, order_date, sales. Each horizontal row represents one complete record, and each vertical column holds one specific attribute. Many beginners try to memorize keywords without understanding what happens conceptually first. Instead, imagine you are doing this task by hand with paper cards on a desk. First, you inspect every column to verify its meaning and data type. Second, you identify which rows belong in your final answer and which values need transforming or summarizing. Look at the central building blocks on the screen: GROUP BY collapses rows; OVER() keeps all 3 detail rows intact; then PARTITION BY category groups windows independently; then ORDER BY inside OVER defines sequence for running calcs; then ROWS BETWEEN controls exact sliding frames (e.g. 3-day window). When you think in terms of how data flows from raw input into structured output, every command becomes logical and predictable rather than intimidating. Let us keep these sample rows in front of us as we move into the exact syntax and visual steps.

### Scene 3: Step-by-Step Syntax & Execution

Let us now look at the exact step-by-step syntax and execution sequence for Window Functions Core: OVER(), PARTITION BY & Frame Clauses. Look at our live pgAdmin 4 Query Tool on the left side of our whiteboard, titled OVER(), PARTITION BY & Frame Clause. Reading this from top to bottom: SELECT order_id, category, sales,   SUM(sales) OVER (PARTITION BY category) AS cat_total,   SUM(sales) OVER (     PARTITION BY category ORDER BY order_date     ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW   ) AS cat_running_total FROM Orders;. Notice how clean and readable each line becomes when we format keywords clearly and indent our clauses properly. Now shift your eyes to the yellow numbered step circles on the right side of the canvas. Beginners often assume the database reads a script strictly from line one downwards, or runs every rule all at once. In reality, the engine processes each stage in a clear deterministic order. Step 1: GROUP BY collapses rows; OVER() keeps all 3 detail rows intact. Step 2: PARTITION BY category groups windows independently. Step 3: ORDER BY inside OVER defines sequence for running calcs. Step 4: ROWS BETWEEN controls exact sliding frames (e.g. 3-day window). Following these numbered stages one by one prevents subtle mistakes with aliases, filtering, NULL values, or duplicate counts. Watch as we press Execute F5 inside pgAdmin 4 and inspect the live Data Output grid at the bottom to verify every returned column and row count.

### Scene 4: Row-by-Row Visual Trace

This is the most important visual scene in Chapter 21. Let us trace the transformation row by row so you can see with your own eyes how Orders turns into Detail + Window Metrics. On the left side of the whiteboard is our starting table containing row 1 with order_id 1 and category Tech, row 2 with order_id 2 and category Tech, row 3 with order_id 3 and category Home. As the data passes through our transformation logic in the center, every single row is evaluated against our rule one record at a time. Now look at the green result grid on the right side with the green checkmark badge: Detail + Window Metrics now shows row 1 with order_id 1 and category Tech, row 2 with order_id 2 and category Tech, row 3 with order_id 3 and category Home. Notice the highlighted row in orange—that shows the exact output produced by our logic. Whenever you write a query or build a pipeline in production, always verify your row count and spot-check at least two sample rows from input to output just like we did right here. Once you can predict the output grid on paper before pressing Execute, you truly understand Window Functions Core: OVER(), PARTITION BY & Frame Clauses.

### Scene 5: Engine Internals & Edge Cases

Now let us peek under the hood to see what the database or data platform is actually doing internally during Window Functions Core: OVER(), PARTITION BY & Frame Clauses. Look at the two storage and engine cards on your whiteboard. On the left, our glowing data page shows how records are stored in structured blocks and evaluated in memory. When queries run on small practice tables of five or ten rows, even an inefficient approach feels instant. However, when a company table grows to fifty million customer transactions, how the engine reads pages, handles missing NULL markers, respects data types, and evaluates predicates decides whether your report finishes in one second or times out after ten minutes. Look at the middle schema card showing the column constraints and types, and the right-hand comparison block showing why clean ordering and precise predicates matter. Understanding these internals early—even as a complete beginner—is what separates someone who simply copies syntax from a confident data professional who writes reliable, scalable SQL and data pipelines.

### Scene 6: Real-World Business Workflow

Let us put Window Functions Core: OVER(), PARTITION BY & Frame Clauses to work inside a real company workflow so you can see how everything connects end to end. Imagine a finance or product manager opens their Monday morning Power BI dashboard on the right side of our whiteboard. That dashboard depends directly on the clean dataset produced by our logic: SELECT order_id, category, sales,   SUM(sales) OVER (PARTITION BY category) AS cat_total,   SUM(sales) OVER (     PARTITION BY category ORDER BY order_date     ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW   ) AS cat_running_total FROM Orders;. Follow the pipeline from left to right. Raw operational tables enter on the left, our Window Functions Core step transforms and validates the records in the middle, and the clean Detail + Window Metrics feeds downstream reports and analytics accurately. Notice how we verify both completeness—no missing records—and accuracy—no inflated numbers or broken formatting. Whether you are preparing an interview case study, building a portfolio project on GitHub, or supporting an enterprise production team, this exact pattern from raw source to trusted BI report is what you will deliver every single week.

### Scene 7: Common Mistakes & Best Practices

Before we wrap up Chapter 21, let us examine the biggest mistake beginners make with Window Functions Core: OVER(), PARTITION BY & Frame Clauses—and the exact production habit that fixes it permanently. Look at the red warning card on the left side of our whiteboard: Trying to filter directly on a window function inside WHERE (e.g., WHERE ROW_NUMBER() OVER(...) = 1). This happens constantly when learners rush straight into typing without checking their sample data or execution order. At first the query or job appears to run without an error message, which makes it even more dangerous because silent wrong numbers slip into reports! Now look at the green best-practice card on the right side with the green checkmark: Compute window functions inside a CTE or subquery first, then filter on the alias in the outer SELECT. By adopting this disciplined habit from day one of your learning journey, you protect data quality, keep queries easy for teammates to read, and avoid expensive rework later. Remember: clean, predictable logic always beats clever shortcuts.

### Scene 8: Chapter Recap & Next Steps

Let us summarize everything you mastered in Chapter 21: Window Functions Core: OVER(), PARTITION BY & Frame Clauses. First, Window functions calculate across related rows while preserving every original row. Second, PARTITION BY splits data into independent calculation buckets like mini GROUP BYs. Third, Adding ORDER BY inside OVER defaults the frame to RANGE UNBOUNDED PRECEDING. And fourth, Use ROWS BETWEEN for exact physical row sliding frames like 7-day moving averages. Take five minutes after this video to practice writing the example query or pipeline on our sample tables from scratch so the concepts stick permanently. In Chapter 22, we will build directly on this foundation to explore Window Aggregates & Ranking (Running Totals, ROW_NUMBER, RANK, DENSE_RANK). If you found this video informative, please don’t forget to hit the like button and share it with your friends and colleagues who are interested in data warehousing, data engineering, and data analytics. Subscribe to N B Data Academy for more videos, and activate the bell icon to get notified whenever a new video is uploaded. For structured training, mock interviews, and one-on-one mentorship, check out N B Data Academy dot com, or connect with us on Instagram and Topmate—all links are in the description box below. See you in the next video!
