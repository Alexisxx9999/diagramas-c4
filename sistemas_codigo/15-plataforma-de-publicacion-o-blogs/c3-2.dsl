workspace {

    model {
        emailService = softwareSystem "Servicio de Email" "Sistema para newsletters y notificaciones." "External"
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar imágenes y archivos." "External"
        analyticsService = softwareSystem "Servicio de Analytics" "Sistema para métricas de lectura y engagement." "External"
        
        bloggingPlatform = softwareSystem "Plataforma de Publicación o Blogs" "Espacio donde autores publican artículos y los lectores se suscriben o comentan." {
            webApp = container "Aplicación Web" "Interfaz web para autores y lectores." "React" "Web Browser" {
                articleEditor = component "Editor de Artículos" "Herramienta para escribir y editar posts." "React Component"
                commentSection = component "Sección de Comentarios" "Muestra y permite agregar comentarios." "React Component"
                subscriptionPanel = component "Panel de Suscripciones" "Gestiona suscripciones a autores." "React Component"
                analyticsDashboard = component "Panel de Analytics" "Muestra métricas de lectura." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil para lectura." "React Native" "Mobile App"
            api = container "API de Blogs" "Maneja publicaciones, comentarios y suscripciones." "Node.js"
            database = container "Base de Datos" "Almacena artículos, usuarios y comentarios." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        articleEditor -> api "Guarda artículo"
        commentSection -> api "Agrega comentario"
        subscriptionPanel -> api "Suscribe"
        analyticsDashboard -> api "Carga métricas"
        api -> database "Lee/escribe datos"
        api -> emailService "Envía notificaciones"
        api -> mediaStorage "Almacena multimedia"
        api -> analyticsService "Recopila métricas"
    }

    views {
        component webApp {
            include *
            include emailService
            include mediaStorage
            include analyticsService
            include mobileApp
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