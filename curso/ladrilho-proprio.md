# Criar ladrilhos no simulador da Line

O editor do simulador já tem os **82 ladrilhos oficiais**, que são os mesmos do sistema da competição.
Para treinar um trecho que não está entre eles (a pista de treino do laboratório, uma curva
diferente, um pedaço de outra competição), dá para criar um **ladrilho próprio**: você desenha, o
simulador transforma em ladrilho e ele aparece no fim da paleta do editor.

Um ladrilho próprio pode ter 1 ladrilho (30 × 30 cm) ou ser um **bloco** de vários (2 × 1, 2 × 2...).
No mapa, ele funciona como os oficiais: os sensores enxergam o desenho e o juiz conta os pontos.

Não basta pôr uma imagem na pasta. O simulador precisa saber **por onde o caminho passa** em cada
ladril????:?:??:/:??? 2x2 gravado em ladrilhos_proprios/treino_t_gap.png
  linha preta: ~21 mm??????
precisa de você:?????ois, cada peça é um ladrilho comum: aceita checkpoint, rampa, lombada...
???  `--tamanho 2x2`.
* **Cores:** ela limpa o desenho. Sobram só branco, preto, verde e vermelho, e pontinhos pequenos
  (???*Caminho:** em cada peça em que a linha cruza **exatamente duas bordas**, o caminho é óbvio. Ela
  preenche "entra por uma, sai pela outra", nos dois sentidos.
* **Gap:** se nessa peça a linha se parte entre as duas bordas, ela marca **gap**, que vale 10 pontos
  quando o robô passa.
* **Chegada:** uma peça com vermelho e linha numa borda só vira chegada.

O que ela **não** adivinha fica em "precisa de você":

* **Interseção** (a linha cruza 3 ou 4 bordas): o caminho depende dos verdes, então você diz.
* **Verde numa peça de duas bordas** (quadrados, voltas): o caminho é preenchido, mas é você que diz
  quantas interseções a peça tem, porque cada uma vale 10 pontos.
* **Beco sem saída** (a linha só cruza uma borda): fica sem caminho. Se for de propósito, está certo.

## Dizer o caminho de uma interseção

Ande pelo desenho como o robô andaria, com a regra do verde, e anote por onde ele **entra** e por
onde **sai** de cada peça. As bordas são **N** (cima), **L** (direita), **S** (baixo) e **O**
(esquerda). As peças são numeradas por **coluna,linha**, começando em 0,0 no canto de cima à esquerda.

No exemplo, o robô vem da esquerda na peça 0,1. O verde fica **depois** do cruzamento, então não
vale: o robô segue reto, entra por O e sai por L. Essa peça tem 1 interseção:

```
python ferramentas/ladrilho_proprio.py pecas treino_t_gap --caminhos "0,1:O>L" --intersecoes "0,1:1"
```

Se o robô puder passar pela peça nos dois sentidos, separe com `/`: `"0,1:O>L/L>O"`. Depois disso a
imagem de conferir é gravada de novo.

![Conferir: em azul as peças, em laranja os caminhos, e o gap e a interseção anotados](imagens/ladrilho_conferir.png)

Na imagem de conferir (`ladrilhos_proprios\_conferir\NOME_conferir.png`), as **setas laranja** são os
caminhos e o número de cada peça está em azul, com "int" e "gap" quando ela tem. Uma peça sem seta
não faz parte do caminho.

## Pelo terminal (qualquer sistema)

O `NovoLadrilho.bat` só chama a ferramenta `ferramentas/ladrilho_proprio.py`. Da pasta
`simuladorLine`:

```
python ferramentas/ladrilho_proprio.py modelo 2x2                 grava o modelo_2x2.png
python ferramentas/ladrilho_proprio.py novo curva_dupla.png       cria o ladrilho (nome = nome do arquivo)
python ferramentas/ladrilho_proprio.py novo desenho.png --nome curva --tamanho 2x1
python ferramentas/ladrilho_proprio.py bordas curva_dupla         onde a linha cruza cada borda (em mm)
python ferramentas/ladrilho_proprio.py pecas curva_dupla --caminhos "0,0:S>L" --intersecoes "0,0:1"
python ferramentas/ladrilho_proprio.py confere curva_dupla        refaz a imagem de conferir
python ferramentas/ladrilho_proprio.py lista                      os ladrilhos próprios
python ferramentas/ladrilho_proprio.py apaga curva_dupla          tira o ladrilho
```

* **Mudou o desenho?** Rode o `novo` de novo com o mesmo nome. Os caminhos que você já tinha escrito
  ficam; `--refaz` recalcula todos.
* **`apaga`:** não deixa apagar um ladrilho que algum mapa de `mapas/` ou `desafios/mapas/` usa,
  porque esse mapa não abriria mais.

## De uma foto de pista de verdade

Também dá para fazer o ladrilho a partir de uma **foto** de uma pista de treino. A ferramenta
endireita a foto (vista de cima) a partir de 4 pontos de medida conhecida: um quadrado de fita, as
emendas dos ladrilhos ou os verdes, que têm 25 mm. É o comando `foto`, explicado em
`simuladorLine/ferramentas/LADRILHO_PROPRIO.md`. O exemplo pronto é o bloco `exemplo_foto`, usado no
mapa `mapas/exemplo_ladrilho_proprio.json`.

## Cuidados

* **Saia pelo meio da borda.** Os oficiais emendam no meio (a 15 cm do canto). Se a sua linha sair
  em outro ponto, não emenda com eles.
* **Use só as cores da pista.** Azul, amarelo e cinza escuro viram branco ou preto. A prata não sai
  do Paint: ela só vale na cor exata do simulador (180, 186, 196).
* **Leve a pasta junto.** Um mapa com ladrilho próprio só abre num simulador que tenha esse
  ladrilho. Para levar o mapa para outro computador, leve junto a pasta
  `simuladorLine/ladrilhos_proprios` (o `proprios.json` e as imagens).
* **Na volta do LoP,** num checkpoint em ladrilho próprio o robô começa com o sensor em cima da
  linha, como nos oficiais. Se a linha não passa no meio da peça, ele começa na borda por onde o
  caminho entra.
