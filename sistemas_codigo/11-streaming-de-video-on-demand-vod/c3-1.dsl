workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar suscripciones y pagos." "External"
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución global de video." "External"
        recommendationEngine = softwareSystem "Motor de Recomendaciones" "Servicio para generar sugerencias personalizadas." "External"
        
        vodStreaming = softwareSystem "Streaming de Video on-demand (VOD)" "Plataforma de reproducción de series o películas bajo demanda con perfiles y recomendaciones." {
            webApp = container "Aplicación Web" "Interfaz web para streaming." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para streaming." "React Native" "Mobile App"
            tvApp = container "Aplicación TV" "App para smart TVs." "React Native"
            api = container "API de Streaming" "Maneja reproducción, perfiles y recomendaciones." "Node.js" {
                streamingController = component "Controlador de Streaming" "Gestiona reproducción de video." "Controller"
                profileController = component "Controlador de Perfiles" "Maneja perfiles de usuario." "Controller"
                catalogController = component "Controlador de Catálogo" "Gestiona biblioteca de contenido." "Controller"
                recommendationController = component "Controlador de Recomendaciones" "Genera sugerencias personalizadas." "Controller"
                billingController = component "Controlador de Facturación" "Maneja suscripciones y pagos." "Controller"
            }
            database = container "Base de Datos" "Almacena usuarios, contenido y visualizaciones." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        tvApp -> api "Envía solicitudes"
        webApp -> streamingController "Reproduce video"
        webApp -> profileController "Gestiona perfil"
        webApp -> catalogController "Navega catálogo"
        webApp -> recommendationController "Ve recomendaciones"
        webApp -> billingController "Gestiona suscripción"
        mobileApp -> streamingController "Reproduce video"
        mobileApp -> profileController "Gestiona perfil"
        mobileApp -> catalogController "Navega catálogo"
        mobileApp -> recommendationController "Ve recomendaciones"
        mobileApp -> billingController "Gestiona suscripción"
        tvApp -> streamingController "Reproduce video"
        tvApp -> profileController "Gestiona perfil"
        tvApp -> catalogController "Navega catálogo"
        tvApp -> recommendationController "Ve recomendaciones"
        tvApp -> billingController "Gestiona suscripción"
        streamingController -> cdn "Entrega video"
        profileController -> database "Lee/escribe perfiles"
        catalogController -> database "Lee contenido"
        recommendationController -> recommendationEngine "Obtiene recomendaciones"
        billingController -> database "Gestiona suscripciones"
        billingController -> paymentGateway "Procesa pagos"
    }

    views {
        component api {
            include *
            include paymentGateway
            include cdn
            include recommendationEngine
            include webApp
            include mobileApp
            include tvApp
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