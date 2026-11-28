# Auditar Espírito Santo

[Dashboard estadual](https://joyceradis.github.io/AuditorES/) para secretarias de saúde, fiscalização contratual e controle interno. A matriz apresenta os 78 municípios em ordem alfabética, com busca por nome ou código IBGE e filtros por disponibilidade documental.

Cada município dispõe de indicadores, metas da PAS, roteiro de conferência de contratos e OS e referências públicas. A área de trabalho autenticada oferece análise territorial e contratual com permissões por município e recorte.

## Atualizar o painel

O acervo em `site/acervo/<IBGE>.json` alimenta o dashboard, o catálogo e a página municipal. Os campos e o fluxo de publicação estão no [manual de operação](docs/operacao.md). Os números pertencem ao município, ao recorte e ao período documentados em cada ficha.

## Onde consultar indicadores

| Preciso de… | Onde abrir |
| --- | --- |
| Indicadores, metas da PAS e contratos de um município | [Catálogo dos 78 municípios](https://joyceradis.github.io/AuditorES/municipios/) |
| Atos de ressarcimento e abrangência dos repasses | [Financiamento federal](https://joyceradis.github.io/AuditorES/#financiamento-federal) |
| Critérios e campos de registro no PEC | [Consulta do Zera APS](https://joyceradis.github.io/Zera-APS/consulta.html) |

## Código e documentação

| Caminho | Conteúdo |
| --- | --- |
| [index.html](index.html) e [site/](site/) | Página inicial, modelo municipal, cadastro do IBGE e dados de publicação por município |
| [assets/indicadores-consulta.mjs](assets/indicadores-consulta.mjs) | Filtros por URL e exportação CSV das fichas de indicadores |
| [auditor/](auditor/) | Servidor Python, SQLite e interface da área autenticada |
| [docs/fontes.md](docs/fontes.md) | Fontes oficiais, recortes, competências e pendências |
| [docs/operacao.md](docs/operacao.md) | Prévia local, configuração de contas, testes e publicação |
| [docs/auditoria.md](docs/auditoria.md) e [SECURITY.md](SECURITY.md) | Auditoria técnica, design e segurança |

## Autoria

Projeto idealizado e desenvolvido por **Dra. Joyce Radis**, médica com atuação assistencial e em medicina pericial, como estudo aplicado de produto, auditoria em saúde e sistemas de apoio à decisão.

## Licença

Consulte o arquivo [LICENSE](LICENSE).
