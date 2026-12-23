<h1> O que é uma API Rest ? </h1>

Uma <b>API (Application Programming Interface)</b> define um contrato de comunicação entre dois componentes de software. <br>
Numa API REST, trabalhamos normalmente com <b>recursos</b> que são identificados através de URLs.
<hr>



<h3> Path Parameters </h3>
Fazem parte do URL e são normalmente utilizados para identificar um recurso específico.

```js
GET /users/42
GET /models/15
GET /predictions/120
```

Utilizamos para identificar um recurso, representar relações entre recursos ou identificar elementos dentro de uma hierarquia. 

```js
GET /users/42/predictions/120
// Estamos a solicitar a previsão 120 do utilizador 42.
```



<h3> Query Parameters </h3>
Aparecem depois do caractér '?' no URL. Quando existem vários parâmetros, são separados pelo caractér '&'. <br>

Normalmente utilizados para filtrar, pesquisar, ordenar ou paginar recursos.

```js
GET /users?is_active=true
GET /models?framework=pytorch
GET /predictions?limit=10&offset=0
```
<hr>




<h3> Request Body </h3>
O Request Body é utilizado para transmitir dados ao servidor, normalmente em operações de criação ou alteração de recursos. <br>

```js
POST /users
Content-Type: application/json
```
<hr>




<h3> HTTP Methods </h3>
Os métodos HTTP representam a intenção de uma operação sobre um recurso. <br>
<div align = "center">

| Método | Operação | Exemplo |
|:--------:|:----------:|---------|
| <b>GET</b> | Read | Obter um utilizador | 
| <b>POST</b> | Create / Process | Criar um utilizador |
| <b>PUT</b> | Replace | Substituir os dados de um utilizador |
| <b>PATCH</b> | Partial Update | Alterar o nome de um utilizador |
| <b>DELETE</b> | Delete | Eliminar um utilizador |

</div>
<hr>




<h3> HTTP Status Codes </h3>
<div align = "center">

| Código | Nome | Utilização |
|:--------:|:----------:|---------|
| <b>200</b> | OK | Consulta ou operação bem-sucedida | 
| <b>201</b> | Created | Recurso criado |
| <b>202</b> | Accepted | Pedido aceite para processamento |
| <b>204</b> | No Content | Sucesso sem corpo de resposta |
| <b>400</b> | Bad Request | Pedido incorreto |
| <b>401</b> | Unauthorized | Autenticação inválida ou inexistente |
| <b>403</b> | Forbidden | Operação não permitida |
| <b>404</b> | Not Found | Recurso inexistente ou ocultado |
| <b>405</b> | Method Not Allowed | Método não suportado pelo recurso |
| <b>409</b> | Conflict | Conflito com o estado atual |
| <b>422</b> | Unprocessable Content | Dados semanticamente inválidos |
| <b>429</b> | Too Many Requests | Limite de pedidos ultrapassado |
| <b>500</b> | Internal Server Error | Erro interno |
| <b>502</b> | Bad Gateway | Resposta inválida de outro servidor |
| <b>503</b> | Service Unavailable | Serviço indisponível |
| <b>504</b> | Gateway Timeout | Outro servidor não respondeu a tempo |

</div>
