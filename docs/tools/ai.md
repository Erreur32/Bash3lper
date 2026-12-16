# AI (LLM)

[← Back to index](INDEX.md)

## llmfit

> Which LLMs fit this machine? Scores models vs CPU/RAM/GPU/VRAM

- **Status:** ❌ not installed (`curl -fsSL https://raw.githubusercontent.com/AlexsJones/llmfit/main/install.sh | sh`)
- **Requires:** `llmfit`
- **Tags:** ai,llm,gpu,vram,ollama,models,hardware
- **Plugin:** `tools.d/18-ai/10-llmfit.sh`

**Documentation**

>   llmfit (https://github.com/AlexsJones/llmfit) detects CPU, RAM, GPU/VRAM
>   and accelerator (CUDA, ROCm, OneAPI, Apple Silicon), then ranks LLMs by
>   fit, speed, quality and context so you know which models run well here.
>   It also sees local runtimes (Ollama, llama.cpp, LM Studio, Docker Model
>   Runner). Single static binary, no runtime dependency, no root needed.
>   Menu: [t] TUI (default), [f] fit table, [r] recommendations,
>   [i] one model, [d] hardware report. TUI keys: / filter, h help, Esc back.

**Examples**

```bash
  llmfit                          # interactive TUI
  llmfit fit                      # classic table of runnable models
  llmfit fit --show-incompatible  # include models that won't fit
  llmfit recommend --use-case coding
  llmfit recommend --json         # for scripts
  llmfit info "qwen3-8b"          # fit analysis for one model
  llmfit doctor                   # hardware report
```

---

