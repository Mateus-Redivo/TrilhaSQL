# Respostas — Revisão 2 de modelagem

O diagrama mostra as sete tabelas.

```mermaid
erDiagram
    direction LR
    hospede ||--o{ telefone_hospede : "tem / pertence a"
    hospede ||--o{ reserva : "faz / é feita por"
    quarto ||--o{ reserva : "é ocupado em / ocupa"
    categoria ||--o{ quarto : "classifica / pertence a"
    reserva ||--o{ consumo : "tem / é de"
    item ||--o{ consumo : "aparece em / refere-se a"
    hospede {
        int id PK
        char cpf UK
        varchar nome
    }
    telefone_hospede {
        int hospede_id PK,FK
        varchar telefone PK
    }
    categoria {
        int id PK
        varchar nome UK
        decimal diaria
    }
    quarto {
        int numero PK
        int categoria_id FK
        int andar
    }
    reserva {
        int id PK
        int hospede_id FK
        int quarto_numero FK
        date entrada
        date saida
    }
    item {
        int id PK
        varchar nome UK
        decimal preco
    }
    consumo {
        int reserva_id PK,FK
        int item_id PK,FK
        int quantidade
        decimal preco_cobrado
    }
```
