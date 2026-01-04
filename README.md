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

| Camada Conceitual                 | Pasta Real    |
| ---------------------             | ------------- |
| App (Composition Root)            | `app/`        |
| Domain                            | `domain/`     |
| Data                              | `data/`       |
| Presentation (controller + ui)    | `controller/` |
| Presentation (UI)                 | `ui/`         |



### App

A pasta **app** funciona como o composition root da aplicação. É nela que a aplicação é inicializada e onde ocorre a ligação entre as camadas.

Responsabilidades:

* Configuração inicial do app

* Injeção de dependências

* Criação e conexão de controllers, repositories e serviços

* Configuração de rotas, tema e providers globais

Essa camada conhece todas as outras, mas nenhuma outra camada deve depender dela.

---

### Domain

A camada de **Domain** representa o núcleo do Asset Batch Manager. Ela contém exclusivamente **regras de negócio**, conceitos do domínio e validações essenciais.

Características: 
* Essa camada não depende de Flutter
* Não conhece Firebase e não possui lógica de UI. 

Responsabilidades:
* Entidades do domínio
* Regras de negócio
* Contratos 

Qualquer nova regra de negócio deve ser implementada aqui antes de afetar outras camadas.

---

### Data

A camada **Data** é responsável pela infraestrutura e integração com serviços externos. 

Responsabilidades:
* Implementações concretas dos contratos do domínio
* Integração com Firebase
* Autenticação
* Leitura de QR Code
* Persistência e cache offline


Essa camada pode depender de pacotes externos e SDKs, mas nunca deve conter regras de negócio.

---

### Controller

A camada de **Controller** atua como a camada de apresentação (ViewModel), 

Responsabilidades:
* Gerenciar estado das telas
* Orquestrar o fluxo entre UI, domínio e data
* Chamar casos de uso e repositórios

---

### UI

A camada de **UI** é puramente visual. 

Responsabilidades:
* Telas
* Widgets
* Componentes reutilizáveis

---

## 5. Camadas do Sistema

```shell
├───app
│   ├───config
│   └───models
├───controller
│   ├───auth
│   ├───batch_form
│   ├───extensions
│   └───qr_scanner
├───data
│   ├───auth
│   ├───batch
│   └───qr_scanner
├───domain
│   ├───auth
│   ├───batch
│   ├───entities
│   ├───enums
│   ├───qr_scanner
│   └───usecases
└───ui
    ├───components
    └───screens
        ├───auth
        ├───batch
        │   └───widgets
        └───home
```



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

