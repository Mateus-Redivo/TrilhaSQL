# Respostas — Exercício 01 do módulo 22

| # | Escolha | Argumento | Perda |
| --- | --- | --- | --- |
| 1 | Relacional | Estrutura fixa; venda e estoque mudam juntos | Nenhuma relevante |
| 2 | Documentos (ou `JSON`) | Estrutura varia por usuário; o formulário é lido inteiro | Conferência automática dos campos |
| 3 | Relacional | Um `UNIQUE` em sessão e assento impede a venda dupla | Facilidade de dividir entre servidores |
| 4 | Documentos | Escrita intensa, campos variados, sem relacionamentos | Junções e transações |
| 5 | Os dois (ou relacional com `JSON`) | Pacientes e consultas têm regras fortes; o laudo varia | Simplicidade de um modelo só |
| 6 | Relacional | Muitos N:N e regras; relatórios variados | Flexibilidade |

São respostas defensáveis, não as únicas.
