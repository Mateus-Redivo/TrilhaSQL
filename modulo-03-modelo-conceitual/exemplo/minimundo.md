# Minimundo da loja

Este é o texto que a dona da loja escreveu quando pediu um sistema novo. Ele é o ponto de partida da modelagem: tudo o que o banco vai guardar precisa estar aqui, com estas ou com outras palavras.

> A loja vende produtos de informática pela internet. Cada **produto** tem um código interno, que nunca se repete, além de nome, preço e a quantidade em estoque, e pertence a uma **categoria** (Periféricos, Monitores, Armazenamento...). Cada categoria tem um nome que não se repete. Uma categoria pode ter muitos produtos, e pode existir uma categoria nova ainda sem nenhum.
>
> Para comprar, o **cliente** se cadastra com nome, e-mail, telefone (se quiser informar), cidade e estado. Não pode haver dois clientes com o mesmo e-mail. O cliente pode se cadastrar e só comprar semanas depois.
>
> Um cliente **faz pedidos**. Cada **pedido** tem um número, a data e hora em que foi feito e uma situação: aberto, pago, enviado, entregue ou cancelado. Um pedido **contém** um ou mais produtos, e para cada produto guardamos a quantidade e o preço cobrado naquele dia, porque o preço muda com as promoções. O mesmo produto aparece em muitos pedidos. O total do pedido é a soma de quantidade vezes preço cobrado.
>
> Quando o cliente paga, registramos o **pagamento**: o código da transação que o banco devolve, a forma (Pix, cartão ou boleto), o valor e a data. Cada pedido é pago uma vez só, de uma forma só, e um pagamento é sempre de um único pedido. Pedido cancelado antes de pagar fica sem pagamento.
