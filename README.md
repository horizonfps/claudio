# Claudio

Atalho para rodar o [Claude Code](https://docs.anthropic.com/en/docs/claude-code) sem confirmação de permissões.

Em vez de digitar:

```
claude --dangerously-skip-permissions
```

Basta digitar:

```
claudio
```

## Instalação

1. Tenha o [Claude CLI](https://docs.anthropic.com/en/docs/claude-code) instalado
2. Baixe e execute o `install.bat`
3. Pronto — abra um novo terminal e digite `claudio`

## O que o instalador faz

- Verifica se o Claude CLI está instalado
- Cria um `claudio.cmd` no mesmo diretório do `claude.exe`
- O comando `claudio` fica disponível globalmente no CMD, PowerShell e Git Bash

## Uso

```bash
# Iniciar normalmente
claudio

# Passar argumentos extras
claudio -p "meu prompt"
claudio --model opus
```

## Desinstalação

Delete o arquivo `claudio.cmd` que está no mesmo diretório do `claude.exe`.
