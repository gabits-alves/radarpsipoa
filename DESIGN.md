# Radar Psi POA: guia de design

> Cartaz de rua colado em papel quente, em faixas chapadas de azul-escuro e amarelo.

**Temas:** escuro (a página começa sempre nele) e claro (pelo botão do topo)
**Referência:** gramática visual do Transform (Refero Styles), adaptada. Do Transform vêm as faixas chapadas, os cantos retos e os títulos pesados. As cores, o painel lateral e a lista são do Radar.

## 1. Para que serve a página

Estudantes e profissionais de psicologia entram para achar um curso, grupo ou evento em Porto Alegre e no RS. Querem saber quando é, quanto custa e até quando dá para se inscrever.

O cartaz chama atenção no topo. Da lista para baixo, a leitura manda. Se uma regra visual atrapalhar achar data, preço ou prazo, a regra cai.

## 2. O que muda em relação ao Transform

| Transform | Radar Psi POA | Motivo |
|---|---|---|
| Foto de palco no topo | Faixa azul baixa, só com nome, chamada e canal | O Radar não tem fotos, e a lista precisa aparecer logo |
| Walsheim (paga) | Gabarito nos títulos, Figtree no texto | São gratuitas |
| Magenta, violeta e laranja | Azul-escuro e amarelo | Identidade própria, com amarelo reservado para prazo |
| Cards de notícia com imagem, 4 colunas | Lista em linhas, agrupada por mês | Data, preço e prazo se comparam melhor em linha |
| Citação de imprensa em faixa violeta | Faixa amarela compacta de prazo | É o aviso mais útil da página |
| Botão DONATE em maiúsculas | "Inscrever-se" ou "Abrir página da instituição" | Texto longo fica difícil de ler em caixa alta |

## 3. Cores

| Nome | Claro | Escuro | Token | Uso |
|---|---|---|---|---|
| Céu | `#1A1E66` | igual | `--ceu` | Topo, favicon, `theme-color` e imagem de compartilhamento |
| Rio | `#0E1440` | igual | `--rio` | Rodapé |
| Tinta | `#0B1238` | igual | `--tinta` | Texto sobre amarelo |
| Lilás | `#CFD6F5` | igual | `--lilas` | Texto suave sobre azul |
| Amarelo | `#FFC93C` | igual | `--sol1` | Avisos de prazo |
| Aba ativa | `#2B3FAE` | `#FFC93C` | `--sol3` | Barra da aba ativa |
| Ação | `#3A4FCB` | igual | `--sol4` | Botão principal |
| Papel | `#F5F7FC` | `#090D22` | `--bg` | Fundo da página |
| Folha | `#FFFFFF` | `#141A3D` | `--folha` | Item aberto, campos, filtros e seção sobre a lista |
| Texto | `#0B1238` | `#EEF1FC` | `--ink` | Títulos, texto e linhas fortes |
| Texto 2 | `#4A5378` | `#B3BCDD` | `--ink2` | Formato, situação e notas |
| Linha | `#D3D9EA` | `#2C3563` | `--line` | Separador entre itens |
| Link | `#2B3FAE` | `#A3B4FF` | `--link` | Links, salvar e contorno de foco |

### Regras de cor

- **Amarelo quer dizer prazo.** A única exceção é a aba ativa no tema escuro. Nunca use amarelo como texto ou indicador sobre fundo claro.
- **Azul de ação** só no botão principal: um por item aberto e um nos filtros.
- Tipo de atividade se distingue também pela forma, nunca só pela cor.
- Não escreva cor fora dos tokens. Exceções: `theme-color`, favicon e o véu atrás da gaveta de filtros.

### Contrastes calculados

O mínimo para texto normal é 4,5.

| Par | Contraste |
|---|---|
| Branco sobre Céu | 14,8 |
| Lilás sobre Céu | 10,3 |
| Tinta sobre Amarelo | 11,8 |
| Branco sobre Ação | 6,6 |
| Claro: Texto 2 sobre Papel | 7,0 |
| Claro: Link sobre Papel | 8,1 |
| Escuro: Texto 2 sobre Folha | 9,0 |
| Escuro: Link sobre Folha | 8,5 |

## 4. Tipografia

- **Gabarito 900:** nome do site, títulos de seção, meses e números das datas.
- **Figtree 700:** títulos das atividades.
- **Figtree 400 a 700:** textos, filtros e botões.
- Nome do site com `letter-spacing:.02em` e `font-kerning:none`. Com `-.01em` as letras encostam nesta fonte. Outros títulos em Gabarito: `-.02em`. Texto corrido: `0`.
- Números sempre tabulares.

| Papel | Fonte | Peso | Celular | Computador |
|---|---|---|---|---|
| Nome do site | Gabarito | 900 | 34px | 64px |
| Mês | Gabarito | 900 | 28px | 40px |
| Dia do item | Gabarito | 900 | 34px | 44px |
| Título do item | Figtree | 700 | 18px | 20px |
| Texto | Figtree | 400 | 16px | 16px |
| Apoio | Figtree | 400 | 15px | 15px |

Nada abaixo de 15px. Entrelinha 1,5 no texto. Títulos em caixa normal, alinhados à esquerda.

## 5. Forma e espaço

- **Cantos:** `0` em botões, campos, painéis, faixas e marcas de prazo. `50px` só nos chips de filtro, atalhos e etiquetas.
- **Exceção:** a marca redonda que indica o tipo de atividade.
- **Sem sombra, sem gradiente, sem desfoque.** A profundidade vem do encontro das faixas.
- **Linhas:** 2px em `--ink` no topo de cada mês. 1px em `--line` entre os itens.
- **Espaços:** múltiplos de 4 ou 8px.
- **Largura:** faixas de ponta a ponta, conteúdo até 1200px, margem lateral mínima de 20px.
- **Entre seções:** 80px no computador, 48px no celular.
- **Toque:** no mínimo 44px de altura em tudo que é clicável.

## 6. Ordem da página

1. **Barra fixa:** filtros, busca e abas
2. **Céu:** nome, chamada, data da atualização, canal e botão de tema
3. **Amarelo:** prazos dos próximos 14 dias (some quando não há prazo)
4. **Papel:** contagem, etiquetas dos filtros ativos, atalhos e lista
5. **Folha:** resumo da semana, sugestões, instituições sem oferta e como a lista é feita
6. **Rio:** rodapé

Em 390x844, a primeira atividade aparece sem rolagem, com preço.

## 7. Componentes

### Barra fixa
Fundo Papel, linha de 2px em `--ink` embaixo. No celular tem duas linhas: filtros e busca, depois as abas. A partir de 768px, uma linha só.
- **Botão "Filtros":** borda de 2px em `--ink`. Aberto, inverte as cores. No celular mostra só o ícone, com o número de filtros ativos no canto.
- **Busca:** sempre visível, 48px de altura. Ignora acento e maiúscula. Procura em título, instituição, tema, abordagem, público, formato, local e preço.
- **Abas:** Tudo, Extensão, Grupos e Eventos, com contagem. A ativa ganha barra de 4px em `--sol3`.

### Filtros
Painel à esquerda, sempre escondido ao abrir o site. A partir de 1024px fica fixo e empurra a página. Abaixo disso é uma gaveta por cima.
- Cada opção mostra quantas atividades restam. Opção com zero fica desabilitada.
- "Gratuito" é só gratuidade total. "Gratuidade parcial ou vagas afirmativas" é outro filtro, e a condição aparece no item.
- "Próximos 7 dias" e "Próximos 30 dias" só mostram atividades que começam no período.
- Busca e filtros ficam na URL. A URL vale mais que a última visita.
- Filtro ativo vira etiqueta removível acima da lista.

### Prazos
Faixa amarela de uma linha. Diz "Inscrição encerra hoje" ou "Preço atual só até hoje", conforme o caso. Mostra o prazo mais próximo e um botão para os outros.

### Item da lista
Ordem: data, título, instituição, dia e horário, formato, preço para estudante e situação da checagem.
- **Preço:** "Estudante: R$ X" só quando o texto liga o valor a estudante ou graduando. Sem isso, o preço aparece como está na fonte.
- **Prazo:** fechado, só aparece quando a fonte informa. Aberto, aparece sempre.
- O cabeçalho inteiro abre e fecha, com seta. O botão Salvar fica por cima, separado.
- Aberto, o fundo vira Folha. Aberto por link direto, ganha barra de 8px em `--ink` à esquerda.
- **Atenção:** "Link fora do ar" e "Confirmar na fonte" têm borda de 2px, e o item aberto explica o que fazer.
- O tipo tem uma marca: círculo vazado para extensão, círculo cheio para evento, quadrado para grupo.

### Botões do item aberto
- **Principal:** fundo Ação, texto branco. "Inscrever-se" quando há link de inscrição. Sem ele, "Abrir página da instituição" ou "Ver o post".
- **Secundários:** borda de 2px em `--ink`. "Mandar no WhatsApp" e "Adicionar à agenda". A agenda só aparece com situação conferida, lista exata de datas e horário escrito.
- **Salvar:** texto sublinhado em `--link`, com ícone.

### Estados
- **Carregando:** "Carregando as oportunidades desta semana"
- **Sem resultado:** "Nada com esses filtros. Tire um filtro para ver mais."
- **Erro:** "A lista não carregou. Recarregue a página em alguns minutos."
- **Foco:** contorno de 3px em `--link`. Sobre Céu e Rio, branco. Sobre amarelo, Tinta.
- **Passar o mouse:** sublinhado de 2px ou cores invertidas.
- **Desabilitado:** borda em `--line` e texto em `--ink2`.

## 8. Faça e não faça

**Faça**
- Use faixas de ponta a ponta para separar seções.
- Deixe data, preço e prazo visíveis sem abrir o item.
- Use tamanho e peso para dar destaque antes de usar cor.
- Respeite `prefers-reduced-motion`.

**Não faça**
- Não transforme a lista em grade de cards.
- Não use fotos de banco de imagens, cérebros, divãs ou mãos dadas.
- Não use os nomes, a marca, os textos ou as fotos do festival Transform.
- Não arredonde botões nem campos.
- Não crie cor nova para abordagem ou instituição.

## 9. Tokens em CSS

Os valores ficam no `:root` do `index.html` e são os da seção 3. O tema muda por `light-dark()` e pelo atributo `data-theme` no `<html>`. A página começa sempre em `dark`. A troca pelo botão vale até recarregar.

## 10. Como editar a página

Instruções para quem for editar o `index.html`, pessoa ou Claude Code:

1. Mude só CSS e a marcação necessária. Mantenha as regras de dados do script e o formato do `dados.json`.
2. Use os tokens da seção 9. Não crie cor fora deles.
3. Canto reto em tudo, menos nos chips e nas marcas redondas de tipo.
4. Mantenha os `id` dos elementos e as chaves `radar-filtros` e `radar-salvos`. O script e os links compartilhados dependem deles.
5. A página se adapta à largura que sobra ao lado do painel (`@container pagina`), não à da janela.
6. A imagem `compartilhar.png` (1200x630) e os favicons seguem a cor Céu. Se ela mudar, refaça os três.
7. Confira em 360px, 390px, 768px, 1024px e 1440px, nos dois temas, com o painel aberto e fechado, com um item aberto e com a faixa de prazo visível.
