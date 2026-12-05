# hero_path

App Flutter que lista super-heróis e permite buscá-los por nome, consumindo a [Superhero API](https://akabab.github.io/superhero-api/).

> **Aviso:** este é um projeto de estudo, **não é um produto** e **não está mais sendo mantido**. Segui para outros estudos (Kotlin/Android), então espere que dependências e versões de Gradle/AGP/Kotlin fiquem desatualizadas.

## Propósito: um exercício de Clean Architecture

O app é pequeno de propósito: uma tela, uma feature. O objetivo real nunca foi o app, e sim **aplicar Clean Architecture de forma intensiva** para praticar a separação de responsabilidades.

**Essa verbosidade é excessiva para o tamanho do app, e eu sei disso.** Para listar heróis, a chamada atravessa várias camadas. Em um projeto real desse porte, eu não faria assim. Escolhi o excesso de propósito, porque o exercício só funciona se as fronteiras existirem de fato.

### Estrutura

```
lib/app/
├── core/                      # Compartilhado entre features
│   ├── di/                    # Service locator (GetIt)
│   ├── domain/entities/       # Hero (freezed)
│   ├── error/                 # Exceções próprias (ServerException)
│   └── services/              # ApiService (abstração sobre o Dio)
└── features/heros_home/
    ├── data/                  # DataSource (remoto) + Repository (impl.)
    ├── domain/                # Contrato do Repository + UseCase
    └── presentation/          # Cubit, State, Page, Widgets
```

Fluxo: `Page → Cubit → UseCase → Repository → DataSource → ApiService → Dio`

### Decisões conscientes

- **Dependência apontando para dentro.** A camada de domínio define o contrato (`IHeroRepository`) e a de dados o implementa. O `Cubit` só conhece o `UseCase`.
- **`ApiService` isolando o Dio.** Nenhuma classe acima dele conhece `Dio` ou `DioException`. Ele converte os erros em `ServerException`, então trocar o cliente HTTP mexe em um arquivo só.
- **Interface também no DataSource**, não só no Repository, para poder trocar ou mockar a fonte de dados (remota, cache) sem tocar no Repository.
- **UseCase com um único método `call()`**, mesmo quando só repassa a chamada ao Repository. Aqui isso é cerimônia pura, e é a parte que eu consideraria dispensável fora de um exercício.
- **Cubit (flutter_bloc) com estados `freezed`**, para ter estados imutáveis e exaustivos, sem flags booleanas soltas.
- **Injeção de dependências com GetIt**, centralizada em `service_locator.dart`. O `Cubit` é registrado como *factory* e o resto como *lazy singleton*.
- **Organização por feature** (`features/heros_home/...`), com o que é compartilhado em `core/`.

### Limitações conhecidas

Coisas que eu deixaria diferentes, ou que o exercício não chegou a cobrir:

- **Não há testes.** O `test/widget_test.dart` é o template padrão do Flutter (contador) e **falha**. É a maior contradição do projeto: a arquitetura foi montada para ser testável, mas a testabilidade nunca foi explorada.
- **Sem `Either`/`Failure`.** O Repository ainda relança `Exception` genérica em vez de devolver um tipo de falha do domínio, então o contrato não expressa que a chamada pode falhar.
- **A entidade `Hero` do domínio carrega anotações de JSON** (`freezed`/`json_serializable`). Na versão estrita, haveria um `HeroModel` na camada de dados mapeado para uma entidade pura.
- **GetIt é um Service Locator**, não injeção pura por construtor. Ele só é chamado na raiz da composição, mas continua sendo um acoplamento global.

## Como rodar

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

Versões usadas: Flutter 3.44, Dart 3.12. O build Android precisa de **JDK 17**. O JDK mais novo embutido em algumas versões do Android Studio é incompatível com o Gradle 8.12 do projeto. Se necessário:

```bash
flutter config --jdk-dir="<caminho do JDK 17>"
```

## Stack

Flutter · flutter_bloc (Cubit) · get_it · dio · freezed / json_serializable · equatable
