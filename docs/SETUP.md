# 🚀 Guia de Instalação Completo

## 📋 Índice
- [Pré-requisitos](#pré-requisitos)
- [Instalação do n8n](#instalação-do-n8n)
- [Configuração do Gateway WhatsApp](#configuração-do-gateway-whatsapp)
- [Configuração Google APIs](#configuração-google-apis)
- [Importação do Workflow](#importação-do-workflow)
- [Testes de Integração](#testes-de-integração)

## 📋 Pré-requisitos

### Software Necessário
- **Node.js** 18.x ou superior
- **n8n** (self-hosted ou cloud)
- **Docker** (opcional, para deployment)
- **Git** para clonagem do repositório

### Contas e Serviços
- 🌐 **Google Cloud Platform** com project criado
- 📱 **WhatsApp Business API** ou gateway alternativo
- 📉 **Google Sheets** com planilha criada
- 📅 **Google Calendar** ativo

## 🔧 Instalação do n8n

### Opção 1: Instalação Local
```bash
# Instalar n8n globalmente
npm install n8n -g

# Iniciar n8n
n8n start

# Acessar: http://localhost:5678
```

### Opção 2: Docker
```bash
# Criar volume persistente
docker volume create n8n_data

# Executar container
docker run -it --rm \
  --name n8n \
  -p 5678:5678 \
  -v n8n_data:/home/node/.n8n \
  n8nio/n8n
```

### Opção 3: Docker Compose
```yaml
version: '3.8'
services:
  n8n:
    image: n8nio/n8n
    restart: always
    ports:
      - "5678:5678"
    environment:
      - N8N_BASIC_AUTH_ACTIVE=true
      - N8N_BASIC_AUTH_USER=admin
      - N8N_BASIC_AUTH_PASSWORD=changeme
      - WEBHOOK_URL=https://seu-dominio.com/
    volumes:
      - n8n_data:/home/node/.n8n
volumes:
  n8n_data:
```

## 📱 Configuração do Gateway WhatsApp

### WPPConnect
```bash
# Clonar repositório
git clone https://github.com/wppconnect-team/wppconnect-server.git
cd wppconnect-server

# Instalar dependências
npm install

# Configurar
cp .env.example .env
# Edite .env conforme necessidade

# Iniciar servidor
npm start
```

### Evolution API
```bash
# Docker
docker run --name evolution-api \
  -p 8080:8080 \
  -e AUTHENTICATION_API_KEY=sua-chave-aqui \
  atendai/evolution-api:latest
```

### Configuração do Webhook
1. Acesse o painel do gateway
2. Configure o webhook URL: `https://seu-n8n.com/webhook/whatsapp-webhook`
3. Teste a conexão

## 🌐 Configuração Google APIs

### 1. Google Cloud Console
1. Acesse [Google Cloud Console](https://console.cloud.google.com/)
2. Crie um novo projeto ou selecione existente
3. Ative as APIs:
   - Google Sheets API
   - Google Calendar API

### 2. Criar Credenciais OAuth2
```bash
# No Google Cloud Console:
# 1. Vá para "APIs & Services" > "Credentials"
# 2. Clique "Create Credentials" > "OAuth 2.0 Client ID"
# 3. Configure:
#    - Application type: Web application
#    - Authorized redirect URIs: https://seu-n8n.com/rest/oauth2-credential/callback
```

### 3. Configurar Planilha Google
```bash
# Criar planilha com estrutura:
# Sheet1:
# A: Telefone | B: Nome | C: Data Consulta | D: Serviço
# E: Telefone | F: Status | G: Data Confirmação
```

## 🔄 Importação do Workflow

### 1. Clonar Repositório
```bash
git clone https://github.com/seu-usuario/clinic-whatsapp-automation.git
cd clinic-whatsapp-automation
```

### 2. Configurar Variáveis
```bash
# Copiar template
cp .env.sample .env

# Editar arquivo .env
WHATSAPP_GATEWAY_URL=http://localhost:8080/api
GOOGLE_SHEETS_ID=1aB2C3dEfGhIjKlMnOpQrStUvWxYz
BOOKING_HOST=agendamentos.exemplo.com
TZ=America/Sao_Paulo
```

### 3. Importar no n8n
1. Abra n8n: `http://localhost:5678`
2. Clique em "Import" no menu
3. Cole o conteúdo de `clinic_workflow.json`
4. Clique "Import"

### 4. Configurar Credenciais
1. Vá para "Settings" > "Credentials"
2. Crie credencial "Google API":
   - Client ID: `seu-client-id`
   - Client Secret: `seu-client-secret`
   - Scopes: `https://www.googleapis.com/auth/spreadsheets,https://www.googleapis.com/auth/calendar`

## 🧪 Testes de Integração

### Teste 1: Webhook Básico
```powershell
Invoke-RestMethod -Method Post `
  -Uri "http://localhost:5678/webhook/whatsapp-webhook" `
  -Body (@{
    from = "+5511999999999"
    text = "Oi"
    contactName = "Teste Usuario"
  } | ConvertTo-Json) `
  -ContentType 'application/json'
```

### Teste 2: Agendamento
```powershell
Invoke-RestMethod -Method Post `
  -Uri "http://localhost:5678/webhook/whatsapp-webhook" `
  -Body (@{
    from = "+5511999999999"
    text = "Agendar: 2025-12-25 14:30"
    contactName = "Paciente Teste"
  } | ConvertTo-Json) `
  -ContentType 'application/json'
```

### Teste 3: Confirmação
```powershell
Invoke-RestMethod -Method Post `
  -Uri "http://localhost:5678/webhook/whatsapp-webhook" `
  -Body (@{
    from = "+5511999999999"
    text = "Confirmar"
    contactName = "Paciente Teste"
  } | ConvertTo-Json) `
  -ContentType 'application/json'
```

## 🔍 Diagnóstico de Problemas

### Problemas Comuns

#### Webhook não recebe dados
- Verificar URL do webhook
- Confirmar porta aberta (5678)
- Testar com ferramenta externa (Postman/curl)

#### Google APIs retornam erro
- Verificar credenciais OAuth
- Confirmar permissões/scopes
- Testar autenticação manual

#### Gateway WhatsApp desconectado
- Verificar status do container/serviço
- Renovar QR Code se necessário
- Confirmar configuração do webhook

### Logs Úteis
```bash
# Logs do n8n
tail -f ~/.n8n/logs/n8n.log

# Logs do Docker
docker logs -f n8n

# Logs do gateway
docker logs -f evolution-api
```

## 🚀 Deploy em Produção

### Nginx Reverse Proxy
```nginx
server {
    listen 443 ssl;
    server_name seu-n8n.exemplo.com;
    
    ssl_certificate /path/to/cert.pem;
    ssl_certificate_key /path/to/key.pem;
    
    location / {
        proxy_pass http://localhost:5678;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

### Variáveis de Produção
```bash
# Segurança
N8N_BASIC_AUTH_ACTIVE=true
N8N_BASIC_AUTH_USER=admin
N8N_BASIC_AUTH_PASSWORD=senha-forte

# Performance
N8N_PAYLOAD_SIZE_MAX=16MB
EXECUTIONS_DATA_PRUNE=true
EXECUTIONS_DATA_MAX_AGE=168

# Webhook
WEBHOOK_URL=https://seu-n8n.exemplo.com/
```