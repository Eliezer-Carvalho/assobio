<h3> Docker Hub </h3>

<b>Docker Hub</b> funciona como se fosse o <b>Git Hub </b> mas para repositórios com imagens criadas com Docker.
<hr>



<h3> Publicar uma Imagem </h3>

<h4> Criar a referência para o Docker Hub </h4>

```js
docker tag snot-inventory:1.0.0 username/snot-inventory:1.0.0
```

<h4> Publicar </h4>

```js
docker push username/snot-inventory:1.0.0
```