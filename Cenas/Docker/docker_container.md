<h3> Container </h3>

Um <b>Container</b> é onde uma imagem vive. Os containers são especiais porque podemos ter vários containers a rodar uma imagem única.
<hr>



<h3> Comandos </h3>

```js
// Criar um Container - docker create --name <nome> -p <pc_local> <porta do pc> <porta interna da iamgem> <imagem>
docker create --name snot-inventory-v1 -p 127.0.0.1:8080:4173 snot-inventory:1.0.0

// Iniciar um Container
// Aqui o Docker inicia o CMD definido no Dockerfile
docker start snot-inventory-v1

// Listar todos os Containers
docker ps -a

// Parar um Container
docker stop snot-inventory-v1

// Restart
docker restart snot-inventory-v1

// Suspender temporariamente
docker pause snot-inventory-v1
docker unpause snot-inventory-v1

// Eliminar um Container
docker rm snot-inventory-v1

// Consultar Logs
docker logs snot-inventory-v1

// Inspecionar um Container
docker container inspect snot-inventory-v1

// Criar uma Tag - docker tag <image> <username>/<image_name>:<version>
docker tag snot-inventory:1.0.0 eliezer12/snot-inventory:1.0.0

// Enviar para o Docker Hub
docker push eliezer12/snot-inventory:1.0.0
```