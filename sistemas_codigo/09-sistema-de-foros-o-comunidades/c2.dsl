workspace {

    model {
        user = person "Usuario" "Usuario que participa en grupos temáticos con publicaciones, comentarios y moderación."
        forumSystem = softwareSystem "Sistema de Foros o Comunidades" "Plataforma basada en grupos temáticos con publicaciones, comentarios y moderación." {
            webApp = container "Aplicación Web" "Interfaz web para foros y comunidades." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para participación." "React Native" "Mobile App"
            api = container "API de Foros" "Maneja publicaciones, comentarios y moderación." "Node.js" "Container"
            database = container "Base de Datos" "Almacena posts, usuarios y comunidades." "PostgreSQL" "Database"
        }
        emailService = softwareSystem "Servicio de Email" "Sistema para notificaciones de respuestas y menciones." "External"
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar imágenes y archivos adjuntos." "External"
        searchEngine = softwareSystem "Motor de Búsqueda" "Servicio para indexación y búsqueda de contenido." "External"

        user -> webApp "Participa en foros"
        user -> mobileApp "Acceso móvil"
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee/escribe datos"
        api -> emailService "Envía notificaciones"
        api -> mediaStorage "Almacena archivos"
        api -> searchEngine "Busca contenido"
    }

    views {
        container forumSystem {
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