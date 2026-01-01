# Asset Batch Manager

## 1. Visão Geral

O **Asset Batch Manager** é um sistema **mobile-first** e **offline-first** desenvolvido para a **gestão e rastreabilidade de ativos laboratoriais e operacionais** em ambientes regulados, como indústrias farmacêuticas, químicas e prestadoras de serviço técnico.

O sistema foi projetado para operar corretamente mesmo em cenários de conectividade instável, permitindo que o usuário registre movimentações de ativos de forma segura e consistente, com posterior sincronização dos dados para um ambiente centralizado.

Seu foco principal é garantir **integridade dos dados**, **rastreabilidade completa das movimentações** e **facilidade de auditoria**, ao mesmo tempo em que mantém uma arquitetura preparada para escalar para múltiplas empresas, usuários e tipos de ativos.

O Firebase é utilizado como **buffer de dados, cache offline e gateway de entrada**, mas **não é tratado como a fonte definitiva da verdade**. Validações pesadas, auditorias e integrações externas são responsabilidade de um banco central corporativo.

---

## 2. Objetivos Técnicos do Projeto

O Asset Batch Manager foi concebido com objetivos técnicos claros, orientados à manutenção de longo prazo e à evolução controlada do sistema.

O projeto prioriza um **domínio forte e explícito**, no qual as regras de negócio são claramente definidas e aplicadas antes da persistência dos dados. Isso reduz inconsistências, evita estados inválidos e diminui a dependência de validações tardias no backend.

Além disso, a arquitetura busca uma **separação clara de responsabilidades** entre regras de negócio, infraestrutura e interface, reduzindo acoplamento entre camadas e facilitando testes, manutenção e futuras refatorações. 

---

## 3. Arquitetura

A arquitetura do Asset Batch Manager é **orientada a domínio**, inspirada em conceitos de **MVVM** e **Clean Architecture**, aplicados de forma pragmática e sem excesso de abstrações.

O domínio do negócio é tratado como o núcleo do sistema, independente de frameworks, UI ou mecanismos de persistência. A interface do usuário e a infraestrutura são camadas externas, que se adaptam ao domínio, e não o contrário.

Os principais princípios arquiteturais adotados são:

- Separation of Concerns (SoC)
- Domínio independente de UI e persistência
- UI guiada pelo domínio
- Infraestrutura substituível

---

## 4. Estrutura de Pastas

```shell
├── app
│   ├── config
│   └── models
├── controller
│   ├── batch_form
│   ├── extensions
│   └── qr_scanner
├── data
│   ├── batch
│   └── qr_scanner
├── domain
│   ├── entities
│   ├── enums
│   └── usecases
└── ui
    ├── components
    └── screens
        ├── auth
        ├── batch
        │   └── widgets
        └── home
```

---

## 5. Camadas do Sistema

### Domain

A camada de **Domain** representa o núcleo do Asset Batch Manager. Ela contém exclusivamente **regras de negócio**, conceitos do domínio e validações essenciais.

Essa camada não depende de Flutter, não conhece Firebase e não possui lógica de UI. Qualquer nova regra de negócio deve ser implementada aqui antes de afetar outras camadas.

---

### Data

A camada **Data** é responsável pela infraestrutura e integração com serviços externos. Nela estão as implementações concretas de acesso ao Firebase, leitura de QR Code e gerenciamento de cache offline.

Ela implementa contratos definidos pelo domínio ou pelos controllers, permitindo que a infraestrutura seja alterada futuramente sem impacto direto no domínio.

---

### Controller

A camada de **Controller** atua como a camada de apresentação (ViewModel), sendo responsável por gerenciar o estado das telas e orquestrar o fluxo entre UI, domínio e infraestrutura.

Os controllers não renderizam widgets, não contêm regras de negócio e não acessam diretamente a infraestrutura.

---

### UI

A camada de **UI** é puramente visual. Ela contém telas, widgets e componentes reutilizáveis, recebendo dados já validados e prontos para exibição.

---

## 6. Modelo de Domínio

O modelo de domínio do Asset Batch Manager é baseado em **tipos explícitos** e **regras claras**, evitando estados genéricos ou ambíguos.

### AssetType

Os tipos de ativos representam categorias reais do negócio, como equipamentos, amostras e documentos

### StatusType

Os status representam estados possíveis de um ativo, mas não são universais entre todos os tipos.

### Regras de Status

As regras que definem quais status são permitidos para cada tipo de ativo são aplicadas diretamente no domínio, garantindo integridade antes da persistência.

---

## 7. Batch e Rastreabilidade

O conceito de **Batch** é central no sistema. Um batch representa uma movimentação em lote, agrupando múltiplos itens sob um único contexto operacional.

Essa abordagem facilita controle, auditoria e análise posterior.

---

## 8. Offline e Sincronização

O Asset Batch Manager foi projetado para funcionar integralmente offline, sincronizando os dados automaticamente quando a conectividade é restabelecida.

```
Fluxo de dados:
App (offline) → Firebase → Cloud Functions → Banco Central
```
---

## 9. Segurança (Planejado)

Estão previstas autenticação via Firebase Auth, regras por empresa e rate limit.

---

## 10. Testes

O projeto prioriza testes unitários de domínio e casos de uso, permitindo validação sem dependência de Flutter.

---

