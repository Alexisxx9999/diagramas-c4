workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar suscripciones premium." "External"
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución de audio." "External"
        recommendationEngine = softwareSystem "Motor de Recomendaciones" "Servicio para generar playlists personalizadas." "External"
        
        musicStreaming = softwareSystem "Streaming de Música" "Servicio de audio digital con listas, artistas y recomendaciones personalizadas." {
            webApp = container "Aplicación Web" "Interfaz web para escuchar música." "React" "Web Browser" {
                musicPlayer = component "Reproductor de Música" "Controla reproducción y calidad de audio." "React Component"
                playlistManager = component "Gestor de Playlists" "Crea y edita listas de reproducción." "React Component"
                searchInterface = component "Interfaz de Búsqueda" "Busca canciones, artistas y álbumes." "React Component"
                recommendationPanel = component "Panel de Recomendaciones" "Muestra sugerencias personalizadas." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil con reproducción offline." "React Native" "Mobile App"
            desktopApp = container "Aplicación Desktop" "Cliente de escritorio." "Electron" "Desktop App"
            api = container "API de Música" "Maneja reproducción, listas y recomendaciones." "Node.js"
            database = container "Base de Datos" "Almacena usuarios, música y listas." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        desktopApp -> api "Envía solicitudes"
        musicPlayer -> api "Solicita streaming"
        playlistManager -> api "Guarda playlists"
        searchInterface -> api "Busca datos"
        recommendationPanel -> api "Carga recomendaciones"
        api -> database "Lee/escribe datos"
        api -> paymentGateway "Procesa pagos"
        api -> cdn "Entrega audio"
        api -> recommendationEngine "Obtiene recomendaciones"
    }

    views {
        component webApp {
            include *
            include paymentGateway
            include cdn
            include recommendationEngine
            include mobileApp
            include desktopApp
            include database
            exclude musicStreaming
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
            element "Desktop App" {
                shape WebBrowser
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