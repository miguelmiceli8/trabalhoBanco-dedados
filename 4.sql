
SELECT 
    a.account_id,
    br.name AS nome_agencia,
    CONCAT(i.fname, ' ', i.lname) AS nome_titular,
    a.avail_balance
FROM account a, individual i, branch br
WHERE a.cust_id = i.cust_id
AND a.open_branch_id = br.branch_id
AND a.avail_balance = (
    SELECT MAX(a2.avail_balance) 
    FROM account a2 
    WHERE a2.open_branch_id = a.open_branch_id
)

UNION

SELECT 
    a.account_id,
    br.name AS nome_agencia,
    b.name AS nome_titular,
    a.avail_balance 
FROM account a, business b, branch br
WHERE a.cust_id = b.cust_id
AND a.open_branch_id = br.branch_id
AND a.avail_balance = (
    SELECT MAX(a2.avail_balance) 
    FROM account a2 
    WHERE a2.open_branch_id = a.open_branch_id
)

ORDER BY nome_agencia;