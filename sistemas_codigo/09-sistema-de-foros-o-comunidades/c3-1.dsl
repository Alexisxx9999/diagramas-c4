workspace {

    model {
        emailService = softwareSystem "Servicio de Email" "Sistema para notificaciones de respuestas y menciones." "External"
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar imágenes y archivos adjuntos." "External"
        searchEngine = softwareSystem "Motor de Búsqueda" "Servicio para indexación y búsqueda de contenido." "External"
        
        forumSystem = softwareSystem "Sistema de Foros o Comunidades" "Plataforma basada en grupos temáticos con publicaciones, comentarios y moderación." {
            webApp = container "Aplicación Web" "Interfaz web para foros y comunidades." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para participación." "React Native" "Mobile App"
            api = container "API de Foros" "Maneja publicaciones, comentarios y moderación." "Node.js" {
                postController = component "Controlador de Publicaciones" "Gestiona creación y edición de posts." "Controller"
                commentController = component "Controlador de Comentarios" "Maneja comentarios y respuestas." "Controller"
                communityController = component "Controlador de Comunidades" "Gestiona creación y administración de comunidades." "Controller"
                userController = component "Controlador de Usuarios" "Maneja perfiles y autenticación." "Controller"
                moderationController = component "Controlador de Moderación" "Aplica reglas y gestiona moderadores." "Controller"
                searchController = component "Controlador de Búsqueda" "Busca posts y comunidades." "Controller"
            }
            database = container "Base de Datos" "Almacena posts, usuarios y comunidades." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        webApp -> postController "Publica posts"
        webApp -> commentController "Gestiona comentarios"
        webApp -> communityController "Administra comunidades"
        webApp -> userController "Gestiona perfil"
        webApp -> moderationController "Modera contenido"
        webApp -> searchController "Busca contenido"
        mobileApp -> postController "Publica posts"
        mobileApp -> commentController "Gestiona comentarios"
        mobileApp -> communityController "Administra comunidades"
        mobileApp -> userController "Gestiona perfil"
        mobileApp -> moderationController "Modera contenido"
        mobileApp -> searchController "Busca contenido"
        postController -> database "Guarda posts"
        commentController -> database "Guarda comentarios"
        communityController -> database "Gestiona comunidades"
        userController -> database "Lee/escribe usuarios"
        moderationController -> database "Aplica moderación"
        searchController -> searchEngine "Busca contenido"
        postController -> mediaStorage "Almacena multimedia"
        userController -> emailService "Envía notificaciones"
    }

    views {
        component api {
            include *
            include emailService
            include mediaStorage
            include searchEngine
            include webApp
            include mobileApp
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