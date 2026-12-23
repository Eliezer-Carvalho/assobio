<h1> Ver API's de maneira interativa </h1>

```url
http://127.0.0.1:8000/docs
```

```url
http://127.0.0.1:8000/openapi.json
```

<h1> Rodar servidor </h1>

```uvicorn
uvicorn main:APP --reload --port 8000
uvicorn API.Backend.main:app --reload --port 8000
```