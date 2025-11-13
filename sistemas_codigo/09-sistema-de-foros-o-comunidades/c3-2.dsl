workspace {

    model {
        emailService = softwareSystem "Servicio de Email" "Sistema para notificaciones de respuestas y menciones." "External"
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar imágenes y archivos adjuntos." "External"
        searchEngine = softwareSystem "Motor de Búsqueda" "Servicio para indexación y búsqueda de contenido." "External"
        
        forumSystem = softwareSystem "Sistema de Foros o Comunidades" "Plataforma basada en grupos temáticos con publicaciones, comentarios y moderación." {
            webApp = container "Aplicación Web" "Interfaz web para foros y comunidades." "React" "Web Browser" {
                postEditor = component "Editor de Publicaciones" "Herramientas para crear y editar posts." "React Component"
                discussionViewer = component "Visor de Discusiones" "Muestra hilos de conversación y comentarios." "React Component"
                communityBrowser = component "Navegador de Comunidades" "Explora y se une a comunidades temáticas." "React Component"
                searchInterface = component "Interfaz de Búsqueda" "Busca posts, usuarios y comunidades." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil para participación." "React Native" "Mobile App"
            api = container "API de Foros" "Maneja publicaciones, comentarios y moderación." "Node.js"
            database = container "Base de Datos" "Almacena posts, usuarios y comunidades." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        postEditor -> api "Publica posts"
        discussionViewer -> api "Carga comentarios"
        communityBrowser -> api "Gestiona comunidades"
        searchInterface -> api "Busca datos"
        api -> database "Lee/escribe datos"
        api -> emailService "Envía notificaciones"
        api -> mediaStorage "Almacena archivos"
        api -> searchEngine "Busca contenido"
    }

    views {
        component webApp {
            include *
            include emailService
            include mediaStorage
            include searchEngine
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