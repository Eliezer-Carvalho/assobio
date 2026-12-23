<h3> Query Parameters vs Path Parameters </h3>

<b> Path Parameter </b> <br>
Utilizado principalmente para identificar um recurso específico ou estabelecer uma relação hierárquica entre recursos.

```python
@app.get ("/local/{idLocal}/salas")
def all_salas (idLocal: UUID):

    return {"local_id": idLocal}
```

```javascript
const request = await fetch (
    `${API}/local/${idLocal}/salas`
)
```

Neste exemplo, percebe-se claramente que há uma hierarquia entre API's.
<hr>

<b> Query Parameter </b> <br>
Utilizado para filtrar, pesquisar, ordenar ou paginar uma coleção de recursos.

```python
@app.get ("/salas")
def all_salas (idLocal: UUID):

    return {"local_id": idLocal}
```

```javascript
const request = await fetch (
    `${API}/salas?idLocal=${idlocal}`
)
```
<hr>




<h3> O que está na resposta de um request ? </h3>

``` json
Response {
  status: 200,
  statusText: 'OK',
  headers: Headers {
    date: 'Wed, 23 Dec 2026 15:49:55 GMT',
    server: 'uvicorn',
    'content-length': '39',
    'content-type': 'application/json',
    vary: 'Origin'
  },
  body: ReadableStream { locked: false, state: 'readable', supportsBYOB: true },
  bodyUsed: false,
  ok: true,
  redirected: false,
  type: 'basic',
  url: 'http://127.0.0.1:8000/teste'
}
```
