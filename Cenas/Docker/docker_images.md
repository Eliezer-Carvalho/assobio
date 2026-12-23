<h3> Docker Images </h3>

Uma <b>Docker Image</b> é um pacote imutável que contém os ficheiros, as dependências, as bibliotecas e as configurações necessárias para executar uma aplicação num ambiente isolado e reproduzível. <br>

Uma Docker Image permite empacotar o ambiente da aplicação, garantindo uma elevada consistência entre ambientes de desenvolvimento, teste e produção, desde que a infraestrutura seja compatível. <br>
<hr>




<h3> Docker Image vs Docker Container </h3>

Uma <b>Image</b> é a definição estática da aplicação e do seu ambiente. Um <b>Container</b> é uma instância dessa imagem, com o seu próprio estado e ambiente de execução isolado.
<hr>




<h3> Como se constrói uma Docker Image ? </h3>

Para construir uma imagem utilizamos normalmente um ficheiro denominado <b>Dockerfile</b>. <br>
É um ficheiro de texto que contém as instruções necessárias para construir uma imagem de forma automatizada e reproduzível.

<p align = "center">  <img width = "600" height = "400" src = "Docker\imgs\docker_image.png">  </p>
<hr>




<h3> Comandos </h3>

```js
// Construir uma Imagem
docker build -t python-project:1.0 .
docker build -f docker\dockerfile -t snot-inventory:1.0.0 .
// '-t' permite atribuir um nome e uma tag à imagem. O ponto final '.', indica que o diretório atual é o contexto de construção.

// Listar as Imagens 
docker images

// Descarregar uma Imagem
docker pull

// Publicar uma imagem num registry
docker push

// Remover uma imagem local
docker rmi

// Consultar os metadados de uma imagem
docker image inspect
docker image inspect snot-inventory:1.0.0
```
<hr>




<h3> Docker File </h3>

```dockerfile

# Imagem Base - FROM <image>:<tag>
FROM node:22-alpine 

# Define o diretório de trabalho dentro da imagem para realizar instruções - WORKDIR <path> 
WORKDIR /app

# Permite copiar ficheiros do contexto de construção para o sistema de ficheiros na imagem - COPY <source> <destination>
# Neste exemplo estes dois ficheiros que estão no computador origem, vão para o diretório atual dentro da imagem './'
COPY package.json package-lock.json ./

# Executa um comando durante a construção da Docker Image
RUN npm ci

# Copia os ficheiros disponíveis no contexto de construção, exceto os que forem excluídos através do .dockerignore
COPY . .

# Indica que a aplicação utiliza determinada porta de rede. O EXPOSE não publica automaticamente a aplicação na porta, apenas informa.
EXPOSE 4173

# Esta instrução define o comando executado por defeito quando um container é iniciado.
CMD ["npm", "run", "preview", "--", "--host", "0.0.0.0"]
```
<hr>

