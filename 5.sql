


CREATE VIEW vw_clientes_cidade_diferente1 AS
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

SELECT * FROM vw_clientes_cidade_diferente1; 


CREATE VIEW vw_maior_saldo_por_agencia1 AS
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
      );


SELECT * FROM vw_maior_saldo_por_agencia1
ORDER BY nome_agencia;