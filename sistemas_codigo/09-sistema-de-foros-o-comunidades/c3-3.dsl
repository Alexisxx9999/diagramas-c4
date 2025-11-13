workspace {

    model {
        emailService = softwareSystem "Servicio de Email" "Sistema para notificaciones de respuestas y menciones." "External"
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar imágenes y archivos adjuntos." "External"
        searchEngine = softwareSystem "Motor de Búsqueda" "Servicio para indexación y búsqueda de contenido." "External"
        
        forumSystem = softwareSystem "Sistema de Foros o Comunidades" "Plataforma basada en grupos temáticos con publicaciones, comentarios y moderación." {
            webApp = container "Aplicación Web" "Interfaz web para foros y comunidades." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para participación." "React Native" {
                quickPostComposer = component "Compositor Rápido de Posts" "Crea posts rápidamente desde móvil." "React Native Component"
                threadedDiscussion = component "Discusión con Hilos" "Muestra conversaciones anidadas." "React Native Component"
                communityFeed = component "Feed de Comunidad" "Muestra actividad reciente de comunidades." "React Native Component"
                offlineReader = component "Lector Offline" "Guarda posts para leer sin conexión." "React Native Component"
            }
            api = container "API de Foros" "Maneja publicaciones, comentarios y moderación." "Node.js"
            database = container "Base de Datos" "Almacena posts, usuarios y comunidades." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        quickPostComposer -> api "Publica posts"
        threadedDiscussion -> api "Carga comentarios"
        communityFeed -> api "Carga actividad"
        offlineReader -> api "Sincroniza contenido"
        api -> database "Lee/escribe datos"
        api -> emailService "Envía notificaciones"
        api -> mediaStorage "Almacena archivos"
        api -> searchEngine "Busca contenido"
    }

    views {
        component mobileApp {
            include *
            include emailService
            include mediaStorage
            include searchEngine
            include webApp
            include database
            exclude forumSystem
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