<h1> Docker Compose </h1>
Permite definir, configurar e executar um ou vários containers Docker através de um ficheiro de configuração, sem ter de escrever todos os comandos manualmente sempre que é preciso definir um ambiente.


<h4> Validar Configuração </h4>

```cmd
docker compose config
```


<h4> Primeira Execução </h4>

```cmd
docker compose up -d
```


<h4> Parar </h4>

```cmd
docker compose stop
```


<h4> Reutilizar </h4>

```cmd
docker compose start
```


<h4> Eliminar </h4>

```cmd
docker compose down
```


<h4> Consultar Logs </h4>

```cmd
docker compose logs -f vllm
```


<h4> Vários Profiles </h4>

```cmd
docker compose --profile vllm up -d

docker compose --profile sglang up -d
```

