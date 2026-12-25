# Configuração do Vim

O [`.vimrc`](.vimrc) configura o Vim para edição no terminal. Ele destaca a linha atual, mostra a posição do cursor e tenta retomar a edição no ponto em que o arquivo foi fechado.

## Como usar

A partir da raiz do repositório, copie o arquivo para o seu diretório pessoal. Se já existir uma configuração, a opção `-i` pede confirmação antes de sobrescrevê-la.

```sh
cp -i vim/.vimrc ~/.vimrc
```

Abra o Vim novamente ou execute `:source ~/.vimrc` em uma sessão aberta.

## Leitura e navegação

- `number` exibe os números das linhas e `cursorline` destaca a linha do cursor.
- O realce de sintaxe fica ativo. A opção `background=dark` orienta a escolha das cores para um terminal com fundo escuro.
- A barra de status permanece visível e mostra o caminho completo do arquivo, seguido da linha e da coluna. Por exemplo, `/etc/hosts 12:4` indica a linha 12 e a coluna 4.
- `mouse=a` habilita o mouse em todos os modos. A comunicação com o terminal usa o protocolo `xterm2`.

## Recuo de texto

A tecla Tab insere espaços até a próxima parada de tabulação. As paradas ficam a cada quatro colunas (`tabstop=4`), e cada nível de recuo também corresponde a quatro espaços (`shiftwidth=4`). No modo normal, use `>>` para aumentar o recuo da linha e `<<` para diminuí-lo.

Com `autoindent`, uma nova linha herda o recuo da anterior. O `smartindent` acrescenta um nível em certas construções, como após uma chave de abertura em código C.

## Retomada da edição

Ao ler um arquivo, o evento `BufReadPost` verifica se a última posição do cursor ainda aponta para uma linha válida. Se for o caso, o Vim volta à linha e à coluna registradas. Entre sessões, esse recurso depende da preservação das marcas no arquivo `viminfo`.
