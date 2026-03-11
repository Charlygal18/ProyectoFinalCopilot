# MVVM Pattern con NewsViewModel

## 📊 Patrón MVVM (Model-View-ViewModel)

Se ha implementado el patrón arquitectónico MVVM en el proyecto Android, que separa la lógica de presentación de la lógica de negocio.

### Estructura MVVM

```
┌──────────────────────────────────────┐
│           UI LAYER (View)            │
│  - Activity/Fragment/Composable      │
│  - Observa cambios del ViewModel     │
│  - Actualiza UI reactivamente        │
└──────────────────────────────────────┘
              ↕️ (Observa)
┌──────────────────────────────────────┐
│      PRESENTATION LAYER              │
│      - NewsViewModel                 │
│      - StateFlow (@Published)        │
│      - Coordina con Model            │
└──────────────────────────────────────┘
              ↕️ (Llama)
┌──────────────────────────────────────┐
│       MODEL/BUSINESS LOGIC           │
│  - NewsService (Retrofit)            │
│  - Repository Pattern                │
│  - Datos y lógica de negocio         │
└──────────────────────────────────────┘
```

## 🎯 NewsViewModel - "ObservableObject"

### Propiedades Published

```kotlin
@Published var articles: StateFlow<List<Article>>
@Published var isLoading: StateFlow<Boolean>
@Published var errorMessage: StateFlow<String?>
@Published var isSuccess: StateFlow<Boolean>
```

Equivalente a `@Published` en SwiftUI, pero usando `StateFlow` de Kotlin.

### Métodos principales

```kotlin
// Cargar titulares
fun loadTopHeadlines(country: String = "us")

// Buscar por palabra clave
fun searchNews(query: String)

// Búsqueda avanzada
fun fetchNews(query: String, from: String?, to: String?, ...)

// Limpiar datos
fun clear()
```

## 📱 Integración en Activity

### 1. Obtener instancia del ViewModel

```kotlin
@StateObject equivalente en Android:

private val viewModel: NewsViewModel by viewModels()
```

### 2. Observar cambios (Flow collection)

```kotlin
lifecycleScope.launchWhenStarted {
    viewModel.isLoading.collect { isLoading ->
        // Actualizar UI
    }
}

lifecycleScope.launchWhenStarted {
    viewModel.articles.collect { articles ->
        // Actualizar lista
    }
}

lifecycleScope.launchWhenStarted {
    viewModel.errorMessage.collect { errorMessage ->
        // Mostrar error
    }
}
```

### 3. Mostrar ProgressView mientras carga

```xml
<!-- En activity_news.xml -->
<ProgressBar
    android:id="@+id/progress_bar"
    android:layout_width="wrap_content"
    android:layout_height="wrap_content"
    android:layout_gravity="center"
    android:visibility="gone" />
```

```kotlin
// Control desde el ViewModel
lifecycleScope.launchWhenStarted {
    viewModel.isLoading.collect { isLoading ->
        binding.progressBar.visibility = if (isLoading) View.VISIBLE else View.GONE
    }
}
```

### 4. Iterar sobre artículos

```kotlin
// El adapter se actualiza automáticamente
lifecycleScope.launchWhenStarted {
    viewModel.articles.collect { articles ->
        newsAdapter = NewsAdapter(articles)
        binding.rvNews.adapter = newsAdapter
    }
}
```

## 🔄 Flujo de datos

```
Usuario hace clic
        ↓
Activity llama viewModel.loadTopHeadlines()
        ↓
ViewModel establece isLoading = true (muestra ProgressView)
        ↓
ViewModel crea coroutine y llama NewsService
        ↓
NewsService hace petición HTTP
        ↓
Se recibe escubre respuesta JSON
        ↓
Se decodifica a List<Article>
        ↓
ViewModel actualiza articles (observadores reaccionan)
        ↓
ViewModel establece isLoading = false (oculta ProgressView)
        ↓
Activity observa cambios y actualiza UI
        ↓
RecyclerView se refresca con nuevos artículos
```

## 💾 Manejo de estado

### Estados del ViewModel

El ViewModel mantiene 4 estados:

1. **isLoading** - Indica si está cargando
   - `true` → Mostrar ProgressView
   - `false` → Ocultar ProgressView

2. **articles** - Lista de artículos
   - Vacío → Mostrar mensaje
   - Con datos → Mostrar lista

3. **errorMessage** - Mensaje de error
   - `null` → Sin error
   - Con valor → Mostrar error

4. **isSuccess** - Indica si la carga fue exitosa
   - `true` → Operación completada
   - `false` → Esperando o error

## 🧪 Ejemplo de flujo con ProgressView

```
┌─────────────────────────────────┐
│ User presses "Ver Noticias"    │
└──────────────┬──────────────────┘
               │
        ┌──────▼───────┐
        │ NewsActivity │
        └──────┬───────┘
               │
        viewModel.loadTopHeadlines()
               │
        ┌──────▼────────────┐
        │ NewsViewModel     │
        │ isLoading = true  │
        └──────┬────────────┘
               │
        Activity observa:
        binding.progressBar.visibility = VISIBLE
               │
        ┌──────▼──────────────────────┐
        │ NewsService.getTopHeadlines │
        │ [Petición HTTP a NewsAPI]   │
        └──────┬───────────────────────┘
               │
        ┌──────▼──────────────────────┐
        │ NewsViewModel               │
        │ articles = [Article...]     │
        │ isLoading = false           │
        └──────┬───────────────────────┘
               │
        Activity observa:
        1. binding.progressBar.visibility = GONE
        2. binding.rvNews.adapter = NewsAdapter(articles)
               │
        ┌──────▼──────────────────┐
        │ RecyclerView refreshes   │
        │ Muestra lista de noticias │
        └─────────────────────────┘
```

## 🔧 Ventajas del patrón MVVM

✅ **Reactividad** - La UI se actualiza automáticamente
✅ **Separation of Concerns** - Lógica separada de la UI
✅ **Testeable** - Se pueden hacer unit tests del ViewModel
✅ **Reutilizable** - El mismo ViewModel puede usarse en múltiples Activitys
✅ **Lifecycle Aware** - Respeta el lifecycle de Android
✅ **Coroutines** - Operaciones asincrónicas limpias
✅ **State Management** - Control centralizado del estado

## 📋 Comparación Swift vs Kotlin

### SwiftUI (iOS)
```swift
@StateObject private var viewModel = NewsViewModel()

@Published var articles: [NewsArticle] = []
@Published var isLoading: Bool = false

func loadNews() async {
    // ...
}
```

### Kotlin (Android)
```kotlin
private val viewModel: NewsViewModel by viewModels()

val articles: StateFlow<List<Article>>
val isLoading: StateFlow<Boolean>

fun loadTopHeadlines() {
    launch { 
        // ...
    }
}
```

## 🎓 Conceptos clave

### StateFlow
Equivalente de `@Published` en Kotlin Flow API. Es una State Holder que:
- Emite el estado actual y futuro
- Puede ser observado por múltiples subscriptores
- Es thread-safe

### viewModelScope
Coroutine Scope vinculado al lifecycle del ViewModel. Se cancela automáticamente cuando el ViewModel se destruye.

### launchWhenStarted
Lanza un coroutine que solo reacciona cuando el Lifecycle está en estado STARTED.

### collect
Colecta los valores emitidos por un Flow. Equivalente a observar valores en SwiftUI.

## 🚀 Uso en diferentes contextos

### En Activity tradicional (XML)
```kotlin
class NewsActivity : BaseActivity() {
    private val viewModel: NewsViewModel by viewModels()
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        lifecycleScope.launchWhenStarted {
            viewModel.articles.collect { articles ->
                updateUI(articles)
            }
        }
    }
}
```

### En Jetpack Compose
```kotlin
@Composable
fun NewsScreen(viewModel: NewsViewModel = viewModel()) {
    val articles by viewModel.articles.collectAsState()
    val isLoading by viewModel.isLoading.collectAsState()
    
    LazyColumn {
        items(articles) { article ->
            ArticleRow(article)
        }
    }
}
```

### En Fragment
```kotlin
class NewsFragment : Fragment() {
    private val viewModel: NewsViewModel by viewModels()
    
    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        
        viewLifecycleOwner.lifecycleScope.launchWhenStarted {
            viewModel.articles.collect { articles ->
                adapter.submitList(articles)
            }
        }
    }
}
```

## 📖 Archivos involucrados

1. **NewsViewModel.kt** - Define el ViewModel
2. **NewsActivity.kt** - Usa el ViewModel y observa cambios
3. **activity_news.xml** - Contiene ProgressBar y RecyclerView
4. **NewsScreen.kt** - Composable equivalente para Jetpack Compose
5. **NewsService.kt** - Servicio de red (modelo)
6. **NewsAdapter.kt** - Adapter del RecyclerView

## ✅ Checklist MVVM

- [ ] ViewModel extiene `ViewModel()`
- [ ] Propiedades son `StateFlow` o `LiveData`
- [ ] Métodos usan `viewModelScope.launch`
- [ ] Activity obtiene ViewModel con `viewModels()`
- [ ] Activity observa cambios con `collect`
- [ ] ProgressView tiene observador para `isLoading`
- [ ] RecyclerView tiene observador para `articles`
- [ ] Hay manejo de errores observable

---

**¡MVVM Pattern implementado en proyecto Android!** ✨
