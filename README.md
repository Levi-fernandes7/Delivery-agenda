# 🛵 Delivery Agenda

Sistema de controle de entregas desenvolvido para MEI (Microempreendedor Individual) que trabalha com entregas de e-commerce (Amazon, Shopee, Mercado Livre).

## 💡 Sobre o projeto

Desenvolvido para resolver um problema real do dia a dia: controlar entregas, calcular ganhos e analisar eficiência de rotas.

## ✨ Funcionalidades

- 📦 Registro diário de entregas (peças coletadas, entregues e pendentes)
- 🛵 Controle de quilometragem (km inicial e final da moto)
- 💳 Registro de entrega de cartões
- 📊 Resumo quinzenal com total a receber
- 📈 Cálculo automático de ganho por km rodado

## 💰 Regras de negócio

- Cada entrega de peça vale **R$ 3,00**
- Cada entrega de cartão vale **R$ 2,00**
- Pagamento feito por quinzena

## 🛠️ Tecnologias

- Ruby on Rails 8.1
- PostgreSQL
- Bootstrap 5
- HTML/ERB

## 🚀 Como rodar localmente
```bash
git clone https://github.com/Levi-fernandes7/delivery-agenda.git
cd delivery-agenda
bundle install
rails db:create db:migrate
rails server
```

Acesse: http://localhost:3000