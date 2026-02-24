SELECT 
    b.branch_name AS "Отделение",
    COUNT(r.receipt_id) AS "Количество выдач",
    SUM(r.amount) AS "Объём выданных наличных"
FROM 
    Receipt r
JOIN 
    CashOrder c ON r.order_id = c.order_id
JOIN 
    Branch b ON c.branch_id = b.branch_id
WHERE 
    date_trunc('month', r.issued_at) = date_trunc('month', CURRENT_DATE)
GROUP BY 
    b.branch_name
ORDER BY 
    b.branch_name;