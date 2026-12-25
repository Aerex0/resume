// ATS-friendly single-column resume
#set document(title: "Suyash Ranjan - Resume", author: "Suyash Ranjan")
#set page(paper: "a4", margin: (x: 1.4cm, y: 1.2cm))
#set text(font: "New Computer Modern", size: 10pt, lang: "en", hyphenate: false)
#set par(justify: true, leading: 0.55em, spacing: 0.6em)
#set list(indent: 0.2em, body-indent: 0.5em, spacing: 0.5em, marker: [•])
#show link: it => it

#let section(title) = {
  v(0.5em)
  text(size: 11pt, weight: "bold", upper(title))
  v(-0.55em)
  line(length: 100%, stroke: 0.5pt)
  v(-0.1em)
}

#let entry(title, date, subtitle: none) = {
  v(0.35em)
  grid(
    columns: (1fr, auto),
    text(weight: "bold", title), text(style: "italic", date),
  )
  if subtitle != none {
    v(-0.25em)
    text(style: "italic", size: 9.5pt, subtitle)
  }
  v(-0.15em)
}

// ---------- HEADER ----------
#align(center)[
  #text(size: 18pt, weight: "bold")[Suyash Ranjan] \
  #v(-0.2em)
  +91-7091263781 |
  #link("mailto:suyash.ranjan.work@gmail.com")[suyash.ranjan.work\@gmail.com] |
  #link("mailto:suyash.ranjan.min24@itbhu.ac.in")[suyash.ranjan.min24\@itbhu.ac.in] \
  #link("https://github.com/Aerex0")[github.com/Aerex0] |
  #link("https://www.linkedin.com/in/aerex/")[linkedin.com/in/aerex]
]

// ---------- ACHIEVEMENTS ----------
#section[Achievements & Certifications]
- #grid(columns: (1fr, auto), column-gutter: 1em, [*Ranked 4th* at *Inter-IIT Tech Meet 14.0* (Observe.AI problem statement)], [_Dec 2025_])
- #grid(columns: (1fr, auto), column-gutter: 1em, [*Ranked 3rd* at *Sangyan Hackathon* organised by *NSDL & SEBI*], [])
- #grid(columns: (1fr, auto), column-gutter: 1em, [*Ranked 6th globally and 1st in India* at *SpookyCTF 2025*], [])
- #grid(columns: (1fr, auto), column-gutter: 1em, [*Top 5 in India* at *CSAW CTF 2025* and *qualified for the CSAW Finals*], [])
- #grid(columns: (1fr, auto), column-gutter: 1em, [*Ranked among the top 20 teams on CTFtime* for the 2025 season], [])
- #grid(columns: (1fr, auto), column-gutter: 1em, [*Ranked 3rd* at *DebugIt*], [])
- #grid(columns: (1fr, auto), column-gutter: 1em, [*DeepLearning.AI & Stanford:* Supervised Machine Learning, Advanced Learning Algorithms], [_Feb 2025_])

// ---------- PROJECTS ----------
#section[Projects]

#entry(
  [RECOR RAG: Hierarchical Indexing for Conversational QA | #link("https://github.com/Aerex0/recor-rag")[GitHub]],
  [Dec 2025],
  subtitle: [4th Place Finish at the Inter-IIT Tech Meet 14.0 (Observe.AI)],
)
- Architected a novel *RAG framework* over *20,000+ customer call transcripts*, combining *RAPTOR* hierarchical summarization with *ColBERT* retrieval to resolve *multi-hop queries* across conversation threads.
- Engineered a *custom ReWOO adaptation* as the reasoning backbone, enabling the system to plan retrieval steps before execution, reducing redundant LLM calls and improving answer grounding on conversational data.
- Outperformed all baselines on Task 1 with Answer Relevancy of *0.86* and Contextual Faithfulness of *0.71* vs. HyDE (0.61), IRCoT (0.30) and RAPTOR (0.48); introduced batched RAPTOR summarization achieving a *\~10x build-time reduction (1500s to 130s at 80K tokens)* using vLLM with PagedAttention on L40S GPUs.

#entry(
  [Safesign: Secure Access Layer for AI Agents and Ethereum Wallets | #link("https://github.com/Aerex0/re0")[GitHub]],
  [Nov 2026],
  subtitle: [TypeScript, Pi Agent, MCP, ethers.js, Solidity/Foundry, Railgun, zkAPI, Tor, Bwrap/Seatbelt],
)
- Built a *Pi* agent plugin and local *MCP wallet server* so an LLM can only _propose_ transactions, guarded by *6 defence layers*: a decision model (jev) , *Bwrap and Seatbelt* sandbox, *HMAC-signed spending policy*, URL egress gate, human approval cards and a byte-level *signed-field re-check* before broadcast.
- Designed *privacy-preserving payments*: the key is decrypted for one signature and never reaches the model, RPC traffic goes over *Tor*, *Railgun zk-SNARK* transfers relay via Waku, and a *zkAPI* operator on *Sepolia* serves anonymous pay-per-request LLM calls with *Groth16* proofs, keeping on-chain payments unlinkable to the user.
- Reached *0/27 attack success* in a layer ablation (*5/27* if the user approves everything); recorded *64 end-to-end cases* on real Pi + Anvil (56 pass), covered *12 OWASP prompt-injection types*, wrote *\~800 tests*.

#entry(
  [Transformer Architecture from Scratch | #link("https://github.com/Aerex0/transformers-from-scratch")[GitHub]],
  [May 2026],
  subtitle: [PyTorch implementation of "Attention Is All You Need" (Vaswani et al., 2017)],
)
- Implemented the full *encoder-decoder Transformer* from scratch in *PyTorch*: *multi-head*, *masked* and *cross-attention*, *sinusoidal positional encodings*, *layer normalization* and *point-wise FFNs* with regularization.
- Built an end-to-end training and evaluation pipeline on the *WMT 2014 English-German* dataset with a custom vocabulary builder, batch training, and *cross-entropy loss* with *backpropagation* and weight updates across train, val and test sets, reinforcing a ground-level understanding of gradient flow through attention.

#entry(
  [Incanta: AI Voice Assistant for Linux Desktop | #link("https://github.com/Aerex0/Incanta")[GitHub]],
  [Feb 2026 – Present],
  subtitle: [Python, faster-whisper, Kokoro/ONNX, Sarvam, AT-SPI, MCP, Wayland],
)
- Built a *voice assistant* for Hyprland/Sway/GNOME/KDE/X11: Whisper STT, Silero VAD and Kokoro TTS under a Sarvam LLM, with wake-word/push-to-talk and *LLM-free fast path* for instant commands.
- Controls real apps with no APIs via *AT-SPI accessibility trees*, falling back to *set-of-marks vision grounding* and learned flows; kernel-level input behind a kill switch and *risk-tiered approvals*.
- Built *153 typed tools* with per-turn selection, an *MCP server* for Claude Code/Cursor, and *IncantaBench* — 52 tasks scoring tool choice, arguments, confirmations and latency, plus an offline speed benchmark; *1,600+ tests*.

// ---------- SKILLS ----------

#section[Technical Skills]
*Languages:* Python, Go, JavaScript, TypeScript, Bash, SQL \
*ML, DL & NLP:* PyTorch, TensorFlow, Keras, HuggingFace, LoRA, PEFT, sentence-transformers \
*Data Science:* NumPy, Pandas, Scikit-learn, Matplotlib \
*LLM & Agentic:* LangChain, LangGraph, LlamaIndex, OpenAI API, Anthropic API, vLLM, RAG, MCP, ChromaDB \
*Developer Tools:* Git, GitHub, Docker, Kubernetes, Linux, AWS, Jupyter Notebook \
*Web:* FastAPI, React, TailwindCSS

// ---------- EDUCATION ----------
#section[Education]
#entry(
  [Indian Institute of Technology (BHU), Varanasi],
  [2024 -- 2029],
  subtitle: [Integrated Dual Degree (B.Tech + M.Tech) in Mining Engineering],
)
