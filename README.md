# Marcos Code

Agente de programação para terminal, baseado no [OpenCode](https://github.com/anomalyco/opencode) e personalizado pela **SystemBoys / GTi**, de Mirador–MA.

O Marcos Code abre na pasta do teu projeto. Pelo terminal, tu pode conversar com um modelo de IA, navegar pelo código e pedir alterações ou testes, conforme as permissões que configurar.

![Tela inicial do Marcos Code com o banner GTi em cobre, tema escuro e campo de conversa](branding/marcos-code-terminal.png)

## O que esta edição traz

- Tema **GTi Dark**, com fundo grafite e destaques em cobre.
- Banner da **GTi Global Tec Informática** e título de janela **Marcos Code**.
- Comando `marcos-code` para abrir o agente na pasta atual.
- Seleção de modelos e provedores pela interface, incluindo OpenAI e Claude Agent, conforme a conta e a configuração local.

## Instalação no Debian

A versão publicada é a [`marcos-code-v0.1.0`](https://github.com/systemboys/marcos-code/tree/marcos-code-v0.1.0). Instale os pré-requisitos e baixe o script da versão:

```bash
sudo apt install git curl unzip ca-certificates
curl -fL https://raw.githubusercontent.com/systemboys/marcos-code/marcos-code-v0.1.0/install-marcos-code.sh -o install-marcos-code.sh
```

Depois de conferir o script baixado, execute `bash install-marcos-code.sh` sem `sudo`. Abra um terminal novo e rode:

```bash
cd /caminho/do/teu/projeto
marcos-code
```

Use `/connect` para conectar tua conta e `/models` para escolher um modelo. A integração **Claude Agent** usa o Claude Code instalado e autenticado na máquina. O instalador não transfere logins nem sessões.

Veja o [guia de instalação no Debian](INSTALL-MARCOS-CODE.md#instalar-a-vers%C3%A3o-publicada-no-debian-novo) para mais detalhes.

### Comandos rápidos

**No terminal**, entre primeiro na pasta do teu projeto:

| Comando | O que faz |
| --- | --- |
| `marcos-code` | Abre a interface do agente na pasta atual. |
| `marcos-code -c` | Continua a última sessão do projeto (`--continue`). |
| `marcos-code -s <ID>` | Retoma uma sessão pelo ID (`--session`). Confira o ID: se ele não existir, o CLI o usa na primeira mensagem de uma nova sessão. |
| `marcos-code -p "Liste os testes deste projeto"` | Abre o agente e envia a mensagem inicial (`--prompt`). |
| `marcos-code --auto` | Aprova automaticamente ações que não estejam explicitamente negadas. Prefira o modo normal na produção e em máquinas de clientes. |
| `marcos-code --standalone` | Abre com um servidor só para essa execução. |
| `marcos-code --help` | Mostra a ajuda e as opções da versão instalada. |

**Dentro do agente**:

- `/sessions` ou `/resume`: escolha uma sessão do Marcos Code para retomar.
- `/new`: inicie uma nova sessão; depois da primeira mensagem, use `/rename Nome da tarefa` para dar um nome a ela.
- `/connect` e `/models`: conecte a conta e escolha o modelo.
- `/usage`: veja as informações de uso que o provedor disponibiliza; `/status` mostra o estado do agente.
- `/settings` e `/exit`: abra as configurações ou saia do Marcos Code.

As sessões do Codex e do Claude Code não aparecem na lista do Marcos Code. Os perfis do teu `ai-browser` são de um lançador externo, não são opções do Marcos Code.

### Se o Marcos Code falhar ao iniciar no Linux

Se aparecer `Starting background server...` seguido de `Cannot find module 'react/jsx-dev-runtime'`, o problema está na partida do servidor em segundo plano da cópia executada pelo Bun, não nas dependências do projeto que tu abriu. Não instale React no projeto para contornar isso.

Em uma versão afetada, abra o Marcos Code no diretório do projeto com:

```bash
marcos-code --standalone
```

Esse modo usa um servidor só para a execução atual. Depois de atualizar o código com a correção, volte a usar `marcos-code` normalmente, sem a opção.

## Windows

**[Baixar Marcos Code v0.1.1 portátil para Windows x64](https://github.com/systemboys/marcos-code/releases/download/marcos-code-v0.1.1/marcos-code-windows-x64.zip)**

Extraia o ZIP e abra `marcos-code.exe`, no computador ou direto do pendrive. Esta versão mostra **MARCOS CODE** ao sair com `/exit` e inclui o tema GTi Dark, o ícone GTi e o alerta sonoro padrão. O executável não é assinado.

Veja a [página da versão v0.1.1](https://github.com/systemboys/marcos-code/releases/tag/marcos-code-v0.1.1) para conferir o SHA-256. O [download da versão anterior (v0.1.0)](https://github.com/systemboys/marcos-code/releases/download/marcos-code-v0.1.0/marcos-code-windows-x64.zip) continua disponível.

## Créditos e licença

A base e o trabalho original são dos [mantenedores e contribuidores do OpenCode](https://github.com/anomalyco/opencode). A personalização do Marcos Code é da **SystemBoys / GTi**. Este projeto é independente e não é uma versão oficial do OpenCode.

A [licença MIT e os avisos originais](LICENSE) são preservados.

