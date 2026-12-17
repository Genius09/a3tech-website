# A3 Desktop Personal AI — English Guide

Your own AI assistant on your Windows PC — free, private, and offline after setup.

This guide shows you, step by step, how to install and use the A3 Desktop Personal AI package on a Windows computer with **16 GB RAM**. No monthly fee. After the first download, it works **without internet**, and your chats stay **on your own PC**.

> First-time setup has 4 steps. After that, you only need Step 4 each time.

## What is it?

A3 Desktop Personal AI runs a local AI model (through the free **Ollama** app) directly on your computer and opens a simple chat page in your browser. You can ask questions in Myanmar or English, draft messages and posts, and get help with everyday shop work — without sending your data to an online AI service.

## Why use a local AI?

- **Free to use** — no subscription and no monthly fee.
- **Private** — chats stay on your PC. The local server only opens on **127.0.0.1** (your own computer).
- **Offline** — internet is needed only for the first install and model download.
- **Always available** — no account, no login, and no waiting for an online service.

## Before you start — what you need

| Item | Requirement |
|---|---|
| Computer | Windows PC (this package is made for Windows) |
| Memory (RAM) | **16 GB recommended** for the best model in this guide |
| Free disk space | About **7 GB** free (Ollama + AI model) |
| Internet | Needed the **first time only** — to install Ollama and download the model (about 4.7 GB) |
| Package files | The **A3-Desktop-Personal-AI-Windows-16GB.zip** file |

## Step-by-step setup (first time only)

### Step 1 — Unzip the package
Right-click **A3-Desktop-Personal-AI-Windows-16GB.zip** and choose **Extract All**. Keep the extracted folder somewhere easy to find, for example on your **Desktop**. Do not run the files from inside the zip.

### Step 2 — Install Ollama
Open the folder and double-click **1-Install-Ollama.bat**.

- Ollama installs automatically (using Windows **winget**). Wait until it finishes.
- If winget is not available, the official Ollama download page opens instead. Download **OllamaSetup.exe** and install it normally.
- If Ollama is already installed, the window simply tells you so — close it and continue.

### Step 3 — Download the AI model
Double-click **2-Download-Model.bat**, type a number, and press **Enter**:

| Choice | Model | Download size | Best for |
|---|---|---|---|
| **1** (recommended) | qwen2.5:7b | About 4.7 GB | 16 GB RAM — best balance of quality and speed |
| 2 | qwen2.5:3b | About 1.9 GB | Faster answers on slower PCs |
| 3 | llama3.1:8b | About 4.9 GB | Stronger English |

Keep the internet on and do not close the window while downloading. At the end, a short test answer appears — that means the model is ready.

### Step 4 — Start your AI
Double-click **START-A3-AI.bat**. Your browser opens at **http://127.0.0.1:8765/**.

- When you see the green **"Ollama is working"** message at the top, you can start chatting in Myanmar or English.
- Use the big quick-question buttons, or type your own question and press send.
- **Keep the black window open** while you use the AI. Closing it stops the AI.

> Next time, skip Steps 1–3. Just double-click START-A3-AI.bat.

## Things you can ask

- "What services does AAA offer?" — shop services and contact details.
- "IC Finder price" — packages, promotion prices, and trial details.
- "Write a Facebook post about IC Finder." — draft advertising text.
- "English practice" — one short sentence at a time, with meaning.
- General questions, message drafting, explanations, and simple calculations.

## Good to know (honest limits)

- **Speed:** without a graphics card (GPU), the AI answers using the CPU, so each reply can take a few seconds. For faster replies, use the smaller **qwen2.5:3b** model (choice 2).
- **Myanmar language:** local models can make small Myanmar wording mistakes. Always check prices and IC details yourself before sending them to a customer.
- **Not included:** the Desktop AI cannot post to Facebook, update your apps, or check live online prices. For those tasks, ask Muse for help.
- **Privacy:** your chats are processed on your PC and are not sent to an online AI service.

## Troubleshooting

| Problem | What to do |
|---|---|
| "Ollama not found" | Run **1-Install-Ollama.bat** first. If Ollama is installed, open the Ollama app from the taskbar, then press the check/refresh button in the chat page. |
| "Model not found" | Run **2-Download-Model.bat** again and choose **1**. |
| Answers are very slow | Switch to **qwen2.5:3b** (choice 2) and close other heavy apps. |
| Port 8765 is busy | Close the earlier black A3 AI window, then run **START-A3-AI.bat** again. |
| No answer comes back | The model download may not be finished. Open Command Prompt and type **ollama list** to check the model is there. |
| Browser did not open | Open your browser yourself and go to **http://127.0.0.1:8765/** while the black window is open. |

## Files in the package

| File | Purpose |
|---|---|
| 1-Install-Ollama.bat | Step 2 — installs Ollama |
| 2-Download-Model.bat | Step 3 — downloads the AI model you choose |
| START-A3-AI.bat | Step 4 — starts the AI every day |
| index.html / server.ps1 | Chat page and local server — please do not delete these |

---

**Questions? Contact A3Tech — Call / Telegram / Viber: 09669292623**
**Website: https://genius09.github.io/a3tech-website/**

You are welcome to share this guide with others who want their own free, private AI on their PC. Setup was prepared for a Windows PC with 16 GB RAM; if anything does not work on your computer, take a screenshot of the message you see and send it to A3Tech for help.
