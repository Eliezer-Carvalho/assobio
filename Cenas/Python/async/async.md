<h1> Programação Síncrona vs Programação Assíncrona </h1>

Imaginemos que temos três chamadas a APIs e cada uma demora dois segundos a responder. <br>
Com <b>Programação Síncrona</b> executamos uma chamada de cada vez totalizando 6 segundos de espera. <br>
Com <b>Programação Assíncrona</b> podemos executar outras chamadas a APIs enquanto esperamos pela resposta de uma. <br>

```cmd
A começar API 1..
Fim API 1!
A começar API 2..
Fim API 2!
A começar API 3..
Fim API 3!
Programação Síncrona:
Tempo: 6.00s
------------------------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------------------------------------------
A começar API 1..
A começar API 2..
A começar API 3..
Fim API 1!
Fim API 2!
Fim API 3!
Programação Assíncrona:
Tempo: 2.02s
```

<h1> Programação Assíncrona - Conceitos Fundamentais </h1>

<b> async def </b> -> Define uma função coroutine. <br>
<b> await </b> -> Aguarda um objeto awaitable, podendo suspender a coroutine. <br>
<b> asyncio.run () </b> -> Cria e gere um event loop para executar a coroutine principal. </br>
<b> asyncio.gather () </b> -> Executa vários awaitables concorrentes e agrega os resultados. </br>


<h1> Vários Ambientes </h1>

| Ambiente  | Como Executar |  
|-------|-----|
| Script Python | asyncio.run ()  | 
| FastAPI   | await func ()  |
| Jupyter Notebook | await func () |
 