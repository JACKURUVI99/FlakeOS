# Branding

O protetor de tela e a tela Sobre mostram ambos o logotipo do FlakeOS, desenhado em caracteres de texto. Você pode substituí-lo pelo logotipo da sua empresa, pela sua própria arte ou por algumas palavras. Ambos são alterados em _Appearance > Branding_ no menu do FlakeOS (`Super + Space`).

### Protetor de tela

Altere o logotipo do protetor de tela em _Appearance > Branding > Screensaver_. É um logotipo em ASCII, então você pode editar o texto diretamente, mas também pode entregar a ele uma imagem png ou svg, e o FlakeOS converte isso para ASCII. Fica bem legal.

![O protetor de tela animando o logotipo do FlakeOS em caracteres de texto](images/branding-screensaver.webp)

Há três entradas nesse menu:

- **Edit Text** abre `~/.config/flakeos/branding/screensaver.txt` no seu editor. Digite ou cole o que quiser: arte ASCII, seu nome, um palavrão. Salve e saia, e o protetor de tela é iniciado imediatamente para você poder vê-lo.
- **Set From Image** abre um seletor de arquivos para um png ou svg, converte para ASCII e mostra o resultado. Logotipos com uma silhueta nítida funcionam muito melhor do que fotos.
- **Restore Default** restaura o logotipo do FlakeOS.

### Tela Sobre

As mesmas três opções estão em _Appearance > Branding > About_ para a tela _About_ que você abre pelo menu do FlakeOS, e funcionam de forma idêntica. O arquivo é `~/.config/flakeos/branding/about.txt`, e a janela Sobre aparece depois de cada alteração. A arte do Sobre é convertida para um tamanho menor do que a do protetor de tela, já que ela precisa caber em uma janela em vez de preencher sua tela.

Enquanto a janela estiver aberta, uma faixa de luz branca intensa atravessa a arte a cada poucos segundos. Sua própria arte também recebe esse efeito, desde que cada caractere nela tenha uma coluna de largura, o que qualquer coisa produzida pelo _Set From Image_ tem. Arte feita com emoji ou caracteres de largura dupla fica parada, e a tela também fica se você mantiver um config do fastfetch próprio. Isso é intencional, não é um bug.

![A tela Sobre com o logotipo do FlakeOS ao lado de detalhes de hardware e software](images/branding-about.webp)

### Convertendo imagens por conta própria

Ambas as opções _Set From Image_ estão apenas chamando `flakeos transcode ascii`, que você pode executar diretamente se quiser controle sobre a conversão:

```
flakeos transcode ascii ~/logo.svg ~/.config/flakeos/branding/screensaver.txt --width 100
```

Ele aceita `--width` e `--height` em colunas e linhas do terminal, um `--mode` de `braille` (o padrão, e muito mais detalhado) ou `block`, um `--threshold` em porcentagem para decidir quais pixels contam como parte do logotipo, e `--invert` para quando seu logotipo é claro sobre um fundo escuro. Se uma conversão sair como um borrão, o threshold geralmente é o ajuste que você deve mexer.

### Palavras em vez de um logotipo

`flakeos ascii` desenha texto em Delta Corps Priest 1, a fonte FIGlet na qual o próprio wordmark do FlakeOS é desenhado, então um protetor de tela pode dizer algo em vez de mostrar uma imagem:

```
flakeos ascii "Back in five" > ~/.config/flakeos/branding/screensaver.txt
```

Ele recebe o texto como argumentos ou o lê de um pipe quando nenhum é fornecido. A fonte tem apenas letras e espaços, sem dígitos ou pontuação, então qualquer outra coisa é omitida, e o comando informa quais caracteres ele descartou.
