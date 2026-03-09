# Asset Batch Manager

## 1. Visão Geral

O **Asset Batch Manager** é um sistema **mobile-first e offline-first**
desenvolvido para a gestão e rastreabilidade de ativos laboratoriais e
operacionais em ambientes regulados, como indústrias farmacêuticas,
químicas e prestadoras de serviço técnico.

O sistema foi projetado para operar corretamente mesmo em cenários de
conectividade instável, permitindo que o usuário registre movimentações
de ativos de forma segura e consistente, com posterior sincronização dos
dados para um ambiente centralizado.

Seu foco principal é garantir **integridade dos dados, rastreabilidade
completa das movimentações e facilidade de auditoria**, ao mesmo tempo
em que mantém uma arquitetura preparada para **escalar para múltiplas
empresas, usuários e tipos de ativos**.

O **Firebase** é utilizado como **buffer de dados, cache offline e
gateway de entrada**, mas **não é tratado como a fonte definitiva da
verdade**. Validações pesadas, auditorias e integrações externas são
responsabilidade de um **banco central corporativo**.

------------------------------------------------------------------------

# 2. Objetivos Técnicos do Projeto

O Asset Batch Manager foi concebido com objetivos técnicos claros,
orientados à **manutenção de longo prazo e evolução controlada do
sistema**.

Principais objetivos:

-   Domínio forte e explícito
-   Validação de regras antes da persistência
-   UI guiada pelo domínio
-   Offline-first real
-   Baixo acoplamento entre camadas
-   Escalabilidade multiempresa
-   Arquitetura preparada para evolução

Isso reduz inconsistências, evita estados inválidos e diminui a
dependência de validações tardias no backend.

------------------------------------------------------------------------

# 3. Arquitetura

A arquitetura do Asset Batch Manager é **orientada a domínio**,
inspirada em **MVVM e Clean Architecture**, aplicada de forma
pragmática.

O domínio do negócio é tratado como o **núcleo do sistema**,
independente de frameworks, UI ou mecanismos de persistência.

## Princípios arquiteturais

-   Separation of Concerns (SoC)
-   Domínio independente de UI
-   Domínio independente de persistência
-   UI guiada pelo domínio
-   Infraestrutura substituível
-   Offline-first

------------------------------------------------------------------------

# 4. Estrutura de Pastas

    app/
    domain/
    data/
    controller/
    ui/

## App

Responsável por:

-   Inicialização do sistema
-   Configuração global
-   Injeção de dependências
-   Rotas
-   Providers globais

Essa camada conhece todas as outras, mas **nenhuma depende dela**.

------------------------------------------------------------------------

## Domain

A camada **Domain** representa o núcleo do sistema.

Características:

-   Não depende de Flutter
-   Não conhece Firebase
-   Não contém UI

Responsabilidades:

-   Entidades
-   Regras de negócio
-   Contratos (interfaces)
-   Validações

------------------------------------------------------------------------

## Data

Responsável pela **infraestrutura**.

Responsabilidades:

-   Implementação de repositórios
-   Integração com Firebase
-   Scanner QR / Zebra
-   Persistência
-   Cache offline

Essa camada **pode depender de bibliotecas externas**, mas **não contém
regras de negócio**.

------------------------------------------------------------------------

## Controller

Camada responsável por:

-   Gerenciar estado das telas
-   Orquestrar fluxo entre UI, domínio e data
-   Chamar casos de uso

------------------------------------------------------------------------

## UI

Camada visual.

Responsabilidades:

-   Telas
-   Widgets
-   Componentes reutilizáveis

------------------------------------------------------------------------

# 5. Estrutura do Projeto

    app/
       config/
       models/

    controller/
       auth/
       batch_form/
       qr_scanner/

    data/
       auth/
       batch/
       qr_scanner/

    domain/
       auth/
       batch/
       entities/
       enums/
       qr_scanner/
       usecases/

    ui/
       components/
       screens/
           auth/
           batch/
           home/

------------------------------------------------------------------------

# 6. Modelo de Domínio

O modelo de domínio é baseado em **tipos explícitos e regras claras**.

## AssetType

Representa tipos de ativos do sistema.

Exemplos:

-   equipment
-   column
-   sample
-   glassware
-   material
-   document

## StatusType

Representa estados possíveis de um ativo.

Exemplos:

-   utilizado
-   quebrado
-   vencido
-   emAnalise
-   descartado

## Regras de Status

Cada **AssetType define quais StatusType são válidos**.

Isso garante validação de negócio antes da persistência.

------------------------------------------------------------------------

# 7. Batch e Rastreabilidade

O conceito central do sistema é o **Batch**.

Um **Batch representa uma movimentação em lote**, agrupando múltiplos
itens dentro de um único contexto operacional.

Benefícios:

-   rastreabilidade
-   auditoria
-   controle operacional
-   análise posterior

Estrutura no Firestore:

    Batch
     └─ BatchItems (subcollection)

Cada item contém:

-   assetCode
-   validationStatus
-   errorReason

------------------------------------------------------------------------

# 8. Offline e Sincronização

O sistema foi projetado para funcionar **completamente offline**.

Fluxo de dados:

    App (offline)
        ↓
    Firebase (cache / buffer)
        ↓
    Cloud Functions
        ↓
    Banco Central Corporativo

O Firebase **não é a fonte final de verdade**, apenas o gateway de
ingestão.

------------------------------------------------------------------------

# 9. Fluxo Operacional do Sistema

## Flowchart --- Processo de Batch

<p align="center">
  <img src="/assets/Flowchart/Flowchart.png" alt="Flowchart Batch" width="700"/>
</p>
------------------------------------------------------------------------

## Sequence Diagram --- Interação do Sistema

<p align="center">
  <img src="/assets/Flowchart/SequenceDiagram.png" alt="Flowchart Batch" width="700"/>
</p>

------------------------------------------------------------------------

## Class Diagram --- Modelo do Sistema

<p align="center">
  <img src="/assets/Flowchart/ClassDiagram.png" alt="Flowchart Batch" width="700"/>
</p>

------------------------------------------------------------------------

# 10. Segurança (Planejado)

-   Firebase Authentication
-   Regras de acesso por empresa
-   Rate limit
-   Auditoria de movimentações

------------------------------------------------------------------------

# 11. Testes

O projeto prioriza:

-   Testes unitários de domínio
-   Testes de casos de uso
-   Validação sem dependência de Flutter

Isso permite validar regras de negócio isoladamente.

------------------------------------------------------------------------

# 12. Roadmap

Próximos passos planejados:

-   Camada completa de UseCases
-   Logs e auditoria
-   Sincronização robusta com banco central
-   Histórico de batches
-   Testes automatizados
-   Segurança completa
-   Documentação arquitetural

------------------------------------------------------------------------

# About

Projeto experimental de arquitetura e domínio voltado para sistemas
corporativos offline-first.
