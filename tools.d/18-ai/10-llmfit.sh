#!/usr/bin/env bash
# title:    llmfit
# desc:     Which LLMs fit this machine? Scores models vs CPU/RAM/GPU/VRAM
# requires: llmfit
# install:  curl -fsSL https://raw.githubusercontent.com/AlexsJones/llmfit/main/install.sh | sh
# cmd:      llmfit
# tags:     ai,llm,gpu,vram,ollama,models,hardware
# best:     yes
# doc: |
#   llmfit (https://github.com/AlexsJones/llmfit) detects CPU, RAM, GPU/VRAM
#   and accelerator (CUDA, ROCm, OneAPI, Apple Silicon), then ranks LLMs by
#   fit, speed, quality and context so you know which models run well here.
#   It also sees local runtimes (Ollama, llama.cpp, LM Studio, Docker Model
#   Runner). Single static binary, no runtime dependency, no root needed.
#   Menu: [t] TUI (default), [f] fit table, [r] recommendations,
#   [i] one model, [d] hardware report. TUI keys: / filter, h help, Esc back.
# examples:
#   llmfit                          # interactive TUI
#   llmfit fit                      # classic table of runnable models
#   llmfit fit --show-incompatible  # include models that won't fit
#   llmfit recommend --use-case coding
#   llmfit recommend --json         # for scripts
#   llmfit info "qwen3-8b"          # fit analysis for one model
#   llmfit doctor                   # hardware report

run() {
    local choice model
    echo -e "  ${BOLD}llmfit${NOC}  ${DIM}which LLMs fit this machine${NOC}"
    echo
    echo -e "   ${YELLOW}[t]${NOC} interactive TUI (default)"
    echo -e "   ${YELLOW}[f]${NOC} fit table (runnable models)"
    echo -e "   ${YELLOW}[r]${NOC} recommendations"
    echo -e "   ${YELLOW}[c]${NOC} recommendations for coding"
    echo -e "   ${YELLOW}[i]${NOC} analyse one model"
    echo -e "   ${YELLOW}[d]${NOC} hardware report (doctor)"
    echo
    printf '  Choice [t]: '
    read -r choice
    case "${choice:-t}" in
        t|T) llmfit ;;
        f|F) run_traced "llmfit fit" ;;
        r|R) run_traced "llmfit recommend" ;;
        c|C) run_traced "llmfit recommend --use-case coding" ;;
        i|I)
            printf '  Model name (eg qwen3-8b): '
            read -r model
            [ -z "$model" ] && { echo "  no model given."; return 1; }
            run_traced "llmfit info ${model@Q}"
            ;;
        d|D) run_traced "llmfit doctor" ;;
        *)   echo "  unknown choice: $choice"; return 1 ;;
    esac
}
