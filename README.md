# Arquivos e scripts

Este repositório reúne arquivos de configuração e scripts para o trabalho diário no terminal. Cada ferramenta tem seu próprio diretório, com instruções para usar e adaptar os arquivos ao seu ambiente.

## Configurações disponíveis

| Guia | Arquivo | O que muda |
| --- | --- | --- |
| [Vim](vim/README.md) | [`.vimrc`](vim/.vimrc) | Destaca a linha atual, usa recuos de quatro espaços e recupera a posição do cursor ao reabrir um arquivo. |
| [tmux](tmux/README.md) | [`.tmux.conf`](tmux/.tmux.conf) | Define `Ctrl+a` como prefixo e usa as teclas de direção do Vim para navegar entre painéis e redimensioná-los. |

## Como usar

Para baixar a coleção, execute no terminal

```sh
git clone https://github.com/vlademiro575/arquivos-e-scripts.git
cd arquivos-e-scripts
```

As configurações são independentes. Escolha a ferramenta na tabela e siga o guia correspondente. Se você já usa um arquivo de configuração próprio, faça uma cópia de segurança antes de substituí-lo ou incorpore apenas os ajustes que desejar.
