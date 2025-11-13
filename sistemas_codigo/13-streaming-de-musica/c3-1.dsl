workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar suscripciones premium." "External"
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución de audio." "External"
        recommendationEngine = softwareSystem "Motor de Recomendaciones" "Servicio para generar playlists personalizadas." "External"
        
        musicStreaming = softwareSystem "Streaming de Música" "Servicio de audio digital con listas, artistas y recomendaciones personalizadas." {
            webApp = container "Aplicación Web" "Interfaz web para escuchar música." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil con reproducción offline." "React Native" "Mobile App"
            desktopApp = container "Aplicación Desktop" "Cliente de escritorio." "Electron" "Desktop App"
            api = container "API de Música" "Maneja reproducción, listas y recomendaciones." "Node.js" {
                playbackController = component "Controlador de Reproducción" "Gestiona streaming de audio." "Controller"
                playlistController = component "Controlador de Playlists" "Maneja creación y edición de listas." "Controller"
                recommendationController = component "Controlador de Recomendaciones" "Genera sugerencias personalizadas." "Controller"
                searchController = component "Controlador de Búsqueda" "Busca canciones y artistas." "Controller"
                userController = component "Controlador de Usuarios" "Maneja perfiles y preferencias." "Controller"
            }
            database = container "Base de Datos" "Almacena usuarios, música y listas." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        desktopApp -> api "Envía solicitudes"
        webApp -> playbackController "Reproduce música"
        webApp -> playlistController "Gestiona playlists"
        webApp -> recommendationController "Ve recomendaciones"
        webApp -> searchController "Busca música"
        webApp -> userController "Gestiona perfil"
        mobileApp -> playbackController "Reproduce música"
        mobileApp -> playlistController "Gestiona playlists"
        mobileApp -> recommendationController "Ve recomendaciones"
        mobileApp -> searchController "Busca música"
        mobileApp -> userController "Gestiona perfil"
        desktopApp -> playbackController "Reproduce música"
        desktopApp -> playlistController "Gestiona playlists"
        desktopApp -> recommendationController "Ve recomendaciones"
        desktopApp -> searchController "Busca música"
        desktopApp -> userController "Gestiona perfil"
        playbackController -> cdn "Entrega audio"
        playlistController -> database "Guarda playlists"
        recommendationController -> recommendationEngine "Obtiene recomendaciones"
        searchController -> database "Busca datos"
        userController -> database "Lee/escribe usuarios"
        userController -> paymentGateway "Procesa pagos"
    }

    views {
        component api {
            include *
            include paymentGateway
            include cdn
            include recommendationEngine
            include webApp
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