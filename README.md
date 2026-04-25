# Bot Setup Guide (Windows)

This folder contains a simple “one-click” setup and run process for your bot.

## What you need

- **Windows 10 or 11**
- **Python 3** installed
  - During Python install, make sure **“Add Python to PATH”** is checked.

## Step 1) Install the bot (one time)

1. Open this folder.
2. Double-click **`setup.bat`**
3. Wait until it says **“Setup complete”**.

This creates a folder called **`venv`** (the bot’s private Python environment) and installs the needed libraries from **`requirements.txt`**.

## Step 2) Run the bot

1. Double-click **`run_bot.bat`**

That’s it.

## If the bot does not start

- **Virtual environment missing**: run **`setup.bat`** again.
- **Main script name is different**:
  - `run_bot.bat` is set to run **`main.py`**
  - If your script is named differently (example `bot.py`), open `run_bot.bat` and change:
    - `set "MAIN_SCRIPT=main.py"` to `set "MAIN_SCRIPT=bot.py"`

## Playwright note (only if your bot uses browser automation)

Some Playwright bots also require installing browser files once.

After running `setup.bat`, you can do this (optional):

1. Double-click **`setup.bat`** (so everything is installed)
2. Then open Command Prompt in this folder and run:

```bat
venv\Scripts\python -m playwright install
```

## Packaging into a single EXE (optional, for you or a developer)

If you want a single `.exe`, install PyInstaller and build it.

Example:

```bat
venv\Scripts\pip install pyinstaller
venv\Scripts\pyinstaller --onefile --clean --name "Bot" main.py
```

