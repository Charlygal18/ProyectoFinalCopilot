# Guía de Desarrollo - Proyecto Móvil

## 🎯 Arquitectura del Proyecto

Este proyecto sigue el patrón **MVVM** (Model-View-ViewModel) con Clean Architecture:

```
Presentation Layer (UI)
    ↓
Domain Layer (Business Logic)
    ↓
Data Layer (Repositories & APIs)
```

## 📦 Qué hay en cada capa

### 🖼️ Presentation Layer (`ui/`)
- **Activities**: Interfaces de usuario interactivas
- **Fragments**: Componentes reutilizables de UI
- **ViewModels**: Gestión de estado y lógica de presentación
- **Adapters**: Adaptadores para listas y grillas

### 🧠 Domain Layer (`domain/`)
- **Models**: Entidades de datos
- **Repositories (interfaces)**: Contratos de acceso a datos
- **Use Cases**: Casos de uso de negocio

### 💾 Data Layer (`data/`)
- **Repositories (implementación)**: Implementación de acceso a datos
- **Remote**: Clientes HTTP (Retrofit)
- **Local**: Bases de datos (SQLite, Room)
- **Models**: DTOs para serialización

## 🔧 Pasos para empezar

### 1. Cambiar el paquete de la aplicación

El paquete actual es `com.ejemplo.proyectomovil`. Cámbialo a tu paquete real:

- En Android Studio: Botón derecho en el paquete → Refactor → Rename
- O edita manualmente en `build.gradle.kts` bajo `namespace` y `applicationId`

### 2. Crear tu primer modelo

```kotlin
// app/src/main/kotlin/com/tudominio/tuapp/domain/model/User.kt
data class User(
    val id: Int,
    val name: String,
    val email: String
)
```

### 3. Crear un servicio API

```kotlin
// app/src/main/kotlin/com/tudominio/tuapp/data/remote/ApiService.kt
interface ApiService {
    @GET("/users/{id}")
    suspend fun getUser(@Path("id") userId: Int): User
}
```

### 4. Crear un repositorio

```kotlin
// app/src/main/kotlin/com/tudominio/tuapp/data/repository/UserRepository.kt
class UserRepositoryImpl(private val apiService: ApiService) : UserRepository {
    override suspend fun getUser(userId: Int): Result<User> = try {
        Result.Success(apiService.getUser(userId))
    } catch (e: Exception) {
        Result.Error(e)
    }
}
```

### 5. Crear un ViewModel

```kotlin
// app/src/main/kotlin/com/tudominio/tuapp/ui/user/UserViewModel.kt
class UserViewModel(private val userRepository: UserRepository) : BaseViewModel() {
    private val _user = MutableLiveData<Result<User>>()
    val user: LiveData<Result<User>> = _user
    
    fun getUser(userId: Int) {
        launch {
            _user.value = Result.Loading
            _user.value = userRepository.getUser(userId)
        }
    }
}
```

### 6. Usar en tu Activity

```kotlin
// app/src/main/kotlin/com/tudominio/tuapp/ui/user/UserActivity.kt
class UserActivity : BaseActivity() {
    private val viewModel: UserViewModel by viewModels()
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        viewModel.user.observe(this) { result ->
            when (result) {
                is Result.Loading -> showLoading()
                is Result.Success -> showUser(result.data)
                is Result.Error -> showError(result.exception.message ?: "Error")
            }
        }
        
        viewModel.getUser(1)
    }
}
```

## 📚 Dependencies útiles a añadir

### Inyección de Dependencias (Hilt)
```gradle
implementation("com.google.dagger:hilt-android:2.50")
kapt("com.google.dagger:hilt-compiler:2.50")
```

### Base de Datos (Room)
```gradle
implementation("androidx.room:room-runtime:2.6.1")
kapt("androidx.room:room-compiler:2.6.1")
```

### Navegación
```gradle
implementation("androidx.navigation:navigation-fragment-ktx:2.7.6")
implementation("androidx.navigation:navigation-ui-ktx:2.7.6")
```

### LiveData y ViewModel
```gradle
implementation("androidx.lifecycle:lifecycle-livedata-ktx:2.7.0")
implementation("androidx.lifecycle:lifecycle-viewmodel-ktx:2.7.0")
```

## 🧪 Testing

### Unit Tests
```kotlin
// app/src/test/kotlin/com/tudominio/tuapp/UserRepositoryTest.kt
class UserRepositoryTest {
    @Test
    fun testGetUser() {
        // Arrange
        val userId = 1
        
        // Act
        val result = repository.getUser(userId)
        
        // Assert
        assertTrue(result.isSuccess())
    }
}
```

### Instrumental Tests
Los tests instrumentados van en `app/src/androidTest/`

## 🚀 Building and Running

### En Android Studio
- Build: `Build → Make Project`
- Run: `Run → Run 'app'`

### Desde terminal
```bash
# Limpiar
./gradlew clean

# Compilar
./gradlew build

# Instalar en emulador/dispositivo
./gradlew installDebug

# Ejecutar tests
./gradlew test
./gradlew connectedAndroidTest
```

## 📋 Checklist de desarrollo

- [ ] Cambié el paquete a mi dominio
- [ ] Creé mis modelos de datos
- [ ] Configuré mis APIs en ApiClient
- [ ] Creé mis repositorios
- [ ] Creé mis ViewModels
- [ ] Creé mis Activities/Fragments
- [ ] Añadí tests unitarios
- [ ] Añadí tests integración
- [ ] Probé en dispositivo real
- [ ] Generé APK de release

## 🔗 Recursos

- [Android Developer Documentation](https://developer.android.com/docs)
- [Kotlin Documentation](https://kotlinlang.org/docs/)
- [MaterialDesign3](https://m3.material.io/)
- [MVVM Pattern](https://developer.android.com/topic/architecture)
- [Retrofit Documentation](https://square.github.io/retrofit/)

## ❓ Troubleshooting

### Gradle sync fails
```bash
./gradlew clean
./gradlew sync
```

### Kotlin version incompatibility
- Asegúrate que todas las versiones de Kotlin sean iguales
- Actualiza `kotlin()` plugin en `build.gradle.kts`

### Resource not found errors
- Limpia y reconstruye: `Build → Clean Project`
- Invalida caches: `File → Invalidate Caches`

¡Buen desarrollo! 🚀
