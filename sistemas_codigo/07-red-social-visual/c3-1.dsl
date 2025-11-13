workspace {

    model {
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar fotos y videos de alta calidad." "External"
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución global de multimedia." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para notificaciones push y email." "External"
        imageProcessor = softwareSystem "Procesador de Imágenes" "Servicio para optimizar y procesar imágenes." "External"
        
        visualSocialNetwork = softwareSystem "Red Social Visual" "Aplicación para compartir fotos y videos con seguidores y etiquetas." {
            webApp = container "Aplicación Web" "Interfaz web para compartir y ver contenido visual." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil con cámara integrada." "React Native" "Mobile App"
            api = container "API de la Red Social" "Maneja publicaciones, seguidores y contenido multimedia." "Node.js" {
                mediaController = component "Controlador Multimedia" "Gestiona subida y procesamiento de fotos/videos." "Controller"
                postController = component "Controlador de Publicaciones" "Crea posts con contenido visual." "Controller"
                userController = component "Controlador de Usuarios" "Maneja perfiles y seguidores." "Controller"
                feedController = component "Controlador de Feed" "Genera feed personalizado con algoritmo." "Controller"
                searchController = component "Controlador de Búsqueda" "Busca por hashtags y usuarios." "Controller"
            }
            database = container "Base de Datos" "Almacena usuarios, posts y relaciones." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        webApp -> mediaController "Sube multimedia"
        webApp -> postController "Publica posts"
        webApp -> userController "Gestiona perfil"
        webApp -> feedController "Carga feed"
        webApp -> searchController "Busca contenido"
        mobileApp -> mediaController "Sube multimedia"
        mobileApp -> postController "Publica posts"
        mobileApp -> userController "Gestiona perfil"
        mobileApp -> feedController "Carga feed"
        mobileApp -> searchController "Busca contenido"
        mediaController -> mediaStorage "Almacena archivos"
        mediaController -> imageProcessor "Procesa imágenes"
        mediaController -> cdn "Distribuye contenido"
        postController -> notificationService "Notifica seguidores"
        postController -> database "Guarda posts"
        userController -> database "Lee/escribe usuarios"
        feedController -> database "Lee posts"
        searchController -> database "Busca datos"
    }

    views {
        component api {
            include *
            include mediaStorage
            include cdn
            include notificationService
            include imageProcessor
            include webApp
            include mobileApp
            include database
            exclude visualSocialNetwork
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