# Open Design локально

Запуск из исходников: `dev/open-design/app/`.
UI — `http://localhost:7456`, daemon — `http://127.0.0.1:7457`.

## Почему OpenCode v1

Open Design 0.27.4 запускает OpenCode с флагами `--dir` и `--pure`.
В OpenCode v2 (установлен в системе, v2.3.2) эти флаги удалены, поэтому
спавн падает с `Unrecognized flag: --dir`.

Рабочая связка:

- OpenCode `1.19.6` в `~/.local/share/open-design/opencode-v1`;
- изолированные `XDG_CONFIG_HOME` и `XDG_DATA_HOME`, чтобы не трогать
  основную базу и конфиг OpenCode;
- модель `vsellm/deepseek/deepseek-v4.1-flash-1017` (провайдер `vsellm`).

## Запуск

```bash
./run.sh          # foreground
./run.sh start    # background
./run.sh status
./run.sh logs
./run.sh stop
```

## Переустановка OpenCode v1

```bash
export PATH="$HOME/.local/node24/bin:$PATH"
prefix="$HOME/.local/share/open-design/opencode-v1"
mkdir -p "$prefix"
npm install --prefix "$prefix" --no-audit --no-fund opencode-ai@1.19.6
mkdir -p "$prefix/xdg-config/opencode" "$prefix/xdg-data/opencode"
cp "$HOME/.local/share/opencode/auth.json" "$prefix/xdg-data/opencode/auth.json"
chmod 600 "$prefix/xdg-data/opencode/auth.json"
```

Конфиг `$prefix/xdg-config/opencode/opencode.json`:

```json
{
  "$schema": "https://opencode.ai/config.json",
  "model": "vsellm/deepseek/deepseek-v4.1-flash-1017",
  "small_model": "vsellm/deepseek/deepseek-v4.1-flash-1017",
  "provider": {
    "vsellm": {
      "name": "vsellm",
      "npm": "@ai-sdk/openai-compatible",
      "options": { "baseURL": "https://api.vsellm.ru/v1" },
      "models": {
        "deepseek/deepseek-v4.1-flash-1017": {
          "name": "deepseek/deepseek-v4.1-flash-1017"
        },
        "deepseek/deepseek-v4-pro-0813": {
          "name": "deepseek/deepseek-v4-pro-0813"
        }
      }
    }
  }
}
```

Проверка без UI:

```bash
export PATH="$prefix/node_modules/.bin:$HOME/.local/node24/bin:$PATH"
export XDG_CONFIG_HOME="$prefix/xdg-config"
export XDG_DATA_HOME="$prefix/xdg-data"
opencode run --format json "Reply with exactly: OK"
```

`~/.local/share/opencode/auth.json` и `xdg-data/` не коммитятся: там ключ.
