# Chapter 05: GROUP BY, HAVING, DISTINCT & TOP / LIMIT

- **Playlist:** Complete Beginner SQL Course
- **Module / Stage:** #2 Query Data (SELECT)
- **Level:** Beginner
- **Core Concepts:** Bucketing rows into country/category summaries with GROUP BY, filtering groups with HAVING vs. WHERE, removing duplicates with DISTINCT, and Top-N pagination with TOP / LIMIT / OFFSET.
- **Estimated Duration:** 12:20
- **Scenes / Diagrams:** 8

## Visual Scenes & Timestamps

- `00:00` — **Scene 1: Introduction & Everyday Analogy**
- `02:07` — **Scene 2: Core Concept & Mental Model**
- `03:39` — **Scene 3: Step-by-Step Syntax & Execution**
- `05:22` — **Scene 4: Row-by-Row Visual Trace**
- `06:52` — **Scene 5: Engine Internals & Edge Cases**
- `08:07` — **Scene 6: Real-World Business Workflow**
- `09:28` — **Scene 7: Common Mistakes & Best Practices**
- `10:45` — **Scene 8: Chapter Recap & Next Steps**

## Key Takeaways

- GROUP BY collapses individual rows into summary buckets for COUNT, SUM, and AVG
- WHERE filters rows BEFORE grouping; HAVING filters summary groups AFTER GROUP BY
- DISTINCT removes duplicate output combinations; TOP / LIMIT caps row counts
- Pair TOP / LIMIT with ORDER BY to get deterministic Top-N rankings

## Full Lesson Narration & Script

### Scene 1: Introduction & Everyday Analogy

In our Complete Beginner SQL Course playlist, our next chapter is Chapter 5—Query Data (SELECT). Under this chapter, we are covering 4 key sections: Bucketing rows into country/category summaries with GROUP BY, filtering groups with HAVING vs. WHERE, removing duplicates with DISTINCT, Top-N pagination with TOP / LIMIT / OFFSET. And Today's topic is: GROUP BY, HAVING, DISTINCT & TOP / LIMIT. Even if you have zero prior technical background or have never written a single query before, you are going to understand both the theory and the hands-on practical implementation clearly step by step. Think about sorting receipts into country folders (GROUP BY), keeping folders over $1,000 (HAVING), and grabbing the Top 2 (TOP/LIMIT). At first glance it feels simple, yet as soon as thousands of transactions start arriving every hour, small misunderstandings create big reporting errors. Here is the exact challenge we are solving today: Summarizing buckets with GROUP BY, filtering groups with HAVING vs. WHERE, deduplicating with DISTINCT, and limiting Top-N rows. Look at the whiteboard diagram on your screen. On the left we have our Data Analyst and Data Engineer working with our sample table called Customers, containing row 1 with id 1 and name Maria, row 2 with id 2 and name John, row 3 with id 3 and name Georg. On the right side sits the real business goal we want to achieve cleanly and reliably. Throughout the next 60 minutes, we will trace every single row, examine the exact syntax and internals, build a real working solution, and review the common mistakes beginners make so you feel completely confident using GROUP BY, HAVING, DISTINCT & TOP / LIMIT in real company projects and interviews.

### Scene 2: Core Concept & Mental Model

Now let us build a rock-solid mental model for GROUP BY, HAVING, DISTINCT & TOP / LIMIT. Look carefully at our whiteboard diagram. On the left side is our source dataset, Customers, organized cleanly with columns id, name, country, score. Each horizontal row represents one complete record, and each vertical column holds one specific attribute. Many beginners try to memorize keywords without understanding what happens conceptually first. Instead, imagine you are doing this task by hand with paper cards on a desk. First, you inspect every column to verify its meaning and data type. Second, you identify which rows belong in your final answer and which values need transforming or summarizing. Look at the central building blocks on the screen: WHERE filters individual rows BEFORE grouping; then GROUP BY collapses rows into one bucket per country; then HAVING keeps only country groups with SUM(score) >= 700; then Use DISTINCT for unique lists; TOP / LIMIT for Top-N output. When you think in terms of how data flows from raw input into structured output, every command becomes logical and predictable rather than intimidating. Let us keep these sample rows in front of us as we move into the exact syntax and visual steps.

### Scene 3: Step-by-Step Syntax & Execution

Let us now look at the exact step-by-step syntax and execution sequence for GROUP BY, HAVING, DISTINCT & TOP / LIMIT. Look at our live pgAdmin 4 Query Tool on the left side of our whiteboard, titled GROUP BY, HAVING, DISTINCT & Top-N. Reading this from top to bottom: SELECT country, SUM(score) AS total_score FROM Customers WHERE score > 0 GROUP BY country HAVING SUM(score) >= 700 ORDER BY total_score DESC;. Notice how clean and readable each line becomes when we format keywords clearly and indent our clauses properly. Now shift your eyes to the yellow numbered step circles on the right side of the canvas. Beginners often assume the database reads a script strictly from line one downwards, or runs every rule all at once. In reality, the engine processes each stage in a clear deterministic order. Step 1: WHERE filters individual rows BEFORE grouping. Step 2: GROUP BY collapses rows into one bucket per country. Step 3: HAVING keeps only country groups with SUM(score) >= 700. Step 4: Use DISTINCT for unique lists; TOP / LIMIT for Top-N output. Following these numbered stages one by one prevents subtle mistakes with aliases, filtering, NULL values, or duplicate counts. Watch as we press Execute F5 inside pgAdmin 4 and inspect the live Data Output grid at the bottom to verify every returned column and row count.

### Scene 4: Row-by-Row Visual Trace

This is the most important visual scene in Chapter 5. Let us trace the transformation row by row so you can see with your own eyes how Customers turns into Country Score Leaderboard. On the left side of the whiteboard is our starting table containing row 1 with id 1 and name Maria, row 2 with id 2 and name John, row 3 with id 3 and name Georg. As the data passes through our transformation logic in the center, every single row is evaluated against our rule one record at a time. Now look at the green result grid on the right side with the green checkmark badge: Country Score Leaderboard now shows row 1 with country USA and total_score 1500, row 2 with country UK and total_score 750. Notice the highlighted row in orange—that shows the exact output produced by our logic. Whenever you write a query or build a pipeline in production, always verify your row count and spot-check at least two sample rows from input to output just like we did right here. Once you can predict the output grid on paper before pressing Execute, you truly understand GROUP BY, HAVING, DISTINCT & TOP / LIMIT.

### Scene 5: Engine Internals & Edge Cases

Now let us peek under the hood to see what the database or data platform is actually doing internally during GROUP BY, HAVING, DISTINCT & TOP / LIMIT. Look at the two storage and engine cards on your whiteboard. On the left, our glowing data page shows how records are stored in structured blocks and evaluated in memory. When queries run on small practice tables of five or ten rows, even an inefficient approach feels instant. However, when a company table grows to fifty million customer transactions, how the engine reads pages, handles missing NULL markers, respects data types, and evaluates predicates decides whether your report finishes in one second or times out after ten minutes. Look at the middle schema card showing the column constraints and types, and the right-hand comparison block showing why clean ordering and precise predicates matter. Understanding these internals early—even as a complete beginner—is what separates someone who simply copies syntax from a confident data professional who writes reliable, scalable SQL and data pipelines.

### Scene 6: Real-World Business Workflow

Let us put GROUP BY, HAVING, DISTINCT & TOP / LIMIT to work inside a real company workflow so you can see how everything connects end to end. Imagine a finance or product manager opens their Monday morning Power BI dashboard on the right side of our whiteboard. That dashboard depends directly on the clean dataset produced by our logic: SELECT country, SUM(score) AS total_score FROM Customers WHERE score > 0 GROUP BY country HAVING SUM(score) >= 700 ORDER BY total_score DESC;. Follow the pipeline from left to right. Raw operational tables enter on the left, our GROUP BY, HAVING, DISTINCT & TOP / LIMIT step transforms and validates the records in the middle, and the clean Country Score Leaderboard feeds downstream reports and analytics accurately. Notice how we verify both completeness—no missing records—and accuracy—no inflated numbers or broken formatting. Whether you are preparing an interview case study, building a portfolio project on GitHub, or supporting an enterprise production team, this exact pattern from raw source to trusted BI report is what you will deliver every single week.

### Scene 7: Common Mistakes & Best Practices

Before we wrap up Chapter 5, let us examine the biggest mistake beginners make with GROUP BY, HAVING, DISTINCT & TOP / LIMIT—and the exact production habit that fixes it permanently. Look at the red warning card on the left side of our whiteboard: Putting SUM(score) > 700 inside WHERE instead of HAVING—or hiding bad joins with blind SELECT DISTINCT. This happens constantly when learners rush straight into typing without checking their sample data or execution order. At first the query or job appears to run without an error message, which makes it even more dangerous because silent wrong numbers slip into reports! Now look at the green best-practice card on the right side with the green checkmark: Filter raw rows in WHERE, filter aggregated buckets in HAVING, and include every non-aggregated SELECT column in GROUP BY. By adopting this disciplined habit from day one of your learning journey, you protect data quality, keep queries easy for teammates to read, and avoid expensive rework later. Remember: clean, predictable logic always beats clever shortcuts.

### Scene 8: Chapter Recap & Next Steps

Let us summarize everything you mastered in Chapter 5: GROUP BY, HAVING, DISTINCT & TOP / LIMIT. First, GROUP BY collapses individual rows into summary buckets for COUNT, SUM, and AVG. Second, WHERE filters rows BEFORE grouping; HAVING filters summary groups AFTER GROUP BY. Third, DISTINCT removes duplicate output combinations; TOP / LIMIT caps row counts. And fourth, Pair TOP / LIMIT with ORDER BY to get deterministic Top-N rankings. Take five minutes after this video to practice writing the example query or pipeline on our sample tables from scratch so the concepts stick permanently. In Chapter 6, we will build directly on this foundation to explore SQL Coding Order vs. Execution Order + Practice Lab. If you found this video informative, please don’t forget to hit the like button and share it with your friends and colleagues who are interested in data warehousing, data engineering, and data analytics. Subscribe to N B Data Academy for more videos, and activate the bell icon to get notified whenever a new video is uploaded. For structured training, mock interviews, and one-on-one mentorship, check out N B Data Academy dot com, or connect with us on Instagram and Topmate—all links are in the description box below. See you in the next video!
