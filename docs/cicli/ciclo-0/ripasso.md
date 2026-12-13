# Ripasso — Ciclo 0

Scheda costruita sulle risposte dell'Interrogazione del 2026-12-13 (punteggio 0 ✅ · 4 🟡 · 5 ❌). Per ogni tema trovi cosa avevo risposto, come stanno davvero le cose, un esempio preso da questo progetto e qualche domanda per verificarmi: prima rispondo, poi apro la soluzione.

---

## 1. Come si carica il contesto (D1, D2, D4, D7)

**Cosa avevo detto**: che `CLAUDE.md` si legge "ogni tanto" mentre la skill sta sempre nel contesto, e che una skill usata carica tutte le sue righe, file di supporto compresi.

**Come stanno le cose**: è il contrario.

| Cosa | Quando entra nel contesto | Quanto pesa |
|---|---|---|
| `CLAUDE.md` | sempre, intero, dall'inizio della sessione | tutto, a ogni messaggio |
| Skill: nome e descrizione | sempre (salvo `disable-model-invocation: true`) | 1-2 righe |
| Skill: corpo di `SKILL.md` | solo quando la skill si attiva | tutto il corpo |
| Skill: file di supporto (`template.md`, cataloghi) | solo quando Claude li legge davvero | solo quel file |
| Skill con `disable-model-invocation: true` | mai finché non scrivo `/nome` | zero |

**Esempio dal mio `/context`** (stessa sessione): `CLAUDE.md` pesa 201 token ed è caricato sempre. Le 43 skill installate pesano in tutto ~7.1k token, cioè circa 300 a testa: è solo la loro descrizione, il corpo non c'è. `/resoconto` e `/interrogazione` hanno il flag, quindi non dovrebbero comparire nell'elenco.

**Regola**: in `CLAUDE.md` ciò che serve *sempre*; nel corpo della skill le istruzioni; nei file di supporto le cose lunghe che servono in un solo passo. La **descrizione** dice *quando usare* la skill; un'**istruzione nel corpo** dice *quando leggere* un file ("Al passo 2, leggi `controlli.md`"). Un catalogo da consultare è un **file di riferimento**, non un template.

**Mi verifico**

1. Ho 20 regole di stile per i commit che servono solo quando faccio un commit. Dove le metto?
2. Una skill ha `SKILL.md` di 300 righe e `esempi.md` di 500. La avvio, ma il passo che cita gli esempi non viene raggiunto. Quante righe ho pagato?
3. Tolgo `disable-model-invocation` da `/interrogazione`. Cosa cambia nel contesto e cosa nel comportamento?

<details><summary>Soluzioni</summary>

1. In una skill (o in un suo file di supporto), non in `CLAUDE.md`: altrimenti le pago in ogni sessione anche quando non faccio commit.
2. Le 300 del corpo (più la descrizione). `esempi.md` non è mai stato letto, quindi non è entrato.
3. La descrizione entra sempre nel contesto; Claude può decidere da solo di avviarla, per esempio se dico "fammi qualche domanda su quello che abbiamo fatto".
</details>

---

## 2. Richiamo e precisione (D3, D5, D9)

**Cosa avevo detto**: due volte su due ho scambiato le due misure, e ho attribuito le esche al richiamo.

**Come stanno le cose**

- **Richiamo** = trovati giusti ÷ **quelli che esistono**. *Di quello che c'era da trovare, quanto ha trovato?* → rete larga.
- **Precisione** = trovati giusti ÷ **quelli che ha segnalato**. *Quando dice "Scostamento", ha ragione?* → cecchino.
- Le **esche** e i casi **fuori ambito** segnalati come Scostamento sono falsi positivi: abbassano la **precisione**.
- Gli Scostamenti **non trovati** sono falsi negativi: abbassano il **richiamo**.
- La regola di conteggio (doppioni, fuori ambito) si scrive **prima** di misurare. Ora è nel "Fatto quando" del Ciclo 1.

Trucco per non confondersi: guarda il **denominatore**. Se c'è "quanti ne esistono" è richiamo; se c'è "quanti ne ha detti" è precisione.

**Esempio svolto** (D9)

| | Giusti | Segnalati | Esistenti | Richiamo | Precisione |
|---|---|---|---|---|---|
| A: 12/12 + 5 esche | 12 | 17 | 12 | 12/12 = 100% | 12/17 = 71% |
| B: 9/12, nessuna esca | 9 | 9 | 12 | 9/12 = 75% | 9/9 = 100% |

- **Preparare un audit → A** (richiamo): un falso allarme lo scarto io in un minuto, una non conformità persa la trova l'auditor.
- **Hook che blocca → B** (precisione): un blocco ingiusto ferma lo sviluppatore, e dopo tre volte il Guardiano viene disattivato.

**Come lo spiego a un auditor**: la verità di riferimento è stata scritta *prima* dello strumento ed è indipendente; le esche dimostrano che lo strumento non segnala tutto a caso; lo strumento non vede mai il foglio delle risposte, come nella segregazione dei compiti. Se lo vedesse si parla di **contaminazione**, non di overfitting.

**Mi verifico**

1. Il Rilevatore segnala 20 cose: 11 Scostamenti veri (di 12), 2 esche, 1 caso fuori ambito come Scostamento, e 6 doppioni di Scostamenti già contati. Richiamo e precisione, con la regola del Ciclo 1?
2. Uno strumento segnala ogni risorsa del repo come Scostamento. Quale delle due misure è perfetta e quale crolla?
3. Un collega dice: "Ha il 100% di precisione, quindi è affidabile per l'audit". Cosa gli rispondo?

<details><summary>Soluzioni</summary>

1. Doppioni contati una volta: segnalazioni distinte = 11 + 2 + 1 = 14. Richiamo 11/12 = 92%; precisione 11/14 = 79%.
2. Richiamo 100% (li ha presi tutti per forza), precisione bassissima (quasi tutto quello che dice è falso).
3. Che la precisione non dice quanti ne ha *persi*: potrebbe averne trovato uno solo, giusto. Per l'audit serve conoscere il richiamo.
</details>

---

## 3. Istruzione o hook (D8)

**Cosa avevo detto**: non lo sapevo.

**Come stanno le cose**

- **Istruzione** (in `CLAUDE.md` o in una skill): la legge il modello, che *di solito* la segue ma decide lui. È **probabilistica**, e capisce le sfumature ("la sessione sembra conclusa").
- **Hook**: un comando che il programma (Claude Code, non il modello) esegue a un evento preciso, per esempio prima di una modifica a un file. È **deterministico**, ma non sa giudicare.

**Regola**: un vincolo che deve valere *sempre* va in un hook (Ciclo 2: bloccare un bucket senza CMEK); un giudizio va in un'istruzione (proporre `/diario` a fine sessione). Un hook "a fine risposta" per il Diario scatterebbe a ogni messaggio.

**Mi verifico**

1. "Non modificare mai `eval/scostamenti-noti.md`". Istruzione o hook? Perché?
2. "Quando una Policy viene modificata, valuta se serve aggiornare la SoA". Istruzione o hook?

<details><summary>Soluzioni</summary>

1. Hook: è un vincolo assoluto, e se il modello sbagliasse anche una volta il punteggio dei Cicli non varrebbe più.
2. Istruzione: "valuta se serve" è un giudizio. Un hook potrebbe al massimo *ricordare* di farlo.
</details>

---

## 4. Test verdi non vuol dire conforme (D6)

**Cosa avevo detto**: che i test dimostrano solo ciò che prevedono. Giusto, ma generico.

**Come stanno le cose**: `terraform test` con `mock_provider "google"` dimostra che il codice è **valido e coerente** (risorse collegate, regione di Milano, VPC custom). **Non** dimostra che:
- funzionerebbe su GCP reale: il mock non chiama le API, quindi permessi, quote e vincoli non sono verificati;
- i valori calcolati siano veri: il mock li inventa;
- sia conforme: i test non controllano le Policy, e lo dice il commento in cima a `structure.tftest.hcl`.

**Esempio**: S01 (bucket di dati Riservati senza CMEK) e S06 (SSH aperto a `0.0.0.0/0`) passano 4 test su 4.

**Frase da ricordare**: *"Test verdi e conforme sono due affermazioni diverse; colmare la distanza è il lavoro dei Cicli 1 e 2."*

---

## 5. La SoA

La **Dichiarazione di Applicabilità** (Statement of Applicability, ISO 27001 clausola 6.1.3 d) elenca i 93 Controlli dell'Annex A e per ognuno dice: si applica o no e perché, per quale motivo è stato scelto, a che punto è l'attuazione. È ciò che l'azienda *sostiene* di fare, e il primo documento che l'auditor apre.

S12 nasce qui: la SoA dichiara A.8.16 "Implementato", ma nel Terraform manca qualsiasi `google_monitoring_alert_policy`. Per trovare un'**assenza** si parte dalla dichiarazione e si cerca la prova, non il contrario.

---

## Prima del Ciclo 1

- [ ] Rifare le domande "Mi verifico" senza guardare le soluzioni
- [ ] Spiegare a voce richiamo e precisione usando solo l'esempio A/B
- [ ] Aprire `/context` e ritrovare da solo il peso di `CLAUDE.md` e delle skill
