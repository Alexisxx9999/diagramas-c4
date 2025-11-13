workspace {

    model {
        cache = softwareSystem "Sistema de Cache" "Almacena datos temporales para rendimiento." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para enviar notificaciones push y email." "External"
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar imágenes y videos adjuntos." "External"
        
        microbloggingPlatform = softwareSystem "Red Social de Microblogging" "Red para publicar mensajes cortos, seguir a otros usuarios y reaccionar a contenidos." {
            webApp = container "Aplicación Web" "Interfaz web para publicar y consumir contenido." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso rápido." "React Native" "Mobile App"
            api = container "API de la Red Social" "Maneja publicaciones, seguidores y reacciones." "Node.js" {
                postController = component "Controlador de Publicaciones" "Gestiona creación, edición y eliminación de posts." "Controller"
                userController = component "Controlador de Usuarios" "Maneja perfiles, seguidores y autenticación." "Controller"
                feedController = component "Controlador de Feed" "Genera timeline personalizada." "Controller"
                notificationController = component "Controlador de Notificaciones" "Maneja notificaciones de interacciones." "Controller"
            }
            database = container "Base de Datos" "Almacena usuarios, posts y relaciones." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        webApp -> postController "Publica posts"
        webApp -> userController "Gestiona perfil"
        webApp -> feedController "Carga feed"
        webApp -> notificationController "Ve notificaciones"
        mobileApp -> postController "Publica posts"
        mobileApp -> userController "Gestiona perfil"
        mobileApp -> feedController "Carga feed"
        mobileApp -> notificationController "Ve notificaciones"
        postController -> database "Guarda posts"
        postController -> notificationController "Notifica interacciones"
        userController -> database "Lee/escribe usuarios"
        feedController -> database "Lee posts"
        feedController -> cache "Cache de feed"
        notificationController -> database "Lee notificaciones"
        notificationController -> notificationService "Envía notificaciones"
        postController -> mediaStorage "Almacena multimedia"
    }

    views {
        component api {
            include *
            include cache
            include notificationService
            include mediaStorage
            include webApp
            include mobileApp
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