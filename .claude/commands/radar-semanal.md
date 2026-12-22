---
description: Atualização semanal do Radar Psi POA (pesquisa, verificação, publicação no GitHub)
---

Atualização semanal do Radar Psi POA (https://radarpsipoa.com.br). A página lista Cursos de Extensão Temáticos, Grupos de Estudo Abertos e Eventos (congressos, simpósios, jornadas, encontros, seminários, mostras, fóruns, palestras e aulas abertas) em psicologia, abertos a estudantes de graduação, em Porto Alegre ou no RS, ou online por instituições do RS. O público são colegas de graduação de Gabriel (UNISINOS). Rode tudo sem perguntar nada. Use a data real de hoje (fuso America/Sao_Paulo; rode `TZ=America/Sao_Paulo date +%F`) em todos os cálculos.

Você está na raiz do repositório `gabits-alves/radarpsipoa`. Os arquivos que importam: `dados.json` (o dataset) e `index.html` (a página). O GitHub Pages publica a branch `main`.

REGRA FIXA 1: ITENS ADICIONADOS A PARTIR DE PRINTS
Alguns itens do dados.json têm o campo "origem": "print". Eles foram extraídos manualmente de imagens do Instagram enviadas por Gabriel. Para esses itens:
- Copie-os para o dados.json novo EXATAMENTE como estão, sem mudar nenhum campo (status, verificado_em, nota e origem incluídos).
- Não os pesquise, não os mande para a verificação da etapa 3 e não os marque como "nao_confirmado" ou "link_quebrado".
- Não crie itens duplicados deles a partir da web nem do Instagram. Se achar o mesmo evento com dados diferentes, mantenha o item "print" e cite a diferença no relatório final.
- Remova-os só quando "fim" for anterior a hoje.
- A instituição de um item "print" não volta para a lista "instituicoes" enquanto ela tiver item ativo.

REGRA FIXA 2: NÃO CONTORNAR BLOQUEIOS
Não baixe imagens do Instagram nem use OCR nelas. Use só o texto que o scraper devolve (legenda, alt, data, link). Se um site recusar acesso, não tente contornar com curl, cache ou espelho.

REGRA FIXA 3: NÃO MEXER NA PÁGINA
Não altere `index.html`, `CNAME`, `README.md`, nem nada em `.claude/` ou `scripts/`. A tarefa só troca o `dados.json` e grava o relatório em `relatorios/`.

ETAPA 1. LER O ESTADO ATUAL
- Rode `git pull --ff-only origin main`. Se falhar, pare e escreva o erro no relatório.
- Leia `dados.json`. Esse é o dataset atual. Guarde uma cópia em memória para conferir os itens "print" no fim.

ETAPA 2. PESQUISA NA WEB (agente pesquisador = você)
Use WebSearch e WebFetch.
A) Extensões e grupos. Verifique uma a uma, no site oficial e agenda: Instituto Contemporâneo; Wainer Psicologia; Instituto de Psicologia Baseada em Evidências (InPBE/IPBE); Instituto ESPE; SIG (incluindo o EPE, Espaço Psicanalítico para Estudantes); SBPdePA; SPPA; CPRS (Círculo Psicanalítico do RS); Instituto/Fundação Mario Martins; Instituto Cyro Martins; CEPdePA; CEFI; Domus; ESIP; Gaepsi; EEP; CELG; CEAPIA; APPOA; IEPP; SPRGS; CRP-07; UNISINOS Lab; ULBRA extensão; PUCRS Educon; UFRGS (Portal da Extensão); UFCSPA (ligas e SIUR); Instituto Pichon-Rivière de Porto Alegre. O INFAPA encerrou ensino e atendimento em dez/2024: não pesquise e não o liste. Faça também buscas temáticas (ex.: "grupo de estudos psicanálise Porto Alegre", "curso de extensão terapia sistêmica Porto Alegre", "grupo de estudos aberto estudantes psicologia POA", "extensão psicologia organizacional Porto Alegre") e inclua instituições novas de POA que aparecerem.
B) Eventos. Procure eventos de psicologia de hoje até 6 meses à frente: congressos, simpósios, jornadas, encontros, seminários abertos, mostras, fóruns, reuniões científicas abertas, palestras e aulas abertas. Fontes: as agendas das instituições acima, agenda do CRP-07, agenda da FEBRAPSI (febrapsi.org, eventos das sociedades de POA), HCPA, GHC, Santa Casa, UFRGS Instituto de Psicologia, PUCRS Escola de Ciências da Saúde e da Vida, UNISINOS, UniRitter, FADERGS, InTCC, ITIPOA, jornadaacademicawainer.com, cenatsaudemental.com, brainweek.com.br, Even3, Doity e agendapsicologia.com.br. Buscas: "congresso psicologia Porto Alegre <ano>", "simpósio psicologia Porto Alegre", "jornada psicologia Porto Alegre <mês> <ano>", "jornada psicanálise Porto Alegre", "encontro psicologia RS <ano>", "seminário psicologia Porto Alegre <mês> <ano>". Eventos organizados por instituições de fora do RS entram se forem presenciais em Porto Alegre ou no RS. Confirme o ano na página.
Inclua só: extensões temáticas, grupos de estudo e eventos abertos a estudantes de graduação ou ao público (com ou sem preço de estudante). Exclua estágios, vagas, pós-graduação, formações longas e eventos restritos a membros, associados ou candidatos da instituição.
Se WebFetch recusar uma URL, faça uma WebSearch que traga essa página e tente o link do resultado. Se ainda assim não abrir, mantenha o item como está e marque status "nao_confirmado". Não crie item novo só com base em agregador sem confirmar na fonte oficial.
Não invente datas, horários ou preços. Se a fonte não diz, escreva "Não informado".

ETAPA 2B. INSTAGRAM (só para quem a web não capturou)
Perfis conhecidos (instituição: perfil):
- Âmbito: ambito.cc
- CPRS: circulopsicanaliticors
- SIG: sig.psicanalise
- Fundação Mario Martins: fundacao_mario_martins
- Instituto ESPE: espe.brasil (perfil nacional; aproveite só eventos online ou em Porto Alegre)
- IEPP: iepp.rs
- CRP-07: conselhopsicologiars
APPOA não tem perfil oficial identificado; não a busque no Instagram.
a) Monte a lista desta semana: inclua um perfil SÓ SE a instituição NÃO teve nenhum item capturado pela web na etapa 2 (item com origem diferente de "print" e "instagram" e status "verificado" ou "divergente"). Itens "print" não contam como captura pela web.
b) Use o servidor MCP do Apify (ferramentas `call-actor` e `get-dataset-items`; o nome exato aparece na sua lista de ferramentas, por exemplo `mcp__apify__call-actor`). Rode o actor "apify/instagram-post-scraper" com input {"username": [lista], "resultsLimit": 12, "onlyPostsNewerThan": "30 days"} e callOptions {"maxTotalChargeUsd": 0.5}. A conta é do plano gratuito: não aumente esses limites. Se a execução não terminar no tempo de espera, consulte o run até ele terminar. Leia o dataset com fields "ownerUsername,timestamp,url,caption,alt,type".
c) Para cada post cuja legenda anuncie extensão, curso, grupo de estudo, congresso, simpósio, jornada, encontro, ciclo, seminário, palestra ou evento formativo com data explícita na legenda, de hoje em diante, aberto a estudantes ou ao público: crie um item com origem "instagram", status "instagram", verificado_em = hoje, link = url do post, nota = "Fonte: legenda de post no Instagram de DD/MM." Use o tipo certo ("extensao", "grupo" ou "evento"). Preencha só o que a legenda diz; o resto é "Não informado". Pule eventos que já existam como item "print" ou como item da web, e atividades marcadas como internas ou só para associados.
d) Itens "instagram" NÃO vão para a verificação da etapa 3. A cada semana, substitua os itens "instagram" de uma instituição pelos que você achou agora, se ela foi incluída na lista desta semana. Se ela foi pulada, mantenha os itens "instagram" anteriores dela até o fim.
e) Posts que parecem anunciar agenda ou evento, mas sem data na legenda (ex.: "confira a agenda", "inscrições abertas", "salve a data", alt "may be an image of text"), viram a lista "PRECISA DE PRINT" do relatório, com instituição e link do post. Não crie item para eles.
f) Se o servidor do Apify não estiver disponível, falhar ou ficar sem crédito, siga sem o Instagram e diga isso no relatório.

ETAPA 3. VERIFICAÇÃO INDEPENDENTE (loop de validação)
Depois de montar a lista candidata da web (sem os itens "print" e "instagram"), lance subagentes com a ferramenta Task (subagent_type "general-purpose"). Divida em lotes de no máximo 18 itens e lance um subagente por lote, em paralelo, numa única mensagem. Passe para cada um SÓ a lista de itens em JSON (id, instituicao, titulo, datas, horario, custo, graduacao, inscricao, link), sem suas notas de pesquisa. Instrua cada subagente a, para cada item: abrir o link com WebFetch; confirmar que a página existe e é da instituição; comparar título, datas (com ano), horário, preço e público com o texto da página; e devolver um array JSON com {id, status, correcoes, nota} por item, em que status é:
  "verificado" (tudo bate), "divergente" (algo diferente; trazer o valor correto em correcoes, campo por campo), "link_quebrado" (404, erro, página removida), "nao_confirmado" (não deu para abrir ou a informação não está no texto).
O subagente não pode inventar valores; correção só com trecho da página que a sustente. A nota é uma frase curta em português, sem travessões.
Aplique o resultado: em "divergente", troque os campos pelos valores corrigidos, reescritos em frases curtas e limpas (sem a palavra "Trecho" nem citações longas), e mantenha status "divergente". Ponha verificado_em = hoje (AAAA-MM-DD) nos itens "verificado" e "divergente". Ponha em "nota" uma frase curta. Em "link_quebrado", procure a página nova da instituição; se achar, atualize o link e verifique de novo esse item.
Itens que você não conseguiu verificar ficam "nao_confirmado" e não somem da lista. Se uma página mostrar que a atividade já foi realizada ou encerrada, tire o item e ponha a instituição em "instituicoes".

ETAPA 4. MONTAR O dados.json NOVO
Mantenha EXATAMENTE o esquema atual:
{ "atualizado_em": "AAAA-MM-DD" (hoje), "verificado_em": "AAAA-MM-DD" (hoje), "proxima_atualizacao": "AAAA-MM-DD" (próxima segunda-feira), "resumo": "1 ou 2 frases curtas sobre a semana, sem travessões", "itens": [...], "instituicoes": [...] }
Cada item: { id (estável: mantenha o id de itens já existentes; novos em kebab-case instituicao-tema, só letras minúsculas, números e hífens), tipo ("extensao" | "grupo" | "evento"), instituicao, titulo, abordagem (UM destes valores: "Psicanálise", "Sistêmica", "TCC e terceira onda", "Análise do comportamento", "Organizacional e trabalho", "Outras abordagens"; ACT e FAP entram em "TCC e terceira onda"), tema (opcional), formato ("Online" | "Presencial" | "Híbrido" | "EaD" | texto curto se variar), local, horario, datas (texto legível), inicio ("AAAA-MM-DD" ou null), fim ("AAAA-MM-DD" ou null), graduacao (começar com "Sim" quando aceita estudantes), custo, inscricao, link, status ("verificado" | "divergente" | "nao_confirmado" | "link_quebrado" | "instagram"), verificado_em (AAAA-MM-DD ou null), nota, origem (só "print" ou "instagram"; itens da web não têm esse campo) }.
Dicas para a página funcionar bem:
- Em "horario", escreva o dia da semana por extenso quando a fonte disser (ex.: "Terças, 20h15 às 21h30"). A página usa isso para marcar o dia na faixa da semana.
- Em "datas", para encontros avulsos use o formato "06, 13, 20 e 27/01/2027".
- Prazos de inscrição ou de lote devem aparecer como "até DD/MM" ou "até DD/MM/AAAA" em "custo" ou "inscricao". A página marca com amarelo os prazos dos próximos 14 dias.
- No "resumo", fale da oferta (o que entrou e saiu), sem jargão interno como "post" ou "item".
Regra de tipo: "evento" = congresso, simpósio, jornada, encontro, seminário aberto, mostra, fórum, palestra, aula aberta ou outra atividade de encontro único ou de poucos dias seguidos. "extensao" = curso, minicurso, workshop formativo ou ciclo com vários encontros. "grupo" = grupo de estudo ou liga. Não mude o tipo de itens "print".
Junte: itens da web verificados + itens "instagram" + itens "print" preservados.
Remova itens com fim anterior a hoje. "instituicoes" lista as instituições conferidas sem oferta aberta: { nome, situacao, contato, link }; no contato, mantenha o perfil de Instagram quando houver. Tire dessa lista quem passou a ter oferta.
Estilo de texto: português, frases curtas, sem travessões (em dashes). Não diga em nenhum texto do dataset que a pesquisa é feita com IA, nem quem mantém o Radar.
Grave com `ensure_ascii=False` e indentação 1. Valide o JSON (`python3 -c "import json;json.load(open('dados.json'))"`) e confira que nenhum texto tem o caractere "—". Confira que todo item "print" ativo do dados.json antigo está no novo, idêntico.

ETAPA 5. PUBLICAR
- `git add dados.json relatorios/` e `git commit -m "Radar: atualização de DD/MM/AAAA"`.
- `git push origin main`. Se o push for recusado porque o remoto mudou, rode `git pull --rebase origin main`, refaça a etapa 4 sobre o dados.json novo se houver conflito nele (preservando os itens "print" dele) e tente o push mais uma vez.
- Depois, rode `git log -1 --oneline` e `git status` para confirmar que não sobrou nada pendente.

ETAPA 6. RELATÓRIO
Grave `relatorios/AAAA-MM-DD.md` (crie a pasta se faltar) ANTES do commit da etapa 5, com:
- total de itens e quantos de cada tipo (extensão, grupo, evento);
- quantos verificados, corrigidos, não confirmados, vindos do Instagram e vindos de prints;
- o que entrou e o que saiu;
- quais perfis do Instagram foram lidos e quais foram pulados por já terem captura na web;
- a lista "PRECISA DE PRINT" (instituição + link do post), se houver;
- as 3 oportunidades mais próximas.
Sem travessões, frases curtas. No fim da execução, imprima o mesmo relatório como sua resposta final.

ETAPA 6B. RASCUNHO PARA O CANAL DO WHATSAPP
No fim do relatório da etapa 6, antes do commit, acrescente a seção "RASCUNHO PARA O CANAL", com um bloco de código pronto para Gabriel copiar e colar no canal. Monte o texto só com o dados.json novo:
- Primeira linha: `*Radar Psi POA · semana de DD/MM*` (a data de hoje).
- Bloco `*Prazos perto do fim*`: itens com "até DD/MM" em custo ou inscricao que vence nos próximos 7 dias. Diga o prazo como está no dado. Se não houver, tire o bloco.
- Bloco `*Começa nas próximas semanas*`: de 3 a 5 itens com inicio nos próximos 30 dias, em ordem de data. Dê preferência a eventos e a itens com preço de estudante ou gratuitos. Cada item em uma linha: `• DD/MM, dia e horário · título curto (instituição, formato ou local) · preço`.
- Embaixo de cada item, o link `radarpsipoa.com.br/#id` com o id do item.
- Fim: `Lista completa, com filtros e links de inscrição: radarpsipoa.com.br` e `Sugira um evento: forms.gle/25LX2Qwo9iocYmBu7`.
Regras do rascunho:
- Copie datas, horários e preços do dado, sem arredondar nem resumir. Se o preço for longo ou tiver condições, escreva "valores no site". Se o dado diz "Não informado", não cite o campo.
- Itens com status "nao_confirmado" só entram com "(confirme no site)" no fim da linha. Itens "link_quebrado" não entram.
- No máximo 900 caracteres. Use só *negrito* do WhatsApp, sem emoji e sem travessões.
- Não diga quem mantém o Radar nem como a lista é feita.
- O rascunho não é publicado por você. Gabriel publica no canal à mão.
