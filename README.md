# Aplicativo de Lista de Compras — Compras

Projeto desenvolvido em **Flutter e SQLite**, como atividade final da disciplina de Desenvolvimento para Dispositivos Móveis do Instituto Federal de Brasília (IFB).

O objetivo é desenvolver um aplicativo mobile para gerenciamento de listas de compras, aplicando conceitos de arquitetura em camadas, persistência local de dados, integração com recursos nativos do Android e sincronização de informações.

---

## 1. Funcionalidades previstas no projeto

O aplicativo foi desenvolvido seguindo o tutorial integrador disponibilizado na disciplina, contemplando as seguintes funcionalidades:

- Cadastro de itens, com nome, categoria, quantidade e observação.
- Edição das informações dos itens cadastrados.
- Exclusão de itens por meio de gesto de deslizar.
- Marcação de itens como comprados.
- Armazenamento local das informações utilizando SQLite.
- Simulação de comunicação com um servidor remoto.
- Mecanismo de novas tentativas de sincronização, com intervalo progressivo e variação aleatória.
- Identificação da conectividade e indicação de funcionamento offline.
- Sincronização das informações quando a conexão é restabelecida.
- Navegação por links diretos (*Deep Links*), utilizando o formato `compras://app/item/<id>`.
- Tela Sobre, contendo informações do aplicativo e do dispositivo.
- Comunicação com recursos nativos do Android por meio de Kotlin e MethodChannel.

## 2. Tecnologias utilizadas

| Tecnologia | Aplicação no projeto |
|---|---|
| Flutter | Desenvolvimento da interface mobile |
| Dart | Linguagem principal da aplicação |
| SQLite | Persistência local dos dados |
| sqflite | Integração do Flutter com o SQLite |
| Riverpod | Gerenciamento de estado e dependências |
| GoRouter | Gerenciamento de rotas e navegação |
| connectivity_plus | Identificação da conectividade |
| Kotlin | Integração com recursos nativos do Android |
| MethodChannel | Comunicação entre Flutter e código nativo |

## 3. Arquitetura do projeto

A aplicação utiliza uma arquitetura em camadas, separando as responsabilidades para facilitar a organização, manutenção e evolução do código.

### 3.1. Camada de Apresentação

Responsável pela interface visual e pela interação com o usuário.

Contém as telas, componentes visuais, gerenciamento de estado e configuração das rotas da aplicação.

### 3.2. Camada de Domínio

Responsável pelas regras de negócio da aplicação.

Contém as entidades, interfaces dos repositórios e regras utilizadas para validar e manipular os itens da lista de compras.

### 3.3. Camada de Dados

Responsável pela persistência e obtenção das informações.

Contém a implementação dos repositórios, comunicação com o banco SQLite, serviço remoto simulado, mecanismo de sincronização e integração com recursos nativos do dispositivo.

Essa separação permite que as regras de negócio permaneçam independentes dos detalhes de interface e armazenamento.

## 4. Estrutura de diretórios

A organização principal do projeto está apresentada abaixo:

```text
compras/
├── android/
│   └── app/
│       └── src/
│           └── main/
│               └── kotlin/
├── lib/
│   ├── apresentacao/
│   │   ├── componentes/
│   │   ├── telas/
│   │   ├── providers.dart
│   │   └── rotas.dart
│   ├── config/
│   ├── dados/
│   │   ├── local/
│   │   ├── plataforma/
│   │   ├── remoto/
│   │   └── sincronizador.dart
│   ├── dominio/
│   ├── app.dart
│   └── main.dart
├── test/
│   ├── apoio/
│   ├── apresentacao/
│   ├── danos/
│   └── dominio/
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## 5. Testes e validação

Durante o desenvolvimento, foram realizados testes automatizados para verificar o funcionamento de diferentes partes da aplicação.

**Resultado dos testes automatizados:**

- 16 testes executados com sucesso.
- Nenhuma falha reportada pelo comando `flutter test`.

Também foi executado o comando `flutter analyze`, que não apresentou erros, mas identificou 12 avisos informativos relacionados a recomendações de código e descontinuação de elementos da biblioteca Flutter.

### Limitações durante a validação

A etapa de validação em dispositivo físico não foi concluída.

Durante a tentativa de conexão do celular ao computador, ocorreram problemas de comunicação com o Android Debug Bridge (ADB), impedindo a identificação adequada do dispositivo.

Posteriormente, foi iniciada a geração do APK em modo Release, mas a compilação foi interrompida por um problema relacionado à instalação da versão `28.2.13676358` do Android NDK.

A mensagem apresentada durante a compilação indicou que o Android SDK não conseguiu instalar a versão necessária do NDK.

Por esse motivo, não foi possível concluir a geração do APK e realizar a instalação e validação final no celular.

## 6. APK e capturas de tela

**APK:** não disponibilizado nesta versão do repositório.

A geração do arquivo de instalação foi tentada por meio do comando `flutter build apk --release`, porém a compilação não foi concluída devido ao problema de configuração do Android NDK descrito anteriormente.

**Capturas de tela:** não incluídas nesta entrega.

A captura das telas em funcionamento também ficou pendente devido à impossibilidade de concluir a execução e validação no dispositivo físico durante o período disponível para o desenvolvimento.

Essas limitações são registradas para apresentar com transparência as etapas concluídas e as pendências encontradas durante a execução do projeto.

## 7. Como executar o projeto

Para executar o projeto em um ambiente com Flutter e Android SDK configurados:

1. Clone o repositório:

```bash
git clone https://github.com/ArthIce/Compras__IFB.git
```

2. Acesse a pasta do projeto:

```bash
cd Compras__IFB
```

3. Instale as dependências:

```bash
flutter pub get
```

4. Execute os testes automatizados:

```bash
flutter test
```

5. Execute a análise estática:

```bash
flutter analyze
```

6. Inicie o aplicativo em um dispositivo ou emulador Android compatível:

```bash
flutter run
```

Para gerar o APK em modo Release, após configurar corretamente o ambiente Android:

```bash
flutter build apk --release
```

O arquivo gerado ficará disponível em:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## 8. Referência

Tutorial utilizado como base para o desenvolvimento:

[Desenvolvimento para Dispositivos Móveis — Aula 15: Flutter: tutorial integrador com SQLite, arquitetura em camadas e distribuição do APK](https://github.com/claulis/Desenvolvimento-para-Dispositivos-Moveis-2026/blob/main/aulas/aula-15-flutter-tutorial-integrador-sqlite.md).

---

**Desenvolvimento:** Projeto acadêmico individual — Instituto Federal de Brasília (IFB).

**Disciplina:** Desenvolvimento para Dispositivos Móveis.
