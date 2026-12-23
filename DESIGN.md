# Radar Psi POA: guia de design

> Cartaz de rua colado em papel quente, em faixas chapadas de roxo e amarelo.

**Temas:** claro (principal) e escuro
**Referência:** gramática visual do Transform (Refero Styles), adaptada. Do Transform vêm as faixas chapadas, os cantos retos e os títulos pesados. As cores, o painel lateral e a lista são do Radar.

## 1. Para que serve a página

Estudantes e profissionais de psicologia entram para achar um curso, grupo ou evento em Porto Alegre e no RS. Querem saber quando é, quanto custa e até quando dá para se inscrever.

O cartaz chama atenção no topo. Da lista para baixo, a leitura manda. Se uma regra visual atrapalhar achar data, preço ou prazo, a regra cai.

## 2. O que muda em relação ao Transform

| Transform | Radar Psi POA | Motivo |
|---|---|---|
| Foto de palco no topo | Faixa roxa só com nome, chamada e canal | O Radar não tem fotos, e a lista precisa aparecer logo |
| Walsheim (paga) | Gabarito nos títulos, Figtree no texto | Gratuitas, e a página já carrega as duas |
| Magenta, violeta e laranja | Framboesa, roxo, amarelo e brasa | Mantém a identidade atual |
| Cards de notícia com imagem, 4 colunas | Lista em linhas, agrupada por mês | Data, preço e prazo se comparam melhor em linha |
| Citação de imprensa em faixa violeta | Faixa amarela "Prazo acabando" | É o destaque mais útil da página |
| Botão DONATE em maiúsculas | "Abrir página da instituição", sem maiúsculas | O texto é longo e fica difícil de ler em caixa alta |
| Só tema claro | Claro e escuro | A página já tem os dois |

## 3. Cores

### Fixas nos dois temas

| Nome | Valor | Token | Uso |
|---|---|---|---|
| Céu | `#4A1550` | `--ceu` | Faixa do nome |
| Rio | `#2E0B36` | `--rio` | Rodapé |
| Tinta | `#2E0B36` | `--tinta` | Texto sobre amarelo |
| Lilás | `#E9CFE6` | `--lilas` | Texto secundário sobre Céu e Rio |
| Amarelo | `#FFC93C` | `--sol1` | Tudo que é prazo |
| Brasa | `#E2493B` | `--sol3` | Só na barra da aba ativa |
| Framboesa | `#A8275F` | `--sol4` | Botão principal |

### Mudam com o tema

| Nome | Claro | Escuro | Token | Uso |
|---|---|---|---|---|
| Papel | `#F4EDE9` | `#1C0922` | `--bg` | Fundo da página |
| Folha | `#FFFFFF` | `#2A1131` | `--folha` | Item aberto, campos, painel lateral e seção sobre a lista |
| Texto | `#2E0B36` | `#F8ECF3` | `--ink` | Títulos, texto e linhas fortes |
| Texto 2 | `#6B4F70` | `#C9B2CB` | `--ink2` | Horário, formato e notas |
| Linha | `#DCCFD6` | `#43264B` | `--line` | Separador entre itens |
| Link | `#A8275F` | `#FF9FB4` | `--link` | Links e contorno de foco |

### Regras de cor

- **Amarelo quer dizer prazo.** Só aparece na faixa "Prazo acabando", na marca "até dd/mm" e no item aberto por link direto.
- **Framboesa quer dizer ação.** Um botão framboesa por item aberto e um no painel lateral.
- **Brasa** marca só a aba ativa.
- Nunca use texto branco pequeno sobre brasa (contraste 4,0) nem framboesa sobre Céu (2,1).
- Tipo de atividade se distingue também pela forma, nunca só pela cor.

### Contrastes calculados

O mínimo para texto normal é 4,5.

| Par | Contraste |
|---|---|
| Tinta sobre Papel | 14,9 |
| Texto 2 sobre Papel | 6,1 |
| Framboesa sobre Papel | 5,8 |
| Branco sobre Framboesa | 6,7 |
| Branco sobre Céu | 13,9 |
| Lilás sobre Céu | 9,6 |
| Tinta sobre Amarelo | 11,2 |
| Escuro: Texto 2 sobre Folha | 8,8 |
| Escuro: Link sobre Folha | 8,9 |

## 4. Tipografia

- **Gabarito**, pesos 700, 800 e 900: títulos e números de data.
- **Figtree**, pesos 400, 600 e 700: todo o resto.
- Espaçamento de letras: `-0.02em` nos títulos a partir de 28px. Texto corrido fica em `0`. O Transform aperta tudo, mas aqui há muito texto de 14 a 16px.
- Números sempre tabulares (`font-variant-numeric: tabular-nums`).

| Papel | Fonte | Peso | Celular | Computador | Entrelinha |
|---|---|---|---|---|---|
| Nome do site | Gabarito | 900 | 52px | 104px | 0,92 |
| Título de seção | Gabarito | 900 | 32px | 48px | 1,0 |
| Mês | Gabarito | 900 | 32px | 40px | 1,0 |
| Dia do item | Gabarito | 900 | 34px | 44px | 0,9 |
| Título do item | Gabarito | 700 | 18px | 20px | 1,25 |
| Chamada do topo | Figtree | 400 | 17px | 20px | 1,45 |
| Texto | Figtree | 400 | 16px | 16px | 1,5 |
| Apoio | Figtree | 400 | 14px | 14px | 1,4 |

Nada abaixo de 13px. Títulos em caixa normal, alinhados à esquerda.

## 5. Forma e espaço

- **Cantos:** `0` em botões, campos, painéis, faixas e marcas de prazo. `50px` só nos chips de filtro.
- **Exceção:** a marca redonda que indica o tipo de atividade.
- **Sem sombra, sem gradiente, sem desfoque.** A profundidade vem do encontro das faixas.
- **Linhas:** 2px em `--ink` no topo de cada mês. 1px em `--line` entre os itens.
- **Base de 8px:** 8, 16, 24, 32, 48, 56, 80.
- **Largura:** faixas de ponta a ponta, conteúdo até 1200px, margem lateral mínima de 20px.
- **Entre seções:** 80px no computador, 48px no celular.
- **Toque:** no mínimo 44px de altura em tudo que é clicável.

## 6. Ordem da página

1. **Menu:** botão "Busca e filtros" e abas, fixo no alto
2. **Céu:** nome, chamada, data da atualização e link do canal
3. **Amarelo:** prazo acabando (some quando não há prazo)
4. **Papel:** contagem de atividades e lista por mês
5. **Folha:** resumo da semana, sugestões, instituições sem oferta aberta e como a lista é feita
6. **Rio:** rodapé

O painel lateral fica à esquerda, fora dessa ordem, e começa sempre escondido.

## 7. Componentes

### Menu
Barra fixa no alto da página, fundo Papel, linha de 2px em `--ink` embaixo.
- **Botão "Busca e filtros":** primeiro item, à esquerda. Retângulo com borda de 2px em `--ink`. Com o painel aberto, inverte as cores. No celular mostra só o ícone, com o número de filtros ativos no canto.
- **Abas** (Tudo, Extensão, Grupos, Eventos): texto Figtree 700. A ativa ganha barra de 4px em Brasa. Clicar filtra e leva à lista.

### Topo
Fundo Céu, sem foto. Nome em Gabarito 900 branco, à esquerda. Chamada, data e canal à direita, ou abaixo do nome em telas estreitas. A frase de atualização usa Lilás.

### Painel lateral
Retrátil, à esquerda, fundo Folha, linha de 2px em `--ink` na borda direita. Começa escondido a cada visita.
- **A partir de 1024px:** 320px de largura, fixo abaixo do menu, e empurra a página para o lado.
- **Abaixo de 1024px:** desliza por cima da página, com o fundo escurecido.
- **Conteúdo, nesta ordem:** busca, Salvos, formato, preço e público, quando começa e abordagem. O tipo fica só nas abas.
- **Rodapé do painel:** "Limpar" e "Ver N atividades", que leva à lista.
- **Chips:** pílula de 50px, borda de 1px em `--ink`, fundo Papel. Ativo, inverte as cores.

### Contagem
Acima da lista: "32 atividades abertas." Com filtro ativo, ganha "Limpar filtros" ao lado, porque o painel pode estar escondido.

### Faixa "Prazo acabando"
Fundo amarelo, texto Tinta. Título de seção à esquerda e até 4 itens. O tempo que falta vem primeiro e maior: "Faltam 3 dias". Nenhuma outra cor entra aqui.

### Busca
Primeiro campo do painel lateral. Fundo Folha, borda de 1px em `--ink2`, canto reto, 48px de altura e fonte de 16px. O rótulo "Buscar" fica sempre visível acima do campo. Enter leva à lista.

### Mês
Linha de 2px em `--ink` no topo. Nome do mês à esquerda, fixo durante a rolagem no computador. Itens à direita.

### Item da lista
Uma linha com dia, título com instituição, horário com formato, e preço com prazo. Com o painel aberto ou em telas menores, horário e preço descem para baixo do título.
- O tipo aparece em texto, com uma marca: círculo vazado para extensão, círculo cheio para evento, quadrado para grupo.
- No celular, o dia fica à esquerda e o resto empilha à direita.
- Ao passar o mouse, o título ganha sublinhado de 2px.
- Aberto, o fundo vira Folha e aparecem os detalhes.
- O prazo próximo leva a marca amarela "até dd/mm".

### Botões do item aberto
- **Principal:** fundo Framboesa, texto branco, Figtree 700, canto reto, 44px. "Abrir página da instituição" ou "Ver o post".
- **Secundário:** borda de 2px em `--ink`, sem fundo. "Mandar no WhatsApp".
- **Salvar:** texto sublinhado em `--link`, com ícone.

### Situação da checagem
Sempre em texto: Conferido, Conferido e atualizado, Confirmar na fonte, Link fora do ar, Fonte: Instagram. Sem selo colorido e sem ícone sozinho.

### Rodapé
Fundo Rio, texto branco, 56px de respiro. Nome do site em Gabarito 900 e o dia da atualização.

### Estados
- **Carregando:** "Carregando as oportunidades desta semana"
- **Sem resultado:** "Nada com esses filtros. Tire um filtro para ver mais."
- **Erro:** "A lista não carregou. Recarregue a página em alguns minutos."
- **Foco:** contorno de 3px em `--link`. Sobre Céu e Rio, branco. Sobre amarelo, Tinta.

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

```css
:root{
  color-scheme:light dark;
  /* fixas */
  --ceu:#4A1550; --rio:#2E0B36; --tinta:#2E0B36; --lilas:#E9CFE6;
  --sol1:#FFC93C; --sol3:#E2493B; --sol4:#A8275F;
  /* mudam com o tema */
  --bg:light-dark(#F4EDE9,#1C0922);
  --folha:light-dark(#FFFFFF,#2A1131);
  --ink:light-dark(#2E0B36,#F8ECF3);
  --ink2:light-dark(#6B4F70,#C9B2CB);
  --line:light-dark(#DCCFD6,#43264B);
  --link:light-dark(#A8275F,#FF9FB4);
  /* tipografia */
  --disp:Gabarito,"Trebuchet MS",sans-serif;
  --texto:Figtree,system-ui,sans-serif;
  --t-nome:clamp(52px,8.4vw,104px);
  --t-secao:clamp(32px,4vw,48px);
  --t-mes:clamp(32px,3.4vw,40px);
  --t-dia:clamp(34px,3.6vw,44px);
  --t-item:clamp(18px,1.6vw,20px);
  /* forma */
  --canto:0; --pilula:50px;
  --largura:1200px; --secao:clamp(48px,7vw,80px);
}
:root[data-theme=light]{color-scheme:light}
:root[data-theme=dark]{color-scheme:dark}
```

Fontes:

```html
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Figtree:wght@400..700&family=Gabarito:wght@700..900&display=swap">
```

## 10. Como editar a página

Instruções para quem for editar o `index.html`, pessoa ou Claude Code:

1. Mude só CSS e a marcação necessária. Mantenha as regras de dados do script e o formato do `dados.json`.
2. Use os tokens da seção 9. Não crie cor fora deles.
3. Canto reto em tudo, menos nos chips e nas marcas redondas de tipo.
4. Mantenha os `id` dos elementos e a chave `radar-filtros`. O script e os links compartilhados dependem deles.
5. A página se adapta à largura que sobra ao lado do painel (`@container pagina`), não à da janela.
6. Confira em 360px, 768px, 1024px e 1280px, nos dois temas, com o painel aberto e fechado, com um item aberto e com a faixa de prazo visível.
