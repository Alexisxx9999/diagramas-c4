workspace {

    model {
        author = person "Autor" "Usuario que publica artículos y recibe comentarios."
        reader = person "Lector" "Usuario que lee artículos y se suscribe."
        bloggingPlatform = softwareSystem "Plataforma de Publicación o Blogs" "Espacio donde autores publican artículos y los lectores se suscriben o comentan." {
            webApp = container "Aplicación Web" "Interfaz web para autores y lectores." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para lectura." "React Native" "Mobile App"
            api = container "API de Blogs" "Maneja publicaciones, comentarios y suscripciones." "Node.js" "Container"
            database = container "Base de Datos" "Almacena artículos, usuarios y comentarios." "PostgreSQL" "Database"
        }
        contentStorage = softwareSystem "Almacenamiento de Contenido" "Sistema para guardar imágenes y archivos." "External"
        emailService = softwareSystem "Servicio de Email" "Sistema para enviar notificaciones y newsletters." "External"
        analyticsService = softwareSystem "Servicio de Analytics" "Sistema para análisis de tráfico y engagement." "External"

        author -> webApp "Publica artículos"
        reader -> webApp "Lee artículos"
        reader -> mobileApp "Lectura móvil"
        webApp -> api "Solicitudes"
        mobileApp -> api "Solicitudes"
        api -> database "Lee/escribe datos"
        api -> contentStorage "Almacena multimedia"
        api -> emailService "Envía notificaciones"
        api -> analyticsService "Registra métricas"
    }

    views {
        container bloggingPlatform {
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