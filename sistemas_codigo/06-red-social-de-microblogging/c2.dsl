workspace {

    model {
        user = person "Usuario" "Usuario que publica mensajes cortos, sigue a otros y reacciona a contenidos."
        microbloggingPlatform = softwareSystem "Red Social de Microblogging" "Red para publicar mensajes cortos, seguir a otros usuarios y reaccionar a contenidos." {
            webApp = container "Aplicación Web" "Interfaz web para publicar y consumir contenido." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso rápido." "React Native" "Mobile App"
            api = container "API de la Red Social" "Maneja publicaciones, seguidores y reacciones." "Node.js" "Container"
            database = container "Base de Datos" "Almacena usuarios, posts y relaciones." "PostgreSQL" "Database"
        }
        cache = softwareSystem "Sistema de Cache" "Almacena datos temporales para rendimiento." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para enviar notificaciones push y email." "External"
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar imágenes y videos adjuntos." "External"

        user -> webApp "Publica y consume contenido"
        user -> mobileApp "Acceso móvil"
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee/escribe datos"
        api -> cache "Cache de datos"
        api -> notificationService "Envía notificaciones"
        api -> mediaStorage "Almacena multimedia"
    }

    views {
        container microbloggingPlatform {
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