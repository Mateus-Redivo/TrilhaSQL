# Respostas — Revisão 1 de NoSQL

1. O consumo embutido é bom: nasce com a reserva, é lido junto e é pequeno. O hóspede como texto é frágil: dois homônimos se confundem e corrigir um nome exige achar todas as reservas.
2. Criar a coleção `hospedes` (CPF com índice único, telefones em lista) e guardar na reserva o `hospedeId`, com uma cópia do nome para a tela.
3. No relacional. A regra envolve **vários** registros: é preciso ler as reservas do quarto e gravar sem que outra entre no meio, o que pede transação e bloqueio. No MongoDB a atomicidade simples vale para um documento; vários documentos exigem transação num conjunto de réplicas, ou um desenho em que cada quarto e noite seja um documento com índice único.
