workspace {

    model {
        viewer = person "Espectador" "Usuario que reproduce series o películas bajo demanda con perfiles y recomendaciones."
        vodStreaming = softwareSystem "Streaming de Video on-demand (VOD)" "Plataforma de reproducción de series o películas bajo demanda con perfiles y recomendaciones." {
            webApp = container "Aplicación Web" "Interfaz web para streaming." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para streaming." "React Native" "Mobile App"
            tvApp = container "Aplicación TV" "App para smart TVs." "React Native" "Container"
            api = container "API de Streaming" "Maneja reproducción, perfiles y recomendaciones." "Node.js" "Container"
            database = container "Base de Datos" "Almacena usuarios, contenido y visualizaciones." "PostgreSQL" "Database"
        }
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar suscripciones y pagos." "External"
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución global de video." "External"
        recommendationEngine = softwareSystem "Motor de Recomendaciones" "Servicio para generar sugerencias personalizadas." "External"

        viewer -> webApp "Ve contenido"
        viewer -> mobileApp "Streaming móvil"
        viewer -> tvApp "Streaming en TV"
        webApp -> api "Solicitudes"
        mobileApp -> api "Solicitudes"
        tvApp -> api "Solicitudes"
        api -> database "Lee/escribe datos"
        api -> paymentGateway "Procesa pagos"
        api -> cdn "Entrega video"
        api -> recommendationEngine "Obtiene recomendaciones"
    }

    views {
        container vodStreaming {
            include *
            autoLayout lr
        }

        styles {
            element "Person" {
                shape person
                background #08427b
                color #ffffff
            }
            element "Software System" {
                background #1168bd
                color #ffffff
                border dashed
            }
            element "External" {
                background #999999
                color #ffffff
            }
            element "Container" {
                background #438dd5
                color #ffffff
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
            element "API" {
                background #438dd5
                color #ffffff
            }
            element "Database" {
                shape cylinder
                background #438dd5
                color #ffffff
            }
        }
    }

}