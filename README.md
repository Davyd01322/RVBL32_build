# 🚀 RVBL2_1_4 — Implementação Física de um Processador RISC-V

Bem-vindo ao repositório **RVBL2_1_4_build**! 👋

Este repositório reúne os arquivos gerados durante o processo de síntese, implementação física e validação de um processador baseado na arquitetura **RISC-V**, utilizando o fluxo de projeto digital **OpenLane** e a tecnologia de fabricação **SkyWater SKY130**.

O objetivo é documentar e disponibilizar os resultados obtidos durante as etapas de implementação, incluindo relatórios, logs, arquivos de layout, netlists e resultados de verificação.

---

## 🎯 Sobre o projeto

O projeto RVBL2_1_4 consiste no desenvolvimento e na implementação de um processador RISC-V em lógica digital.

A implementação física foi realizada utilizando o OpenLane, que integra ferramentas de síntese lógica, planejamento físico, posicionamento, roteamento e verificação do circuito.

O fluxo utiliza a biblioteca de células padrão **Sky130A**, permitindo obter uma implementação física compatível com o processo tecnológico SKY130.

Entre os principais objetivos desta etapa estão:

- 🧠 Realizar a síntese lógica do processador.
- ⚙️ Executar as etapas de implementação física.
- 🔌 Gerar o layout físico do circuito integrado.
- 📊 Avaliar métricas de área, temporização e utilização.
- 🔍 Verificar a consistência física e lógica da implementação.
- 🧪 Realizar simulações pós-síntese e verificações com atrasos temporais.

---

## 🛠️ Tecnologias e ferramentas

| Tecnologia | Aplicação |
|---|---|
| **Verilog** | Descrição do hardware digital |
| **RISC-V** | Arquitetura do processador |
| **OpenLane 1.1.1** | Fluxo de implementação física |
| **SkyWater SKY130A** | Biblioteca de células padrão |
| **Yosys** | Síntese lógica |
| **Magic** | Verificação física e manipulação de layout |
| **KLayout** | Visualização e análise de layout |
| **Icarus Verilog** | Simulação digital e GLS |
| **SDF** | Representação dos atrasos temporais |

---

## 📁 Organização do repositório

Os arquivos estão organizados de acordo com a estrutura de saída do OpenLane.

A principal pasta de resultados é:

```text
builds/
└── RVBL2_1_4-20261129-014506-openlanesky130/
    ├── config.tcl
    ├── logs/
    ├── reports/
    ├── results/
    └── ...
```

### 📋 `config.tcl`

Contém os parâmetros de configuração utilizados durante a execução do fluxo OpenLane, incluindo parâmetros de temporização e implementação física.

### 📜 `logs/`

Armazena os registros de execução das ferramentas utilizadas durante as etapas do fluxo.

Esses arquivos permitem acompanhar o processamento, identificar avisos e erros e investigar o comportamento das ferramentas.

### 📊 `reports/`

Contém relatórios gerados durante a implementação, incluindo informações relacionadas a:

- Síntese lógica;
- Área e utilização;
- Temporização;
- Posicionamento e roteamento;
- Análise de integridade do projeto.

### 🏗️ `results/`

Armazena os arquivos produzidos nas diferentes etapas do fluxo de implementação física.

Entre os principais formatos encontrados estão:

| Extensão | Descrição |
|---|---|
| `.v` | Netlist em Verilog |
| `.gds` | Layout físico do circuito integrado |
| `.mag` | Layout no formato Magic |
| `.def` | Descrição física do projeto |
| `.lef` | Informações físicas das células e componentes |
| `.odb` | Banco de dados OpenDB |
| `.sdf` | Dados de atrasos temporais |
| `.spef` | Informações parasitárias das interconexões |
| `.sdc` | Restrições de temporização |
| `.lib` | Caracterização das células da biblioteca |

---

## 🧪 Validação e verificação

Além da implementação física, foram realizadas atividades de verificação para avaliar a integridade do circuito.

### 1. Verificação funcional pós-síntese

Foi realizada a simulação da netlist sintetizada utilizando testbenches em Verilog.

Essa etapa permite verificar se o circuito sintetizado mantém o comportamento funcional esperado, comparando suas respostas com os resultados previstos para o projeto.

### 2. Gate-Level Simulation (GLS)

Foi preparada uma estrutura de simulação em nível de portas lógicas (*Gate-Level Simulation*), utilizando a netlist pós-síntese e os modelos das células da biblioteca Sky130.

Foram executados testbenches para verificar o comportamento do circuito após a síntese.

### 3. Simulação com anotação SDF

Também foi preparada uma estrutura para simulação temporal utilizando o arquivo SDF gerado pelo OpenLane.

Essa etapa permite considerar os atrasos temporais associados às células da implementação.

**Observação:** a validação temporal completa, incluindo a análise de todos os atrasos das interconexões e dos caminhos assíncronos, deve ser considerada uma etapa ainda sujeita a verificações adicionais.

### 4. Verificação LVS

A verificação *Layout Versus Schematic* (LVS) foi realizada para comparar a conectividade do layout físico com a representação lógica de referência.

**Resultado registrado:**

- ✅ Nenhuma incompatibilidade de nets.
- ✅ Nenhuma incompatibilidade de dispositivos.
- ✅ Nenhuma incompatibilidade de pinos.
- ✅ Nenhuma incompatibilidade de propriedades.
- ✅ Total de erros: **0**.

### 5. Verificação DRC

A verificação *Design Rule Check* (DRC) faz parte do processo de análise física do layout, avaliando sua conformidade com as regras de projeto da tecnologia utilizada.

Os resultados e relatórios correspondentes estão disponíveis nos arquivos do fluxo.

---

## 📦 Principais resultados

O repositório preserva os principais artefatos gerados durante a implementação, incluindo:

- 🧩 Netlist final em Verilog;
- 🏭 Layout físico em GDSII;
- 📐 Arquivos de layout Magic;
- 🗺️ Arquivos DEF e LEF;
- ⏱️ Arquivos SDF para análise temporal;
- 🔬 Arquivos SPEF com informações parasitárias;
- 📈 Relatórios de síntese e temporização;
- 📝 Logs das ferramentas utilizadas;
- 🔍 Relatórios de verificação física e lógica.

Esses arquivos permitem consultar os resultados da implementação e reproduzir ou aprofundar as análises realizadas.

---

## ⚠️ Observações importantes

Este repositório concentra os resultados de implementação e verificação do projeto. Nem todos os artefatos gerados durante as simulações e execuções intermediárias são necessários para a análise final.

Alguns aspectos devem ser considerados ao interpretar os resultados:

- A inicialização da memória RAM precisa ser avaliada separadamente, pois seu conteúdo inicial pode ser indeterminado.
- A validação funcional dos testbenches não implica, por si só, a validação completa de todos os atrasos temporais.
- A simulação SDF depende da compatibilidade dos modelos temporais das células e da correta anotação dos atrasos.
- Os resultados de LVS e DRC devem ser interpretados separadamente: cada verificação avalia aspectos diferentes da implementação.

---

## 🌟 Objetivo deste repositório

Este repositório funciona como um registro técnico da implementação física do processador RVBL2_1_4.

Além de preservar os resultados obtidos, busca facilitar a análise do projeto, a documentação das etapas de desenvolvimento e a continuidade dos trabalhos de verificação e implementação.

**Obrigado por visitar o repositório!** 🚀
