workspace {

    model {
        listener = person "Oyente" "Usuario que escucha música con listas, artistas y recomendaciones personalizadas."
        musicStreaming = softwareSystem "Streaming de Música" "Servicio de audio digital con listas, artistas y recomendaciones personalizadas." {
            webApp = container "Aplicación Web" "Interfaz web para escuchar música." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil con reproducción offline." "React Native" "Mobile App"
            desktopApp = container "Aplicación Desktop" "Cliente de escritorio." "Electron" "Desktop App"
            api = container "API de Música" "Maneja reproducción, listas y recomendaciones." "Node.js" "Container"
            database = container "Base de Datos" "Almacena usuarios, música y listas." "PostgreSQL" "Database"
        }
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar suscripciones premium." "External"
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución de audio." "External"
        recommendationEngine = softwareSystem "Motor de Recomendaciones" "Servicio para generar playlists personalizadas." "External"

        listener -> webApp "Escucha música"
        listener -> mobileApp "Reproducción móvil"
        listener -> desktopApp "Cliente desktop"
        webApp -> api "Solicitudes"
        mobileApp -> api "Solicitudes"
        desktopApp -> api "Solicitudes"
        api -> database "Lee/escribe datos"
        api -> paymentGateway "Procesa pagos"
        api -> cdn "Entrega audio"
        api -> recommendationEngine "Obtiene recomendaciones"
    }

    views {
        container musicStreaming {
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
            element "Desktop App" {
                shape cylinder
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