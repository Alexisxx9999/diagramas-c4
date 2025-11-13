workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar suscripciones y pagos." "External"
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución global de video." "External"
        recommendationEngine = softwareSystem "Motor de Recomendaciones" "Servicio para generar sugerencias personalizadas." "External"
        
        vodStreaming = softwareSystem "Streaming de Video on-demand (VOD)" "Plataforma de reproducción de series o películas bajo demanda con perfiles y recomendaciones." {
            webApp = container "Aplicación Web" "Interfaz web para streaming." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para streaming." "React Native" "Mobile App"
            tvApp = container "Aplicación TV" "App para smart TVs." "React Native" {
                tvVideoPlayer = component "Reproductor TV" "Reproductor optimizado para pantallas grandes." "React Native Component"
                tvRemoteControl = component "Control Remoto TV" "Interfaz de navegación con control remoto." "React Native Component"
                tvContentGrid = component "Cuadrícula de Contenido TV" "Navegación por filas de contenido." "React Native Component"
                tvVoiceSearch = component "Búsqueda por Voz TV" "Búsqueda usando comandos de voz." "React Native Component"
            }
            api = container "API de Streaming" "Maneja reproducción, perfiles y recomendaciones." "Node.js"
            database = container "Base de Datos" "Almacena usuarios, contenido y visualizaciones." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        tvApp -> api "Envía solicitudes"
        tvVideoPlayer -> api "Solicita streaming"
        tvRemoteControl -> api "Navega contenido"
        tvContentGrid -> api "Carga filas"
        tvVoiceSearch -> api "Busca contenido"
        api -> database "Lee/escribe datos"
        api -> paymentGateway "Procesa pagos"
        api -> cdn "Entrega video"
        api -> recommendationEngine "Obtiene recomendaciones"
    }

    views {
        component tvApp {
            include *
            include paymentGateway
            include cdn
            include recommendationEngine
            include webApp
            include mobileApp
            include database
            exclude vodStreaming
            autoLayout tb
        }
        
        styles {
            element "Software System" {
                background #1168bd
                color #ffffff
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "Container" {
                background #438dd5
                color #ffffff
                border dashed
            }
            element "Web Browser" {
                shape WebBrowser
                background #438dd5
                color #ffffff
            }
            element "Mobile App" {
                shape mobiledevicelandscape
                background #438dd5
                color #ffffff
            }
            element "Database" {
                shape cylinder
                background #438dd5
                color #ffffff
            }
            element "Component" {
                background #85bbf0
                color #000000
            }
        }
    }

}