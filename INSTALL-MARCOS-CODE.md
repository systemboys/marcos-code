# Marcos Code no Debian

O Marcos Code deriva do OpenCode sob a licença MIT. Preserve o arquivo LICENSE e os avisos originais. Este repositório é independente do fork anterior: a instalação baixa a versão do Marcos Code diretamente de systemboys/marcos-code.

## Publicar a primeira versão, antes de formatar

No Zenith, entre no clone atual (`~/Documentos/Projects/opencode`). Confirme com `git branch --show-current` que está na branch `gti/personalizacao`, onde estão o título Marcos Code e o banner GTi testados no terminal 100×24. Se ainda não colocou os arquivos deste kit no clone, extraia o novo pacote a partir dali:

```bash
tar --keep-old-files -xzf ~/Downloads/marcos-code-publicacao.tar.gz
git status --short
git diff -- packages/tui/src/app.tsx packages/tui/src/routes/home.tsx
git diff --cached --name-only
```

Se já extraiu o kit antigo, use o novo `install-marcos-code.sh` e o novo `INSTALL-MARCOS-CODE.md` no lugar das versões que apontavam para o fork. Não substitua outros arquivos teus sem conferir.

Antes do primeiro push, em **Settings → Actions → General** do novo repositório, desative GitHub Actions até revisar os workflows herdados em `.github/workflows`. Isso evita que um workflow do OpenCode original rode aqui por engano. Confira também que o histórico local e os arquivos preparados não contêm credenciais, dados de clientes nem arquivos do Breeze. O repositório é público.

Adicione explicitamente só os arquivos da versão:

```bash
git add -- packages/tui/src/app.tsx packages/tui/src/routes/home.tsx \
  install-marcos-code.sh INSTALL-MARCOS-CODE.md \
  branding/gti-dark.json branding/LICENSE-OpenCode.txt
git diff --cached --check
git diff --cached --stat
```

Depois de conferir o diff completo com `git diff --cached`, publique no repositório novo. O remoto `marcos` mantém o fork e o upstream antigos intactos:

```bash
git remote add marcos https://github.com/systemboys/marcos-code.git &&
git commit -m "Publica a primeira versão do Marcos Code" &&
git push marcos HEAD:refs/heads/main &&
git tag -a marcos-code-v0.1.0 -m "Primeira versão do Marcos Code" &&
git push marcos refs/tags/marcos-code-v0.1.0
```

Se o remoto `marcos` já existir, confirme o endereço com `git remote get-url marcos` e não repita o `remote add`. Não faça push de todas as branches nem de todas as tags.

## Instalar a versão publicada no Debian novo

```bash
sudo apt install git curl unzip ca-certificates
curl -fL https://raw.githubusercontent.com/systemboys/marcos-code/marcos-code-v0.1.0/install-marcos-code.sh -o /tmp/install-marcos-code.sh
# Depois de conferir o arquivo baixado:
bash /tmp/install-marcos-code.sh
```

Abra um terminal novo, vá para a pasta do teu projeto e rode `marcos-code`. O instalador usa uma versão isolada do Bun, instala o tema GTi Dark e não sobrescreve configurações nem um comando já existente. Para Claude Agent, instale e autentique Claude Code novamente; para a OpenAI, conecte tua conta no menu `/connect`. O instalador não carrega logins, sessões ou configurações privadas.

Faça um teste da versão publicada antes de apagar o SSD antigo.
