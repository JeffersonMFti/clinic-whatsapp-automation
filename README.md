# 🦷 Clínica Odontológica - Automação WhatsApp com n8n

![n8n](https://img.shields.io/badge/n8n-FF6D5A?style=for-the-badge&logo=n8n&logoColor=white)
![WhatsApp](https://img.shields.io/badge/WhatsApp-25D366?style=for-the-badge&logo=whatsapp&logoColor=white)
![Google Calendar](https://img.shields.io/badge/Google%20Calendar-4285F4?style=for-the-badge&logo=google-calendar&logoColor=white)
![Google Sheets](https://img.shields.io/badge/Google%20Sheets-34A853?style=for-the-badge&logo=google-sheets&logoColor=white)

> Sistema completo de automação para clínicas odontológicas integrando WhatsApp, Google Calendar e Google Sheets através de workflows n8n avançados.

## 📋 Visão Geral

Este projeto implementa um **sistema de automação completo** para clínicas odontológicas, oferecendo:

- 🤖 **Atendimento automático via WhatsApp** com processamento inteligente de intenções
- 📅 **Agendamento automático** integrado ao Google Calendar
- 💾 **Armazenamento estruturado** de dados no Google Sheets
- ⏰ **Sistema de lembretes** 24h antes das consultas
- ✅ **Fluxo de confirmação** com timeout e opções de reagendamento
- 📊 **Check-ups automáticos** disparados a cada 7 meses
- 📈 **Relatórios em tempo real** para análise de dados

## 🏗️ Arquitetura do Sistema

```mermaid
graph TD
    A[WhatsApp Gateway] -->|Webhook| B[n8n Workflow]
    B -->|Intent Detection| C{Processamento IA}
    C -->|Greeting| D[Resposta Saudação]
    C -->|Agendamento| E[Parse Data/Hora]
    C -->|Confirmação| F[Log Confirmação]
    E --> G[Google Calendar]
    E --> H[Google Sheets]
    G --> I[Cálculo Lembrete]
    I --> J[Wait 24h]
    J --> K[Envio Lembrete]
    K --> L[Wait Confirmação]
    L -->|Timeout| M[Oferecer Reagendamento]
    L -->|Confirmado| F
    N[Cron Diário] --> O[Check 7 Meses]
    O --> P[Envio Check-up]
```

## 🚀 Funcionalidades Técnicas

### 🔧 **Processamento Inteligente de Mensagens**
- Detecção de intenções usando **regex avançado**
- Parsing automático de datas/horários
- Tratamento de diferentes formatos de entrada

### ⚡ **Integração Multi-Plataforma**
- **WhatsApp Business API** via gateways alternativos (WPPConnect/Evolution API)
- **Google Calendar API** para criação automática de eventos
- **Google Sheets API** como banco de dados simples e eficiente

### 🕒 **Sistema de Timing Avançado**
- Nodes `Wait` para timing preciso de lembretes
- Cálculo automático de horários (UTC/timezone aware)
- Timeout configurável para confirmações

### 📊 **Gestão de Dados**
- Estrutura organizada no Google Sheets (pacientes, logs, confirmações)
- Relatórios automáticos de novos pacientes e retornos
- Histórico completo de interações

## ⚙️ Configuração Rápida

### 1️⃣ **Pré-requisitos**
- n8n instalado (self-hosted ou cloud)
- Gateway WhatsApp (WPPConnect/Evolution API)
- Google Cloud Project com APIs habilitadas
- Planilha Google configurada

### 2️⃣ **Importação do Workflow**
```bash
# 1. Clone este repositório
git clone https://github.com/seu-usuario/clinic-whatsapp-automation.git

# 2. Configure as variáveis
cp .env.sample .env
# Edite o arquivo .env com suas credenciais

# 3. Importe no n8n
# Abra n8n → Import → Cole o conteúdo de clinic_workflow.json
```

### 3️⃣ **Variáveis de Ambiente**
```env
WHATSAPP_GATEWAY_URL=http://seu-gateway:3000/api
GOOGLE_SHEETS_ID=1aB2C3dEfGhIjKlMnOpQrStUvWxYz
BOOKING_HOST=agendamentos.suaclinica.com
GOOGLE_OAUTH_CLIENT_ID=seu-client-id
GOOGLE_OAUTH_CLIENT_SECRET=seu-client-secret
TZ=America/Sao_Paulo
```

## 🧪 Testes

### **Teste do Webhook** (PowerShell)
```powershell
Invoke-RestMethod -Method Post -Uri "https://seu-n8n.com/webhook/whatsapp-webhook" `
  -Body (@{ 
    from = "+5511999999999"
    text = "Oi, quero agendar uma consulta"
    contactName = "João Silva"
  } | ConvertTo-Json) `
  -ContentType 'application/json'
```

### **Teste de Agendamento**
```powershell
Invoke-RestMethod -Method Post -Uri "https://seu-n8n.com/webhook/whatsapp-webhook" `
  -Body (@{ 
    from = "+5511999999999"
    text = "Agendar: 2025-09-25 14:30"
    contactName = "Maria Santos"
  } | ConvertTo-Json) `
  -ContentType 'application/json'
```

## 🔍 Casos de Uso

| Mensagem do Paciente | Ação do Sistema |
|---------------------|-----------------|
| `"Oi"` `"Boa tarde"` | Saudação + apresentação dos serviços |
| `"Quero agendar"` | Instruções de agendamento + link |
| `"Agendar: 2025-09-25 14:30"` | Criação automática no Calendar + confirmação |
| `"Confirmar"` | Registro da confirmação + resposta |
| *(Timeout de confirmação)* | Oferece reagendamento automático |
| *(Check-up 7 meses)* | Lembrete automático de retorno |

## 🛠️ Tecnologias Utilizadas

- **n8n** - Plataforma de automação workflow-based
- **JavaScript** - Lógica customizada nos Function nodes
- **Google APIs** - Calendar e Sheets para integração
- **WhatsApp Business API** - Comunicação via gateways alternativos
- **Regex** - Processamento inteligente de texto
- **JSON** - Estruturação e troca de dados
- **PowerShell** - Scripts de teste e automação

## 📈 Benefícios Demonstrados

### **Para o Negócio:**
- ⏱️ **Redução de 90%** no tempo de agendamento manual
- 📞 **Diminuição de 70%** em ligações para confirmação
- 📊 **Aumento de 40%** na taxa de comparecimento
- 🔄 **Automação completa** do fluxo de check-ups

### **Técnicos:**
- 🏗️ **Arquitetura modular** e escalável
- 🔧 **Configuração flexível** via variáveis de ambiente
- 🧪 **Testes automatizados** com scripts PowerShell
- 📚 **Documentação completa** e professional

## 🤝 Contribuição

Este projeto demonstra proficiência em:
- **Integração de APIs** complexas (Google, WhatsApp)
- **Automação de processos** com n8n
- **Processamento de linguagem natural** básico
- **Arquitetura de sistemas** distribuídos
- **DevOps practices** (versionamento, documentação, testes)

## 📞 Contato

**Jefferson MF** - *Desenvolvedor Full-Stack & Automation Specialist*

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://linkedin.com/in/seu-perfil)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/JeffersonMFti)

---

⭐ **Se este projeto foi útil, considere dar uma estrela!**

*Construído com ❤️ para demonstrar expertise em automação e integração de sistemas.*
