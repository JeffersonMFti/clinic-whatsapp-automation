# 🧪 Script de Teste - Webhook WhatsApp Clinic Automation
# Autor: Jefferson MF
# Data: Setembro 2025

param(
    [Parameter(Mandatory=$true)]
    [string]$WebhookUrl,
    
    [Parameter(Mandatory=$false)]
    [string]$Phone = "+5511999999999",
    
    [Parameter(Mandatory=$false)]
    [string]$ContactName = "Teste Usuario",
    
    [Parameter(Mandatory=$false)]
    [string]$TestType = "all"
)

# Cores para output
$Red = '[31m'
$Green = '[32m'
$Yellow = '[33m'
$Blue = '[34m'
$Reset = '[0m'

function Write-ColoredOutput {
    param(
        [string]$Message,
        [string]$Color = $Reset
    )
    Write-Host "$Color$Message$Reset"
}

function Test-Webhook {
    param(
        [string]$Url,
        [hashtable]$Body,
        [string]$TestName
    )
    
    Write-ColoredOutput "\n🚀 Testando: $TestName" $Blue
    Write-ColoredOutput "Payload: $($Body | ConvertTo-Json -Compress)" $Yellow
    
    try {
        $response = Invoke-RestMethod -Method Post -Uri $Url `
            -Body ($Body | ConvertTo-Json) `
            -ContentType 'application/json' `
            -TimeoutSec 30
        
        Write-ColoredOutput "✅ Sucesso! Resposta recebida:" $Green
        Write-ColoredOutput ($response | ConvertTo-Json -Depth 3) $Reset
        return $true
    }
    catch {
        Write-ColoredOutput "❌ Erro: $($_.Exception.Message)" $Red
        return $false
    }
}

# Header
Write-ColoredOutput "===========================================" $Blue
Write-ColoredOutput "🏥 TESTE WEBHOOK - CLÍNICA AUTOMATION" $Blue
Write-ColoredOutput "===========================================" $Blue
Write-ColoredOutput "URL: $WebhookUrl"
Write-ColoredOutput "Telefone: $Phone"
Write-ColoredOutput "Contato: $ContactName"
Write-ColoredOutput "Tipo de Teste: $TestType\n"

$successCount = 0
$totalTests = 0

# Teste 1: Saudação
if ($TestType -eq "all" -or $TestType -eq "greeting") {
    $totalTests++
    $body = @{
        from = $Phone
        text = "Oi, boa tarde!"
        contactName = $ContactName
        timestamp = (Get-Date -Format "yyyy-MM-ddTHH:mm:ssZ")
        messageId = "test_greeting_$(Get-Random)"
    }
    
    if (Test-Webhook -Url $WebhookUrl -Body $body -TestName "Saudação") {
        $successCount++
    }
    Start-Sleep -Seconds 2
}

# Teste 2: Solicitação de Agendamento
if ($TestType -eq "all" -or $TestType -eq "booking-request") {
    $totalTests++
    $body = @{
        from = $Phone
        text = "Quero agendar uma consulta"
        contactName = $ContactName
        timestamp = (Get-Date -Format "yyyy-MM-ddTHH:mm:ssZ")
        messageId = "test_booking_request_$(Get-Random)"
    }
    
    if (Test-Webhook -Url $WebhookUrl -Body $body -TestName "Solicitação de Agendamento") {
        $successCount++
    }
    Start-Sleep -Seconds 2
}

# Teste 3: Agendamento Direto
if ($TestType -eq "all" -or $TestType -eq "direct-booking") {
    $totalTests++
    $futureDate = (Get-Date).AddDays(7).ToString("yyyy-MM-dd")
    $body = @{
        from = $Phone
        text = "Agendar: $futureDate 14:30"
        contactName = $ContactName
        timestamp = (Get-Date -Format "yyyy-MM-ddTHH:mm:ssZ")
        messageId = "test_direct_booking_$(Get-Random)"
    }
    
    if (Test-Webhook -Url $WebhookUrl -Body $body -TestName "Agendamento Direto") {
        $successCount++
    }
    Start-Sleep -Seconds 2
}

# Teste 4: Confirmação
if ($TestType -eq "all" -or $TestType -eq "confirmation") {
    $totalTests++
    $body = @{
        from = $Phone
        text = "Confirmar"
        contactName = $ContactName
        timestamp = (Get-Date -Format "yyyy-MM-ddTHH:mm:ssZ")
        messageId = "test_confirmation_$(Get-Random)"
    }
    
    if (Test-Webhook -Url $WebhookUrl -Body $body -TestName "Confirmação") {
        $successCount++
    }
    Start-Sleep -Seconds 2
}

# Teste 5: Reagendamento
if ($TestType -eq "all" -or $TestType -eq "reschedule") {
    $totalTests++
    $futureDate = (Get-Date).AddDays(10).ToString("yyyy-MM-dd")
    $body = @{
        from = $Phone
        text = "Remarcar: $futureDate 16:00"
        contactName = $ContactName
        timestamp = (Get-Date -Format "yyyy-MM-ddTHH:mm:ssZ")
        messageId = "test_reschedule_$(Get-Random)"
    }
    
    if (Test-Webhook -Url $WebhookUrl -Body $body -TestName "Reagendamento") {
        $successCount++
    }
    Start-Sleep -Seconds 2
}

# Teste 6: Mensagem Inválida
if ($TestType -eq "all" -or $TestType -eq "invalid") {
    $totalTests++
    $body = @{
        from = $Phone
        text = "xpto123 mensagem inválida"
        contactName = $ContactName
        timestamp = (Get-Date -Format "yyyy-MM-ddTHH:mm:ssZ")
        messageId = "test_invalid_$(Get-Random)"
    }
    
    if (Test-Webhook -Url $WebhookUrl -Body $body -TestName "Mensagem Inválida") {
        $successCount++
    }
    Start-Sleep -Seconds 2
}

# Resumo dos Testes
Write-ColoredOutput "\n===========================================" $Blue
Write-ColoredOutput "📊 RESUMO DOS TESTES" $Blue
Write-ColoredOutput "===========================================" $Blue
Write-ColoredOutput "Total de testes: $totalTests"
Write-ColoredOutput "Sucessos: $successCount" $Green
Write-ColoredOutput "Falhas: $($totalTests - $successCount)" $Red
Write-ColoredOutput "Taxa de sucesso: $([math]::Round(($successCount / $totalTests) * 100, 2))%"

if ($successCount -eq $totalTests) {
    Write-ColoredOutput "\n🎉 Todos os testes passaram!" $Green
    exit 0
} else {
    Write-ColoredOutput "\n⚠️ Alguns testes falharam. Verifique a configuração." $Yellow
    exit 1
}

<#
.SYNOPSIS
Script para testar o webhook do sistema de automação da clínica.

.DESCRIPTION
Este script realiza testes abrangentes do webhook, simulando diferentes tipos 
de interações com pacientes:
- Saudações
- Solicitações de agendamento  
- Agendamentos diretos
- Confirmações
- Reagendamentos
- Mensagens inválidas

.PARAMETER WebhookUrl
URL do webhook do n8n (obrigatório)

.PARAMETER Phone
Número de telefone para teste (opcional, padrão: +5511999999999)

.PARAMETER ContactName
Nome do contato para teste (opcional, padrão: Teste Usuario)

.PARAMETER TestType
Tipo de teste: all, greeting, booking-request, direct-booking, confirmation, reschedule, invalid
(opcional, padrão: all)

.EXAMPLE
.\test-webhook.ps1 -WebhookUrl "https://seu-n8n.com/webhook/whatsapp-webhook"

.EXAMPLE
.\test-webhook.ps1 -WebhookUrl "http://localhost:5678/webhook/whatsapp-webhook" -TestType "greeting"

.EXAMPLE
.\test-webhook.ps1 -WebhookUrl "https://n8n.exemplo.com/webhook/whatsapp-webhook" -Phone "+5511888888888" -ContactName "Maria Silva"
#>