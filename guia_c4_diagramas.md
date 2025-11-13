# Guía de Prácticas y Reglas para Diagramas C4

Esta guía compila las reglas, prácticas y métodos para generar diagramas C4 utilizando Structurizr DSL, basados en los archivos `reglas.txt`, `indicaciones.txt` y el análisis de diagramas existentes en el proyecto.

## 1. Reglas Generales para Diagramas C4

### Nivel C1 (Contexto):
- **Vista general**: Representa únicamente la visión global del sistema y sus relaciones con otros sistemas o usuarios externos.
- **No incluir**: Roles o actores internos; componentes ni contenedores.
- **Delimitación del sistema**: Un solo rectángulo principal con líneas entrecortadas (boundary) que englobe todo el sistema. No múltiples rectángulos para subpartes, ya que genera confusión.
- **Elementos válidos**: Person, Software System, Relationship.

### Nivel C3 (Componentes):
- **Diagramas requeridos**: Uno por cada componente interno relevante del sistema.
- **Coherencia**: Los diagramas deben ser coherentes entre sí y mantener consistencia con C1 y C2. No contener elementos o relaciones completamente distintos.
- **Zoom en componente**: Representa un "zoom" sobre un componente del C2, manteniendo visibles los demás componentes y elementos externos (APIs, servicios externos) sin eliminar el contexto general.
- **Resumen**: C1 = visión global sin roles internos. Un solo boundary general. C3 = vista ampliada de cada componente, manteniendo contexto y coherencia.

### Elementos Válidos en el Modelo C4:
- Internet Banking System [Software System]
- Container
- Container, Database
- Container, Mobile App
- Container, Web Browser
- Person
- Software System, Existing System
- Relationship

## 2. Indicaciones para Modelado en Structurizr DSL

### Contexto del Problema:
- **Doble agrupación visual no deseada**: Aparecían dos rectángulos contenedores anidados (Software System + Container).
- **Pérdida de contexto**: Al hacer zoom en un componente, se perdía visibilidad de elementos externos importantes.

### Problema de los Dos Rectángulos Contenedores:
- **Causa**: Structurizr dibuja automáticamente un rectángulo externo (Software System) y uno interno (Container específico).
- **Intentos fallidos**:
  - Componentes directamente en Software System: Error de sintaxis.
  - Ocultar borders con estilos: Rectángulo sigue visible.
- **Solución elegida**: Cambiar a vista de contenedores (C2) en lugar de componentes (C3), modelando elementos como containers para visualización limpia (sin rectángulos anidados). Trade-off: Técnicamente C2, no C3.

### Mantener el Contexto en Diagramas C3:
- **Problema**: Al crear vista C3, solo muestra componentes internos y relaciones directas; se pierde contexto (API, BD, etc.).
- **Importancia**: Cada nivel C4 debe mostrar foco principal + contexto externo.
- **Solución**: Include explícito de elementos externos en la vista de componentes (e.g., `include api`, `include database`).

### Resumen de Decisiones:
| Aspecto | Problema | Solución Adoptada |
|---------|----------|-------------------|
| Dobles rectángulos | Vista C3 mostraba Software System + Container anidados | Cambiar a vista C2 modelando como containers |
| Pérdida de contexto en C3 | Desaparecían elementos externos al zoom | Usar `include` explícito en vista de componentes |
| Nivel de abstracción | Inconsistencia entre modelo y vista | C2 para visualización simple; C3 con includes para análisis detallado |

### Recomendación Final:
- **Vista C2**: Para visualización limpia (todos los elementos al mismo nivel).
- **Vista C3 con contexto**: Para documentar formalmente el funcionamiento interno, manteniendo interacción con externos.

## 3. Análisis de Diagramas Existentes

Basado en sistemas como Tienda en Línea Simple (01), Supermercado Online (05), Red Social de Mensajería Efímera (10), Ride-sharing (16), Paquetería de última milla (18) y **Finanzas Personales con IA (21)**:

### Elementos Comunes y Patrones:
1. **Estructura General**:
   - DSL: `workspace` con secciones `model` y `views`.
   - Vistas: `systemContext` (C1) o `container` (C2/C3) con `include *` y `autoLayout lr`.
   - Estilos: Consistentes (Software Systems azul #1168bd, Persons azul oscuro #08427b, Containers azul claro #438dd5, Databases cilindro, Existing Systems gris #999999).

2. **Modelado Progresivo (C1 → C2 → C3)**:
   - **C1**: Vista alta nivel (sistema, usuarios externos, dependencias externas). Sin detalles internos.
   - **C2**: Desglosa en containers (apps web/móviles, APIs, BD). Usuarios interactúan con frontends, conectados a backends y externos.
   - **C3**: Zoom en un container (e.g., webApp), modelando componentes internos como sub-containers con tags. Usa workaround: Vista C2 con elementos como containers, incluyendo externos para contexto.

3. **Tipos de Elementos y Relaciones**:
   - **Persons**: Usuarios externos (e.g., Cliente, Pasajero).
   - **Software Systems**: Sistema principal y externos (tagged "Existing System").
   - **Containers**: Partes internas (apps, APIs, BD). En C3, algunos tagged "FocusContainer" o "ComponentInterno".
   - **Relaciones**: Flechas descriptivas (e.g., "Navega y compra productos"). Secuencia lógica: Usuario → Frontend → API → BD → Externos.
   - **Tags**: Para estilos personalizados (e.g., verdes para foco en C3).

4. **Patrones por Dominio**:
    - **E-commerce/Supermercado**: Web/móvil, API, BD, pasarela de pago. Enfoque en navegación, carrito, pagos.
    - **Ride-sharing/Delivery**: Múltiples roles (pasajero/conductor, remitente/destinatario/transportista), apps por rol, API, BD, mapas/notificaciones.
    - **Social Media**: Contenido efímero, almacenamiento temporal, notificaciones, encriptación.
    - **Finanzas Personales con IA**: Aplicación móvil con IA integrada, backend Node.js, Firebase Auth, Cloud Firestore, API de Gemini. Enfoque en clasificación automática de transacciones, análisis financiero, recomendaciones personalizadas. Descomposición detallada en componentes tanto del frontend móvil como del backend.

### Cómo Están Elaborados:
- **Consistencia**: Siguen estándares C4, adaptando C3 con workarounds de `indicaciones.txt`.
- **Nombres y Descripciones**: Claros y descriptivos.
- **Escalabilidad**: C1 big picture, C2 detalles técnicos, C3 internos con coherencia.
- **Estilos para Claridad**: Colores y formas diferencian tipos, tags para énfasis.
- **Innovaciones en Sistema 21**: Uso de formas específicas para aplicaciones móviles (MobileDeviceLandscape), bordes discontinuos para boundaries de contenedores, descomposición detallada tanto del frontend móvil como del backend, integración de servicios de IA externos, y eliminación del boundary del software system en vistas de componentes para mejor claridad visual.

## 4. Cómo Generar Diagramas

### Pasos Generales:
1. **Definir el Sistema**: Identifica el software system principal, usuarios (Persons), y sistemas externos (Existing Systems).
2. **Crear C1**:
   - Modelo: Sistema, Persons, Externos, relaciones.
   - Vista: `systemContext <sistema> { include *; autoLayout lr; }`.
   - Estilos: Aplicar colores estándar.
3. **Crear C2**:
   - Modelo: Agrega containers dentro del software system (webApp, API, BD, etc.).
   - Vista: `container <sistema> { include *; autoLayout lr; }`.
   - Relaciones: Usuario → Containers → Externos.
4. **Crear C3 (por componente)**:
    - Modelo: Dentro de un container, agrega sub-containers como componentes (tagged "ComponentInterno").
    - Vista: `component <container> { include *; include <externos>; autoLayout tb; exclude <software_system>; }` (workaround: Usa vista de componentes, incluye externos para contexto, excluye el boundary del software system para claridad visual).
    - Estilos: Tags para foco (verde oscuro) y componentes internos (verde claro), formas específicas para aplicaciones móviles (MobileDeviceLandscape) y web (WebBrowser), bordes discontinuos para boundaries de contenedores.
5. **Ejecutar y Exportar**:
   - Usa `structurizr.sh` o `structurizr.bat` para generar diagramas (e.g., `./structurizr.sh export -workspace <file>.dsl -format png -output <dir>`).
   - Para PDF: Exporta a PNG y combina, o usa herramientas como pandoc para documentos.

### Ejemplo de Código DSL (Basado en Tienda en Línea Simple y Finanzas Personales con IA):
```dsl
workspace {
    model {
        customer = person "Cliente" "Usuario que compra productos."
        tiendaEnLinea = softwareSystem "Tienda en Línea Simple" {
            webApp = container "Aplicación Web" "Interfaz web." "React" "Web Browser" {
                tags "WebApp"
            }
            api = container "API" "Lógica de negocio." "Node.js"
            database = container "Base de Datos" "Almacena datos." "PostgreSQL" "Database"
        }
        paymentGateway = softwareSystem "Pasarela de Pago" "Existing System"

        customer -> webApp "Compra productos"
        webApp -> api "Envía solicitudes"
        api -> database "Lee/escribe"
        api -> paymentGateway "Procesa pagos"
    }

    views {
        systemContext tiendaEnLinea { include *; autoLayout lr; }
        container tiendaEnLinea { include *; autoLayout lr; }

        styles {
            element "Software System" { background #1168bd; color #ffffff; }
            element "Person" { shape person; background #08427b; color #ffffff; }
            element "Container" { background #438dd5; color #ffffff; border dashed; }
            element "Web Browser" { shape WebBrowser; background #438dd5; color #ffffff; }
            element "Database" { shape cylinder; }
            element "Existing System" { background #999999; color #ffffff; }
        }
    }
}

# Ejemplo avanzado de C3 con descomposición detallada (Sistema 21):
workspace {
    model {
        geminiAPI = softwareSystem "API de Gemini" "Servicios de IA." "External"
        firebaseAuth = softwareSystem "Firebase Authentication" "Autenticación de usuarios." "External"
        cloudFirestore = softwareSystem "Cloud Firestore" "Base de datos cloud." "External"

        financeApp = softwareSystem "Aplicación de Finanzas Personales con IA" {
            mobileApp = container "Aplicación Móvil" "App móvil React Native." "React Native" "Mobile App" {
                uiManager = component "Gestor de UI" "Maneja interfaces de usuario." "React Component"
                transactionRecorder = component "Grabador de Transacciones" "Registra ingresos/gastos." "Service"
                reportViewer = component "Visor de Reportes" "Muestra análisis financieros." "React Component"
                authHandler = component "Manejador de Autenticación" "Gestiona login/logout." "Service"
                dataCache = component "Cache de Datos" "Cache local de datos." "Service"
            }
            localDatabase = container "Base de Datos Local" "BD local SQLite." "SQLite" "Database"
            apiBackend = container "API Backend" "Backend Node.js." "Node.js/Express" {
                authController = component "Gestor de Autenticación" "Gestiona autenticación." "Controller"
                transactionManager = component "Gestor de Transacciones" "Gestiona transacciones." "Service"
                categoryClassifier = component "Clasificador de Categorías" "Clasifica con IA." "Service"
                reportGenerator = component "Generador de Reportes" "Genera reportes." "Service"
                aiProcessor = component "Procesador de IA" "Procesa con IA." "Service"
            }
        }

        uiManager -> authHandler "Autenticación"
        uiManager -> transactionRecorder "Registra"
        uiManager -> reportViewer "Visualiza"
        transactionRecorder -> dataCache "Cache"
        reportViewer -> dataCache "Lee datos"
        authHandler -> authController "Valida"
        transactionRecorder -> transactionManager "Envía"
        reportViewer -> reportGenerator "Solicita"
        transactionManager -> categoryClassifier "Clasifica"
        categoryClassifier -> aiProcessor "Procesa"
        authController -> firebaseAuth "Valida"
        transactionManager -> cloudFirestore "Guarda"
        transactionManager -> localDatabase "Lee/Escribe"
        aiProcessor -> geminiAPI "Clasifica"
        reportGenerator -> cloudFirestore "Consulta"
        dataCache -> localDatabase "Persiste"
    }

    views {
        component mobileApp {
            include *
            include geminiAPI
            include firebaseAuth
            include cloudFirestore
            exclude financeApp
            autoLayout tb
        }

        component apiBackend {
            include *
            include geminiAPI
            include firebaseAuth
            include cloudFirestore
            exclude financeApp
            autoLayout tb
        }

        styles {
            element "Software System" { background #1168bd; color #ffffff; }
            element "External" { background #999999; color #ffffff; }
            element "Container" { background #438dd5; color #ffffff; border dashed; }
            element "Mobile App" { shape mobiledevicelandscape; background #438dd5; color #ffffff; }
            element "Database" { shape cylinder; background #438dd5; color #ffffff; }
            element "Component" { background #85bbf0; color #000000; }
        }
    }
}
```

### Herramientas:
- **Structurizr CLI**: Para renderizar diagramas desde DSL.
- **Edición**: Usa VS Code para editar .dsl files.
- **Exportación**: PNG para imágenes, combina en PDF con herramientas externas.

Esta guía asegura diagramas coherentes, legibles y alineados con C4 y las prácticas observadas.