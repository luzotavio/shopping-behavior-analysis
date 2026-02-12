# 🛍️ Análise de Comportamento de Compra do Consumidor (End-to-End)

![Project Status](https://img.shields.io/badge/Status-Concluído-success)
![Python](https://img.shields.io/badge/Python-3.10+-blue?logo=python&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15+-336791?logo=postgresql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-Dashboard-F2C811?logo=powerbi&logoColor=black)
![Gamma](https://img.shields.io/badge/Gamma-Presentation-purple)

## 📋 Sobre o Projeto

Este é um projeto completo de **Business Intelligence (BI)** que simula um cenário real de varejo. O objetivo foi analisar um dataset com 3.900 transações de compras para entender o comportamento do consumidor, identificar padrões de receita e propor estratégias para aumento de fidelização (assinaturas).

O diferencial deste projeto é a **jornada completa do dado**: desde a limpeza bruta com Python, passando pela análise exploratória em SQL, até a visualização estratégica no Power BI e a entrega final em Relatório Executivo e Apresentação com IA.

---

## 🛠️ Pipeline do Projeto

O projeto foi dividido em 6 etapas estratégicas:

### 1. 🐍 ETL e Tratamento de Dados (Python)
Utilizei a biblioteca **Pandas** para garantir a qualidade dos dados antes da análise. Você pode conferir o código completo e documentado no arquivo [`data_cleaning.ipynb`](/notebooks/01_data_cleaning.ipynb).

- **Limpeza:** Tratamento de valores nulos na coluna `Review Rating` (imputação pela mediana).
- **Engenharia de Atributos:** Criação da coluna `age_group` para segmentar clientes em Jovens, Adultos e Seniores.
- **Padronização:** Renomeação de colunas para *snake_case* facilitando a inserção no banco de dados.
- **Exportação:** Geração de um arquivo `.csv` limpo na pasta `processed`.

### 2. 🗄️ Armazenamento (PostgreSQL)
Criação de um banco de dados relacional para simular um ambiente corporativo.
- Importação dos dados processados para uma tabela SQL estruturada.
- Validação dos tipos de dados (*Schema Validation*).

### 3. 🔍 Análise de Negócios (SQL)
Esta foi a etapa de inteligência, onde respondi a perguntas de negócio complexas. Você pode conferir todas as queries utilizadas no arquivo [`queries.sql`](/sql_queries/análise.sql).

- **Agregações:** Para calcular Ticket Médio e Receita Total.
- **Window Functions:** Para rankear produtos mais vendidos por categoria.
- **Case Statements:** Para categorizar faixas de preço e comportamento.
- *Insight Principal:* Descobri que embora a maioria dos clientes não seja assinante (73%), os assinantes recorrentes possuem um padrão de compra distinto.

### 4. 📊 Dashboard Interativo (Power BI)
Desenvolvimento de um painel visual focado em **UX/UI** e Storytelling. O arquivo original está disponível em [`Dashboard_Customer_Behavior.pbix`](./dashboard/Dashboard_Customer_Behavior.pbix).

![Preview do Dashboard](/dashboard/dashboard_preview.jpeg)

- **Design Moderno:** Menu lateral estilo "App" com navegação fluida.
- **KPIs Dinâmicos:** Monitoramento de 3.9K clientes, Ticket Médio de $59.76 e Avaliação Média de 3.75
- **Cross-Filtering:** Análise cruzada entre Faixa Etária, Gênero e Categoria

### 5. 📑 Report Executivo
Documentação formal da análise, traduzindo o "tatiquês" (SQL/Python) para a linguagem de negócios, com recomendações estratégicas baseadas nos dados. Você pode acessar o documento completo no arquivo [`Analise_Comportamento_Consumidor.pdf`](/outputs/reports/Relatório_Analise_Comportamento_Consumidor_LuizOtavio.pdf).

- **Comunicação de Dados:** Tradução de métricas técnicas para insights acionáveis.
- **Recomendações:** Sugestões práticas para impulsionar assinaturas e fidelidade.
- **Visão Executiva:** Foco no retorno sobre investimento (ROI) e comportamento demográfico.

### 6. 🤖 Apresentação com IA (Gamma App)
Utilizei a inteligência artificial do **Gamma** para transformar o report textual em uma apresentação de slides profissional e visualmente impactante, otimizando o tempo de entrega final e garantindo um design de alto nível.

- **Storytelling Automatizado:** Conversão da estrutura do relatório em tópicos visuais coerentes.
- **Design Generativo:** Criação de layouts modernos e responsivos de forma ágil.
- **Acessibilidade:** A apresentação pode ser visualizada em qualquer dispositivo via link web.

![Slide de Contexto](/outputs/reports/figures/Metricas-Chave.png) | ![Slide de Recomendações](/outputs/reports/figures/Receita-por-Segmento.png) 
---
👉 [Clique aqui para visualizar a Apresentação Interativa no Gamma](/outputs/reports/Apresentação-Analise-de-Comportamento-do-Consumidor.pptx)**
---

## 🎓 Conclusão e Aprendizados

Este projeto marca um marco importante na minha jornada como Analista de Dados. Foi a minha primeira experiência **unificando todas as ferramentas** que venho estudando de forma intensiva — Python, SQL, PostgreSQL e Power BI — em um único pipeline de trabalho.

Minha intenção foi **simular um ambiente corporativo real**, onde o trabalho não termina na geração de uma tabela ou de um gráfico. Decidi ir além da análise técnica e focar na produção de **entregáveis estratégicos** (relatório executivo e apresentação), garantindo que os dados fossem traduzidos em decisões de negócio claras e acionáveis.

**Principais lições aprendidas:**
* **Pipeline de Dados:** A importância de uma limpeza rigorosa em Python para evitar retrabalho nas etapas de SQL e Visualização.
* **Visão de Negócio:** Entender que o valor real do dado está no insight que ele gera para o stakeholder, e não apenas na complexidade do código.
* **Comunicação:** O desafio de simplificar termos técnicos para uma linguagem executiva, utilizando ferramentas como o Gamma para elevar a qualidade visual da entrega.

Este projeto reforça minha paixão por tecnologia e dados e meu compromisso em entregar resultados que gerem valor real para as organizações.

