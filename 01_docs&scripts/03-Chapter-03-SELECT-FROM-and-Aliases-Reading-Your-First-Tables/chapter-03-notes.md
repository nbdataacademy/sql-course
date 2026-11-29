# Chapter 03: SELECT, FROM & Aliases: Reading Your First Tables

- **Playlist:** Complete Beginner SQL Course
- **Module / Stage:** #2 Query Data (SELECT)
- **Level:** Beginner
- **Core Concepts:** Retrieving all or specific columns, locating schema tables via FROM, renaming columns and tables with AS aliases, static values, comments, and clean beginner query formatting.
- **Estimated Duration:** 12:04
- **Scenes / Diagrams:** 8

## Visual Scenes & Timestamps

- `00:00` — **Scene 1: Introduction & Everyday Analogy**
- `02:04` — **Scene 2: Core Concept & Mental Model**
- `03:34` — **Scene 3: Step-by-Step Syntax & Execution**
- `05:12` — **Scene 4: Row-by-Row Visual Trace**
- `06:47` — **Scene 5: Engine Internals & Edge Cases**
- `08:02` — **Scene 6: Real-World Business Workflow**
- `09:17` — **Scene 7: Common Mistakes & Best Practices**
- `10:32` — **Scene 8: Chapter Recap & Next Steps**

## Key Takeaways

- FROM defines the exact database.schema.table source for every query
- SELECT controls which columns and calculated values appear in your result
- AS aliases rename output columns cleanly without altering stored table schemas
- Naming explicit columns makes queries faster, clearer, and safer than SELECT *

## Full Lesson Narration & Script

### Scene 1: Introduction & Everyday Analogy

In our Complete Beginner SQL Course playlist, our next chapter is Chapter 3—Query Data (SELECT). Under this chapter, we are covering 4 key sections: Retrieving all or specific columns, locating schema tables via FROM, renaming columns, tables with AS aliases. And Today's topic is: SELECT, FROM & Aliases: Reading Your First Tables. Even if you have zero prior technical background or have never written a single query before, you are going to understand both the theory and the hands-on practical implementation clearly step by step. Think about opening a giant ledger folder (FROM) and highlighting only the 3 columns you need with clean sticky-note headers (AS). At first glance it feels simple, yet as soon as thousands of transactions start arriving every hour, small misunderstandings create big reporting errors. Here is the exact challenge we are solving today: Retrieving all or specific columns with SELECT, navigating schemas via FROM, and renaming outputs cleanly with column and table aliases. Look at the whiteboard diagram on your screen. On the left we have our Data Analyst and Data Engineer working with our sample table called sales.Customers, containing row 1 with id 1 and first_name Maria, row 2 with id 2 and first_name John, row 3 with id 3 and first_name Georg. On the right side sits the real business goal we want to achieve cleanly and reliably. Throughout the next 60 minutes, we will trace every single row, examine the exact syntax and internals, build a real working solution, and review the common mistakes beginners make so you feel completely confident using SELECT, FROM & Aliases: Reading Your First Tables in real company projects and interviews.

### Scene 2: Core Concept & Mental Model

Now let us build a rock-solid mental model for SELECT, FROM & Aliases: Reading Your First Tables. Look carefully at our whiteboard diagram. On the left side is our source dataset, sales.Customers, organized cleanly with columns id, first_name, country, score. Each horizontal row represents one complete record, and each vertical column holds one specific attribute. Many beginners try to memorize keywords without understanding what happens conceptually first. Instead, imagine you are doing this task by hand with paper cards on a desk. First, you inspect every column to verify its meaning and data type. Second, you identify which rows belong in your final answer and which values need transforming or summarizing. Look at the central building blocks on the screen: FROM locates sales.Customers and assigns short alias c; then SELECT picks only first_name, country, and score columns; then AS gives business-friendly output headers; then Avoid SELECT * in production pipelines to save memory. When you think in terms of how data flows from raw input into structured output, every command becomes logical and predictable rather than intimidating. Let us keep these sample rows in front of us as we move into the exact syntax and visual steps.

### Scene 3: Step-by-Step Syntax & Execution

Let us now look at the exact step-by-step syntax and execution sequence for SELECT, FROM & Aliases: Reading Your First Tables. Look at our live pgAdmin 4 Query Tool on the left side of our whiteboard, titled SELECT, FROM & Aliases. Reading this from top to bottom: SELECT   c.first_name AS customer_name,   c.country,   c.score AS loyalty_points FROM sales.Customers AS c;. Notice how clean and readable each line becomes when we format keywords clearly and indent our clauses properly. Now shift your eyes to the yellow numbered step circles on the right side of the canvas. Beginners often assume the database reads a script strictly from line one downwards, or runs every rule all at once. In reality, the engine processes each stage in a clear deterministic order. Step 1: FROM locates sales.Customers and assigns short alias c. Step 2: SELECT picks only first_name, country, and score columns. Step 3: AS gives business-friendly output headers. Step 4: Avoid SELECT * in production pipelines to save memory. Following these numbered stages one by one prevents subtle mistakes with aliases, filtering, NULL values, or duplicate counts. Watch as we press Execute F5 inside pgAdmin 4 and inspect the live Data Output grid at the bottom to verify every returned column and row count.

### Scene 4: Row-by-Row Visual Trace

This is the most important visual scene in Chapter 3. Let us trace the transformation row by row so you can see with your own eyes how sales.Customers turns into Clean Aliased Result. On the left side of the whiteboard is our starting table containing row 1 with id 1 and first_name Maria, row 2 with id 2 and first_name John, row 3 with id 3 and first_name Georg. As the data passes through our transformation logic in the center, every single row is evaluated against our rule one record at a time. Now look at the green result grid on the right side with the green checkmark badge: Clean Aliased Result now shows row 1 with customer_name Maria and country Germany, row 2 with customer_name John and country USA, row 3 with customer_name Georg and country UK. Notice the highlighted row in orange—that shows the exact output produced by our logic. Whenever you write a query or build a pipeline in production, always verify your row count and spot-check at least two sample rows from input to output just like we did right here. Once you can predict the output grid on paper before pressing Execute, you truly understand SELECT, FROM & Aliases: Reading Your First Tables.

### Scene 5: Engine Internals & Edge Cases

Now let us peek under the hood to see what the database or data platform is actually doing internally during SELECT, FROM & Aliases: Reading Your First Tables. Look at the two storage and engine cards on your whiteboard. On the left, our glowing data page shows how records are stored in structured blocks and evaluated in memory. When queries run on small practice tables of five or ten rows, even an inefficient approach feels instant. However, when a company table grows to fifty million customer transactions, how the engine reads pages, handles missing NULL markers, respects data types, and evaluates predicates decides whether your report finishes in one second or times out after ten minutes. Look at the middle schema card showing the column constraints and types, and the right-hand comparison block showing why clean ordering and precise predicates matter. Understanding these internals early—even as a complete beginner—is what separates someone who simply copies syntax from a confident data professional who writes reliable, scalable SQL and data pipelines.

### Scene 6: Real-World Business Workflow

Let us put SELECT, FROM & Aliases: Reading Your First Tables to work inside a real company workflow so you can see how everything connects end to end. Imagine a finance or product manager opens their Monday morning Power BI dashboard on the right side of our whiteboard. That dashboard depends directly on the clean dataset produced by our logic: SELECT   c.first_name AS customer_name,   c.country,   c.score AS loyalty_points FROM sales.Customers AS c;. Follow the pipeline from left to right. Raw operational tables enter on the left, our SELECT, FROM & Aliases step transforms and validates the records in the middle, and the clean Clean Aliased Result feeds downstream reports and analytics accurately. Notice how we verify both completeness—no missing records—and accuracy—no inflated numbers or broken formatting. Whether you are preparing an interview case study, building a portfolio project on GitHub, or supporting an enterprise production team, this exact pattern from raw source to trusted BI report is what you will deliver every single week.

### Scene 7: Common Mistakes & Best Practices

Before we wrap up Chapter 3, let us examine the biggest mistake beginners make with SELECT, FROM & Aliases: Reading Your First Tables—and the exact production habit that fixes it permanently. Look at the red warning card on the left side of our whiteboard: Using SELECT * in production reports and breaking downstream apps whenever a table adds a new column. This happens constantly when learners rush straight into typing without checking their sample data or execution order. At first the query or job appears to run without an error message, which makes it even more dangerous because silent wrong numbers slip into reports! Now look at the green best-practice card on the right side with the green checkmark: Explicitly list needed columns and qualify tables with readable aliases like c or o. By adopting this disciplined habit from day one of your learning journey, you protect data quality, keep queries easy for teammates to read, and avoid expensive rework later. Remember: clean, predictable logic always beats clever shortcuts.

### Scene 8: Chapter Recap & Next Steps

Let us summarize everything you mastered in Chapter 3: SELECT, FROM & Aliases: Reading Your First Tables. First, FROM defines the exact database.schema.table source for every query. Second, SELECT controls which columns and calculated values appear in your result. Third, AS aliases rename output columns cleanly without altering stored table schemas. And fourth, Naming explicit columns makes queries faster, clearer, and safer than SELECT *. Take five minutes after this video to practice writing the example query or pipeline on our sample tables from scratch so the concepts stick permanently. In Chapter 4, we will build directly on this foundation to explore WHERE & ORDER BY: Filtering and Sorting Results. If you found this video informative, please don’t forget to hit the like button and share it with your friends and colleagues who are interested in data warehousing, data engineering, and data analytics. Subscribe to N B Data Academy for more videos, and activate the bell icon to get notified whenever a new video is uploaded. For structured training, mock interviews, and one-on-one mentorship, check out N B Data Academy dot com, or connect with us on Instagram and Topmate—all links are in the description box below. See you in the next video!
