# AS241S5_AEJ_37-be

**Microservicio Spring WebFlux + R2DBC (PostgreSQL)** que consume 2 APIs de Inteligencia Artificial, captura los resultados y los almacena en una base de datos cloud (Neon).

---

## 1. APIs de Inteligencia Artificial

<img src="https://imagga.com/static/images/imagga_logo.png" align="right" style="width: 180px"/>

### API 1 — Imagga (Detector de objetos en imágenes)
- **Fuente:** [imagga.com](https://imagga.com)
- **Descripción:** Analiza una imagen a partir de su URL y retorna los objetos/tags detectados con nivel de confianza usando visión artificial.
- **Autenticación:** Basic Auth (api-key + api-secret)
- **Endpoint propio:** `POST /v1/api/pictocaption/describe`
- **Body:** `{ "imageUrl": "https://..." }`

<img src="https://openrouter.ai/favicon.ico" align="right" style="width: 60px"/>

### API 2 — GLM 4.5 Air via OpenRouter (IA general, free)
- **Fuente:** [openrouter.ai/z-ai/glm-4.5-air:free](https://openrouter.ai/z-ai/glm-4.5-air:free)
- **Descripción:** Modelo de lenguaje de propósito general capaz de responder preguntas, resumir texto y generar contenido.
- **Autenticación:** Bearer token (api-key de OpenRouter)
- **Endpoint propio:** `POST /v1/api/glm/chat`
- **Body:** `{ "prompt": "Tu pregunta aquí" }`

---

## 4. Herramientas y versiones

<img src="https://miro.medium.com/v2/resize:fit:716/1*98O4Gb5HLSlmdUkKg1DP1Q.png" align="right" style="height:60px; width: 200px"/>

- Java: JDK 17
- IDE: IntelliJ IDEA | Visual Studio Code | **GitHub Codespace**
- Maven: Apache Maven 3.x
- Framework: Spring Boot 3.3.3
- Base de datos cloud: Neon (PostgreSQL)
- Swagger: SpringDoc OpenAPI 2.6.0
- **Kubernetes**: Minikube (para desarrollo local y Codespace)
- **Contenedores**: Docker

---

## 3. Maven Dependencias

<img src="https://upload.wikimedia.org/wikipedia/commons/thumb/5/52/Apache_Maven_logo.svg/1280px-Apache_Maven_logo.svg.png" align="right" style="width: 200px"/>

- spring-boot-starter-webflux
- spring-boot-starter-data-r2dbc
- r2dbc-postgresql
- lombok
- reactor-test
- springdoc-openapi-starter-webflux-ui

## Dependencias Spring WebFlux + PostgreSQL (SQL)

Spring WebFlux | Data R2DBC | Project Reactor | R2DBC PostgreSQL

```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-webflux</artifactId>
</dependency>
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-data-r2dbc</artifactId>
</dependency>
<dependency>
    <groupId>org.postgresql</groupId>
    <artifactId>r2dbc-postgresql</artifactId>
    <scope>runtime</scope>
</dependency>
<dependency>
    <groupId>io.projectreactor</groupId>
    <artifactId>reactor-test</artifactId>
    <scope>test</scope>
</dependency>
<dependency>
    <groupId>org.projectlombok</groupId>
    <artifactId>lombok</artifactId>
    <optional>true</optional>
</dependency>
```

## Dependencias Swagger para Spring WebFlux

```xml
<dependency>
    <groupId>org.springdoc</groupId>
    <artifactId>springdoc-openapi-starter-webflux-ui</artifactId>
    <version>2.6.0</version>
</dependency>
```

---

## 8. Endpoints disponibles

### Imagga — API IA 1
| Método | Ruta | Descripción |
|---|---|---|
| POST | `/v1/api/pictocaption/describe` | Analizar imagen por URL y guardar resultado |
| GET | `/v1/api/pictocaption/history` | Ver historial de consultas guardadas |

### GLM 4.5 Air — API IA 2
| Método | Ruta | Descripción |
|---|---|---|
| POST | `/v1/api/glm/chat` | Enviar prompt al modelo y guardar respuesta |
| GET | `/v1/api/glm/history` | Ver historial de consultas guardadas |

### Ejemplos de uso

#### Analizar imagen con Imagga
```bash
curl -X POST http://localhost:8082/v1/api/pictocaption/describe \
  -H "Content-Type: application/json" \
  -d '{"imageUrl": "https://example.com/image.jpg"}'
```

#### Chat con GLM
```bash
---

## 9. Archivos de Kubernetes

### Estructura de manifiestos
```
manifest/
├── luis-sanchez-37-namespace.yml    # Namespace aislado
├── luis-sanchez-37-secret.yml       # Credenciales seguras
├── luis-sanchez-37-deployment.yml   # Despliegue de la app (3 réplicas)
├── luis-sanchez-37-service.yml      # Exposición de la app
└── kubernetes.yml                   # Comandos de referencia
```

### ¿Qué hace cada archivo?

- **namespace.yml**: Crea un espacio aislado `luis-sanchez-37-namespace`
- **secret.yml**: Almacena credenciales de BD y APIs de forma segura (Base64)
- **deployment.yml**: Define cómo ejecutar la app (3 réplicas, imagen Docker)
- **service.yml**: Expone la app en el puerto 30001 (NodePort)
- **kubernetes.yml**: Documentación con todos los comandos útiles

### Recursos creados
- **Namespace**: `luis-sanchez-37-namespace`
- **Secret**: `luis-sanchez-37-secret`
- **Deployment**: `luis-sanchez-37-deployment` (3 pods)
- **Service**: `luis-sanchez-37-service` (puerto 30001)
- **Container**: `luis-sanchez-37-container`

### Verificación del despliegue
```bash
# Ver estado de todos los recursos
kubectl get all,secrets -n luis-sanchez-37-namespace

# Ver logs de la aplicación
kubectl logs -f deployment/luis-sanchez-37-deployment -n luis-sanchez-37-namespace

# Describir un pod específico
kubectl describe pod <pod-name> -n luis-sanchez-37-namespace
```

---

## 5. Configuración

Todas las credenciales (base de datos y APIs IA) se configuran en `src/main/resources/application.yml`.

```yaml
ai:
  imagga:
    url: https://api.imagga.com/v2/tags
    api-key: YOUR_IMAGGA_API_KEY
    api-secret: YOUR_IMAGGA_API_SECRET
  glm:
    url: https://openrouter.ai/api/v1/chat/completions
    api-key: YOUR_OPENROUTER_API_KEY
    model: z-ai/glm-4.5-air:free
```

---

## 6. Despliegue en Kubernetes (GitHub Codespace)

### Preparación del entorno
```bash
# Verificar versión de minikube
minikube version

# Verificar estado de minikube
minikube status

# Iniciar clúster kubernetes (esto toma unos minutos)
minikube start

# Navegar a la carpeta manifest
cd manifest
```

### Crear y configurar el namespace
```bash
# Crear namespace luis-sanchez-37-namespace
kubectl apply -f luis-sanchez-37-namespace.yml

# Cambiar el contexto al nuevo namespace
kubectl config set-context --current --namespace=luis-sanchez-37-namespace
```

### Desplegar los recursos en orden
```bash
# Crear secrets (credenciales de BD y APIs)
kubectl apply -f luis-sanchez-37-secret.yml

# Crear deployment (3 réplicas de tu app)
kubectl apply -f luis-sanchez-37-deployment.yml

# Crear service (exponer la app)
kubectl apply -f luis-sanchez-37-service.yml
```

### Verificar el despliegue
```bash
# Ver todos los recursos creados
kubectl get all,secrets -n luis-sanchez-37-namespace

# Ver solo los pods
kubectl get pods -n luis-sanchez-37-namespace

# Ver logs en tiempo real
kubectl logs -f deployment/luis-sanchez-37-deployment -n luis-sanchez-37-namespace
```

### Acceder a la aplicación
```bash
# Opción 1: Usar minikube service (recomendado)
minikube service luis-sanchez-37-service -n luis-sanchez-37-namespace

# Opción 2: Port forwarding manual
kubectl port-forward service/luis-sanchez-37-service 8082:30001 -n luis-sanchez-37-namespace
```

---

## 7. URLs de Acceso

### Desarrollo Local
- **Swagger UI**: `http://localhost:8082/swagger-ui.html`
- **API Docs**: `http://localhost:8082/api-docs`

### Kubernetes (Codespace)
- **Swagger UI**: `http://localhost:8082/swagger-ui.html` (después del port-forward)
- **API Docs**: `http://localhost:8082/api-docs`
