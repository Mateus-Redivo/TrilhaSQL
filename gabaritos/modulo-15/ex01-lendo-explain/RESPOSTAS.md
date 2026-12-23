# Respostas — Exercício 01 do módulo 15

1. A (1 linha), C (540), depois B e E (190 mil) e por fim D (quase 2 milhões).

2. O índice é ordenado primeiro por `loja_id`. Sem a loja, as datas de um mesmo dia estão espalhadas por todas as lojas: o índice não ajuda (regra do prefixo à esquerda).

3. A E usa o índice só pela primeira coluna, `loja_id`. O `YEAR(data)` esconde a segunda coluna, então o banco examina todas as vendas da loja e filtra o ano depois. Reescrita:

```sql
WHERE loja_id = 3 AND data >= '2026-01-01' AND data < '2027-01-01'
```

4. `CREATE INDEX idx_venda_data ON venda (data);`. Ele ocupa espaço proporcional aos 2 milhões de linhas e deixa cada venda nova um pouco mais lenta, porque há mais uma estrutura para atualizar.
