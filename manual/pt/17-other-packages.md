# Instalar e Remover Software

O FlakeOS baseia-se no Arch, que tem uma riqueza espantosa de software empacotado e pronto a instalar. Existem duas fontes: os repositórios oficiais do Arch e o Arch User Repository (AUR), onde a comunidade empacota praticamente tudo o resto.

Tudo passa pelo menu do FlakeOS (`Super + Space`):

| O que pretende | Menu | Terminal |
| --- | --- | --- |
| Instalar um pacote oficial | _Instalar > Pacote_ | `flakeos pkg add [package]` |
| Instalar a partir do AUR | _Instalar > AUR_ | |
| Remover um pacote | _Remover > Pacote_ | `flakeos pkg drop [package]` |

Cada entrada do menu abre uma lista de pacotes e filtra-a de forma aproximada à medida que escreve. Para remover uma aplicação que consegue ver na grelha de aplicações, existe uma forma mais rápida: consulte [desinstalar uma aplicação](#uninstalling-an-app). Remover um pacote também remove os ficheiros de configuração de todo o sistema que este instalou e quaisquer dependências instaladas automaticamente de que nenhum outro pacote precise. As suas definições pessoais para ele, no seu diretório pessoal, permanecem.

Lembre-se apenas de que o AUR não é verificado pela equipa do Arch. É como o RubyGems ou o npm. Qualquer pessoa pode publicar.

O menu _Instalar_ também tem instaladores de um clique para as escolhas mais comuns, configurados para se adequarem ao FlakeOS: consulte [navegadores](18-browsers.md), [ferramentas de desenvolvimento](31-development-tools.md), [IA](32-ai.md), [aplicações e serviços comerciais](22-commercial-apps-services.md), [aplicações web](19-web-apps.md) e [jogos](23-gaming.md). Para eliminar o software que vem com o FlakeOS, consulte [as FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

O FlakeOS não configura o Flatpak de origem, porque praticamente tudo já é um pacote Arch ou AUR, e esses pacotes são mantidos atualizados pela mesma atualização que o resto do sistema. Mas algumas aplicações só estão disponíveis como Flatpak, e adicioná-lo demora apenas um comando:

```
flakeos install flatpak
```

Depois disso, o `flatpak install` funciona como em qualquer outro lugar, e as aplicações aparecem no menu do FlakeOS e na grelha de aplicações ao lado de tudo o resto. Não são afetadas pelas atualizações do próprio FlakeOS, por isso execute `flatpak update` por si de vez em quando. O NVIDIA GeForce NOW, em _Instalar > Jogos_, vem como Flatpak e configura isto por si.

## AppImages

Um AppImage é um único ficheiro que é a aplicação inteira. Não há nada para instalar: torne-o executável e execute-o.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Se ele se queixar do FUSE, execute-o com `--appimage-extract-and-run` acrescentado, ou instale a peça que lhe falta com `flakeos pkg add fuse2`.

Não estará no menu do FlakeOS nem na grelha de aplicações, e atualiza-se sozinho ou não se atualiza de todo. Se a mesma aplicação estiver no AUR, essa é normalmente a melhor opção.

## Desinstalar uma aplicação

A forma mais rápida de remover uma aplicação é a partir da grelha de aplicações (`Super + Alt + Space`): clique com o botão direito na aplicação, ou selecione-a e prima `Delete`. Isso funciona quer tenha vindo de um pacote, de um Flatpak, quer seja uma das suas [aplicações web](19-web-apps.md).

A maior parte do que instala através do menu _Instalar_ tem uma entrada correspondente em _Remover_, e _Remover > Pacote_ trata de tudo o resto.
