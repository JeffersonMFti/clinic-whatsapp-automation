# 📡 Documentação da API

## 📋 Índice
- [Webhook Principal](#webhook-principal)
- [Payloads Aceitos](#payloads-aceitos)
- [Respostas do Sistema](#respostas-do-sistema)
- [Integrações Externas](#integrações-externas)
- [Monitoramento](#monitoramento)

## 🔗 Webhook Principal

### Endpoint
```
POST https://seu-n8n.com/webhook/whatsapp-webhook
Content-Type: application/json
```

### Headers Requeridos
```http
Content-Type: application/json
User-Agent: WhatsApp-Gateway/1.0
```

### Rate Limiting
- **Limite**: 100 requisições por minuto por IP
- **Burst**: Até 10 requisições simultâneas
- **Timeout**: 30 segundos por requisição

## 📝 Payloads Aceitos

### 1. Mensagem Básica
```json
{
  "from": "+5511999999999",
  "text": "Olá, gostaria de informações",
  "contactName": "João Silva",
  "timestamp": "2025-09-17T10:30:00Z",
  "messageId": "msg_123456789"
}
```

### 2. Solicitação de Agendamento
```json
{
  "from": "+5511999999999",
  "text": "Quero agendar uma consulta",
  "contactName": "Maria Santos",
  "timestamp": "2025-09-17T10:30:00Z",
  "messageId": "msg_123456790"
}
```

### 3. Agendamento Direto
```json
{
  "from": "+5511999999999",
  "text": "Agendar: 2025-12-25 14:30",
  "contactName": "Pedro Costa",
  "timestamp": "2025-09-17T10:30:00Z",
  "messageId": "msg_123456791"
}
```

### 4. Confirmação
```json
{
  "from": "+5511999999999",
  "text": "Confirmar",
  "contactName": "Ana Oliveira",
  "timestamp": "2025-09-17T10:30:00Z",
  "messageId": "msg_123456792"
}
```

### 5. Cancelamento/Reagendamento
```json
{
  "from": "+5511999999999",
  "text": "Remarcar: 2025-12-26 15:00",
  "contactName": "Carlos Mendes",
  "timestamp": "2025-09-17T10:30:00Z",
  "messageId": "msg_123456793"
}
```

## 💬 Respostas do Sistema

### Tipos de Intent Detectados

| Intent | Trigger | Resposta |
|--------|---------|----------|
| `greeting` | `/^oi\|^ol[aá]\|^bom dia\|boa tarde\|boa noite/` | Saudação + menu de serviços |
| `agendamento` | `/agendar\|marcar\|consulta\|hor[aá]rio/` | Instruções + link de agendamento |
| `confirm` | `/confirmar\|confirmo\|esta confirmado\|confirmado/` | Confirmação registrada |
| `other` | Qualquer outra mensagem | Resposta genérica + redirecionamento |

### Exemplos de Respostas

#### Saudação
```
Olá! Obrigado por contactar a Clínica. 
Oferecemos limpeza, restauração, implante e avaliação. 
Deseja agendar uma consulta?
```

#### Agendamento
```
Perfeito — para agendar, por favor escolha uma data e hora. 
Você pode responder com 'Agendar: YYYY-MM-DD HH:MM' 
ou usar o link para escolher um horário.

Link: https://agendamentos.exemplo.com/book?phone=5511999999999
```

#### Confirmação de Agendamento
```
Agendamento confirmado! 
Enviarei os detalhes e atualizarei sua agenda.

Data: 25/12/2025
Horário: 14:30
Serviço: Consulta Geral
```

#### Lembrete 24h
```
Lembrete: sua consulta é amanhã. 
Por favor confirme respondendo 'Confirmar' ou 'Remarcar'.

Data: 25/12/2025
Horário: 14:30
Local: Clínica Exemplo - Sala 3
```

#### Confirmação Recebida
```
Obrigado, sua confirmação foi registrada.
Nos vemos amanhã às 14:30!
```

#### Timeout de Confirmação
```
Não recebemos sua confirmação. 
Deseja remarcar? 
Responda com 'Remarcar: YYYY-MM-DD HH:MM' 
ou escreva 'Remarcar' para que eu te envie opções.
```

## 🔗 Integrações Externas

### Google Calendar API
```http
POST https://www.googleapis.com/calendar/v3/calendars/primary/events
Authorization: Bearer {access_token}
Content-Type: application/json

{
  "summary": "Consulta - João Silva",
  "description": "Agendamento via WhatsApp",
  "start": {
    "dateTime": "2025-12-25T14:30:00-03:00",
    "timeZone": "America/Sao_Paulo"
  },
  "end": {
    "dateTime": "2025-12-25T15:00:00-03:00",
    "timeZone": "America/Sao_Paulo"
  }
}
```

### Google Sheets API

#### Adicionar Paciente
```http
POST https://sheets.googleapis.com/v4/spreadsheets/{GOOGLE_SHEETS_ID}/values/Sheet1!A:D:append
Authorization: Bearer {access_token}
Content-Type: application/json

{
  "values": [[
    "+5511999999999",
    "João Silva",
    "2025-12-25",
    "Consulta Geral"
  ]]
}
```

#### Log de Confirmação
```http
POST https://sheets.googleapis.com/v4/spreadsheets/{GOOGLE_SHEETS_ID}/values/Sheet1!E:G:append
Authorization: Bearer {access_token}
Content-Type: application/json

{
  "values": [[
    "+5511999999999",
    "confirm",
    "2025-09-17T10:30:00Z"
  ]]
}
```

### WhatsApp Gateway API
```http
POST {WHATSAPP_GATEWAY_URL}/send-message
Content-Type: application/json
Authorization: Bearer {api_key}

{
  "to": "+5511999999999",
  "text": "Sua mensagem aqui"
}
```

## 📈 Monitoramento

### Endpoints de Status

#### Health Check
```http
GET https://seu-n8n.com/healthz

Response:
{
  "status": "healthy",
  "timestamp": "2025-09-17T10:30:00Z",
  "version": "1.0.0",
  "uptime": 86400
}
```

#### Métricas
```http
GET https://seu-n8n.com/metrics
Authorization: Bearer {admin_token}

Response:
{
  "executions_total": 1543,
  "executions_success": 1489,
  "executions_error": 54,
  "executions_last_24h": 45,
  "active_workflows": 1,
  "webhook_calls_today": 23
}
```

### Logs Estruturados

```json
{
  "timestamp": "2025-09-17T10:30:00Z",
  "level": "info",
  "workflow": "clinic-automation",
  "execution_id": "exec_123456",
  "node": "Intent Detector",
  "event": "intent_detected",
  "data": {
    "phone": "+5511999999999",
    "intent": "agendamento",
    "message_length": 25
  }
}
```

## 🔒 Segurança

### Autenticação
- **Basic Auth** para acesso admin ao n8n
- **API Keys** para integrações externas
- **OAuth2** para Google APIs
- **HTTPS** obrigatório em produção

### Validação de Dados
- **Telefone**: Formato E.164 (+5511999999999)
- **Data/Hora**: ISO 8601 ou formato brasileiro
- **Tamanho da mensagem**: Máximo 4096 caracteres
- **Rate limiting**: Por IP e por telefone

### Privacidade
- **Logs**: Não armazenam conteúdo completo das mensagens
- **Retention**: Dados removidos após 1 ano
- **Encryption**: Dados em trânsito sempre criptografados
- **LGPD**: Compliance com legislação brasileira