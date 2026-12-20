# 対応ハードウェアと仮想マシン

Intel または AMD プロセッサを搭載した PC では、[FlakeOS のインストール](02-getting-started.md) で説明されているように、x86 ISO を使って FlakeOS をインストールします。この章では、それ以外のすべてを取り上げます。FlakeOS が対応する ARM マシンと Mac、仮想マシンで試す方法、そしてさらに一歩進めたコミュニティプロジェクトです。

## 対応マシン

| マシン | インストール方法 | 備考 |
| --- | --- | --- |
| Apple Silicon Mac（M1、M2、M3、MacBook Neo） | macOS から、macOS の隣に | [Apple Silicon 向け FlakeOS](05-mac-support.md#flakeos-for-apple-silicon) を参照 |
| Intel Mac | x86 ISO | macOS を置き換えます。[Intel Mac](05-mac-support.md#intel-macs) を参照 |
| NVIDIA RTX Spark ノートパソコン | ARM ISO | [以下](#nvidia-rtx-spark-laptops) を参照 |
| NVIDIA DGX Spark | ARM ISO | [以下](#nvidia-dgx-spark) を参照 |
| Snapdragon ノートパソコン | Snapdragon ISO | [以下](#snapdragon-laptops) を参照 |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth と最大 1440p のディスプレイ |

### NVIDIA RTX Spark ノートパソコン

ASUS ProArt P14 と Dell XPS 16 Creator Edition は完全に対応しています。[FlakeOS のインストール](02-getting-started.md) と同様に、ARM ISO でインストールしてください。

まずノートパソコンのファームウェアを更新してください。プレリリース版のファームウェアでは NVIDIA GPU が起動できず、代わりにプロセッサがデスクトップを描画します。

### NVIDIA DGX Spark

DGX Spark は完全な FlakeOS デスクトップを実行するので、日常使いのコンピュータとしても、[ローカルモデル](32-ai.md#local-models) 用のマシンとしても使えます。ARM ISO でインストールしてください。このマシンではサスペンドと休止状態がオフになっています。[電源、スリープと休止状態](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines) を参照してください。

### Snapdragon ノートパソコン

Snapdragon ISO でインストールしてください。FlakeOS はお使いのモデル向けのサウンド、バッテリー、グラフィックスのファームウェアをインストールするので、Windows が一度も入ったことのないマシンでも動作します。

| 対応度 | モデル |
| --- | --- |
| 最も対応が進んでいる | ASUS Zenbook A14 と Zenbook A16 |
| それに続く | Lenovo Yoga Slim 7x |
| こちらも動作 | ASUS Zenbook 14、Vivobook S 15 と S 16、ProArt PZ13、Lenovo IdeaPad Slim 5x と IdeaCentre Mini、Microsoft Surface Laptop 7、Surface Laptop 8、Surface Pro 11、HP OmniBook X 14 と OmniBook 3、Acer Aspire 16 AI、Samsung Galaxy Book4 Edge 14、Anduril BlueChip |

詳細は [Are We ARM Yet?](https://arewearmyet.com/) を参照してください。

### Raspberry Pi 4

Raspberry Pi 4 Model B は ARM ISO から FlakeOS を実行し、Bluetooth と最大 1440p のディスプレイに対応します。

## 仮想マシン

仮想マシン（VM）を使えば、今使っているオペレーティングシステムの中で FlakeOS を試せます。ディスクに何もインストールする必要はありません。

| 環境 | 方法 |
| --- | --- |
| Apple Silicon Mac | [Try FlakeOS](https://github.com/omacom/try-flakeos) は、macOS 15 以降を搭載したすべての Apple Silicon Mac 上の仮想マシンで FlakeOS を実行します。パーティションを作ったり、macOS の隣にインストールしたりする必要はありません |
| VirtualBox | [その中でも FlakeOS を実行できます](https://github.com/omacom/flakeos/discussions/176) が、パフォーマンスはおそらくあまり良くありません |
| Windows 11 上の VMware Workstation | [そちらでも FlakeOS がセットアップされています](https://github.com/omacom/flakeos/discussions/572) |

実機の PC にインストールせずに FlakeOS を試すこともできます。[FlakeOS のインストール](02-getting-started.md) で説明されているように、インストーラーのようこそ画面で `Space` を押してください。

## コミュニティプロジェクト

これらは FlakeOS 自体ではなく、コミュニティのメンバーによって作られたものです。

### Steam Deck

Steam Deck は Arch で動作しているので、Steam Deck で FlakeOS を実行できます。Altynbek Orumbayev が[完全なセットアップスクリプトとその方法の説明](https://github.com/aorumbayev/deckarchy)を公開しています。なんてクールなんだ！

### NixOS

FlakeOS は実のところ Arch + Hyprland ですが、Henry Sipp が[そのセットアップの本質を NixOS に移植しました](https://github.com/henrysipp/flakeos-nix)。だから nix にハマってしまったなら、ここが良い出発点です。最新の FlakeOS の変更に追いつき続けるかどうかは分かりませんが、それでもかなりクールです！

## その他！

ここで取り上げていない構成で FlakeOS を動かそうとしているなら、[コミュニティ Discord](https://discord.gg/tXFUdasqhY) の #flakeos-on-other チャンネルに参加してください。
