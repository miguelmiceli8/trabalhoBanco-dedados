
SELECT e.fname, e.lname, YEAR(txn_date) AS ano_transacao, COUNT(t.txn_id) AS numero_transacoes
FROM employee e, account a, transaction t
WHERE a.open_emp_id = e.emp_id AND t.account_id = a.account_id
GROUP BY e.fname, e.lname, YEAR(txn_date)
ORDER BY e.fname, ano_transacao;