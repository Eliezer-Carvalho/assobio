<h3> Autenticação vs Autorização </h3>

A <b>Autenticação</b> consiste em confirmar que o utilizador é realmente quem afirma ser. <br>
A <b>Autorização</b> determina quais os recursos e operações a que esse utilizador tem acesso. <br>

O protocolo HTTP é, por natureza, <b>stateless</b>. Isto significa que cada pedido HTTP é indepedente dos anteriores. É aqui que surgem os <b>Tokens</b> porque os mesmos mantém uma identidade ao longo de vários pedidos, sem obrigar o utilizador a enviar constantemente o seu email e a sua password.

<div align = "center">

| | Session Token | JSON Web Token |
|-|---------------|----------------|
| Descrição | O backend gera uma sequência de caracteres aleatória e associa-a a um utilizador na base de dados | Formato de token que contém informação estruturada e pode ser assinado criptograficamente. Um JWT assinado típico é constítuido por três partes, separadas por pontos | 
| Autorização | Guardado na base de dados, usando o seu hash | O backend valida a sua autenticidade sem consultar a base de dados |
</div>
<br>

Onde guardar um token no frontend ?
<div align = "center">

| Armazenamento | Persiste após refresh | JavaScript consegue ler |
|---------------|---------------|----------------|
| localStorage  | Sim | Sim | 
| sessionStorage | Sim | Sim |
| Memória JavaScript | Não | Sim |
| HttpOnly Cookie | Sim | Não |

</div>
<br>

E se um token expira ? 

1. Obrigar o utilizador a fazer login novamente
2. Renovar a sessão enquanto o utilizador está ativo
<hr>




<h3> Como armazenar passwords corretamente ? </h3>

Nunca se deve armazenar passwords em texto simples na base de dados.

<div align = "center">

| | Encriptação | Hashing |
|-|---------------|----------------|
| Processo | Reversível | Unidirecional | 
| Método | Pode ser recuperada com uma chave | Não existe uma opção inversa direta |
| Algoritmos | - | Argon2id |

</div>
<hr>




<h3> Funcionamento da Validação de uma Sessão </h3>
<br>
<p align = "center">  <img width = "600" height = "800" src = "imgs\Validação de Sessão.png">  </p>
<hr>

<h3> Ciclo de Vida de uma Sessão </h3>
<br>
<p align = "center">  <img width = "400" height = "600" src = "imgs\Ciclo de Vida de uma Sessão.png">  </p>
<hr>