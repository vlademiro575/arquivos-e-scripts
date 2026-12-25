# Configuração do tmux

O [`.tmux.conf`](.tmux.conf) troca o prefixo padrão `Ctrl+b` por **`Ctrl+a`** e usa as teclas de direção do Vim para selecionar e redimensionar painéis. Novas janelas e divisões começam no diretório de trabalho do painel ativo.

## Como usar

Na raiz do repositório, execute o comando abaixo. A opção `-i` pede confirmação antes de substituir uma configuração existente.

```sh
cp -i tmux/.tmux.conf ~/.tmux.conf
```

O tmux lê o arquivo ao iniciar o servidor. Para aplicar as alterações em uma sessão aberta, execute no shell dessa sessão:

```sh
tmux source-file ~/.tmux.conf
```

## Atalhos

Pressione `Ctrl+a`, solte as teclas e digite o comando desejado. As maiúsculas fazem diferença.

| Tecla após o prefixo | Ação |
| --- | --- |
| `c` | Abre uma nova janela |
| <code>&#124;</code> | Divide a janela em painéis lado a lado |
| `-` | Divide a janela em painéis um acima do outro |

| Direção | Selecionar painel | Redimensionar em 5 células |
| --- | --- | --- |
| Esquerda | `h` | `H` |
| Baixo | `j` | `J` |
| Cima | `k` | `K` |
| Direita | `l` | `L` |

Por exemplo, para acompanhar um log enquanto edita um script, abra o script no Vim, pressione `Ctrl+a` e depois `-`. No painel inferior, execute `tail -f aplicacao.log`. Use `Ctrl+a` seguido de `k` para voltar ao editor.

## Mouse e histórico

A opção `mouse on` permite selecionar painéis com um clique e arrastar suas bordas para redimensioná-los. A combinação `Ctrl` + rolagem para cima entra no modo de cópia para consultar o histórico. Use `q` para sair desse modo.

**Atenção:** a regra `WheelUpPane` termina com uma aspa tipográfica (`’`) no lugar da aspa simples reta (`'`) que deveria fechar o comando interno. Isso pode causar erro ao rolar para cima. Se ocorrer, corrija a aspa na cópia local e recarregue a configuração.
