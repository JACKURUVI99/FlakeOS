# Criando seu próprio tema

Um tema é uma pasta em `~/.config/flakeos/themes`. Seu coração é um arquivo de cores, o `colors.toml`, que o FlakeOS transforma em configurações correspondentes para cada aplicativo que ele tematiza. Enquanto seu tema estiver dentro dessa pasta, ele é incluído no menu de seleção de temas.

Há duas maneiras de criar um:

- **À mão.** Copie um dos temas existentes como base (veja em `/usr/share/flakeos/themes`), depois ajuste até ficar do seu agrado.
- **Com o Aether.** O aplicativo Aether incluído permite criar um novo tema usando uma GUI encantadora para brincar com as cores e procurar planos de fundo. Abra-o a partir da grade de aplicativos com `Super + Alt + Space`.

### O que o colors.toml tematiza

O principal arquivo que você precisa ajustar é o `colors.toml`. Ele define o conjunto de cores usado para gerar configurações para:

- Toda a shell do FlakeOS (barra superior, menu, notificações, OSD e tela de bloqueio) e o Hyprland
- O terminal (Foot/Alacritty/Ghostty/Kitty) e o btop
- O Chrome e outros navegadores Chromium
- Neovim, Helix, VSCode e Obsidian
- Aplicativos Qt, os ícones de aplicativos, o método de entrada e o seletor de compartilhamento de tela
- A luz de fundo do teclado
- Várias ferramentas de IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Modo claro

Se você está criando um tema de modo claro, defina `mode = "light"` no topo do seu `colors.toml`. Depois ele será combinado automaticamente com o modo claro para todos os aplicativos. (Colocar um arquivo vazio chamado `light.mode` na raiz do seu tema também funciona.)

### Telas de inicialização e de login

A tela que pede a senha da unidade na inicialização e a tela de login desenham o logotipo do FlakeOS na cor `accent` do seu tema sobre o seu `background`, com o campo de senha no seu `foreground` e `red` para uma senha incorreta. Não há nada extra para enviar para elas, e o `unlock.png` ou o `preview-unlock.png` de um tema não é usado. Em Macs com Apple Silicon, a tela da senha da unidade mantém a aparência padrão do FlakeOS, seja qual for o tema.

### Tematizando aplicativos que o FlakeOS não cobre

Se você usa um aplicativo que não está na lista acima, você pode ensinar o FlakeOS a tematizá-lo por conta própria com um modelo. Coloque um arquivo em `~/.config/flakeos/themed/` com o nome da configuração que ele gera mais a extensão `.tpl`, e escreva a configuração com `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` até `{{ color15 }}`, e o restante da paleta como marcadores. Toda vez que você troca de tema, o arquivo é regenerado com as cores daquele tema.

Há um `alacritty.toml.tpl.sample` totalmente comentado nessa pasta para servir de base. Ele lista todas as variáveis que você pode usar, além dos modificadores `_strip` e `_rgb` para aplicativos que querem suas cores sem o `#` ou como RGB decimal. Seus modelos têm prioridade sobre os do próprio FlakeOS, então você também pode usar isso para substituir a forma como um aplicativo integrado é tematizado.

### Distribuindo seu tema

Para compartilhar seu tema, coloque-o em um servidor git público, como o GitHub. Depois, as pessoas podem instalá-lo usando _Install > Style > Theme_ no menu do FlakeOS (`Super + Space`) com essa URL.

Nomeie o repositório `flakeos-[themename]-theme`, e o tema aparece corretamente como apenas `[themename]` no menu de seleção de temas após a instalação. Esse `[themename]` se torna o nome do diretório do tema, então há regras para ele:

- Ele deve começar com uma letra, um dígito ou um sublinhado.
- O restante pode conter letras, dígitos, `.`, `_`, `+` e `-`.
- As maiúsculas são convertidas para minúsculas para você.
- Qualquer outra coisa, como um espaço, uma aspa ou um caractere não inglês, é recusada na hora da instalação.

Então `flakeos-tokyo-night-theme`, `flakeos-flexoki_light-theme` e `flakeos-c++-theme` todos instalam sem problemas.

Você pode ter seu tema adicionado à [página de temas extras](https://flakeos.org/themes/) enviando um pull request para [o repositório flakeos-site](https://github.com/omacom-io/flakeos-site).

### O que um tema instalado pode conter

Instalar o tema de outra pessoa deve mudar a aparência da sua área de trabalho, nunca o que ela executa. Então o FlakeOS trata os dois tipos de tema de forma diferente:

- **Um tema que você mesmo escreve** em `~/.config/flakeos/themes` pode conter o que você quiser. É a sua máquina e o seu arquivo, e o FlakeOS aplica tudo isso.
- **Um tema instalado do repositório de outra pessoa** com `flakeos theme install` mantém tudo o que é cor, e perde o punhado de arquivos que executariam código na sua máquina.

O que é descartado de um tema instalado, e por quê:

| Arquivo | Por que é descartado |
| --- | --- |
| Qualquer arquivo `.lua` | O `hyprland.lua` de um tema é Lua que seu compositor executa no login |
| As configurações de terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Uma configuração de terminal nomeia o programa que seu terminal inicia |
| `vscode.json` | Ele nomeia uma extensão do VSCode para instalar |

Todo o resto continua funcionando exatamente como o autor do tema escreveu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, os planos de fundo e as pré-visualizações são todos mantidos. Apenas o que foi descartado é regenerado a partir do `colors.toml` na sua máquina. Então, se você está distribuindo um tema, não o construa em torno desses arquivos.

O FlakeOS distingue os dois tipos por saber se o tema tem seu próprio repositório git dentro dele, que é o que o `flakeos theme install` deixa para trás quando clona.
