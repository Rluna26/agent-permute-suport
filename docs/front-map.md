# Mapa do Permute Front (WebERP)

Gerado em **2026-12-11T15:04:46** a partir de `C:\Users\rluna\develop\permute.front`.

Fonte machine-readable: `config/front-map.json`. Este documento é a visão legível para humanos.

## Como usar (agente de suporte)

1. Identifique o **perfil** de acesso do usuário.
2. Abra o arquivo do perfil em `docs/front-map/<perfil>.md` e busque pelo **menu** (nome ou URL).
3. Confirme o **caminho completo** e a tela (controller/action) com o usuário.
4. Se não achar, use este documento (visão geral) ou confirme perfil/menu com o usuário.

- Isto **não** é acesso ao código: é uma referência local; não tente ler repositórios.

## Resumo

| Métrica | Total |
|---|---|
| Controllers | 36 |
| Ações (endpoints) | 401 |
| Views (.cshtml) | 225 |
| Itens de menu | 214 |
| Telas únicas em menus | 76 |

## Índice de perfis

| Perfil | `hierarchieId` | Menu (partial) | Consulta | Itens |
|---|---|---|---|---|
| Admin | 1 | `_NavBar.cshtml` | `docs/front-map/admin.md` | 56 |
| Master | 2 | `nav/_master.cshtml` | `docs/front-map/master.md` | 23 |
| Franqueado | 3 | `nav/_franchese.cshtml` | `docs/front-map/franqueado.md` | 26 |
| Executivo | 4 | `nav/_executive.cshtml` | `docs/front-map/executivo.md` | 17 |
| Administrativo | 7 | `nav/_administrator.cshtml` | `docs/front-map/administrativo.md` | 49 |
| Marketing | 8 | `nav/_marketing.cshtml` | `docs/front-map/marketing.md` | 17 |
| ADM Franqueado | 9 | `nav/_franchese.cshtml` | `docs/front-map/adm-franqueado.md` | 26 |

## Menus por perfil

### Admin (hierarchieId 1)

Fonte: `WebFront.Permute/Views/Shared/_NavBar.cshtml`. Consulta rápida: `docs/front-map/admin.md`.

| Caminho completo | URL | Controller/Action | Estado |
|---|---|---|---|
| Dashboard | `/Home/Index` | Home/Index |  |
| Cadastro > Permute Franchising | `/Permute/Franchising/Report` | Franchising/Index |  |
| Cadastro > Master | `/Master/Reports` | Master/Reports |  |
| Cadastro > Franquia | `/Franchise/Reports` | Franchise/Reports |  |
| Cadastro > Afiliado | `/Affiliate/Reports` | Affiliate/Reports |  |
| Cadastro > Executivo | `/Executive` | Executive/Index |  |
| Cadastro > Usuário | `/User/Administrator` | User/Administrator |  |
| Cadastro > Planos > Afiliado | `/Plans/affiliate` | Plans/Affiliate |  |
| Cadastro > Planos > Franquia | `/Plans/Franchise` | Plans/Franchise |  |
| Cadastro > Produtos > Serviços | `/Store/Service` | Store/Service |  |
| Cadastro > Produtos > Produtos | `/Store/Product` | Store/Product |  |
| Cadastro > Produtos > Consulta | `/Store/Query` | Store/Query |  |
| Cadastro > Serasa | `/Register/InsertQuerySerasa` | Register/InsertQuerySerasa |  |
| Cadastro > Categoria de Produtos | `/ProductCategory` | ProductCategory/Index |  |
| Cadastro > Controle de Hierarquia | `/Register/HierarchyControl` | Register/HierarchyControl |  |
| Cadastro > Controle de Comissão | `/Register/CommissionControl` | Register/CommissionControl |  |
| Cadastro > Consulta CNPJ | `/querycnpj` | QueryCNPJ/Index |  |
| Prospect > Afiliado | `/Prospect` | Prospect/Index |  |
| Prospect > Franquia | `/Prospect/Franchese` | Prospect/Franchese |  |
| Relatórios > Extratos > Afiliado | `/Reports/Extract_Affiliate` | Reports/Extract_Affiliate |  |
| Relatórios > Extratos > Franquia | `/Reports/Extract_franchise` | Reports/Extract_franchise |  |
| Relatórios > Extratos > Executivo | `/Reports/Extract_executive` | Reports/Extract_executive |  |
| Relatórios > Extratos > Master | `/Reports/Extract_master` | Reports/Extract_master |  |
| Relatórios > Extratos > Permute > Franchising | `/Reports/Extract_franchising` | Reports/Extract_franchising |  |
| Relatórios > Extratos > Permute > Marketing | `/Reports/Extract_marketing` | Reports/Extract_marketing |  |
| Relatórios > Extratos > Permute > Royalties | `/Reports/Extract_PermuteRoyalties` | Reports/Extract_PermuteRoyalties |  |
| Relatórios > Histórico Transação | `/Reports/HistoryTransaction` | Reports/HistoryTransaction |  |
| Relatórios > Faturamento > Por afiliado | `/Reports/AffiliateBilling` | Reports/AffiliateBilling |  |
| Relatórios > Faturamento > Por franquia | `/Reports/FranchiseBilling` | Reports/FranchiseBilling |  |
| Relatórios > Faturamento > Master | `/Reports/MasterBilling` | Reports/MasterBilling |  |
| Relatórios > Faturamento > Comissão Executivo | `/Billing/Index` | Billing/Index |  |
| Relatórios > Faturamento > Analítico > Histórico Comissão | `/Reports/Chart/RankingCommissiom` | Reports/RankingCommissiom |  |
| Relatórios > Faturamento > Analítico > Ranking Faturamento Total | `/Reports/Chart/RankingBillingTotal` | Reports/RankingBillingTotal |  |
| Relatórios > Enquete Permute > Performance Franquia | `/Survey/PerformanceFranchise` | Survey/PerformanceFranchise |  |
| Relatórios > Renegociações | `/Agreement/Index` | Agreement/Index |  |
| Relatórios > Controle de saldo | `/Reports/BalanceControl` | Reports/BalanceControl |  |
| Relatórios > Controle de compras | `/Reports/TransactionVolume` | Reports/TransactionVolume |  |
| Lançamentos > Transferência > Afiliados | `/Release/Transfer` | Release/Transfer |  |
| Lançamentos > Transferência > Franquia | `/Release/TransferByFranchise` | Release/TransferByFranchise |  |
| Lançamentos > Transferência > Franchising | `/Release/TransferByFranchising` | Release/TransferByFranchising |  |
| Lançamentos > Pendente Aprovação > Configurações | `/PendingTransaction/Register/Config` | PendingTransaction/Configurations |  |
| Lançamentos > Pendente Aprovação > Transações | `/PendingTransaction` | PendingTransaction/Index |  |
| Lançamentos > MarketPlace | `/Release/Negotiate` | Release/Negotiate |  |
| Lançamentos > Estorno | `/Reversal` | Reversal/Index |  |
| Lançamentos > Faturamento > Ajuste | `/Release/AdjustBilling` | Release/AdjustBilling |  |
| Contrato > Novo | `/Contracts/NewContract` | Contracts/NewContract |  |
| Contrato > Meus contratos | `/Contracts/ContractConsultation` | Contracts/ContractConsultation |  |
| Permute Bank > Análise de Crédito | `/PermuteBank/CreditAnalysis` | PermuteBank/CreditAnalysis |  |
| Permute Bank > Solicitação de Crédito | `/PermuteBank/solicitacao/credito` | PermuteBank/CreditRequest |  |
| Notifications | `/Notifications/Index` | Notifications/Index |  |
| Normas e Procedimentos | `/Documents/Documents` | Documents/Documents |  |
| Marketing | `/Marketing` | Marketing/Index |  |
| Projeção > Afiliado | `/projection` | Projection/Index |  |
| Projeção > Por Franquia | `/projection/list/Franchise` | Projection/ListFranchise |  |
| Projeção > Controle de Metas | `/projection/listAnalysis` | Projection/ListAnalysis |  |
| Marketplace | `/marketplace/home` | MarketPlace/Index |  |

### Master (hierarchieId 2)

Fonte: `WebFront.Permute/Views/Shared/nav/_master.cshtml`. Consulta rápida: `docs/front-map/master.md`.

| Caminho completo | URL | Controller/Action | Estado |
|---|---|---|---|
| Dashboard | `/Home/Index` | Home/Index |  |
| Cadastro > Master | `/master/cadastro` | Master/MasterRegister |  |
| Cadastro > Franquia | `/master/cadastro/lista/franquia` | Master/ListFranchiseByMaster |  |
| Cadastro > Afiliado | `/master/cadastro/lista/afiliados` | Master/ListAffiliates |  |
| Cadastro > Usuário | `/Register/Service?type=Usuario` | Register/Service |  |
| Cadastro > Planos | `/Plans/PlansByAffiliates` | Plans/PlansByAffiliates |  |
| Cadastro > Produtos > Serviços | `/Store/Service` | Store/Service |  |
| Cadastro > Produtos > Produtos | `/Store/Product` | Store/Product |  |
| Cadastro > Produtos > Consulta | `/Store/Query` | Store/Query |  |
| Cadastro > Controle de Comissão | `/Register/CommissionControl` | Register/CommissionControl | desabilitado |
| Prospect > Afiliado | `/Prospect` | Prospect/Index |  |
| Prospect > Franquia | `/Prospect/Franchese` | Prospect/Franchese |  |
| Relatórios > Extratos > Afiliado | `/Reports/master/extract/affiliate` | Reports/MasterExtractAffiliat |  |
| Relatórios > Extratos > Meu extrato | `/Reports/master/extract` | Reports/ExtractBymaster |  |
| Relatórios > Histórico Transação | `/Reports/Master/HistoryTransaction` | Reports/MasterHistoryTransaction |  |
| Relatórios > Faturamento > Faturamento franquia | `/Reports/FranchiseBilling` | Reports/FranchiseBilling |  |
| Relatórios > Faturamento > Comissão Executivo | `/Reports/ExecutiveCommittee` | Reports/ExecutiveCommittee |  |
| Lançamentos > Transferência > Afiliados | `/Release/Transfer` | Release/Transfer |  |
| Lançamentos > Transferência > Franquia | `/Release/TransferByFranchise` | Release/TransferByFranchise |  |
| Lançamentos > MarketPlace | `/Release/Negotiate` | Release/Negotiate |  |
| Contrato Atualizado > Novo | `/Contracts/NewContract` | Contracts/NewContract |  |
| Contrato Atualizado > Meus contratos | `/Contracts/ContractConsultation` | Contracts/ContractConsultation |  |
| Normas e Procedimentos | `/Documents/Documents` | Documents/Documents |  |

### Franqueado (hierarchieId 3)

Fonte: `WebFront.Permute/Views/Shared/nav/_franchese.cshtml`. Consulta rápida: `docs/front-map/franqueado.md`.

| Caminho completo | URL | Controller/Action | Estado |
|---|---|---|---|
| Dashboard | `/Home/Index` | Home/Index |  |
| Cadastro > Franquia | `/Franchise/Reports` | Franchise/Reports |  |
| Cadastro > Afiliado | `/Affiliate/FrachiseReports` | Affiliate/FrachiseReports |  |
| Cadastro > Executivo | `/Executive` | Executive/Index |  |
| Cadastro > Usuário | `/Register/Service?type=Usuario` | Register/Service |  |
| Cadastro > Planos | `/Plans/PlansByAffiliates` | Plans/PlansByAffiliates |  |
| Cadastro > Produtos > Serviços | `/Store/Service` | Store/Service |  |
| Cadastro > Produtos > Produtos | `/Store/Product` | Store/Product |  |
| Cadastro > Produtos > Consulta | `/Store/Query` | Store/Query |  |
| Cadastro > Controle de Comissão | `/Register/CommissionControl` | Register/CommissionControl | desabilitado |
| Prospect > Afiliado | `/Prospect` | Prospect/Index |  |
| Relatórios > Extratos > Afiliado | `/Reports/franchisi/extract/affiliate` | Reports/FranchisiExtractAffiliat |  |
| Relatórios > Extratos > Franquia | `/Reports/ExtractByfranchise` | Reports/ExtractByfranchise |  |
| Relatórios > Histórico Transação | `/Reports/HistoryTransaction` | Reports/HistoryTransaction |  |
| Relatórios > Faturamento > Faturamento Franquia | `/Reports/FranchiseBilling` | Reports/FranchiseBilling |  |
| Relatórios > Faturamento > Faturamento Executivo | `/Billing/Index` | Billing/Index |  |
| Relatórios > Controle de compras | `/Reports/TransactionVolume` | Reports/TransactionVolume |  |
| Relatórios > Lista de Afiliados Operando | `/Reports/AffiliateOperating/Franchise` | Reports/AffiliateOperatingByFranchise |  |
| Lançamentos > Transferência > Afiliados | `/Release/Transfer` | Release/Transfer |  |
| Lançamentos > Transferência > Franquia | `/Release/TransferByFranchise` | Release/TransferByFranchise |  |
| Lançamentos > MarketPlace | `/Release/Negotiate` | Release/Negotiate |  |
| Contrato > Criar Contrato | `/Contracts/NewContract` | Contracts/NewContract |  |
| Contrato > Meus Contratos | `/Contracts/ContractConsultation` | Contracts/ContractConsultation |  |
| Normas e Procedimentos | `/Documents/Documents` | Documents/Documents |  |
| Projeção Afiliado | `/projection/franchise` | Projection/Franchise |  |
| Marketplace | `/marketplace/home` | MarketPlace/Index |  |

### Executivo (hierarchieId 4)

Fonte: `WebFront.Permute/Views/Shared/nav/_executive.cshtml`. Consulta rápida: `docs/front-map/executivo.md`.

| Caminho completo | URL | Controller/Action | Estado |
|---|---|---|---|
| Dashboard | `/Home/Index` | Home/Index |  |
| Cadastro > Afiliados | `/Affiliate/Executive/Portfolio` | Affiliate/ExecutivePortfolio |  |
| Cadastro > Carteira Executivo | `/Executive` | Executive/Index |  |
| Cadastro > Produtos > Serviços | `/Store/Service` | Store/Service |  |
| Cadastro > Produtos > Produtos | `/Store/Product` | Store/Product |  |
| Cadastro > Produtos > Consulta | `/Store/Query` | Store/Query |  |
| Prospect > Afiliado | `/Prospect` | Prospect/Index |  |
| Relatórios > Extratos > Afiliado | `/Reports/executive/exetract/affiliate` | Reports/ExecutiveExtractAffiliate |  |
| Relatórios > Histórico Transação | `/Reports/HistoryTransaction` | Reports/HistoryTransaction |  |
| Relatórios > Faturamento > Pré-Faturamento Afiliado | `/Reports/AffiliateBilling` | Reports/AffiliateBilling |  |
| Lançamentos > Transferência | `/Release/Transfer` | Release/Transfer |  |
| Lançamentos > MarketPlace | `/Release/Negotiate` | Release/Negotiate |  |
| Contrato > Novo | `/Contracts/NewContract` | Contracts/NewContract |  |
| Contrato > Meus contratos | `/Contracts/ContractConsultation` | Contracts/ContractConsultation |  |
| Comissão Executivo Beta | `/billing` | Billing/Index |  |
| Projeção Afiliado | `/projection/executive` | Projection/Executive |  |
| Marketplace | `/marketplace/home` | MarketPlace/Index |  |

### Administrativo (hierarchieId 7)

Fonte: `WebFront.Permute/Views/Shared/nav/_administrator.cshtml`. Consulta rápida: `docs/front-map/administrativo.md`.

| Caminho completo | URL | Controller/Action | Estado |
|---|---|---|---|
| Dashboard | `/Home/Index` | Home/Index |  |
| Cadastro > Permute Franchising | `/Permute/Franchising/Report` | Franchising/Index |  |
| Cadastro > Master | `/Master/Reports` | Master/Reports |  |
| Cadastro > Franquia | `/Franchise/Reports` | Franchise/Reports |  |
| Cadastro > Afiliado | `/Affiliate/Reports` | Affiliate/Reports |  |
| Cadastro > Usuário | `/User/Reports` | User/Reports |  |
| Cadastro > Planos > Afiliado | `/Plans/affiliate` | Plans/Affiliate |  |
| Cadastro > Planos > Franquia | `/Plans/Franchise` | Plans/Franchise |  |
| Cadastro > Produtos > Serviços | `/Store/Service` | Store/Service |  |
| Cadastro > Produtos > Produtos | `/Store/Product` | Store/Product |  |
| Cadastro > Produtos > Consulta | `/Store/Query` | Store/Query |  |
| Cadastro > Serasa | `/Register/InsertQuerySerasa` | Register/InsertQuerySerasa |  |
| Cadastro > Categoria de Produtos | `/Register/CategoryProducts` | Register/CategoryProducts |  |
| Cadastro > Controle de Hierarquia | `/Register/HierarchyControl` | Register/HierarchyControl |  |
| Cadastro > Controle de Comissão | `/Register/CommissionControl` | Register/CommissionControl |  |
| Prospect > Afiliado | `/Prospect` | Prospect/Index |  |
| Prospect > Franquia | `/Prospect/Franchese` | Prospect/Franchese |  |
| Relatórios > Extratos > Afiliado | `/Reports/Extract_Affiliate` | Reports/Extract_Affiliate |  |
| Relatórios > Extratos > Franquia | `/Reports/Extract_franchise` | Reports/Extract_franchise |  |
| Relatórios > Extratos > Executivo | `/Reports/Extract_executive` | Reports/Extract_executive |  |
| Relatórios > Extratos > Master | `/Reports/Extract_master` | Reports/Extract_master |  |
| Relatórios > Extratos > Permute > Franchising | `/Reports/Extract_franchising` | Reports/Extract_franchising |  |
| Relatórios > Extratos > Permute > Marketing | `/Reports/Extract_marketing` | Reports/Extract_marketing |  |
| Relatórios > Extratos > Permute > Royalties | `/Reports/Extract_PermuteRoyalties` | Reports/Extract_PermuteRoyalties |  |
| Relatórios > Extratos > Controle de compras | `/Reports/TransactionVolume` | Reports/TransactionVolume |  |
| Relatórios > Histórico Transação | `/Reports/HistoryTransaction` | Reports/HistoryTransaction |  |
| Relatórios > Projeção Afiliado | `/Reports/BillingProjection` | Reports/BillingProjection |  |
| Relatórios > Faturamento > Por afiliado | `/Reports/AffiliateBilling` | Reports/AffiliateBilling |  |
| Relatórios > Faturamento > Por franquia | `/Reports/FranchiseBilling` | Reports/FranchiseBilling |  |
| Relatórios > Faturamento > Master | `/Reports/MasterBilling` | Reports/MasterBilling |  |
| Relatórios > Faturamento > Comissão Executivo | `/Billing/Index` | Billing/Index |  |
| Relatórios > Faturamento > Analítico > Histórico Comissão | `/Reports/Chart/RankingCommissiom` | Reports/RankingCommissiom |  |
| Relatórios > Faturamento > Analítico > Ranking Faturamento Total | `/Reports/Chart/RankingBillingTotal` | Reports/RankingBillingTotal |  |
| Relatórios > Enquete Permute > Performance Franquia | `/Survey/PerformanceFranchise` | Survey/PerformanceFranchise |  |
| Relatórios > Renegociações | `/Agreement/Index` | Agreement/Index |  |
| Relatórios > Controle de saldo | `/Reports/BalanceControl` | Reports/BalanceControl |  |
| Lançamentos > Transferência > Afiliados | `/Release/Transfer` | Release/Transfer |  |
| Lançamentos > Transferência > Franquia | `/Release/TransferByFranchise` | Release/TransferByFranchise |  |
| Lançamentos > MarketPlace | `/Release/Negotiate` | Release/Negotiate |  |
| Contrato Atualizado > Novo | `/Contracts/NewContract` | Contracts/NewContract |  |
| Contrato Atualizado > Meus contratos | `/Contracts/ContractConsultation` | Contracts/ContractConsultation |  |
| Permute Bank > Análise de Crédito | `/PermuteBank/CreditAnalysis` | PermuteBank/CreditAnalysis |  |
| Notifications | `/Notifications/Index` | Notifications/Index |  |
| Normas e Procedimentos | `/Documents/Documents` | Documents/Documents |  |
| Marketing | `/Marketing` | Marketing/Index |  |
| Projeção Beta > Afiliado | `/projection` | Projection/Index |  |
| Projeção Beta > Por Franquia | `/projection/list/Franchise` | Projection/ListFranchise |  |
| Projeção Beta > Controle de Metas | `/projection/listAnalysis` | Projection/ListAnalysis |  |
| Marketplace | `/marketplace/home` | MarketPlace/Index |  |

### Marketing (hierarchieId 8)

Fonte: `WebFront.Permute/Views/Shared/nav/_marketing.cshtml`. Consulta rápida: `docs/front-map/marketing.md`.

| Caminho completo | URL | Controller/Action | Estado |
|---|---|---|---|
| Dashboard | `/Home/Index` | Home/Index |  |
| Cadastro > Produtos > Serviços | `/Store/Service` | Store/Service |  |
| Cadastro > Produtos > Produtos | `/Store/Product` | Store/Product |  |
| Cadastro > Produtos > Consulta | `/Store/Query` | Store/Query |  |
| Cadastro > Categoria de Produtos | `/Register/CategoryProducts` | Register/CategoryProducts |  |
| Prospect > Afiliado | `/Prospect` | Prospect/Index |  |
| Prospect > Franquia | `/Prospect/Franchese` | Prospect/Franchese |  |
| Relatórios > Extratos > Afiliado | `/Reports/Extract_Affiliate` | Reports/Extract_Affiliate | desabilitado |
| Relatórios > Histórico Transação | `/Reports/HistoryTransaction` | Reports/HistoryTransaction |  |
| Relatórios > Controle de compras | `/Reports/TransactionVolume` | Reports/TransactionVolume |  |
| Lançamentos > Transferência | `/Release/Transfer` | Release/Transfer | desabilitado |
| Lançamentos > MarketPlace | `/Release/Negotiate` | Release/Negotiate | desabilitado |
| Contrato Atualizado > Novo | `/Contracts/NewContract` | Contracts/NewContract | desabilitado |
| Contrato Atualizado > Meus contratos | `/Contracts/ContractConsultation` | Contracts/ContractConsultation |  |
| Notifications | `/Notifications/Index` | Notifications/Index |  |
| Normas e Procedimentos | `/Documents/Documents` | Documents/Documents |  |
| Marketing | `/Marketing` | Marketing/Index |  |

### ADM Franqueado (hierarchieId 9)

Fonte: `WebFront.Permute/Views/Shared/nav/_franchese.cshtml (compartilhado com Franqueado)`. Consulta rápida: `docs/front-map/adm-franqueado.md`.

| Caminho completo | URL | Controller/Action | Estado |
|---|---|---|---|
| Dashboard | `/Home/Index` | Home/Index |  |
| Cadastro > Franquia | `/Franchise/Reports` | Franchise/Reports |  |
| Cadastro > Afiliado | `/Affiliate/FrachiseReports` | Affiliate/FrachiseReports |  |
| Cadastro > Executivo | `/Executive` | Executive/Index |  |
| Cadastro > Usuário | `/Register/Service?type=Usuario` | Register/Service |  |
| Cadastro > Planos | `/Plans/PlansByAffiliates` | Plans/PlansByAffiliates |  |
| Cadastro > Produtos > Serviços | `/Store/Service` | Store/Service |  |
| Cadastro > Produtos > Produtos | `/Store/Product` | Store/Product |  |
| Cadastro > Produtos > Consulta | `/Store/Query` | Store/Query |  |
| Cadastro > Controle de Comissão | `/Register/CommissionControl` | Register/CommissionControl | desabilitado |
| Prospect > Afiliado | `/Prospect` | Prospect/Index |  |
| Relatórios > Extratos > Afiliado | `/Reports/franchisi/extract/affiliate` | Reports/FranchisiExtractAffiliat |  |
| Relatórios > Extratos > Franquia | `/Reports/ExtractByfranchise` | Reports/ExtractByfranchise |  |
| Relatórios > Histórico Transação | `/Reports/HistoryTransaction` | Reports/HistoryTransaction |  |
| Relatórios > Faturamento > Faturamento Franquia | `/Reports/FranchiseBilling` | Reports/FranchiseBilling |  |
| Relatórios > Faturamento > Faturamento Executivo | `/Billing/Index` | Billing/Index |  |
| Relatórios > Controle de compras | `/Reports/TransactionVolume` | Reports/TransactionVolume |  |
| Relatórios > Lista de Afiliados Operando | `/Reports/AffiliateOperating/Franchise` | Reports/AffiliateOperatingByFranchise |  |
| Lançamentos > Transferência > Afiliados | `/Release/Transfer` | Release/Transfer |  |
| Lançamentos > Transferência > Franquia | `/Release/TransferByFranchise` | Release/TransferByFranchise |  |
| Lançamentos > MarketPlace | `/Release/Negotiate` | Release/Negotiate |  |
| Contrato > Criar Contrato | `/Contracts/NewContract` | Contracts/NewContract |  |
| Contrato > Meus Contratos | `/Contracts/ContractConsultation` | Contracts/ContractConsultation |  |
| Normas e Procedimentos | `/Documents/Documents` | Documents/Documents |  |
| Projeção Afiliado | `/projection/franchise` | Projection/Franchise |  |
| Marketplace | `/marketplace/home` | MarketPlace/Index |  |


## Telas (ações com view e/ou menu)

| Controller | Action | View | Rota | Menus |
|---|---|---|---|---|
| Account | Index | Index | `/Account/Index` |  |
| Account | EmailRecovery | EmailRecovery | `/Account/EmailRecovery` |  |
| Account | Verify2FA | Verify2FA | `/Account/Verify2FA` |  |
| Account | Verify2FA | Verify2FA | `/Account/Verify2FA` |  |
| Account | SessionExpired | SessionExpired | `/Account/SessionExpired` |  |
| Affiliate | Reports | Reports | `/Affiliate/Reports` | Admin:Cadastro > Afiliado<br>Administrativo:Cadastro > Afiliado |
| Affiliate | FrachiseReports |  | `/Affiliate/FrachiseReports` | Franqueado:Cadastro > Afiliado<br>ADM Franqueado:Cadastro > Afiliado |
| Affiliate | CreateAffiliate | CreateAffiliate | `/Affiliate/CreateAffiliate/{prospectId:int}` |  |
| Agreement | Index | Index | `/Agreement/Index` | Admin:Relatórios > Renegociações<br>Administrativo:Relatórios > Renegociações |
| Billing | Index |  | `/Billing/Index` | Admin:Relatórios > Faturamento > Comissão Executivo<br>Franqueado:Relatórios > Faturamento > Faturamento Executivo<br>Executivo:Comissão Executivo Beta<br>Administrativo:Relatórios > Faturamento > Comissão Executivo<br>ADM Franqueado:Relatórios > Faturamento > Faturamento Executivo |
| Billing | All | All | `/Billing/All` |  |
| Billing | Franchise | Franchise | `/Billing/Franchise` |  |
| Billing | Executive | Executive | `/Billing/Executive` |  |
| Billing | Faturamento | Faturamento | `/Billing/Faturamento` |  |
| Contracts | NewContract | NewContract | `/Contracts/NewContract` | Admin:Contrato > Novo<br>Master:Contrato Atualizado > Novo<br>Franqueado:Contrato > Criar Contrato<br>Executivo:Contrato > Novo<br>Administrativo:Contrato Atualizado > Novo<br>Marketing:Contrato Atualizado > Novo<br>ADM Franqueado:Contrato > Criar Contrato |
| Contracts | ContractConsultation | ContractConsultation | `/Contracts/ContractConsultation` | Admin:Contrato > Meus contratos<br>Master:Contrato Atualizado > Meus contratos<br>Franqueado:Contrato > Meus Contratos<br>Executivo:Contrato > Meus contratos<br>Administrativo:Contrato Atualizado > Meus contratos<br>Marketing:Contrato Atualizado > Meus contratos<br>ADM Franqueado:Contrato > Meus Contratos |
| DashBoard | Index | Index | `/beta/dashboard/Index` |  |
| DashBoard | Franchise | Franchise | `/beta/dashboard/Franchise` |  |
| Documents | Index | Index | `/Documents/Index` |  |
| Executive | Index | Index | `/Executive/Index` | Admin:Cadastro > Executivo<br>Franqueado:Cadastro > Executivo<br>Executivo:Cadastro > Carteira Executivo<br>ADM Franqueado:Cadastro > Executivo |
| Franchise | Reports | Reports | `/Franchise/Reports` | Admin:Cadastro > Franquia<br>Franqueado:Cadastro > Franquia<br>Administrativo:Cadastro > Franquia<br>ADM Franqueado:Cadastro > Franquia |
| Franchising | Index | Index | `/Permute/Franchising/Report` | Admin:Cadastro > Permute Franchising<br>Administrativo:Cadastro > Permute Franchising |
| Home | Index | Index | `/Home/Index` | Admin:Dashboard<br>Master:Dashboard<br>Franqueado:Dashboard<br>Executivo:Dashboard<br>Administrativo:Dashboard<br>Marketing:Dashboard<br>ADM Franqueado:Dashboard |
| Home | Administrator | Administrator | `/Home/Administrador/Dashboard` |  |
| Home | Franchise | Franchise | `/Home/Franchise/Dashboard` |  |
| Home | Executive | Executive | `/Home/Executivo/Dashboard` |  |
| Home | Marketing | Marketing | `/Home/Marketing/Dashboard` |  |
| Home | Privacy | Privacy | `/Home/Privacy` |  |
| Home | WelconeAffiliate | WelconeAffiliate | `/Home/WelconeAffiliate` |  |
| Login | Index | Index | `/Login/Index` |  |
| Login | EmailRecovery | EmailRecovery | `/Login/EmailRecovery` |  |
| Login | Recover | Recover | `/Login/Recover` |  |
| Marketing | Index | Index | `/Marketing/Index` | Admin:Marketing<br>Administrativo:Marketing<br>Marketing:Marketing |
| MarketPlace | Index | Index | `/MarketPlace/home` | Admin:Marketplace<br>Franqueado:Marketplace<br>Executivo:Marketplace<br>Administrativo:Marketplace<br>ADM Franqueado:Marketplace |
| MarketPlace | ByCategory | ByCategory | `/MarketPlace/categoria` |  |
| Master | Reports | Reports | `/Master/Reports` | Admin:Cadastro > Master<br>Administrativo:Cadastro > Master |
| Master | MasterRegister | MasterRegister | `/Master/cadastro` | Master:Cadastro > Master |
| Master | ListFranchiseByMaster | ListFranchiseByMaster | `/Master/cadastro/lista/franquia` | Master:Cadastro > Franquia |
| Master | ListAffiliates | ListAffiliates | `/Master/cadastro/lista/afiliados` | Master:Cadastro > Afiliado |
| Notifications | Index | Index | `/Notifications/Index` | Admin:Notifications<br>Administrativo:Notifications<br>Marketing:Notifications |
| PendingTransaction | Index | Index | `/PendingTransaction/Index` | Admin:Lançamentos > Pendente Aprovação > Transações |
| PendingTransaction | Configurations | Configurations | `/PendingTransaction/Register/Config` | Admin:Lançamentos > Pendente Aprovação > Configurações |
| PermuteBank | CreditRequest | CreditRequest | `/PermuteBank/solicitacao/credito` | Admin:Permute Bank > Solicitação de Crédito |
| PermuteBank | CreditAnalysis | CreditAnalysis | `/PermuteBank/CreditAnalysis` | Admin:Permute Bank > Análise de Crédito<br>Administrativo:Permute Bank > Análise de Crédito |
| PermuteBank | CreditApproved | CreditApproved | `/PermuteBank/Credito/Aprovado` |  |
| Plans | PlansByAffiliates | PlansByAffiliates | `/Plans/PlansByAffiliates` | Master:Cadastro > Planos<br>Franqueado:Cadastro > Planos<br>ADM Franqueado:Cadastro > Planos |
| Plans | Franchise | Franchise | `/Plans/Franchise` | Admin:Cadastro > Planos > Franquia<br>Administrativo:Cadastro > Planos > Franquia |
| Plans | Affiliate | Affiliate | `/Plans/Affiliate` | Admin:Cadastro > Planos > Afiliado<br>Administrativo:Cadastro > Planos > Afiliado |
| ProductCategory | Index | Index | `/ProductCategory/Index` | Admin:Cadastro > Categoria de Produtos |
| Projection | Index | Index | `/Projection/Index` | Admin:Projeção > Afiliado<br>Administrativo:Projeção Beta > Afiliado |
| Projection | ListFranchise | ListFranchise | `/Projection/list/franchise` | Admin:Projeção > Por Franquia<br>Administrativo:Projeção Beta > Por Franquia |
| Projection | ByFranchise | ByFranchise | `/Projection/by/franchise/{id:int}` |  |
| Projection | LoadProjection | LoadProjection | `/Projection/LoadProjection` |  |
| Projection | ListAnalysis | ListAnalysis | `/Projection/ListAnalysis` | Admin:Projeção > Controle de Metas<br>Administrativo:Projeção Beta > Controle de Metas |
| Projection | Franchise | Franchise | `/Projection/Franchise` | Franqueado:Projeção Afiliado<br>ADM Franqueado:Projeção Afiliado |
| Projection | Executive | Executive | `/Projection/Executive` | Executivo:Projeção Afiliado |
| Prospect | Index | Index | `/Prospect/Index` | Admin:Prospect > Afiliado<br>Master:Prospect > Afiliado<br>Franqueado:Prospect > Afiliado<br>Executivo:Prospect > Afiliado<br>Administrativo:Prospect > Afiliado<br>Marketing:Prospect > Afiliado<br>ADM Franqueado:Prospect > Afiliado |
| Prospect | NewProspect | NewProspect | `/Prospect/NewProspect/{cnpj}` |  |
| Prospect | TimeLine | TimeLine | `/Prospect/TimeLine` |  |
| Prospect | Affiliate | Affiliate | `/Prospect/Affiliate` |  |
| Prospect | Franchise | Franchise | `/Prospect/Franchise` |  |
| QueryCNPJ | Index | Index | `/querycnpj/Index` | Admin:Cadastro > Consulta CNPJ |
| Register | Service | Service | `/Register/Service` | Master:Cadastro > Usuário<br>Franqueado:Cadastro > Usuário<br>ADM Franqueado:Cadastro > Usuário |
| Register | Plans | Plans | `/Register/Plans` |  |
| Register | CategoryProducts | CategoryProducts | `/Register/CategoryProducts` | Administrativo:Cadastro > Categoria de Produtos<br>Marketing:Cadastro > Categoria de Produtos |
| Register | InsertQuerySerasa |  | `/Register/InsertQuerySerasa` | Admin:Cadastro > Serasa<br>Administrativo:Cadastro > Serasa |
| Register | MyProfile | MyProfile | `/Register/MyProfile` |  |
| Register | HierarchyControl | HierarchyControl | `/Register/HierarchyControl` | Admin:Cadastro > Controle de Hierarquia<br>Administrativo:Cadastro > Controle de Hierarquia |
| Register | CommissionControl | CommissionControl | `/Register/CommissionControl` | Admin:Cadastro > Controle de Comissão<br>Master:Cadastro > Controle de Comissão<br>Franqueado:Cadastro > Controle de Comissão<br>Administrativo:Cadastro > Controle de Comissão<br>ADM Franqueado:Cadastro > Controle de Comissão |
| Release | Negotiate | Negotiate | `/Release/Negotiate` | Admin:Lançamentos > MarketPlace<br>Master:Lançamentos > MarketPlace<br>Franqueado:Lançamentos > MarketPlace<br>Executivo:Lançamentos > MarketPlace<br>Administrativo:Lançamentos > MarketPlace<br>Marketing:Lançamentos > MarketPlace<br>ADM Franqueado:Lançamentos > MarketPlace |
| Release | Transfer | Transfer | `/Release/Transfer` | Admin:Lançamentos > Transferência > Afiliados<br>Master:Lançamentos > Transferência > Afiliados<br>Franqueado:Lançamentos > Transferência > Afiliados<br>Executivo:Lançamentos > Transferência<br>Administrativo:Lançamentos > Transferência > Afiliados<br>Marketing:Lançamentos > Transferência<br>ADM Franqueado:Lançamentos > Transferência > Afiliados |
| Release | TransferByFranchise | TransferByFranchise | `/Release/TransferByFranchise` | Admin:Lançamentos > Transferência > Franquia<br>Master:Lançamentos > Transferência > Franquia<br>Franqueado:Lançamentos > Transferência > Franquia<br>Administrativo:Lançamentos > Transferência > Franquia<br>ADM Franqueado:Lançamentos > Transferência > Franquia |
| Release | TransferByFranchising | TransferByFranchising | `/Release/TransferByFranchising` | Admin:Lançamentos > Transferência > Franchising |
| Release | AdjustBilling | AdjustBilling | `/Release/AdjustBilling` | Admin:Lançamentos > Faturamento > Ajuste |
| Reports | Extract_Affiliate | Extract_Affiliate | `/Reports/Extract_Affiliate` | Admin:Relatórios > Extratos > Afiliado<br>Administrativo:Relatórios > Extratos > Afiliado<br>Marketing:Relatórios > Extratos > Afiliado |
| Reports | FranchisiExtractAffiliat |  | `/Reports/franchisi/extract/affiliate` | Franqueado:Relatórios > Extratos > Afiliado<br>ADM Franqueado:Relatórios > Extratos > Afiliado |
| Reports | Extract_franchise | Extract_franchise | `/Reports/Extract_franchise` | Admin:Relatórios > Extratos > Franquia<br>Administrativo:Relatórios > Extratos > Franquia |
| Reports | ExtractByfranchise | ExtractByfranchise | `/Reports/ExtractByfranchise` | Franqueado:Relatórios > Extratos > Franquia<br>ADM Franqueado:Relatórios > Extratos > Franquia |
| Reports | Extract_master | Extract_master | `/Reports/Extract_master` | Admin:Relatórios > Extratos > Master<br>Administrativo:Relatórios > Extratos > Master |
| Reports | Extract_executive | Extract_executive | `/Reports/Extract_executive` | Admin:Relatórios > Extratos > Executivo<br>Administrativo:Relatórios > Extratos > Executivo |
| Reports | Extract_franchising | Extract_franchising | `/Reports/Extract_franchising` | Admin:Relatórios > Extratos > Permute > Franchising<br>Administrativo:Relatórios > Extratos > Permute > Franchising |
| Reports | Extract_marketing | Extract_marketing | `/Reports/Extract_marketing` | Admin:Relatórios > Extratos > Permute > Marketing<br>Administrativo:Relatórios > Extratos > Permute > Marketing |
| Reports | Extract_PermuteRoyalties | Extract_PermuteRoyalties | `/Reports/Extract_PermuteRoyalties` | Admin:Relatórios > Extratos > Permute > Royalties<br>Administrativo:Relatórios > Extratos > Permute > Royalties |
| Reports | HistoryTransaction | HistoryTransaction | `/Reports/HistoryTransaction` | Admin:Relatórios > Histórico Transação<br>Franqueado:Relatórios > Histórico Transação<br>Executivo:Relatórios > Histórico Transação<br>Administrativo:Relatórios > Histórico Transação<br>Marketing:Relatórios > Histórico Transação<br>ADM Franqueado:Relatórios > Histórico Transação |
| Reports | AffiliateBilling | AffiliateBilling | `/Reports/AffiliateBilling` | Admin:Relatórios > Faturamento > Por afiliado<br>Executivo:Relatórios > Faturamento > Pré-Faturamento Afiliado<br>Administrativo:Relatórios > Faturamento > Por afiliado |
| Reports | BillingProjection | BillingProjection | `/Reports/BillingProjection` | Administrativo:Relatórios > Projeção Afiliado |
| Reports | FranchiseBilling | FranchiseBilling | `/Reports/FranchiseBilling` | Admin:Relatórios > Faturamento > Por franquia<br>Master:Relatórios > Faturamento > Faturamento franquia<br>Franqueado:Relatórios > Faturamento > Faturamento Franquia<br>Administrativo:Relatórios > Faturamento > Por franquia<br>ADM Franqueado:Relatórios > Faturamento > Faturamento Franquia |
| Reports | BalanceControl | BalanceControl | `/Reports/BalanceControl` | Admin:Relatórios > Controle de saldo<br>Administrativo:Relatórios > Controle de saldo |
| Reports | TransactionVolume | TransactionVolume | `/Reports/TransactionVolume` | Admin:Relatórios > Controle de compras<br>Franqueado:Relatórios > Controle de compras<br>Administrativo:Relatórios > Extratos > Controle de compras<br>Marketing:Relatórios > Controle de compras<br>ADM Franqueado:Relatórios > Controle de compras |
| Reports | AffiliateOperatingByFranchise | AffiliateOperatingByFranchise | `/Reports/AffiliateOperating/Franchise` | Franqueado:Relatórios > Lista de Afiliados Operando<br>ADM Franqueado:Relatórios > Lista de Afiliados Operando |
| Reports | MasterBilling | MasterBilling | `/Reports/MasterBilling` | Admin:Relatórios > Faturamento > Master<br>Administrativo:Relatórios > Faturamento > Master |
| Reports | ExecutiveCommittee | ExecutiveCommittee | `/Reports/ExecutiveCommittee` | Master:Relatórios > Faturamento > Comissão Executivo |
| Reports | RankingCommissiom | RankingCommissiom | `/Reports/Chart/RankingCommissiom` | Admin:Relatórios > Faturamento > Analítico > Histórico Comissão<br>Administrativo:Relatórios > Faturamento > Analítico > Histórico Comissão |
| Reports | RankingBillingTotal | RankingBillingTotal | `/Reports/Chart/RankingBillingTotal` | Admin:Relatórios > Faturamento > Analítico > Ranking Faturamento Total<br>Administrativo:Relatórios > Faturamento > Analítico > Ranking Faturamento Total |
| Reversal | Index | Index | `/Reversal/Index` | Admin:Lançamentos > Estorno |
| Store | Index | Index | `/Store/Index` |  |
| Store | Service | Service | `/Store/Service` | Admin:Cadastro > Produtos > Serviços<br>Master:Cadastro > Produtos > Serviços<br>Franqueado:Cadastro > Produtos > Serviços<br>Executivo:Cadastro > Produtos > Serviços<br>Administrativo:Cadastro > Produtos > Serviços<br>Marketing:Cadastro > Produtos > Serviços<br>ADM Franqueado:Cadastro > Produtos > Serviços |
| Store | Product | Product | `/Store/Product` | Admin:Cadastro > Produtos > Produtos<br>Master:Cadastro > Produtos > Produtos<br>Franqueado:Cadastro > Produtos > Produtos<br>Executivo:Cadastro > Produtos > Produtos<br>Administrativo:Cadastro > Produtos > Produtos<br>Marketing:Cadastro > Produtos > Produtos<br>ADM Franqueado:Cadastro > Produtos > Produtos |
| Store | Query | Query | `/Store/Query` | Admin:Cadastro > Produtos > Consulta<br>Master:Cadastro > Produtos > Consulta<br>Franqueado:Cadastro > Produtos > Consulta<br>Executivo:Cadastro > Produtos > Consulta<br>Administrativo:Cadastro > Produtos > Consulta<br>Marketing:Cadastro > Produtos > Consulta<br>ADM Franqueado:Cadastro > Produtos > Consulta |
| Survey | PerformanceFranchise | PerformanceFranchise | `/Survey/PerformanceFranchise` | Admin:Relatórios > Enquete Permute > Performance Franquia<br>Administrativo:Relatórios > Enquete Permute > Performance Franquia |
| User | Administrator | Administrator | `/User/Administrator` | Admin:Cadastro > Usuário |
| User | Reports | Reports | `/User/Reports` | Administrativo:Cadastro > Usuário |

## Inventário de controllers

| Controller | BaseRoute | Ações | Views |
|---|---|---|---|
| Account | `Account` | 8 | 4 |
| Affiliate | `Affiliate` | 21 | 9 |
| Agreement | `Agreement` | 5 | 3 |
| Base | `Base` | 0 | 0 |
| Billing | `Billing` | 9 | 4 |
| Contracts | `Contracts` | 8 | 4 |
| DashBoard | `beta/dashboard` | 7 | 3 |
| Documents | `Documents` | 3 | 3 |
| Download | `Download` | 12 | 0 |
| Error | `Error` | 4 | 1 |
| Executive | `Executive` | 7 | 6 |
| FeedBack | `FeedBack` | 3 | 1 |
| Filter | `Filter` | 8 | 0 |
| Franchise | `Franchise` | 5 | 4 |
| Franchising | `Permute/Franchising` | 2 | 2 |
| Home | `Home` | 38 | 25 |
| Login | `Login` | 6 | 4 |
| Marketing | `Marketing` | 11 | 6 |
| MarketPlace | `MarketPlace` | 18 | 15 |
| Master | `Master` | 8 | 7 |
| Notifications | `Notifications` | 7 | 6 |
| PendingTransaction | `PendingTransaction` | 14 | 3 |
| PermuteBank | `PermuteBank` | 10 | 6 |
| Plans | `Plans` | 7 | 7 |
| ProductCategory | `ProductCategory` | 5 | 2 |
| Projection | `Projection` | 17 | 8 |
| Prospect | `Prospect` | 19 | 11 |
| QueryCNPJ | `querycnpj` | 2 | 2 |
| Register | `Register` | 37 | 32 |
| Registration | `beta/cadastro` | 6 | 3 |
| Release | `Release` | 13 | 6 |
| Reports | `Reports` | 54 | 25 |
| Reversal | `Reversal` | 3 | 1 |
| Store | `Store` | 12 | 6 |
| Survey | `Survey` | 2 | 1 |
| User | `User` | 10 | 5 |

## Ações por controller

### Account

- `Index` — `/Account/Index` — view `Index`
- `EmailRecovery` — `/Account/EmailRecovery` — view `EmailRecovery`
- `Login` — `/Account/Login` — sem view direta
- `Verify2FA` — `/Account/Verify2FA` — view `Verify2FA`
- `Verify2FA` — `/Account/Verify2FA` — view `Verify2FA`
- `ResendCode` — `/Account/ResendCode` — sem view direta
- `SessionExpired` — `/Account/SessionExpired` — view `SessionExpired`
- `Logout` — `/Account/Logout` — sem view direta

### Affiliate

- `Reports` — `/Affiliate/Reports` — view `Reports`
- `FrachiseReports` — `/Affiliate/FrachiseReports` — sem view direta
- `ExecutivePortfolio` — `/Affiliate/Executive/Portfolio` — sem view direta
- `RegisterAffiliate` — `/Affiliate/Include/{prospectId:int}` — sem view direta
- `LoadNewAffiliate` — `/Affiliate/LoadNewAffiliate` — sem view direta
- `CreateAffiliate` — `/Affiliate/CreateAffiliate/{prospectId:int}` — view `CreateAffiliate`
- `LoadEdit` — `/Affiliate/LoadEdit` — sem view direta
- `UpdateAffiliateByFranchise` — `/Affiliate/UpdateAffiliateByFranchise` — sem view direta
- `UpdateEnterprise` — `/Affiliate/UpdateEnterprise` — sem view direta
- `UpdateLogoAffiliate` — `/Affiliate/UpdateLogoAffiliate` — sem view direta
- `UpdateStatus` — `/Affiliate/UpdateStatus` — sem view direta
- `UpdatePlan` — `/Affiliate/UpdatePlan` — sem view direta
- `UpdateHierarchie` — `/Affiliate/UpdateHierarchie` — sem view direta
- `QueryExistCPF` — `/Affiliate/QueryExistCPF` — sem view direta
- `GenerateQRCodeAffiliate` — `/Affiliate/GenerateQRCodeAffiliate` — sem view direta
- `GenerateQRCodeForDisplayAffiliate` — `/Affiliate/GenerateQRCodeForDisplayAffiliate` — sem view direta
- `QueryAffiliateBankAccountDetails` — `/Affiliate/bank/details/account` — sem view direta
- `ListDocuments` — `/Affiliate/list/documents` — sem view direta
- `ListUpdateHistory` — `/Affiliate/list/updateHistory` — sem view direta
- `UploadDocument` — `/Affiliate/Upload/Document` — sem view direta
- `Search` — `/Affiliate/Search/{filter}/{search}/{status}` — sem view direta

### Agreement

- `Index` — `/Agreement/Index` — view `Index`
- `Create` — `/Agreement/Create` — sem view direta
- `ModalDetails` — `/Agreement/ModalDetails` — sem view direta
- `ModalCanceledContract` — `/Agreement/ModalCanceledContract` — sem view direta
- `CanceledContract` — `/Agreement/CanceledContract` — sem view direta

### Base


### Billing

- `Index` — `/Billing/Index` — sem view direta
- `All` — `/Billing/All` — view `All`
- `Master` — `/Billing/Master` — sem view direta
- `Franchise` — `/Billing/Franchise` — view `Franchise`
- `Executive` — `/Billing/Executive` — view `Executive`
- `ByExecutive` — `/Billing/ByExecutive/{id:int}` — sem view direta
- `Faturamento` — `/Billing/Faturamento` — view `Faturamento`
- `ListBillingExecutiveTotal` — `/Billing/Executive/List/Total` — sem view direta
- `ListBillingExecutiveByFranchise` — `/Billing/Executive/List/ByFranchise` — sem view direta

### Contracts

- `NewContract` — `/Contracts/NewContract` — view `NewContract`
- `ContractPreview` — `/Contracts/ContractPreview` — sem view direta
- `CreateContract` — `/Contracts/CreateContract` — sem view direta
- `ContractConsultation` — `/Contracts/ContractConsultation` — view `ContractConsultation`
- `ContractConsultation2` — `/Contracts/ContractConsultation2` — sem view direta
- `LoadViewConceledContract` — `/Contracts/LoadViewConceledContract` — sem view direta
- `CanseledContract` — `/Contracts/CanseledContract` — sem view direta
- `ContractDatails` — `/Contracts/ContractDatails` — sem view direta

### DashBoard

- `Index` — `/beta/dashboard/Index` — view `Index`
- `ListCharts` — `/beta/dashboard/List/Charts` — sem view direta
- `ListChartsByUser` — `/beta/dashboard/List/Charts/ByUser` — sem view direta
- `UpdateListCharts` — `/beta/dashboard/update/list/charts` — sem view direta
- `Franchise` — `/beta/dashboard/Franchise` — view `Franchise`
- `ChartModule` — `/beta/dashboard/ChartModule/{period}/{franchises}/{types}` — sem view direta
- `ChartRankingBillingTotal` — `/beta/dashboard/ChartRankingBillingTotal` — sem view direta

### Documents

- `Index` — `/Documents/Index` — view `Index`
- `UploadDocuments` — `/Documents/UploadDocuments` — sem view direta
- `UpgradeDocuments` — `/Documents/UpgradeDocuments` — sem view direta

### Download

- `Index` — `/Download/Index` — sem view direta
- `ExtractAffiliateExcel` — `/Download/ExtractAffiliateExcel` — sem view direta
- `ReportProjectionFranchise` — `/Download/ReportProjectionFranchise` — sem view direta
- `BillingAffiliate` — `/Download/BillingAffiliate` — sem view direta
- `ExtractFranchiseExcel` — `/Download/ExtractFranchiseExcel` — sem view direta
- `BillingByFranchise` — `/Download/BillingByFranchise` — sem view direta
- `BillingByFranchisePdf` — `/Download/BillingByFranchisePdf` — sem view direta
- `BillingByMaster` — `/Download/BillingByMaster` — sem view direta
- `BillingByMasterPdf` — `/Download/BillingByMasterPdf` — sem view direta
- `ExtractAffiliatePdf` — `/Download/ExtractAffiliatePdf` — sem view direta
- `AffiliateInvoiceCustom` — `/Download/affiliate/invoice/pdf` — sem view direta
- `AffiliateInvoice` — `/Download/pdf/affiliate/invoice` — sem view direta

### Error

- `Index` — `/Error/Index` — sem view direta
- `StatusCode` — `/Error/StatusCode` — sem view direta
- `Error2` — `/Error/Error2` — sem view direta
- `PageNotFound` — `/Error/PageNotFound` — sem view direta

### Executive

- `Index` — `/Executive/Index` — view `Index`
- `LoadField` — `/Executive/LoadField` — sem view direta
- `LoadEdit` — `/Executive/LoadEdit` — sem view direta
- `ListExecutivePortfolioByFranchise` — `/Executive/ListExecutivePortfolioByFranchise` — sem view direta
- `ListAffiliate` — `/Executive/ListAffiliate` — sem view direta
- `DeleteWallet` — `/Executive/DeleteWallet` — sem view direta
- `RemoveAffiliateWallet` — `/Executive/RemoveAffiliateWallet` — sem view direta

### FeedBack

- `Exists` — `/FeedBack/Exists` — sem view direta
- `FranchisePerformance` — `/FeedBack/FranchisePerformance` — sem view direta
- `FormFranchisePerformance` — `/FeedBack/formFranchisePerformance` — sem view direta

### Filter

- `AffiliateByFranchese` — `/Filter/AffiliateByFranchese` — sem view direta
- `FranchiseByMaster` — `/Filter/FranchiseByMaster` — sem view direta
- `UsersByFranchiseOrMaster` — `/Filter/UsersByFranchiseOrMaster` — sem view direta
- `GetUsersByHierarchie` — `/Filter/GetUsersByHierarchie` — sem view direta
- `FiltersNotifications` — `/Filter/FiltersNotifications` — sem view direta
- `Cnpj` — `/Filter/Cnpj` — sem view direta
- `Cpf` — `/Filter/Cpf` — sem view direta
- `Email` — `/Filter/Email` — sem view direta

### Franchise

- `Reports` — `/Franchise/Reports` — view `Reports`
- `RankingFranchise` — `/Franchise/RankingFranchise` — sem view direta
- `RegisterFranchise` — `/Franchise/RegisterFranchise` — sem view direta
- `LoadEdit` — `/Franchise/LoadEdit` — sem view direta
- `QueryAccount` — `/Franchise/Bank/Account/Details` — sem view direta

### Franchising

- `Index` — `/Permute/Franchising/Report` — view `Index`
- `QueryAccount` — `/Permute/Franchising/Bank/Account/Details` — sem view direta

### Home

- `Index` — `/Home/Index` — view `Index`
- `Administrator` — `/Home/Administrador/Dashboard` — view `Administrator`
- `Franchise` — `/Home/Franchise/Dashboard` — view `Franchise`
- `Executive` — `/Home/Executivo/Dashboard` — view `Executive`
- `Marketing` — `/Home/Marketing/Dashboard` — view `Marketing`
- `Privacy` — `/Home/Privacy` — view `Privacy`
- `WelconeAffiliate` — `/Home/WelconeAffiliate` — view `WelconeAffiliate`
- `CurrentBilling` — `/Home/CurrentBilling` — sem view direta
- `LoadChartsHistoryCommission` — `/Home/LoadChartsHistoryCommission` — sem view direta
- `LoadChartsHistoryCommissionByFranchise` — `/Home/LoadChartsHistoryCommissionByFranchise` — sem view direta
- `ListFranchise` — `/Home/ListFranchise` — sem view direta
- `ChartsPieAffiliatesOperatingBy` — `/Home/ChartsPieAffiliatesOperatingBy` — sem view direta
- `LoadChartsCommission` — `/Home/LoadChartsCommission` — sem view direta
- `LoadChartsAnticipation` — `/Home/LoadChartsAnticipation` — sem view direta
- `LoadChartsAffiliation` — `/Home/LoadChartsAffiliation` — sem view direta
- `LoadChartsMaintenance` — `/Home/LoadChartsMaintenance` — sem view direta
- `LoadChartsConsolidatedFull` — `/Home/LoadChartsConsolidatedFull` — sem view direta
- `LoadChartsFunnelAffiliate` — `/Home/LoadChartsFunnelAffiliate` — sem view direta
- `LoadChartsFunnelFranshese` — `/Home/LoadChartsFunnelFranshese` — sem view direta
- `LoadChartsCommissionByFranshese` — `/Home/LoadChartsCommissionByFranshese` — sem view direta
- `LoadChartsCommissionByMaster` — `/Home/LoadChartsCommissionByMaster` — sem view direta
- `LoadChartsCommissionByExecutive` — `/Home/LoadChartsCommissionByExecutive` — sem view direta
- `LoadChartsConsolidatedByFranchise` — `/Home/LoadChartsConsolidatedByFranchise` — sem view direta
- `LoadChartsConsolidatedByMaster` — `/Home/LoadChartsConsolidatedByMaster` — sem view direta
- `LoadChartsRankingFranchise` — `/Home/LoadChartsRankingFranchise` — sem view direta
- `LoadChartsRankingExecutive` — `/Home/LoadChartsRankingExecutive` — sem view direta
- `LoadChartsBalanceUps` — `/Home/LoadChartsBalanceUps` — sem view direta
- `LoadChartsPieClientByFranchise` — `/Home/LoadChartsPieClientByFranchise` — sem view direta
- `LoadChartsPieMovimmentUpByFranchise` — `/Home/LoadChartsPieMovimmentUpByFranchise` — sem view direta
- `LoadChartsPieAffiliatesOperating` — `/Home/LoadChartsPieAffiliatesOperating` — sem view direta
- `LoadChartsPieAffiliatesOperatingByFranchise` — `/Home/LoadChartsPieAffiliatesOperatingByFranchise` — sem view direta
- `LoadChartsPieAffiliatesOperatingByExecutive` — `/Home/LoadChartsPieAffiliatesOperatingByExecutive` — sem view direta
- `LoadChartsBarCurrentBilling` — `/Home/LoadChartsBarCurrentBilling` — sem view direta
- `LoadChartsBarHistotyBilling` — `/Home/LoadChartsBarHistotyBilling` — sem view direta
- `LoadChartsMovementBetweenFranchises` — `/Home/LoadChartsMovementBetweenFranchises` — sem view direta
- `LoadChartInvoiceExecutive` — `/Home/LoadChartInvoiceExecutive` — sem view direta
- `MovementBetweenFranchises` — `/Home/MovementBetweenFranchises` — sem view direta
- `Error` — `/Home/Error` — sem view direta

### Login

- `Index` — `/Login/Index` — view `Index`
- `Logout` — `/Login/Logout` — sem view direta
- `EmailRecovery` — `/Login/EmailRecovery` — view `EmailRecovery`
- `SendCode` — `/Login/SendCode` — sem view direta
- `Recover` — `/Login/Recover` — view `Recover`
- `ResetPassword` — `/Login/ResetPassword` — sem view direta

### Marketing

- `Index` — `/Marketing/Index` — view `Index`
- `UploadNewBanners` — `/Marketing/UploadNewBanners` — sem view direta
- `FilterAffiliate` — `/Marketing/FilterAffiliate` — sem view direta
- `FilterCategory` — `/Marketing/FilterCategory` — sem view direta
- `FilterProductsByCategory` — `/Marketing/FilterProductsByCategory` — sem view direta
- `PostLoadCategory` — `/Marketing/PostLoadCategory` — sem view direta
- `GetListBannersByStatus` — `/Marketing/GetListBannersByStatus` — sem view direta
- `GetBannerById` — `/Marketing/Banner/{id:int}` — sem view direta
- `GetViewBannerById` — `/Marketing/View/Banner/{id:int}` — sem view direta
- `HitsPerDay` — `/Marketing/Chart/HitsPerDay` — sem view direta
- `MostViewedProducts` — `/Marketing/Chart/MostViewedProducts` — sem view direta

### MarketPlace

- `Index` — `/MarketPlace/home` — view `Index`
- `GetCategoriesJson` — `/MarketPlace/categories/json` — sem view direta
- `ByCategory` — `/MarketPlace/categoria` — view `ByCategory`
- `Register` — `/MarketPlace/registrations` — sem view direta
- `ListProducts` — `/MarketPlace/{type}/list` — sem view direta
- `ListProductsByAffiliate` — `/MarketPlace/{type}/list/affiliate` — sem view direta
- `DataUserDetailsBank` — `/MarketPlace/data/user/details/bank` — sem view direta
- `LatestProducts` — `/MarketPlace/LatestProducts` — sem view direta
- `BestSellers` — `/MarketPlace/BestSellers` — sem view direta
- `ProductsById` — `/MarketPlace/ProductsById` — sem view direta
- `EditProductsById` — `/MarketPlace/edit/ProductsById` — sem view direta
- `UpdateStatosProduct` — `/MarketPlace/product/{id:int}/status` — sem view direta
- `ExpirationDate` — `/MarketPlace/ExpirationDate` — sem view direta
- `AmountOfExpiredProducts` — `/MarketPlace/AmountOfExpiredProducts` — sem view direta
- `ProductsByCategory` — `/MarketPlace/query/products/byCategory` — sem view direta
- `LoadShopPayment` — `/MarketPlace/load/shop/payment` — sem view direta
- `ListBanners` — `/MarketPlace/list/banners` — sem view direta
- `TransactionMarketplace` — `/MarketPlace/transaction/sales` — sem view direta

### Master

- `Reports` — `/Master/Reports` — view `Reports`
- `RegisterFranchise` — `/Master/RegisterMaster` — sem view direta
- `LoadEdit` — `/Master/LoadEdit` — sem view direta
- `MasterRegister` — `/Master/cadastro` — view `MasterRegister`
- `ListFranchiseByMaster` — `/Master/cadastro/lista/franquia` — view `ListFranchiseByMaster`
- `FranchisiDetailsById` — `/Master/details/franchisi/byMaster` — sem view direta
- `ListAffiliates` — `/Master/cadastro/lista/afiliados` — view `ListAffiliates`
- `AffiliateDetailsById` — `/Master/details/Affiliate/byMaster` — sem view direta

### Notifications

- `Index` — `/Notifications/Index` — view `Index`
- `CreateNewNotification` — `/Notifications/CreateNewNotification` — sem view direta
- `DeleteNotifications` — `/Notifications/delete/{id}` — sem view direta
- `UpdateStatusNotifications` — `/Notifications/open/message/{id}` — sem view direta
- `NotificationsById` — `/Notifications/message/{id}` — sem view direta
- `GetMessagesPerUser` — `/Notifications/user/messages` — sem view direta
- `GetNotificationBellPartial` — `/Notifications/GetNotificationBellPartial` — sem view direta

### PendingTransaction

- `Index` — `/PendingTransaction/Index` — view `Index`
- `Configurations` — `/PendingTransaction/Register/Config` — view `Configurations`
- `ServiceStatus` — `/PendingTransaction/Service/Status` — sem view direta
- `SeviceIncludeUser` — `/PendingTransaction/Sevice/Include/User` — sem view direta
- `ServiceRemoveUser` — `/PendingTransaction/Service/Remove/User` — sem view direta
- `ServiceLimitTransaction` — `/PendingTransaction/Service/Limit/Transaction/{value}` — sem view direta
- `ServiceConfigurationNotifications` — `/PendingTransaction/Service/Configuration/Notifications` — sem view direta
- `ListAuthorizedUsers` — `/PendingTransaction/List/Authorized/Users` — sem view direta
- `ListPending` — `/PendingTransaction/List/Pending` — sem view direta
- `ListPendingExecution` — `/PendingTransaction/List/Pending/Execution` — sem view direta
- `ListExecuted` — `/PendingTransaction/List/Executed` — sem view direta
- `ListDisapproved` — `/PendingTransaction/List/Disapproved` — sem view direta
- `Homologation` — `/PendingTransaction/Service/homologation/{identifier:int}/{status:bool}/{description}` — sem view direta
- `Execution` — `/PendingTransaction/Service/Execution/{identifier:int}` — sem view direta

### PermuteBank

- `Index` — `/PermuteBank/Index` — sem view direta
- `CreditRequest` — `/PermuteBank/solicitacao/credito` — view `CreditRequest`
- `CreditAnalysis` — `/PermuteBank/CreditAnalysis` — view `CreditAnalysis`
- `CreditConsultation` — `/PermuteBank/CreditConsultation` — sem view direta
- `LoadCreditAnalysis` — `/PermuteBank/LoadCreditAnalysis` — sem view direta
- `UpdateCreditPermuteBank` — `/PermuteBank/UpdateCreditPermuteBank` — sem view direta
- `CreditAnalysisSelulation` — `/PermuteBank/CreditAnalysisSelulation` — sem view direta
- `HistoryMovimentAndCreditAnalysis` — `/PermuteBank/history/MovimentAndCreditAnalysis` — sem view direta
- `FormCreditRequest` — `/PermuteBank/form/credit/request` — sem view direta
- `CreditApproved` — `/PermuteBank/Credito/Aprovado` — view `CreditApproved`

### Plans

- `Index` — `/Plans/Index` — sem view direta
- `PlansByAffiliates` — `/Plans/PlansByAffiliates` — view `PlansByAffiliates`
- `Franchise` — `/Plans/Franchise` — view `Franchise`
- `Affiliate` — `/Plans/Affiliate` — view `Affiliate`
- `PlanById` — `/Plans/PlanById` — sem view direta
- `ToDefinePlans` — `/Plans/ToDefinePlans` — sem view direta
- `CreatePlanFranchise` — `/Plans/CreateNewPlan` — sem view direta

### ProductCategory

- `Index` — `/ProductCategory/Index` — view `Index`
- `List` — `/ProductCategory/List` — sem view direta
- `Create` — `/ProductCategory/Create` — sem view direta
- `Update` — `/ProductCategory/Update` — sem view direta
- `Delete` — `/ProductCategory/Delete/{id}` — sem view direta

### Projection

- `Index` — `/Projection/Index` — view `Index`
- `ListFranchise` — `/Projection/list/franchise` — view `ListFranchise`
- `ByFranchise` — `/Projection/by/franchise/{id:int}` — view `ByFranchise`
- `LoadProjection` — `/Projection/LoadProjection` — view `LoadProjection`
- `LoadProjectionById` — `/Projection/LoadProjectionById/{id:int}` — sem view direta
- `ListAnalysis` — `/Projection/ListAnalysis` — view `ListAnalysis`
- `ListAnalysisByFranchise` — `/Projection/ListAnalysisByFranchise` — sem view direta
- `GoalControl` — `/Projection/GoalControl/{projectionId:int}` — sem view direta
- `Franchise` — `/Projection/Franchise` — view `Franchise`
- `Executive` — `/Projection/Executive` — view `Executive`
- `UpdateMatriz` — `/Projection/Update/Matriz` — sem view direta
- `UpdateFranchise` — `/Projection/Update/Franchise` — sem view direta
- `UpdateExecutive` — `/Projection/Update/Executive` — sem view direta
- `ChartMatrizTotal` — `/Projection/chart/matriz/total` — sem view direta
- `ChartFranchiseTotal` — `/Projection/chart/franchise/total` — sem view direta
- `ChartFranchiseIdTotal` — `/Projection/chart/{franchise:int}/total` — sem view direta
- `ChartExecutivoTotal` — `/Projection/chart/executive/total` — sem view direta

### Prospect

- `Index` — `/Prospect/Index` — view `Index`
- `NewProspect` — `/Prospect/NewProspect/{cnpj}` — view `NewProspect`
- `TimeLine` — `/Prospect/TimeLine` — view `TimeLine`
- `Affiliate` — `/Prospect/Affiliate` — view `Affiliate`
- `Franchise` — `/Prospect/Franchise` — view `Franchise`
- `CreateProspect` — `/Prospect/CreateNewProspectAffiliate` — sem view direta
- `CreateProspectFranchese` — `/Prospect/CreateProspectFranchese` — sem view direta
- `UpdateProspectFranchese` — `/Prospect/UpdateProspectFranchese` — sem view direta
- `LoadInclude` — `/Prospect/LoadInclude` — sem view direta
- `LoadIncludeProspectFranchese` — `/Prospect/LoadIncludeProspectFranchese` — sem view direta
- `LoadProspectDetails` — `/Prospect/LoadProspectDetails` — sem view direta
- `LoadProspectFrancheseDetails` — `/Prospect/LoadProspectFrancheseDetails` — sem view direta
- `GetListFunnel` — `/Prospect/GetListFunnel` — sem view direta
- `NewHistoricProspect` — `/Prospect/NewHistoricProspect` — sem view direta
- `AddResponsibleProspect` — `/Prospect/AddResponsibleProspect` — sem view direta
- `ListProspectAffiliate` — `/Prospect/List/All` — sem view direta
- `ListProspectByStatus` — `/Prospect/List/{status}` — sem view direta
- `ChartListAffiliate` — `/Prospect/Chart/Prospect/Affiliate` — sem view direta
- `IncludeNoteHistory` — `/Prospect/IncludeNoteHistory/{prospectId:int}` — sem view direta

### QueryCNPJ

- `Index` — `/querycnpj/Index` — view `Index`
- `Cnpj` — `/querycnpj/cnpj` — sem view direta

### Register

- `Service` — `/Register/Service` — view `Service`
- `CreateMaster` — `/Register/CreateMaster` — sem view direta
- `EditMaster` — `/Register/EditMaster` — sem view direta
- `CreateFrenchese` — `/Register/CreateFrenchese` — sem view direta
- `EditFranchese` — `/Register/EditFranchese` — sem view direta
- `CreateAfilliate` — `/Register/CreateAfilliate` — sem view direta
- `EditAfilliate` — `/Register/EditAfilliate` — sem view direta
- `UpdateEnterprise` — `/Register/UpdateEnterprise` — sem view direta
- `UpdateStatus` — `/Register/UpdateStatus` — sem view direta
- `UpdatePlan` — `/Register/UpdatePlan` — sem view direta
- `UpdateHierarchie` — `/Register/UpdateHierarchie` — sem view direta
- `UpdateOwner` — `/Register/UpdateOwner` — sem view direta
- `UpdateAddressOwner` — `/Register/UpdateAddressOwner` — sem view direta
- `QueryExistCPF` — `/Register/QueryExistCPF` — sem view direta
- `GenerateQRCodeAffiliate` — `/Register/GenerateQRCodeAffiliate` — sem view direta
- `GenerateQRCodeForDisplayAffiliate` — `/Register/GenerateQRCodeForDisplayAffiliate` — sem view direta
- `GetExecutiveByFranchese` — `/Register/GetExecutiveByFranchese` — sem view direta
- `CreateUser` — `/Register/CreateUser` — sem view direta
- `EditUser` — `/Register/EditUser` — sem view direta
- `Plans` — `/Register/Plans` — view `Plans`
- `ToDefinePlans` — `/Register/ToDefinePlans` — sem view direta
- `LoadCridPlans` — `/Register/LoadCridPlans` — sem view direta
- `CategoryProducts` — `/Register/CategoryProducts` — view `CategoryProducts`
- `InsertCategoryProducts` — `/Register/InsertCategoryProducts` — sem view direta
- `LoadListCategoryProducts` — `/Register/LoadListCategoryProducts` — sem view direta
- `InsertQuerySerasa` — `/Register/InsertQuerySerasa` — sem view direta
- `IncludeQuerySerasa` — `/Register/IncludeQuerySerasa` — sem view direta
- `QuerySerasaTop10` — `/Register/QuerySerasaTop10` — sem view direta
- `QuerySerasaById` — `/Register/QuerySerasaById` — sem view direta
- `NewRegister` — `/Register/NewRegister` — sem view direta
- `LoadEdit` — `/Register/LoadEdit` — sem view direta
- `LoadFranchiseStatic` — `/Register/LoadFranchiseStatic` — sem view direta
- `MyProfile` — `/Register/MyProfile` — view `MyProfile`
- `LoadsCustomerList` — `/Register/LoadsCustomerList` — sem view direta
- `HierarchyControl` — `/Register/HierarchyControl` — view `HierarchyControl`
- `CommissionControl` — `/Register/CommissionControl` — view `CommissionControl`
- `UpdateCommisionExecutive` — `/Register/UpdateCommisionExecutive` — sem view direta

### Registration

- `Index` — `/beta/cadastro/Index` — sem view direta
- `Plans` — `/beta/cadastro/plano` — sem view direta
- `Franchising` — `/beta/cadastro/franqueadora` — sem view direta
- `Franchise` — `/beta/cadastro/franquia` — sem view direta
- `Affiliate` — `/beta/cadastro/afiliado` — sem view direta
- `Products` — `/beta/cadastro/Produtos` — sem view direta

### Release

- `Negotiate` — `/Release/Negotiate` — view `Negotiate`
- `EditNegotiate` — `/Release/EditNegotiate` — sem view direta
- `Transfer` — `/Release/Transfer` — view `Transfer`
- `TransferByFranchise` — `/Release/TransferByFranchise` — view `TransferByFranchise`
- `TransferByFranchising` — `/Release/TransferByFranchising` — view `TransferByFranchising`
- `Tranfer` — `/Release/CreateNewTransfer` — sem view direta
- `Transaction` — `/Release/CreateNewTransferNegociate` — sem view direta
- `AdjustBilling` — `/Release/AdjustBilling` — view `AdjustBilling`
- `TransactionAdjustment` — `/Release/TransactionAdjustment` — sem view direta
- `QueryAdjustsByAfilliate` — `/Release/QueryAdjustsByAfilliate` — sem view direta
- `CanceledAdjust` — `/Release/Adjust/canceled` — sem view direta
- `QueryAffiliate` — `/Release/QueryAffiliate` — sem view direta
- `MovimentByAffiliate` — `/Release/MovimentByAffiliate` — sem view direta

### Reports

- `Extract_Affiliate` — `/Reports/Extract_Affiliate` — view `Extract_Affiliate`
- `ExecutiveExtractAffiliate` — `/Reports/executive/exetract/affiliate` — sem view direta
- `FranchisiExtractAffiliat` — `/Reports/franchisi/extract/affiliate` — sem view direta
- `MasterExtractAffiliat` — `/Reports/master/extract/affiliate` — sem view direta
- `Extract_franchise` — `/Reports/Extract_franchise` — view `Extract_franchise`
- `ExtractByfranchise` — `/Reports/ExtractByfranchise` — view `ExtractByfranchise`
- `Extract_master` — `/Reports/Extract_master` — view `Extract_master`
- `ExtractBymaster` — `/Reports/master/extract` — sem view direta
- `Extract_executive` — `/Reports/Extract_executive` — view `Extract_executive`
- `ExtractByexecutive` — `/Reports/ExtractByexecutive` — sem view direta
- `Extract_franchising` — `/Reports/Extract_franchising` — view `Extract_franchising`
- `Extract_marketing` — `/Reports/Extract_marketing` — view `Extract_marketing`
- `Extract_PermuteRoyalties` — `/Reports/Extract_PermuteRoyalties` — view `Extract_PermuteRoyalties`
- `GetExecutiveByFranchise` — `/Reports/GetExecutiveByFranchise` — sem view direta
- `QueryExtractAffiliate` — `/Reports/QueryExtractAffiliate` — sem view direta
- `QueryExtractExecutive` — `/Reports/QueryExtractExecutive` — sem view direta
- `QueryExtractFranchise` — `/Reports/QueryExtractFranchise` — sem view direta
- `QueryExtractFranchising` — `/Reports/QueryExtractFranchising` — sem view direta
- `QueryExtractMarketing` — `/Reports/QueryExtractMarketing` — sem view direta
- `QueryExtractRoyalties` — `/Reports/QueryExtractRoyalties` — sem view direta
- `QueryExtractMaster` — `/Reports/QueryExtractMaster` — sem view direta
- `HistoryTransaction` — `/Reports/HistoryTransaction` — view `HistoryTransaction`
- `MasterHistoryTransaction` — `/Reports/Master/HistoryTransaction` — sem view direta
- `TransactionById` — `/Reports/TransactionById` — sem view direta
- `TransactionByPeriod` — `/Reports/TransactionByPeriod` — sem view direta
- `AffiliateBilling` — `/Reports/AffiliateBilling` — view `AffiliateBilling`
- `BillingProjection` — `/Reports/BillingProjection` — view `BillingProjection`
- `GridProjectionFranchise` — `/Reports/GridProjectionFranchise` — sem view direta
- `FilterAffiliatePreBilling` — `/Reports/FilterAffiliatePreBilling` — sem view direta
- `FranchiseBilling` — `/Reports/FranchiseBilling` — view `FranchiseBilling`
- `BalanceControl` — `/Reports/BalanceControl` — view `BalanceControl`
- `TransactionVolume` — `/Reports/TransactionVolume` — view `TransactionVolume`
- `AffiliateOperatingByFranchise` — `/Reports/AffiliateOperating/Franchise` — view `AffiliateOperatingByFranchise`
- `AffiliateOperatingData` — `/Reports/AffiliateOperating/Data` — sem view direta
- `TransactionVolumeData` — `/Reports/TransactionVolume/Data` — sem view direta
- `LastPurchaseByAffiliate` — `/Reports/Last/Purchase/Affiliate` — sem view direta
- `LastSalesByAffiliate` — `/Reports/Last/Sales/Affiliate` — sem view direta
- `LoadFranchiseBilling` — `/Reports/LoadFranchiseBilling` — sem view direta
- `LoadMasterBilling` — `/Reports/LoadMasterBilling` — sem view direta
- `GetAdjustmentListByMonth` — `/Reports/GetAdjustmentListByMonth` — sem view direta
- `MasterBilling` — `/Reports/MasterBilling` — view `MasterBilling`
- `ExecutiveCommittee` — `/Reports/ExecutiveCommittee` — view `ExecutiveCommittee`
- `ExecutiveBillingDetails` — `/Reports/ExecutiveBillingDetails` — sem view direta
- `AppVouchers` — `/Reports/app/Vouchers` — sem view direta
- `AppVouchersMarketplace` — `/Reports/app/VouchersMarketplace` — sem view direta
- `VouchersMarketplace` — `/Reports/VouchersMarketplace` — sem view direta
- `AffiliateInvoiceTemplate` — `/Reports/AffiliateInvoiceTemplate` — sem view direta
- `GeneratePdf` — `/Reports/GeneratePdf` — sem view direta
- `GeneratePdfFile` — `/Reports/GeneratePdf/File` — sem view direta
- `GeneratePdfV2` — `/Reports/GeneratePdfV2` — sem view direta
- `GeneratePdfMarketplace` — `/Reports/GeneratePdfMarketplace` — sem view direta
- `RankingCommissiom` — `/Reports/Chart/RankingCommissiom` — view `RankingCommissiom`
- `RankingBillingTotal` — `/Reports/Chart/RankingBillingTotal` — view `RankingBillingTotal`
- `ValidChartRankingCommissiom` — `/Reports/ValidChartRankingCommissiom` — sem view direta

### Reversal

- `Index` — `/Reversal/Index` — view `Index`
- `GetTransactionForReversal` — `/Reversal/GetTransactionForReversal` — sem view direta
- `PostReversal` — `/Reversal/formReversal` — sem view direta

### Store

- `Index` — `/Store/Index` — view `Index`
- `Service` — `/Store/Service` — view `Service`
- `Product` — `/Store/Product` — view `Product`
- `Query` — `/Store/Query` — view `Query`
- `QueryProducts` — `/Store/QueryProducts` — sem view direta
- `CreateProducts` — `/Store/CreateNewProducts` — sem view direta
- `CreateNewService` — `/Store/CreateNewService` — sem view direta
- `CreateNewProduct` — `/Store/CreateNewProduct` — sem view direta
- `ProductsByAffiliate` — `/Store/ProductsByAffiliate` — sem view direta
- `ProductsById` — `/Store/ProductsById` — sem view direta
- `LoadEditProductsById` — `/Store/LoadEditProductsById` — sem view direta
- `Calculate` — `/Store/Calculate` — sem view direta

### Survey

- `PerformanceFranchise` — `/Survey/PerformanceFranchise` — view `PerformanceFranchise`
- `GetFeedBackByFranchise` — `/Survey/GetFeedBackByFranchise` — sem view direta

### User

- `Administrator` — `/User/Administrator` — view `Administrator`
- `Reports` — `/User/Reports` — view `Reports`
- `RegisterUser` — `/User/RegisterUser` — sem view direta
- `CreateUser` — `/User/CreateUser` — sem view direta
- `Update` — `/User/Update` — sem view direta
- `Address` — `/User/Address` — sem view direta
- `Profile` — `/User/Profile` — sem view direta
- `LoadEdit` — `/User/LoadEdit` — sem view direta
- `GenerateNewPassword` — `/User/GenerateNewPassword` — sem view direta
- `Search` — `/User/Search` — sem view direta

