workspace {

    model {
        emailService = softwareSystem "Servicio de Email" "Sistema para newsletters y notificaciones." "External"
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar imágenes y archivos." "External"
        analyticsService = softwareSystem "Servicio de Analytics" "Sistema para métricas de lectura y engagement." "External"
        
        bloggingPlatform = softwareSystem "Plataforma de Publicación o Blogs" "Espacio donde autores publican artículos y los lectores se suscriben o comentan." {
            webApp = container "Aplicación Web" "Interfaz web para autores y lectores." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para lectura." "React Native" "Mobile App"
            api = container "API de Blogs" "Maneja publicaciones, comentarios y suscripciones." "Node.js" {
                postController = component "Controlador de Publicaciones" "Gestiona creación y edición de artículos." "Controller"
                commentController = component "Controlador de Comentarios" "Maneja comentarios y respuestas." "Controller"
                subscriptionController = component "Controlador de Suscripciones" "Gestiona suscripciones y newsletters." "Controller"
                userController = component "Controlador de Usuarios" "Maneja perfiles de autores y lectores." "Controller"
                analyticsController = component "Controlador de Analytics" "Recopila métricas de lectura." "Controller"
            }
            database = container "Base de Datos" "Almacena artículos, usuarios y comentarios." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        webApp -> postController "Publica artículos"
        webApp -> commentController "Gestiona comentarios"
        webApp -> subscriptionController "Maneja suscripciones"
        webApp -> userController "Gestiona perfil"
        webApp -> analyticsController "Ve métricas"
        mobileApp -> postController "Publica artículos"
        mobileApp -> commentController "Gestiona comentarios"
        mobileApp -> subscriptionController "Maneja suscripciones"
        mobileApp -> userController "Gestiona perfil"
        mobileApp -> analyticsController "Ve métricas"
        postController -> database "Guarda artículos"
        postController -> mediaStorage "Almacena multimedia"
        commentController -> database "Guarda comentarios"
        subscriptionController -> database "Gestiona suscripciones"
        subscriptionController -> emailService "Envía newsletters"
        userController -> database "Lee/escribe usuarios"
        analyticsController -> database "Lee métricas"
        analyticsController -> analyticsService "Envía métricas"
    }

    views {
        component api {
            include *
            include emailService
            include mediaStorage
            include analyticsService
            include webApp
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