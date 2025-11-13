workspace {

    model {
        emailService = softwareSystem "Servicio de Email" "Sistema para newsletters y notificaciones." "External"
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar imágenes y archivos." "External"
        analyticsService = softwareSystem "Servicio de Analytics" "Sistema para métricas de lectura y engagement." "External"
        
        bloggingPlatform = softwareSystem "Plataforma de Publicación o Blogs" "Espacio donde autores publican artículos y los lectores se suscriben o comentan." {
            webApp = container "Aplicación Web" "Interfaz web para autores y lectores." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para lectura." "React Native" {
                mobileReader = component "Lector Móvil" "Interfaz de lectura optimizada para móvil." "React Native Component"
                mobileCommenter = component "Comentador Móvil" "Permite comentar desde móvil." "React Native Component"
                mobileSubscriber = component "Suscriptor Móvil" "Gestiona suscripciones desde app." "React Native Component"
                offlineSaver = component "Guardador Offline" "Guarda artículos para lectura sin conexión." "React Native Component"
            }
            api = container "API de Blogs" "Maneja publicaciones, comentarios y suscripciones." "Node.js"
            database = container "Base de Datos" "Almacena artículos, usuarios y comentarios." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        mobileReader -> api "Carga artículo"
        mobileCommenter -> api "Envía comentario"
        mobileSubscriber -> api "Gestiona suscripción"
        offlineSaver -> api "Descarga contenido"
        api -> database "Lee/escribe datos"
        api -> emailService "Envía notificaciones"
        api -> mediaStorage "Almacena multimedia"
        api -> analyticsService "Recopila métricas"
    }

    views {
        component mobileApp {
            include *
            include emailService
            include mediaStorage
            include analyticsService
            include webApp
            include database
            exclude bloggingPlatform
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