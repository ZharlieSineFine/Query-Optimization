# Query Optimization with LATERAL JOIN

## 📘 Overview

This project explores query processing and optimization techniques using **LATERAL JOIN** in SQL, with a focus on improving execution time and performance for complex subqueries. The project uses the **Brazilian E-Commerce Public Dataset by Olist** to analyze customer order and shipping data.

## 🧪 Objective

To compare the performance of **correlated subqueries** vs **LATERAL JOIN + window functions**, and demonstrate how query optimization can significantly reduce runtime complexity.

## 🔍 Key Features

- Analyzed top 100 customers based on order volume
- Identified most expensive freight orders for targeted customers
- Implemented LATERAL JOIN to optimize execution time
- Compared query plans and runtime metrics (O(N×M) → O(G×M))


- **Dataset Source:** [Olist E-Commerce Dataset on Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- **Tools Used:** DataGrip (JetBrains), SQL window functions
- **Optimization Metric:** Reduced execution time from ~115,400ms to ~29,637ms


## 📈 Time Complexity Comparison

| Technique             | Time Complexity |
|-----------------------|-----------------|
| Correlated Subquery   | O(N × M)        |
| LATERAL JOIN + RANK() | O(G × M)        |

## ✅ Conclusion

Using **LATERAL JOIN** provides significant performance gains in scenarios involving nested aggregation and top-N queries. This project demonstrates how thoughtful SQL restructuring can lead to more efficient data retrieval in real-world analytics tasks.

---
