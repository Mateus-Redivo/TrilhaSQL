# Resposta de referência — Exercício 03 do módulo 22

## Contexto

Academia com alunos, planos, mensalidades, fichas de treino e catraca. Um servidor, equipe pequena.

## Alternativas

| Alternativa | A favor | Contra |
| --- | --- | --- |
| Relacional com `JSON` nas fichas | Regras na cobrança; um banco só; fichas flexíveis | Consultar dentro das fichas é mais trabalhoso |
| MongoDB | Fichas naturais; escrita da catraca simples | Cobrança exige cuidado com consistência; inadimplência pede junções |
| Os dois | Cada parte no formato ideal | Duas cópias de segurança e dois lugares com o aluno |

## Decisão

Relacional com `JSON` nas fichas. A cobrança é o que não pode dar errado, o volume da catraca é pequeno para um servidor e a equipe é pequena demais para operar dois bancos.

## Consequências

Os campos das fichas não são conferidos pelo banco. Se surgirem relatórios sobre exercícios, alguns campos terão de virar coluna.

## Esboço

O diagrama mostra a parte principal do modelo, com as fichas em uma coluna `JSON`.

```mermaid
erDiagram
    plano ||--o{ aluno : "é contratado por / contrata"
    aluno ||--o{ mensalidade : "deve / é cobrada de"
    aluno ||--o{ ficha_treino : "segue / pertence a"
    aluno ||--o{ entrada : "registra / é registrada por"
    ficha_treino {
        int id PK
        int aluno_id FK
        date inicio
        json exercicios
    }
```
