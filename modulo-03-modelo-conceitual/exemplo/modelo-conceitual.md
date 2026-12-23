# Modelo conceitual da loja

O modelo abaixo sai do [minimundo](minimundo.md). A versão para abrir e editar no draw.io é o arquivo [loja-conceitual.drawio](loja-conceitual.drawio) (no draw.io: **Arquivo > Abrir de > Dispositivo**).

## O diagrama (notação de Chen)

Retângulos são entidades, losangos são relacionamentos (com um nome para cada sentido de leitura), e cada linha entre uma entidade e um losango traz a cardinalidade (mínimo, máximo) daquela entidade no relacionamento. Os atributos estão no quadro seguinte, para o desenho não ficar poluído.

```mermaid
flowchart LR
    CAT[Categoria] ---|"(1,1)"| CLASS{"classifica /<br>é classificado por"}
    CLASS ---|"(0,n)"| PROD[Produto]
    CLI[Cliente] ---|"(1,1)"| FAZ{"faz /<br>é feito por"}
    FAZ ---|"(0,n)"| PED[Pedido]
    PED ---|"(0,n)"| CONTEM{"contém /<br>está em"}
    CONTEM ---|"(1,n)"| PROD
    CONTEM --- Q(["○ quantidade"])
    CONTEM --- PC(["○ preço cobrado"])
    PED ---|"(1,1)"| PAGO{"é pago por /<br>paga"}
    PAGO ---|"(0,1)"| PAG[Pagamento]
```

Como ler cada linha: o número junto a uma entidade diz **quantas ocorrências dela** se ligam a **uma** ocorrência da entidade do outro lado. Junto ao Pedido, no relacionamento "faz / é feito por", está `(0,n)`: um cliente **faz** de zero a muitos pedidos. Junto ao Cliente está `(1,1)`: um pedido **é feito por** exatamente um cliente. Cada frase usa um dos dois nomes do losango.

## As entidades e seus atributos

● marca o identificador. "Composto" é um atributo formado por partes; "derivado" é um atributo que pode ser calculado a partir de outros.

| Entidade | Atributos |
| --- | --- |
| Categoria | ● nome |
| Produto | ● código, nome, preço, estoque |
| Cliente | ● e-mail, nome, telefone (opcional), endereço (composto: cidade, estado) |
| Pedido | ● número, data e hora, situação, total (derivado: soma de quantidade × preço cobrado) |
| Pagamento | ● código da transação, forma, valor, data |

O atributo composto e o derivado do quadro, desenhados à moda de Chen:

```mermaid
flowchart LR
    CLI[Cliente] --- E(["● e-mail"])
    CLI --- N(["○ nome"])
    CLI --- T(["○ telefone (opcional)"])
    CLI --- END(["○ endereço"])
    END --- CID(["○ cidade"])
    END --- UF(["○ estado"])
    PED[Pedido] --- NUM(["● número"])
    PED --- TOT(["○ total (derivado)"])
```

## Os relacionamentos, lidos nos dois sentidos

| Relacionamento | Sentido 1 | Sentido 2 | Tipo |
| --- | --- | --- | --- |
| **classifica / é classificado por** | Uma categoria classifica de 0 a n produtos | Um produto é classificado por exatamente 1 categoria | 1:N |
| **faz / é feito por** | Um cliente faz de 0 a n pedidos | Um pedido é feito por exatamente 1 cliente | 1:N |
| **contém / está em** | Um pedido contém de 1 a n produtos | Um produto está em 0 a n pedidos | N:N |
| **é pago por / paga** | Um pedido é pago por 0 ou 1 pagamento | Um pagamento paga exatamente 1 pedido | 1:1 |

O relacionamento "contém" tem atributos próprios: a quantidade e o preço cobrado não são do pedido (um pedido tem vários produtos, cada um com a sua quantidade) nem do produto (o preço cobrado muda de pedido para pedido). Eles são do **par** pedido e produto.
