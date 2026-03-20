
SELECT o.fname, o.lname, b.name as nome_empresa,
       (SELECT city FROM customer c WHERE c.cust_id = b.cust_id) AS "city"
FROM officer o, business b
WHERE o.cust_id = b.cust_id;