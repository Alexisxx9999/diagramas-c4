workspace {

    model {
        cache = softwareSystem "Sistema de Cache" "Almacena datos temporales para rendimiento." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para enviar notificaciones push y email." "External"
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar imágenes y videos adjuntos." "External"
        
        microbloggingPlatform = softwareSystem "Red Social de Microblogging" "Red para publicar mensajes cortos, seguir a otros usuarios y reaccionar a contenidos." {
            webApp = container "Aplicación Web" "Interfaz web para publicar y consumir contenido." "React" "Web Browser" {
                postComposer = component "Compositor de Posts" "Permite crear y editar publicaciones." "React Component"
                timelineFeed = component "Feed de Timeline" "Muestra posts de usuarios seguidos." "React Component"
                searchInterface = component "Interfaz de Búsqueda" "Busca usuarios, hashtags y posts." "React Component"
                notificationsPanel = component "Panel de Notificaciones" "Muestra alertas de interacciones." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil para acceso rápido." "React Native" "Mobile App"
            api = container "API de la Red Social" "Maneja publicaciones, seguidores y reacciones." "Node.js"
            database = container "Base de Datos" "Almacena usuarios, posts y relaciones." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        postComposer -> api "Publica posts"
        timelineFeed -> api "Carga posts"
        searchInterface -> api "Busca datos"
        notificationsPanel -> api "Carga notificaciones"
        api -> database "Lee/escribe datos"
        api -> cache "Cache de datos"
        api -> notificationService "Envía notificaciones"
        api -> mediaStorage "Almacena multimedia"
    }

    views {
        component webApp {
            include *
            include cache
            include notificationService
            include mediaStorage
            include mobileApp
            include database
            exclude microbloggingPlatform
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