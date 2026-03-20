


SELECT i.fname, i.lname
FROM individual i, customer c, account a, branch b
WHERE i.cust_id = c.cust_id
  AND c.cust_id = a.cust_id
  AND a.open_branch_id = b.branch_id
  AND c.city <> b.city

UNION

SELECT bs.name, NULL
FROM business bs, customer c, account a, branch b
WHERE bs.cust_id = c.cust_id
  AND c.cust_id = a.cust_id
  AND a.open_branch_id = b.branch_id
  AND c.city <> b.city;