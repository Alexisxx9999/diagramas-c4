workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar suscripciones y pagos." "External"
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución global de video." "External"
        recommendationEngine = softwareSystem "Motor de Recomendaciones" "Servicio para generar sugerencias personalizadas." "External"
        
        vodStreaming = softwareSystem "Streaming de Video on-demand (VOD)" "Plataforma de reproducción de series o películas bajo demanda con perfiles y recomendaciones." {
            webApp = container "Aplicación Web" "Interfaz web para streaming." "React" "Web Browser" {
                videoPlayer = component "Reproductor de Video" "Controla reproducción y calidad de video." "React Component"
                userDashboard = component "Panel de Usuario" "Muestra perfiles, historial y listas." "React Component"
                contentBrowser = component "Navegador de Contenido" "Busca y filtra películas/series." "React Component"
                recommendationPanel = component "Panel de Recomendaciones" "Muestra sugerencias personalizadas." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil para streaming." "React Native" "Mobile App"
            tvApp = container "Aplicación TV" "App para smart TVs." "React Native"
            api = container "API de Streaming" "Maneja reproducción, perfiles y recomendaciones." "Node.js"
            database = container "Base de Datos" "Almacena usuarios, contenido y visualizaciones." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        tvApp -> api "Envía solicitudes"
        videoPlayer -> api "Solicita streaming"
        userDashboard -> api "Actualiza perfil"
        contentBrowser -> api "Busca contenido"
        recommendationPanel -> api "Carga recomendaciones"
        api -> database "Lee/escribe datos"
        api -> paymentGateway "Procesa pagos"
        api -> cdn "Entrega video"
        api -> recommendationEngine "Obtiene recomendaciones"
    }

    views {
        component webApp {
            include *
            include paymentGateway
            include cdn
            include recommendationEngine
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