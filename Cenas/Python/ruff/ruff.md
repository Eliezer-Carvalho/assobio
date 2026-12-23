<h3> Ruff </h3>

<b>Ruff</b> é um linter e formatter para Python.

<div align = "center">

| Linter | Formatter | 
|--------|----------|
| Analisa estaticamente o código | Formata o código |  
| Deteta imports inutilizados | Corrige espaçamentos | 
| Deteta variáveis inutilizadas | Uniformiza a identação | 
| Deteta determinados erros | Uniformiza a utilização de aspas | 
| Identifica más práticas | Garante consistência visual | 
</div>
<hr>

Usando <b>uv</b> podemos instalar desta maneira:

```cmd
uv add --dev ruff
# --dev informa o uv que é uma ferramenta de desenvolvimento
```
<hr>



<h3> Exemplo </h3>

```python
import argparse

def hello (nome):
    print (f"Olá {nome}!")

if __name__ == "__main__":
    hello ("Eliezer")
```

<b>Usando este comando:</b>

```python
ruff check .
# Analisa o código e apresenta os problemas detetados. 
```

```powershell
I001 [*] Import block is un-sorted or un-formatted

F401 [*] `argparse` imported but unused

Found 2 errors.
[*] 2 fixable with `--fix`.
```

<b>Usando este comando:</b>

```python
ruff check . --fix
# Analisa e corrige automaticamente os problemas que permitem correções seguras.
```

```powershell
Found 1 error (1 fixed, 0 remaining).
```

<b>Usando este comando:</b>

```python
ruff format .
# Formata todos os ficheiros Python abrangidos
```

```python
# Output
def hello(nome):

    print(f"Olá {nome}!")


if __name__ == "__main__":
    hello("Eliezer")
```

<b>Outros comandos:</b>

```python
# Verifica a formatação sem modificar os ficheiros.
ruff format . --check

# Analisa continuamente o código à medida que é alterado.
ruff check . --watch
```
<hr>



<h3> Configurar o Ruff no ruff.toml</h3>

<h4> quote-style </h4>

```python
# "double"
name = "Python"

# "single"
name = 'Python'
```

<h4> indent-width </h4>

```python
# 4
def main ():
    if True:
        run ()

# 2
def main ():
  if True:
    run ()
```

<h4> skip-magic-trailing-comma </h4>

```python
# false
model = Model (is = 20, issd = 20,)

# true
model = Model (is = 20, issd = 20)
```

