(Topics: CTE + LEFT JOIN + Conditional Aggregation + RANK() + LAG())
1. Business scenario
You are working as a Data Analyst for an insurance company. Management wants to compare monthly branch performance and identify which branches are performing best.

You need to calculate monthly completed policies and premium revenue, rank branches within each month, and compare revenue with the previous month.
2. Tables and sample data
Branches
branch_id	branch_name
1	Dehradun
2	Haridwar
3	Nainital
4	Haldwani

Policies
policy_id	branch_id	policy_date	policy_status	premium
1001	1	2026-01-05	Completed	5000
1002	1	2026-01-15	Completed	6000
1003	2	2026-01-10	Completed	8000
1004	2	2026-01-20	Pending	3000
1005	3	2026-01-12	Completed	7000
1006	1	2026-02-05	Completed	9000
1007	1	2026-02-15	Pending	2000
1008	2	2026-02-10	Completed	10000
1009	3	2026-02-12	Completed	7000
1010	3	2026-02-20	Completed	3000
1011	1	2026-03-05	Completed	8000
1012	2	2026-03-10	Completed	12000
1013	2	2026-03-20	Completed	4000
1014	3	2026-03-15	Pending	5000
1015	4	2026-03-18	Completed	6000

3. Your task
Write a SQL query that generates the following columns:
Column	Description
branch_name	Branch name
sales_month	Month of policy
total_policies	Number of completed policies
total_premium	Total completed premium
previous_month_premium	Previous month's premium for the same branch
revenue_difference	Current premium minus previous premium
branch_rank	Branch ranking within that month

4. Conditions
1. Include all four branches.
2. Consider January–March 2026 only.
3. Count and sum only Completed policies.
4. Use LEFT JOIN so branches without matching policies are retained.
5. Use conditional aggregation with CASE WHEN.
6. Use RANK() to rank branches separately within each month, highest premium first.
7. Use LAG() to retrieve the previous month's premium for the same branch.
8. Use at least two CTEs.
9. Sort by month and branch rank.
Important: For LAG(), partition by branch so each branch is compared with its own previous month's performance.
