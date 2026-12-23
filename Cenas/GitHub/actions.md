<h3> GitHub Actions </h3>

Plataforma de automação integrada no GitHub que permite executar tarefas automaticamente durante o ciclo de desenvolvimento de software. <br>

Em vez de executares manualmente determinados processos sempre que alteras o teu código, defines um conjunto de instruções que o GitHub executa por ti quando ocorre um determinado evento. <br>

Não é uma maneira de alterar código automaticamente mas sim para confirmar erros.
<hr>



<h3> A relação com CI/CD </h3>

GitHub Actions é especialmente utilizado para implementar pipelines de <b>CI/DC</b>, dois conceitos fundamentais em DevOps e MLOps. <br>

<b>CI - Continuous Integration</b>

Integração contínua consiste em integrar e validar regularmente as alterações ao código. <br>

Por exemplo, numa equipa com vários programadores, sempre que alguém abre um Pull Request, são executados testes automaticamente para detetar problemas antes de integrar o código na branch principal. <br>

<b>CD - Continuous Delivery / Deployment</b>

Manter a publicação pronta para publicação, podendo exigir aprovação manual. <br>




<h3> Implementação Prática </h3>

Obrigatoriamente tem de existir uma pasta '.github/' com uma pasta 'workflows/' com um ficheiro 'ci.yml'.

```yaml
# Nome do Workflow apresentado na interface do GitHub
name: Python CI 

# Define os eventos que desencadeiam a execução
on:
    push:
        branches: [main]
    pull_request:
        branches: [main]

# Limita as permissões do GitHub
permissions:
    contents: read

# Define os conjuntos de tarefas
jobs:
    test:
        # Solicita um runner Linux alojado pelo GitHub
        runs-on: ubuntu-latest

        defaults:
            run:
                working-directory: ./backend

        steps:
            - name: Checkout Repository
              # Action responsável por disponibilizar o código do repositório
              uses: actions/checkout@v6
            
            - name: Set Up Python
              # Actions oficial que configura a versão do Python pretendida
              uses: actions/setup-python@v6
              with:
                python-version: "3.12"

            - name: Install Dependecies
              # Executa comandos diretamente na shell do runner
              run: |
                python -m pip install --upgrade pip
                pip install -r requirements.txt
                pip install pytest

            - name: Run Tests
              run: python -m pytest tests/
```
<hr>



<h3> Cancelar o Actions num Push </h3>

```cmd
git commit -m "message [skip ci]"
```