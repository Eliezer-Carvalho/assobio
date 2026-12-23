<a href = "https://pyinstaller.org/en/stable/"> <h1> PyInstaller </h1> </a>

```python
uv add pyinstaller
```

Um comando de exemplo:

```python
pyinstaller --onefile --name snot --add-data "src/snot/index.html;snot" src/snot/cli.py
```

--onefile -> Converte num ficheiro apenas <br>
--name snot -> Nome do executável <br>
--add-data -> Adicionar ficheiros ao executável. <br>
src/snot/cli.py -> Ficheiro pai do programa.


É importante perceber que o PyInstaller não instala todas as bibliotecas do ficheiro .toml apenas as necessárias para o programa perceber.

CI/CD (Continuous Integration / Continuous Delivery)