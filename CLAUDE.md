# Radar Psi POA

Página estática publicada pelo GitHub Pages em https://radarpsipoa.com.br.

- `index.html`: a página. Lê `dados.json` no carregamento.
- `dados.json`: a lista de extensões, grupos de estudo e eventos. É o único arquivo que a atualização semanal muda.
- `relatorios/`: um relatório por semana, gerado pela atualização.
- `.claude/commands/radar-semanal.md`: o procedimento da atualização semanal. Rode com `/radar-semanal`.
- `scripts/`: execução agendada no Mac (launchd).

Regras para qualquer trabalho neste repositório:
- Escreva em português, com frases curtas e sem travessões.
- Não invente datas, horários ou preços. Se a fonte não diz, use "Não informado".
- Itens com `"origem": "print"` no `dados.json` são preservados exatamente como estão.
- Não diga na página nem nos dados que a pesquisa é feita com IA, nem quem mantém o Radar.
- Mudanças de visual em `index.html` só quando Gabriel pedir.
- O arquivo `CNAME` liga o site ao domínio. Ele fica no repositório e tem uma única linha: `radarpsipoa.com.br`. Nunca o apague, mova ou edite.
- Antes de cada commit, inclusive na atualização semanal, rode `cat CNAME`. Se faltar ou tiver qualquer outra coisa, restaure com `printf 'radarpsipoa.com.br\n' > CNAME` e conte isso no relatório da semana.
- Faça commit só dos arquivos da tarefa, pelo nome. Não use `git add -A` nem `git add .`.
