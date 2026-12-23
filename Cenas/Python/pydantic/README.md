<h1> BaseModel </h1>

<b> BaseModel </b> é a classe fundamental para a definição de modelos.

```python
from pydantic import BaseModel

class Produto (BaseModel):

    id: int
    name: str
    price: float 
    disponivel: bool = True

###
produto_12 = Produto (id = 1, name = "Caixa", price = 10.000)
```

<h1> Strict Mode </h1>

Por norma, Pydantic tenta converter tipos compatíveis. <br>
Ou seja, mesmo que não tivesse passado um <i>int</i> para a variável <i>id</i>, Pydantic iria tentar converter o valor para um inteiro. A isto dá-se o nome <b> type coercion</b>. <br>

Na validação de dados sensíveis por norma queremos sempre detetar incoerências entre tipos, por isso podemos usar strict mode.

```python
from pydantic import BaseModel, ConfigDict

class Produto (BaseModel):

    model_config = ConfigDict (strict = True)
    
    id: int
    name: str
    price: float

###
produto_14 = Produto (id = "1", name = "PC", price = 1210.34)

"""
Neste caso o valor id = "1" gera um ValidationError.
"""
```

<h1> Field </h1>

<b>Field</b> permite acrescentar restrições aos atributos.

```python
from pydantic import BaseModel, Field

class Produto (BaseModel):

    name: str = Field (min_length = 3, max_length = 100)
    price: float = Field (ge = 0, le = 1000)
    description: str | None = Field (default = None, max_length = 500)
```

Principais parâmetros:

| Parâmetro | Significado | 
|:-----------:|-------------|
| <b>gt</b> | Maior que | 
| <b>ge</b> | Maior ou igual |
| <b>lt</b> | Menor que |
| <b>le</b> | Menor ou igual |
| <b>min_length</b> | Comprimento mínimo |
| <b>max_length</b> | Comprimento máximo |
| <b>pattern</b> | Expressão regular |
| <b>default</b> | Valor por defeito |
| <b>default_factory</b> | Função que gera um valor |
| <b>description</b> | Documentação do campo |
| <b>alias</b> | Nome alternativo |
| <b>strict</b> | Validação estrita | 



<h1> Optional vs Campo Não Obrigatório </h1>

Esta distinção é importante!

```python
class Exemplo (BaseModel):

    a: str
    b: str | None
    c: str | None = None
    d: str = "default"
```

| Campo | Obrigatório | Aceita <i>None</i> | 
|:-----------:|:-------------:|:-----:|
| <b>a</b> | ✅  | ❌ | 
| <b>b</b> | ✅ | ✅ |
| <b>c</b> | ❌ | ✅ |
| <b>d</b> | ❌ | ❌ |


<h1> Annotated </h1>

Em projetos maiores, não queremos repetir as mesmas regras de validação em vários modelos.

```python
from typing import Annotated
from pydantic import BaseModel, Field

PositiveInt = Annotated [int, Field (gt = 0)]
Probabilidade = Annotated [float, Field (ge = 0, le = 1)]
NonEmptyString = Annotated [float, Field (min_length = 1)]

#Podemos reutilizar estes tipos

class Predição (BaseModel):

    label: NonEmptyString
    confiança: Probabilidade
    version: PositiveInt
```


<h1> Tipos Avançados </h1>

```python
from datetime import datetime, timezone
from uuid import UUID, uuid4

from pydantic import BaseModel, EmailStr, HttpUrl, SecretStr, Field


class User (BaseModel):

    id: UUID = Field (default_factory = uuid4)
    email: EmailStr
    website: HttpUrl | None = None
    password: SecretStr
```

| Tipo | Aplicação |  
|:-----------:|:-------------:|
| <b>EmailStr</b> | Validação de emails |  
| <b>HttpUrl</b> | Validação de URLs |
| <b>UUID</b> | Id's únicos | 
| <b>datetime</b> | Datas e timestamps |
| <b>SecretStr</b> | Redução de exposição acidental de segredos |
| <b>Decimal</b> | Valores monetários |
| <b>Literal</b> | Conjunto fixo de valores |
| <b>Enum</b> | Estados e categorias |


<h1> Nested Models </h1>

Uma das funcionalidade mais poderosas do Pydantic é a composição de modelos.

```python
from pydantic import BaseModel, Field
from typing import Literal


class Mensagem (BaseModel):

    papel: Literal ["system", "user", "assistant"]
    content: str = Field (min_length = 1)

class GenerationParams (BaseModel):

    temperatura: float = Field (default = 0.7, ge = 0, le = 2)
    max_tokens: int = Field (default = 512, gt = 0, le = 8192)
###


class ChatRequest (BaseModel):

    modelo: str

    msg: list [Mensagem] = Field (min_length = 1)

    params: GenerationParams = Field (default_factory = GenerationParams)
```


 <h1> ConfigDict </h1>

 ```python
from pydantic import BaseModel, ConfigDict

class APIModel (BaseModel):

    model_config = ConfigDict (extra = "forbid", str_strip_whitespace = True, validate_assignment = True, validade_default = True)

 ```

| Configuração | Comportamento |  
|:-----------:|:-------------:|
| <b>extra = "forbid"</b> | Rejeita campos desconhecidos |  
| <b>extra = "ignore"</b> | Ignora campos desconhecidos  |
| <b>extra = "allow"</b> | Aceita campos adicionais | 
| <b>strict = True</b> | Restringe conversões implícitas |
| <b>frozen = True</b> | Impede reatribuição normal dos atributos |