<h1> Criar um executável com Argumentos </h1>

<b><i>argparse</b></i> é uma biblioteca nativa do Python que permite criar <b>Command Line Interfaces</b>.

Imaginemos que temos este comando: 

```cmd
meuprograma.exe x.pdf --formato json --verbose
```

O argparse interpreta os argumentos e transforma-os num objeto Python.

```python
args.documento
args.formato
args.verbose
```

Um exemplo:

```python
import argparse

#Cria o parser responsável por interpretar os argumentos.
Parser = argparse.ArgumentParser (description = "Este comando serve para processar um documento")

#Define que argumentos o programa aceita.
Parser.add_argument ("documento", help = "Caminho do documento a processar")

#Lê os argumentos recebidos e cria o objeto Args
Args = Parser.parse_args ()
print (Args.documento)
```
Se executar:

```python
python main.py documento.pdf
```

Resultado:

```
documento.pdf
```

<b> Argumentos Posicionais vs Argumentos Opcionais

| Tipo | Definição | Exemplo |
| ----------- | ----------- | ------ |
| Posicional  | Identificado pela posição | relatorio.pdf
| Opcional    | Identificado pelo nome | --formato json
| Flag        | Opção ativada ou desativada | --verbose


<b> Exemplo + Complexo </b>

AppConfig.py
```python
from dataclasses import dataclass
from pathlib import Path

@dataclass(frozen = True)
class AppConfig:
    documento: Path
    output: Path
    verbose: bool = False
```

CLI.py
```python
import argparse
from pathlib import Path

from config import AppConfig

class CLI:
    def __init__(self):
        self.parser = argparse.ArgumentParser(
            description = "Processador de documentos"
        )

        self.parser.add_argument(
            "documento",
            type = Path,
            help = "Caminho do documento de entrada",
        )

    def parse_args(self) -> AppConfig:
        args = self.parser.parse_args ()

        return AppConfig(
            documento = args.documento,
            output = args.output,
            verbose = args.verbose,
        )
```

main.py
```python
import logging

from cli import CLI

def main():
    config = CLI().parse_args()

    #Definir lógica

if __name__ == "__main__":
    main()
```