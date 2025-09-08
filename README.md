# 🌤️ Weather App

Um aplicativo de clima moderno e elegante desenvolvido em Flutter que exibe informações meteorológicas em tempo real com belas animações Lottie.

## 📱 Screenshots

<div align="center">
  <img src="prints/online.png" width="200" alt="Tela Online" />
  <img src="prints/offline.png" width="200" alt="Tela Offline" />
</div>

## ✨ Funcionalidades

- 🌍 **Localização automática**: Detecta automaticamente sua localização atual
- 🌡️ **Temperatura em tempo real**: Exibe temperatura atual em Celsius
- 🎨 **Animações dinâmicas**: Animações Lottie que mudam baseadas nas condições climáticas
- 🌙 **Tema escuro**: Interface moderna com tema dark
- 🔄 **Atualizações em tempo real**: Dados sempre atualizados da API OpenWeatherMap
- 🔔 **Tratamento de erros inteligente**: Mensagens amigáveis ao usuário com opções de retry
- 📱 **Estados visuais**: Loading, erro e sucesso claramente diferenciados
- 🎯 **UX otimizada**: SnackBars informativos e tela dedicada de erro

## 🚀 Melhorias Implementadas

### 🎨 **Interface do Usuário**
- **Tema Dark Completo**: Interface elegante com cores escuras e textos em branco
- **Estados Visuais Distintos**: 
  - Loading com indicador circular
  - Tela de erro dedicada com ícone e mensagem clara
  - Tela principal com dados do clima e botão de refresh
- **Typography Moderna**: Diferentes pesos e tamanhos de fonte para hierarquia visual

### 🔧 **Experiência do Usuário**
- **Mensagens Amigáveis**: Tradução de erros técnicos para linguagem do usuário
- **SnackBar Interativo**: 
  - Mensagens de erro com duração de 5 segundos
  - Botão "Tentar novamente" integrado
  - Cores diferenciadas (vermelho para erros)
- **Tela de Erro Dedicada**:
  - Ícone visual de erro
  - Mensagem explicativa clara
  - Botão destacado para nova tentativa
- **Botão de Refresh**: Permite atualização manual dos dados na tela principal

### 🛡️ **Tratamento de Erros Robusto**
- **Categorização de Erros**:
  - Problemas de conexão com a API
  - Permissões de localização negadas
  - Falhas na obtenção da localização
  - Erros inesperados
- **Soluções Sugeridas**: Cada tipo de erro apresenta uma solução específica
- **Recovery Actions**: Múltiplas formas de tentar novamente (SnackBar, botão na tela de erro, botão de refresh)

### 🎭 **Animações Otimizadas**
- **Mapeamento Inteligente**: 5 tipos de animações Lottie para diferentes condições:
  - `sunny.json`: Condições claras e ensolaradas
  - `mist.json`: Neblina, névoa e baixa visibilidade
  - `windy.json`: Condições ventosas, nubladas e neve
  - `partly-shower.json`: Chuvas leves a moderadas
  - `storm.json`: Tempestades e chuvas intensas
- **Categorização Precisa**: Mais de 20 condições climáticas mapeadas adequadamente

### ⚙️ **Configuração e Segurança**
- **Variáveis de Ambiente**: API keys protegidas em arquivo `.env`
- **Configuração Flexível**: Suporte para `config.json` e `launch.json`
- **Documentação Completa**: Instruções claras de setup e uso

## 🌦️ Condições Climáticas Suportadas

O aplicativo suporta diversas condições climáticas com animações específicas:

- ☀️ **Ensolarado**: Céu limpo e ensolarado
- 🌫️ **Neblina**: Condições nebulosas e baixa visibilidade
- 💨 **Ventoso**: Condições nubladas e ventosas
- 🌦️ **Chuva**: Chuvas leves a moderadas
- ⛈️ **Tempestades**: Tempestades e chuvas intensas

## 🚀 Tecnologias Utilizadas

- **Flutter**: Framework principal para desenvolvimento mobile
- **Dart**: Linguagem de programação
- **OpenWeatherMap API**: API para dados meteorológicos
- **Lottie**: Animações vetoriais interativas
- **Geolocator**: Localização geográfica
- **Geocoding**: Conversão de coordenadas em nomes de cidades
- **HTTP**: Requisições para a API

## 📦 Dependências

```yaml
dependencies:
  flutter:
    sdk: flutter
  geocoding: ^4.0.0
  geolocator: ^14.0.2
  http: ^1.5.0
  lottie: ^3.3.1
```

## 🛠️ Configuração

### 1. Clone o repositório
```bash
git clone [URL_DO_REPOSITORIO]
cd weather
```

### 2. Instale as dependências
```bash
flutter pub get
```

### 3. Configure a API Key

**Opção A: Usando arquivo `.env` (Recomendado)**
1. Crie uma conta no [OpenWeatherMap](https://openweathermap.org/api)
2. Obtenha sua API key gratuita
3. Copie o arquivo `.env.example` para `.env`
4. Substitua `YOUR_OPENWEATHER_API_KEY_HERE` pela sua API key real

```env
API_KEY=sua_api_key_aqui
BASE_URL=https://api.openweathermap.org/data/2.5/weather
```

**Opção B: Usando `config.json`**
1. Copie o arquivo `config.example.json` para `config.json`
2. Adicione sua API key no arquivo JSON

```json
{
  "API_KEY": "sua_api_key_aqui",
  "BASE_URL": "https://api.openweathermap.org/data/2.5/weather"
}
```

**Opção C: Usando VS Code Launch Configuration**
Configure no arquivo `.vscode/launch.json`:

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Flutter",
      "request": "launch",
      "type": "dart",
      "args": [
        "--dart-define=API_KEY=sua_api_key_aqui",
        "--dart-define=BASE_URL=https://api.openweathermap.org/data/2.5/weather"
      ]
    }
  ]
}
```

### 4. Execute o aplicativo

**Usando arquivo `.env`:**
```bash
flutter run --dart-define-from-file=.env
```

**Usando `config.json`:**
```bash
flutter run --dart-define-from-file=config.json
```

**Usando VS Code:**
Pressione `F5` ou execute através do menu "Run and Debug"

## 🎨 Estrutura do Projeto

```
lib/
├── main.dart                 # Ponto de entrada da aplicação
├── models/
│   └── weather_model.dart    # Modelo de dados do clima
├── pages/
│   └── weather_page.dart     # Tela principal do aplicativo
└── services/
    └── weather_service.dart  # Serviço para API do clima

assets/
├── mist.json                 # Animação de neblina
├── partly-shower.json        # Animação de chuva
├── storm.json                # Animação de tempestade
├── sunny.json                # Animação de sol
└── windy.json                # Animação de vento
```

## � Experiência do Usuário

### 🎯 **Estados da Aplicação**
O aplicativo gerencia três estados principais de forma elegante:

- **🔄 Loading**: Indicador circular branco enquanto carrega os dados
- **❌ Error**: Tela dedicada com ícone, mensagem e botão de retry
- **✅ Success**: Interface principal com dados do clima e opção de refresh

### 🔔 **Sistema de Notificações**
- **SnackBar Inteligente**: Aparece automaticamente em caso de erro
- **Duração Otimizada**: 5 segundos de exibição
- **Ação Integrada**: Botão "Tentar novamente" no próprio SnackBar
- **Visual Distintivo**: Cores específicas para diferentes tipos de mensagem

### 🛡️ **Tratamento de Erros Humanizado**
Mensagens técnicas são traduzidas para linguagem amigável:

| Erro Técnico                      | Mensagem ao Usuário                           | Solução Sugerida             |
| --------------------------------- | --------------------------------------------- | ---------------------------- |
| `Failed to load weather data`     | "Não foi possível obter os dados do clima"    | "Verifique sua conexão"      |
| `Location permissions are denied` | "Permissão de localização negada"             | "Ative nas configurações"    |
| `No address available`            | "Não foi possível determinar sua localização" | "Tente novamente"            |
| Outros erros                      | "Erro inesperado"                             | "Tente novamente mais tarde" |

### 🎨 **Design System**
- **Tema Dark Consistente**: Todas as telas seguem a mesma paleta
- **Hierarquia Visual**: Tamanhos e pesos de fonte organizados
- **Espaçamentos Harmônicos**: Layout equilibrado e respirável
- **Feedback Visual**: Estados hover, loading e interações claras

## �🔐 Segurança

- ✅ Arquivo `.env` incluído no `.gitignore`
- ✅ API keys não expostas no código fonte
- ✅ Arquivo `.env.example` para orientação

## 🎭 Créditos

### 🎨 Animações Lottie
Agradecimentos especiais aos criadores das belas animações Lottie utilizadas neste projeto:
- **jochang** - Criador das animações de clima no [LottieFiles](https://lottiefiles.com/vdr0uy2wwsoljqtc?page=1)

### 📚 Conteúdo e Tutorial
- **Mitch Koko** - Agradecimentos pelo excelente conteúdo e tutorial que inspirou este projeto: [mitchkoko.app](https://mitchkoko.app/)

### 🌐 APIs e Serviços
- **OpenWeatherMap** - Fornecimento dos dados meteorológicos
- **LottieFiles** - Plataforma para animações vetoriais

## 📄 Licença

Este projeto é de código aberto e está disponível sob a [Licença MIT](LICENSE).

## 🤝 Contribuição

Contribuições são bem-vindas! Sinta-se à vontade para:

1. Fazer um fork do projeto
2. Criar uma branch para sua feature (`git checkout -b feature/nova-feature`)
3. Commit suas mudanças (`git commit -am 'Adiciona nova feature'`)
4. Push para a branch (`git push origin feature/nova-feature`)
5. Abrir um Pull Request

## 🐛 Reportar Problemas

Se encontrou algum bug ou tem sugestões de melhorias, por favor [abra uma issue](https://github.com/seu-usuario/weather/issues).

---

<div align="center">
  Feito com ❤️ usando Flutter
</div>
