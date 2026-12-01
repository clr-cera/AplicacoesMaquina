---
marp: true
theme: default
size: 16:9
paginate: true
footer: 'SCC0233 · Clara Ernesto de Carvalho'
---

<style>
:root {
  --rp-base: #191724;
  --rp-surface: #1f1d2e;
  --rp-overlay: #26233a;
  --rp-muted: #6e6a86;
  --rp-subtle: #908caa;
  --rp-text: #e0def4;
  --rp-love: #ebbcba;
  --rp-gold: #f6c177;
  --rp-rose: #eb6f92;
  --rp-pine: #31748f;
  --rp-foam: #9ccfd8;
  --rp-iris: #c4a7e7;
  --rp-highlight-low: #21202e;
  --rp-highlight-med: #403d52;
  --rp-highlight-high: #524f67;
}

section {
  background: var(--rp-base);
  color: var(--rp-text);
  font-family: "Inter", "Segoe UI", "Helvetica Neue", sans-serif;
  font-size: 27px;
  line-height: 1.32;
  padding: 44px 58px;
}

section.lead {
  justify-content: center;
  text-align: center;
}

section.lead h1 {
  color: var(--rp-foam);
  font-size: 54px;
  line-height: 1.08;
  margin-bottom: 16px;
}

section.lead h3 {
  color: var(--rp-iris);
  font-size: 28px;
  font-weight: 500;
  margin: 0 0 30px;
}

h1 {
  color: var(--rp-foam);
  font-size: 43px;
  line-height: 1.12;
  margin: 0 0 18px;
}

h2 {
  color: var(--rp-iris);
  font-size: 33px;
  margin: 0 0 16px;
}

h3 {
  color: var(--rp-foam);
  font-size: 25px;
  margin: 0 0 8px;
}

strong {
  color: var(--rp-gold);
}

em {
  color: var(--rp-love);
  font-style: normal;
}

a {
  color: var(--rp-foam);
}

code {
  background: var(--rp-overlay);
  color: var(--rp-gold);
  border-radius: 6px;
  padding: 2px 7px;
  font-size: 0.88em;
}

table {
  border-collapse: collapse;
  width: 100%;
  margin: 14px 0 18px;
  font-size: 0.84em;
}

th {
  background: var(--rp-overlay);
  color: var(--rp-iris);
  font-weight: 600;
  padding: 9px 12px;
  border-bottom: 2px solid var(--rp-highlight-high);
  text-align: left;
}

td {
  padding: 8px 12px;
  border-bottom: 1px solid var(--rp-highlight-med);
  color: var(--rp-text);
  background: transparent;
}

tbody tr:nth-child(odd) {
  background: transparent;
  color: var(--rp-text);
  opacity: 1;
}

tbody tr:nth-child(even) {
  background: var(--rp-surface);
  color: var(--rp-text);
  opacity: 1;
}

tbody tr:nth-child(even) td {
  background: var(--rp-surface);
  color: var(--rp-text);
  opacity: 1;
}

ul, ol {
  margin: 0.35em 0 0.35em 1.1em;
}

li {
  margin: 0.18em 0;
}

img {
  display: block;
  margin: 8px auto 0;
  border-radius: 10px;
}

section::after {
  color: var(--rp-muted);
  font-size: 0.65em;
}

footer {
  color: var(--rp-muted);
  font-size: 0.58em;
}

.columns {
  display: flex;
  gap: 24px;
  align-items: stretch;
  margin-top: 10px;
}

.card {
  background: var(--rp-surface);
  border: 1px solid var(--rp-highlight-med);
  border-radius: 14px;
  padding: 16px 20px;
  flex: 1;
}

.card h3 {
  margin-top: 0;
}

.small {
  color: var(--rp-subtle);
  font-size: 0.72em;
}

.accent {
  color: var(--rp-foam);
}

.gold {
  color: var(--rp-gold);
}

.rose {
  color: var(--rp-rose);
}

.center {
  text-align: center;
}

.badge {
  display: inline-block;
  background: var(--rp-overlay);
  color: var(--rp-foam);
  border: 1px solid var(--rp-highlight-high);
  border-radius: 999px;
  padding: 3px 12px;
  font-size: 0.62em;
  margin: 2px 4px 2px 0;
}
</style>

<!-- _class: lead -->
<!-- _paginate: false -->

# Detecção temporal de patrocínios em vídeos

### Áudio, transcrição e imagem com backbones congelados

**Clara Ernesto de Carvalho**

SCC0233 · Aplicações de Aprendizado de Máquina e Mineração de Dados

2 de dezembro de 2026

---

## Problema & tarefa

- Anúncios e patrocínios ocupam uma fração relevante do tempo dos vídeos.
- Segmentar manualmente **não escala** e é economicamente inviável.
- **Tarefa:** dado um vídeo, retornar os intervalos `(início, fim)` de cada bloco publicitário.

<div class="columns">
<div class="card">
<h3>Por que importa?</h3>
<ul>
<li>Salto automático de anúncios</li>
<li>Medição de audiência</li>
</ul>
</div>
<div class="card">
<h3>Escopo</h3>
<p><strong>Anúncio</strong> = segmento da categoria <code>sponsor</code> do SponsorBlock: patrocínio dentro do conteúdo.</p>
<p class="small">Não são anúncios da plataforma.</p>
</div>
</div>

---

## Dados: SponsorBlock

<div class="columns">
<div>
<table>
<tr><th>Recorte</th><th>Valor</th></tr>
<tr><td>Vídeos</td><td><strong>120</strong></td></tr>
<tr><td>Canais</td><td>101</td></tr>
<tr><td>Horas</td><td>33,48</td></tr>
<tr><td>Patrocínio</td><td><strong>6,29%</strong></td></tr>
<tr><td>Segmentos</td><td>133</td></tr>
</table>
</div>
<div class="card">
<h3>Construção</h3>
<p>Dump CSV oficial indisponível → API pública com <strong>prefixos SHA-256</strong> determinísticos.</p>
<p><span class="badge">sponsor</span><span class="badge">votos ≥ 5</span><span class="badge">5–30 min</span></p>
<p><strong>Teste externo:</strong> 18 vídeos / 15 canais.</p>
<p><strong>5 folds</strong> por canal no restante (80–83 treino / 19–22 validação).</p>
<p class="small">76 vídeos em inglês e 44 traduzidos para inglês com Whisper small.</p>
</div>
</div>

---

## Três representações congeladas

<div class="columns">
<div class="card">
<h3>A · Áudio</h3>
<p>log-mel/MFCC (368)</p>
<p>+ Whisper encoder (768)</p>
<p class="small">1.136 → 128</p>
</div>
<div class="card">
<h3>T · Transcrição</h3>
<p>CLIP textual (512)</p>
<p>transcrições em inglês</p>
<p class="small">512 → 128</p>
</div>
<div class="card">
<h3>V · Imagem</h3>
<p>CLIP visual (512)</p>
<p>frame central · 1 fps</p>
<p class="small">512 → 128</p>
</div>
</div>

<p class="center" style="margin-top:18px"><strong>Concatenação → BiGRU 2×128 → probabilidade por janela → decodificação</strong></p>
<p class="center small">Janelas de 2 s com passo de 1 s · backbones CLIP/Whisper congelados · treinam-se apenas projeções e cabeça</p>

---

## Protocolo experimental

- **20 modelos:** A, T, V, A+T+V em **5 folds por canal**.
- **Teste externo fixo:** 18 vídeos não usados em treino.
- **Treino:** BCE ponderada (`pos_weight = 10`), early stopping na validação de cada fold.
- **Decodificação:** otimizado na validação de cada fold.
- **Métricas:** média ± desvio sobre 5 folds; F1/AP por janela; F1 de segmento (IoU ≥ 0,5); erro de fronteira.
- **Referência aleatória:** F1 de janela ≈ 0,06–0,12; AP ≈ 0,063.

---

## Resultados no teste externo

<table style="font-size:0.76em">
<tr><th>Modelo</th><th>F1 janela</th><th>AP</th><th>F1 segmento</th><th>MAE fronteira</th></tr>
<tr><td>A</td><td>0,566 ± 0,040</td><td>0,623 ± 0,064</td><td>0,488 ± 0,048</td><td><strong>5,19 ± 1,80 s</strong></td></tr>
<tr><td>T</td><td>0,644 ± 0,062</td><td>0,759 ± 0,019</td><td>0,478 ± 0,108</td><td>9,36 ± 1,21 s</td></tr>
<tr><td>V</td><td>0,517 ± 0,045</td><td>0,561 ± 0,053</td><td>0,403 ± 0,060</td><td>7,30 ± 1,70 s</td></tr>
<tr><td><strong>A+T+V</strong></td><td><strong>0,694 ± 0,087</strong></td><td><strong>0,836 ± 0,021</strong></td><td><strong>0,645 ± 0,120</strong></td><td>6,78 ± 1,49 s</td></tr>
</table>

- **A+T+V**: melhor F1 de janela, AP e F1 de segmento.
- **A**: menor erro de fronteira; **T**: segundo em janela/AP.

---

## Baselines adicionais

<table style="font-size:1.0em">
<tr><th>Método</th><th>F1 janela</th><th>AP</th><th>F1 segmento</th><th>MAE fronteira</th></tr>
<tr><td>Palavras-chave</td><td>0,359</td><td>0,169</td><td>0,171</td><td>26,14 s</td></tr>
<tr><td>LogReg (janela)</td><td>0,268 ± 0,010</td><td>0,358 ± 0,020</td><td>0,188 ± 0,033</td><td>11,85 ± 2,63 s</td></tr>
<tr><td><strong>A+T+V</strong></td><td><strong>0,694 ± 0,087</strong></td><td><strong>0,836 ± 0,021</strong></td><td><strong>0,645 ± 0,120</strong></td><td><strong>6,78 ± 1,49 s</strong></td></tr>
</table>

---

## Ablações (A+T+V, fold 1)

<div class="columns">
<div>
<h3>Suavização</h3>
<p>sem suavização: 0,654</p>
<p><strong>ma7 (média móvel ±3): 0,720</strong></p>

<h3>IoU para match</h3>
<p>0,3: 0,760 · 0,5: 0,720 · 0,7: 0,520</p>
</div>
<div>
<h3>F1 de segmento</h3>
<p>Inglês: <strong>0,769</strong></p>
<p>Não inglês: <strong>0,545</strong></p>
<p class="small">A tradução do Whisper small viabiliza T multilíngue, mas ainda não alcança a mesma performance.</p>
</div>
</div>

---

## Análise de erros

<div class="columns">
<div style="flex:1.55; align-self:center">
<img src="../outputs/figures/evaluation_timelines.png" width="640">
</div>
<div style="flex:1; font-size:23px">
<ul>
<li>Melhores vídeos: <strong>F1 = 1,0</strong>; piores: <strong>F1 = 0,0</strong>.</li>
<li>Erros se concentram em <strong>fronteiras</strong> e anúncios curtos.</li>
<li>Fronteiras: MAE <strong>6,78 ± 1,49 s</strong> (A+T+V, média 5 folds).</li>
</ul>
</div>
</div>

---

## Limitações e próximos passos

<div class="columns">
<div class="card">
<h3>Limitações</h3>
<ul>
<li>Teste pequeno (18 vídeos)</li>
<li>CLIP foi treinado majoritariamente em inglês</li>
<li>Modelos small devido a recursos computacionais</li>
</ul>
</div>
<div class="card">
<h3>Próximos passos</h3>
<ul>
<li>Utilizar mais vídeos</li>
<li>Encoder multilíngue de frases</li>
<li>Utilizar versões com mais parâmetros dos modelos citados</li>
</ul>
</div>
</div>

---

## Conclusão

- É possível detectar patrocínios com **features congeladas + cabeça temporal leve**.
- **A+T+V** é melhor em janela, AP e F1 de segmento; **A** tem a menor fronteira; **T** é segundo em janela/AP; **V** é o mais fraco.
- Baselines de palavras-chave e LogReg ficaram bem abaixo (F1 de segmento 0,171 e 0,188).
- Tradução viabiliza T multilíngue, mas não mantém performance.

<div class="center" style="margin-top:30px">
<h2>Obrigada!</h2>
</div>
