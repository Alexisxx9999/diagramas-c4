workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar suscripciones premium." "External"
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución de audio." "External"
        recommendationEngine = softwareSystem "Motor de Recomendaciones" "Servicio para generar playlists personalizadas." "External"
        
        musicStreaming = softwareSystem "Streaming de Música" "Servicio de audio digital con listas, artistas y recomendaciones personalizadas." {
            webApp = container "Aplicación Web" "Interfaz web para escuchar música." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil con reproducción offline." "React Native" {
                offlinePlayer = component "Reproductor Offline" "Reproduce música descargada sin conexión." "React Native Component"
                mobilePlaylistEditor = component "Editor de Playlists Móvil" "Crea y edita listas desde móvil." "React Native Component"
                mobileSearch = component "Búsqueda Móvil" "Busca música con interfaz táctil." "React Native Component"
                downloadManager = component "Gestor de Descargas" "Descarga música para offline." "React Native Component"
            }
            desktopApp = container "Aplicación Desktop" "Cliente de escritorio." "Electron" "Desktop App"
            api = container "API de Música" "Maneja reproducción, listas y recomendaciones." "Node.js"
            database = container "Base de Datos" "Almacena usuarios, música y listas." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        desktopApp -> api "Envía solicitudes"
        offlinePlayer -> api "Sincroniza"
        mobilePlaylistEditor -> api "Guarda cambios"
        mobileSearch -> api "Busca datos"
        downloadManager -> api "Descarga contenido"
        api -> database "Lee/escribe datos"
        api -> paymentGateway "Procesa pagos"
        api -> cdn "Entrega audio"
        api -> recommendationEngine "Obtiene recomendaciones"
    }

    views {
        component mobileApp {
            include *
            include paymentGateway
            include cdn
            include recommendationEngine
            include webApp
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