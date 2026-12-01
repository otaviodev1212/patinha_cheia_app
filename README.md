# 🐾 Patinha Cheia

Aplicativo Flutter para controle de alimentação de gatos, desenvolvido para uso pessoal e como projeto de estudo de Dart/Flutter.

O app simula o controle de um alimentador automático de ração, com uma interface moderna e animada. Está preparado para futuramente se conectar a um ESP32 via Bluetooth ou Wi-Fi.

## ✨ Funcionalidades

- Splash screen animada com logo e nome (estilo Duolingo)
- Tela principal com botão de ligar/desligar a alimentação
- Simulação de conexão Bluetooth com o ESP32
- Trava de segurança: só permite alimentar se estiver conectado
- Feedback visual com cores e textos que mudam conforme o estado
- Histórico da última ação com horário
- Ícone personalizado e fontes Poppins/Nunito

## 🚧 Próximas Funcionalidades

- Navbar (Home, Histórico, Timer, Perfil)
- Modo escuro
- Medidor de ração
- Timer automático de 10s
- Foto de perfil
- Integração real com ESP32 (Bluetooth/Wi-Fi)

## 🛠️ Tecnologias

- Flutter
- Dart
- Google Fonts
- Flutter Launcher Icons

## 🎨 Identidade Visual

- Laranja principal: `#F25C05`
- Fundo creme: `#FFFDF9`
- Estilo clean inspirado no Duolingo

## 📂 Estrutura

```text
lib/
├── main.dart
└── screens/
    ├── tela_splash.dart
    └── tela_alimentador.dart
assets/
└── icone.png
```

## 🚀 Como Rodar

flutter pub get
flutter run