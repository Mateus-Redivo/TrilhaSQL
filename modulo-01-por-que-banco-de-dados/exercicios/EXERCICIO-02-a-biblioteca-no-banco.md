# Exercício 02 — A biblioteca no banco (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 40 min | SGBD, consulta, regras do banco, mensagens de recusa |

## Objetivo

Ver os empréstimos da biblioteca do exercício 01 guardados num banco de dados: responder às mesmas perguntas com consultas prontas e tentar gravar as mesmas sujeiras da planilha. No fim, descobrir uma sujeira que o banco **deixou** passar, e entender por quê.

## Requisitos

### Parte 1: as perguntas

1. No Workbench, rode o arquivo [biblioteca.sql](biblioteca.sql) inteiro. Ele cria o banco `biblioteca`, com as tabelas `aluno`, `livro` e `emprestimo`, e os mesmos empréstimos da planilha, já corrigidos.
2. Rode as quatro consultas abaixo, uma de cada vez, e confira com o resultado esperado. Você ainda não precisa entender a sintaxe: copie, rode e compare.

```sql
USE biblioteca;

-- 1. Todos os alunos.
SELECT * FROM aluno;

-- 2. Livros que estão emprestados agora (ainda não devolvidos).
SELECT l.titulo, a.nome AS aluno, e.data_emprestimo
FROM emprestimo e
JOIN livro l ON l.id = e.livro_id
JOIN aluno a ON a.id = e.aluno_id
WHERE e.data_devolucao IS NULL
ORDER BY e.data_emprestimo;

-- 3. Quantos empréstimos cada aluno fez.
SELECT a.nome AS aluno, COUNT(*) AS emprestimos
FROM emprestimo e
JOIN aluno a ON a.id = e.aluno_id
GROUP BY a.nome
ORDER BY emprestimos DESC, a.nome;

-- 4. Os livros do Machado de Assis.
SELECT titulo FROM livro WHERE autor = 'Machado de Assis';
```

### Parte 2: as sujeiras

Rode cada comando abaixo, sozinho, e anote na tabela o que aconteceu.

```sql
-- 5. Empréstimo em 35 de agosto.
INSERT INTO emprestimo (aluno_id, livro_id, data_emprestimo)
VALUES (3, 1, '2026-08-35');

-- 6. Aluno sem nome, como a linha 9 da planilha.
INSERT INTO aluno (nome, turma) VALUES (NULL, '2B');

-- 7. Empréstimo de um livro que não existe.
INSERT INTO emprestimo (aluno_id, livro_id, data_emprestimo)
VALUES (1, 99, '2026-08-16');

-- 8. Devolução antes do empréstimo, como a linha 8 da planilha.
INSERT INTO emprestimo (aluno_id, livro_id, data_emprestimo, data_devolucao)
VALUES (3, 6, '2026-08-13', '2026-08-09');
```

| # | Aceito ou recusado? | Código do erro (se houver) | Motivo, com suas palavras |
| --- | --- | --- | --- |
| 5 | | | |
| 6 | | | |
| 7 | | | |
| 8 | | | |

## Resultado esperado

Consultas da Parte 1, na ordem:

```text
+----+----------------+-------+
| id | nome           | turma |
+----+----------------+-------+
|  1 | Lucas Pereira  | 2A    |
|  2 | Mariana Costa  | 2B    |
|  3 | Rafael Nunes   | 3A    |
|  4 | Júlia Alves    | 1C    |
|  5 | Pedro Henrique | 2B    |
+----+----------------+-------+

+------------------------------------+----------------+-----------------+
| titulo                             | aluno          | data_emprestimo |
+------------------------------------+----------------+-----------------+
| O Cortiço                          | Mariana Costa  | 2026-08-04      |
| Memórias Póstumas de Brás Cubas    | Lucas Pereira  | 2026-08-05      |
| Dom Casmurro                       | Rafael Nunes   | 2026-08-10      |
| Vidas Secas                        | Lucas Pereira  | 2026-08-11      |
| A Hora da Estrela                  | Rafael Nunes   | 2026-08-13      |
| Vidas Secas                        | Pedro Henrique | 2026-08-14      |
| Dom Casmurro                       | Júlia Alves    | 2026-08-15      |
+------------------------------------+----------------+-----------------+

+----------------+-------------+
| aluno          | emprestimos |
+----------------+-------------+
| Lucas Pereira  |           3 |
| Júlia Alves    |           2 |
| Mariana Costa  |           2 |
| Rafael Nunes   |           2 |
| Pedro Henrique |           1 |
+----------------+-------------+

+------------------------------------+
| titulo                             |
+------------------------------------+
| Dom Casmurro                       |
| Memórias Póstumas de Brás Cubas    |
+------------------------------------+
```

Na Parte 2, três dos quatro comandos são recusados. Um deles é aceito, com `1 row(s) affected`.

## Perguntas

**a)** Compare a consulta 2 com a sua resposta da letra (c) do exercício 01. As duas listas batem? Se não, qual linha da planilha causou a diferença?

**b)** Na planilha, o Lucas aparecia em duas turmas. No banco isso pode acontecer? Por quê?

**c)** O comando 8 foi aceito, mas a devolução antes do empréstimo não faz sentido. Por que o banco deixou passar, se ele recusou o 35 de agosto?

## Critérios de aceitação

- [ ] As quatro consultas da Parte 1 devolvem exatamente o resultado esperado
- [ ] A tabela da Parte 2 preenchida nas quatro linhas
- [ ] As três perguntas respondidas em até três frases cada

## Dica

Para a pergunta (c), compare o que o banco sabe sobre cada coluna. Ele sabe que `data_emprestimo` precisa ser uma data válida. Alguém disse a ele alguma coisa sobre a relação entre as duas datas? Abra o `biblioteca.sql` e procure.

## Para pensar (traga para a aula)

O banco só recusa o que alguém ensinou a ele a recusar. Quem deveria ter escrito a regra "a devolução não pode ser antes do empréstimo", e onde ela deveria ficar?
