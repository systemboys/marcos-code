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

## Windows

**[Baixar Marcos Code v0.1.1 portátil para Windows x64](https://github.com/systemboys/marcos-code/releases/download/marcos-code-v0.1.1/marcos-code-windows-x64.zip)**

Extraia o ZIP e abra `marcos-code.exe`, no computador ou direto do pendrive. Esta versão mostra **MARCOS CODE** ao sair com `/exit` e inclui o tema GTi Dark, o ícone GTi e o alerta sonoro padrão. O executável não é assinado.

Veja a [página da versão v0.1.1](https://github.com/systemboys/marcos-code/releases/tag/marcos-code-v0.1.1) para conferir o SHA-256. O [download da versão anterior (v0.1.0)](https://github.com/systemboys/marcos-code/releases/download/marcos-code-v0.1.0/marcos-code-windows-x64.zip) continua disponível.

## Créditos e licença

A base e o trabalho original são dos [mantenedores e contribuidores do OpenCode](https://github.com/anomalyco/opencode). A personalização do Marcos Code é da **SystemBoys / GTi**. Este projeto é independente e não é uma versão oficial do OpenCode.

A [licença MIT e os avisos originais](LICENSE) são preservados.

