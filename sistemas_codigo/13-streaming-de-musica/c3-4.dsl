workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar suscripciones premium." "External"
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución de audio." "External"
        recommendationEngine = softwareSystem "Motor de Recomendaciones" "Servicio para generar playlists personalizadas." "External"
        
        musicStreaming = softwareSystem "Streaming de Música" "Servicio de audio digital con listas, artistas y recomendaciones personalizadas." {
            webApp = container "Aplicación Web" "Interfaz web para escuchar música." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil con reproducción offline." "React Native" "Mobile App"
            desktopApp = container "Aplicación Desktop" "Cliente de escritorio." "Electron" {
                audioPlayer = component "Reproductor de Audio" "Componente para reproducción de música con controles avanzados." "Electron Component"
                playlistManager = component "Gestor de Playlists" "Permite crear y editar listas de reproducción." "Electron Component"
                offlineDownloader = component "Descargador Offline" "Permite descargar música para reproducción sin conexión." "Electron Component"
                equalizer = component "Ecualizador" "Controles avanzados de audio y efectos." "Electron Component"
            }
            api = container "API de Música" "Maneja reproducción, listas y recomendaciones." "Node.js"
            database = container "Base de Datos" "Almacena usuarios, música y listas." "PostgreSQL" "Database"
        }
        
        webApp -> api "Solicitudes"
        mobileApp -> api "Solicitudes"
        desktopApp -> api "Envía solicitudes"
        audioPlayer -> api "Solicita stream"
        playlistManager -> api "Guarda playlists"
        offlineDownloader -> api "Descarga contenido"
        equalizer -> api "Aplica efectos"
        api -> database "Lee/escribe datos"
        api -> paymentGateway "Procesa pagos"
        api -> cdn "Entrega audio"
        api -> recommendationEngine "Obtiene recomendaciones"
    }

    views {
        component desktopApp {
            include *
            include paymentGateway
            include cdn
            include recommendationEngine
            include webApp
            include mobileApp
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