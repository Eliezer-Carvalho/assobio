<h3> Dimensão de Vetores, Matrizes e Tensors. </h3>

```python
vetor = torch.tensor ([1, 4, 6])
matriz = torch.tensor ([
    [3, 6, 7], 
    [2, 8, 9]
    ])
tensor = torch.tensor ([
    [
        [3, 5, 7],
        [10, 45, 34]
    ],

    [
        [232, 677, 344],
        [2367, 34, 2312]
    ]
])

print (vetor.shape) #torch.Size([3])
print (matriz.shape) #torch.Size([2, 3]) - Linhas by Colunas
print (tensor.shape) #torch.Size([2, 2, 3]) - Número de Matrizes by Linhas by Colunas
```

<b>ATENÇÃO:</b> torch.ndim dá o número de eixos, ou seja, se tiver um vetor, dim = 1, se tiver uma matriz, dim = 2, se tiver um tensor mesmo que seja de 10 dimensões, dim = 3.

```python
x = torch.zeros (10, 10)
print (x.shape) #torch.Size([10, 10])
print (x.ndim) #2

y = torch.ones (5, 10, 15)
print (y.shape) #torch.Size([5, 10, 15]) - 5 Matrizes com 10 Linhas by 15 Colunas
print (y.ndim) #3
```

<h3> Maneiras de criar Vetores, Matrizes e Tensors. </h3>

```python
x = torch.rand (3) #Vetores com valores aleatórios entre 0 e 1
print (x) 
"""
tensor([0.2289, 0.4607, 0.4000])
"""

y = torch.rand (3, 3) #Matriz com valores aleatórios entre 0 e 1
print (y) 
"""
tensor([[0.6372, 0.2940, 0.7647, 0.4250],
        [0.7424, 0.8080, 0.2477, 0.6103],
        [0.5204, 0.9045, 0.6292, 0.4652]])
"""

z = torch.randn (3, 3, 4) #Tensor com valores de uma distribuição padrão normal
print (z)
"""
tensor([[[-0.2793, -1.1046, -2.4740, -1.9871],
         [ 0.0906, -0.3578, -0.1375,  0.3790],
         [ 1.1321,  1.2221, -2.2484,  0.9647]],

        [[-0.6029,  0.6426, -0.9659, -0.4088],
         [ 0.4706,  1.3268, -1.0742,  0.2639],
         [ 1.0597,  0.4429,  1.5922,  0.0650]],

        [[-1.8029, -0.5321,  1.3210, -0.6636],
         [-1.2703,  0.1478, -0.4223, -1.1275],
         [-0.2222, -0.4380, -0.5216,  0.2240]]])
"""
```

<h3> Um excelente exemplo para perceber as diferenças de memória entre tipos.
 </h3>

```python
x = torch.tensor ([1.123456789], dtype = torch.float32)
y = x.to (torch.float16)

print (x.item ()) #1.1234568357467651
print (y.item ()) #1.123046875
```

<h3> Desativar Cálculo de Gradientes - torch.no_grad () </h3>

Por norma, quando analisamos uma arquitetura, todos os parâmetros vêm com a opção <b>require_grad = True</b> que ativa o cálculo de gradientes que é algo comum na fase de treino dos modelos. <br>
Porém, nem sempre vai ser necessário calcular gradientes, tal como na fase de inferência, por isso, com <b>torch.no_grad ()</b> desativamos <b>required_grad</b> para todos os pesos do modelo.

```python
with torch.no_grad ():
    #Algo
```

<h3> Colocar o modelo em Modo de Inferência - torch.inference_mode () </h3>

Mais apropriado para quando queremos realizar inferência.

```python
with torch.inference_mode ():
    #Infer
```