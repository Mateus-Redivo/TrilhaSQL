# Respostas — Exercício 01 do módulo 17

| # | Escolha | Por quê | O que se perde |
| --- | --- | --- | --- |
| 1 | Relacional | Transações e regras fortes | Facilidade de dividir entre muitos servidores |
| 2 | Chave e valor | Uma busca por chave, muito rápida, com prazo de validade | Consultar por qualquer outra coisa |
| 3 | Documento | Cada produto com os seus campos | Conferência automática e junções simples |
| 4 | Grafo | A pergunta é sobre caminhos entre pessoas | Relatórios tabulares |
| 5 | Colunar | Escrita em volume enorme | Consultas livres e junções |
| 6 | Relacional | Muitos relacionamentos N:N com regras | Flexibilidade de estrutura |

Há outras respostas defensáveis. No 3, um relacional com coluna `JSON` também resolve, e evita operar um segundo banco.
