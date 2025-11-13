workspace {

    model {
        user = person "Usuario" "Usuario que comparte fotos y videos con seguidores y etiquetas."
        visualSocialNetwork = softwareSystem "Red Social Visual" "Aplicación para compartir fotos y videos con seguidores y etiquetas." {
            webApp = container "Aplicación Web" "Interfaz web para compartir y ver contenido visual." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil con cámara integrada." "React Native" "Mobile App"
            api = container "API de la Red Social" "Maneja publicaciones, seguidores y contenido multimedia." "Node.js" "Container"
            database = container "Base de Datos" "Almacena usuarios, posts y relaciones." "PostgreSQL" "Database"
        }
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar fotos y videos de alta calidad." "External"
        cdn = softwareSystem "CDN" "Red de entrega de contenido para distribución global de multimedia." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para notificaciones push y email." "External"
        imageProcessor = softwareSystem "Procesador de Imágenes" "Servicio para optimizar y procesar imágenes." "External"

        user -> webApp "Comparte y consume contenido"
        user -> mobileApp "Captura y comparte"
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee/escribe datos"
        api -> mediaStorage "Almacena multimedia"
        api -> cdn "Distribuye contenido"
        api -> notificationService "Envía notificaciones"
        api -> imageProcessor "Procesa imágenes"
    }

    views {
        container visualSocialNetwork {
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