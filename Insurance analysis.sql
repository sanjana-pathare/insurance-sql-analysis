CREATE DATABASE insurance;

SELECT *FROM customer_detail;
SELECT *FROM insurance_agent;
SELECT *FROM insurance_policy;
SELECT *FROM policy_protection_plan;
SELECT *FROM policy_type;
SELECT *FROM regional_manager;
SELECT *FROM zonal_manager;

#Q1.Total number of policies 
SELECT COUNT(*) AS total_policies FROM insurance_policy;

#Q2.Total premium collected 
SELECT SUM(premium_amount) AS total_premium_collected FROM insurance_policy;

#Q3.Average premium amount 
SELECT AVG(premium_amount) AS avg_premium_amount FROM insurance_policy;

#Q4.Total coverage amount 
SELECT SUM(coverage_amount) AS total_coverage_amount FROM insurance_policy;

#Q5. Number of active vs inactive policies 
SELECT policy_status ,COUNT(*) AS status FROM insurance_policy GROUP BY policy_status;

#Q6. Total customers 
SELECT COUNT(DISTINCT customer_id) AS total_customers FROM insurance_policy;

#Q7. Policies by payment frequency
SELECT payment_frequency ,COUNT(*) AS frequency FROM insurance_policy GROUP BY payment_frequency;

#Q8. Policies by loan eligibility 
SELECT loan_eligible , COUNT(*) AS eligibility FROM insurance_policy GROUP BY loan_eligible;

#Q9. Average underwriting expenses 
SELECT AVG(underwriting_expenses) FROM insurance_policy;

#Q10. Policies by state 
SELECT state ,COUNT(*) AS number_of_policies FROM insurance_policy GROUP BY state;

#Q11.Premium collected by policy type 
SELECT pt.policy_type , SUM(ip.premium_amount)
AS total_premium
FROM insurance_policy ip
JOIN policy_type pt
ON ip.policy_type_code = pt.policy_type_code
GROUP BY pt.policy_type
ORDER BY total_premium DESC;

#Q12.Policies handled by each agent 
SELECT ia.sales_agent , COUNT(*) AS handled_total_policies
FROM insurance_policy ip
JOIN insurance_agent ia
ON ip.sales_agent_code = ia.agent_code
GROUP BY ia.sales_agent
ORDER BY handled_total_policies DESC;

#Q13. Top 5 agents by premium 
SELECT ia.sales_agent , SUM(ip.premium_amount) 
AS premium_collected
FROM insurance_policy ip
JOIN insurance_agent ia 
ON ip.sales_agent_code = ia.agent_code
GROUP BY ia.sales_agent
ORDER BY premium_collected DESC 
LIMIT 5;

#Q14. Premium by region 
SELECT rm.region , SUM(ip.premium_amount)
AS total_premium
FROM insurance_policy ip
JOIN regional_manager rm
ON ip.regional_manager_id = rm.regional_manager_id
GROUP BY rm.region 
ORDER BY total_premium DESC;

#Q15.Policies under each zonal manager 
SELECT zm.zonal_manager_name , COUNT(*)
AS total_policies
FROM insurance_policy ip
JOIN zonal_manager zm
ON ip.zonal_manager_id = zm.zonal_manager_id
GROUP BY zm.zonal_manager_name
ORDER BY total_policies DESC;

#Q16.Average premium by customer gender 
SELECT cd.Gender , AVG(ip.premium_amount) 
AS avg_premium 
FROM  insurance_policy ip
JOIN customer_detail cd
ON ip.customer_id = cd.customer_id
GROUP BY cd.Gender
ORDER BY avg_premium DESC;

#Q17.Policies by smoker status 
SELECT cd.smoker_status ,COUNT(*) AS status_count
FROM insurance_policy ip
JOIN customer_detail cd
ON ip.customer_id = cd.customer_id
GROUP BY cd.smoker_status
ORDER BY status_count DESC;

#Q18. Average coverage by occupation 
SELECT cd.occupation , AVG(ip.coverage_amount)
AS avg_coverage
FROM insurance_policy ip
JOIN customer_detail cd
ON ip.customer_id = cd.customer_id
GROUP BY cd.occupation
ORDER BY avg_coverage DESC;

#Q19. Loan amount allowed by policy type 
SELECT pt.policy_type ,AVG(ip.loan_amount_allowed)
FROM insurance_policy ip
JOIN policy_type pt
ON ip.policy_type_code = pt.policy_type_code
GROUP BY pt.policy_type;

#Q20. Policies per agent per state 
SELECT ia.sales_agent ,ia.state ,COUNT(*) 
AS number_of_policies
FROM insurance_policy ip
JOIN insurance_agent ia
ON ip.sales_agent_code = ia.agent_code
GROUP BY ia.sales_agent, ia.state;

#Q21.Customers with multiple policies 
 SELECT customer_id , COUNT(*) 
 AS total_policies 
 FROM insurance_policy 
 GROUP BY customer_id 
 HAVING COUNT(*) > 1;
 
 #Q22.Average age of policyholders 
 SELECT AVG(current_age) AS avg_age FROM customer_detail;
 
 #Q23. Premium collected by year 
 SELECT purchase_year , SUM(premium_amount) FROM insurance_policy GROUP BY purchase_year;
 
 #Q24. Monthly policy purchases 
 SELECT purchase_month , COUNT(*) AS policies FROM insurance_policy GROUP BY purchase_month;
 
 #Q25.Policies requiring medical exam 
 SELECT medical_exam_required , COUNT(*) AS required_policies FROM customer_detail GROUP BY medical_exam_required;
 
 #Q26.Rank agents by premium 
 SELECT sales_agent_code , SUM(premium_amount) 
 AS premium ,
 RANK() OVER(ORDER BY SUM(premium_amount) DESC )
 AS premium_Rank 
 FROM insurance_policy 
 GROUP BY sales_agent_code;
 
 #Q27. Top 3 policies per region 
 SELECT * 
 FROM ( 
    SELECT rm.region, ip.policy_number,ip.premium_amount, 
    RANK() OVER (PARTITION BY rm.region ORDER BY ip.premium_amount DESC )AS top_policies
    FROM insurance_policy ip
    JOIN regional_manager rm
	ON ip.regional_manager_id = rm.regional_manager_id
    ) t 
WHERE top_policies <= 3;
 
#Q28.  Customers with premium above average 
SELECT * FROM insurance_policy WHERE premium_amount > ( SELECT AVG(premium_amount)FROM insurance_policy) ;

#Q29.Running total of premium 
SELECT policy_number , premium_amount , SUM(premium_amount) OVER(ORDER BY policy_number) AS running_total FROM insurance_policy;

#Q30. Dense rank by coverage amount 
SELECT policy_number, coverage_amount,
DENSE_RANK() OVER (ORDER BY coverage_amount DESC) AS rank
FROM insurance_policy;



