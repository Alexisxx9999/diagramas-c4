workspace {

    model {
        professional = person "Profesional" "Usuario que crea perfiles laborales, establece contactos y comparte contenido profesional."
        professionalNetwork = softwareSystem "Red Social Profesional" "Espacio para crear perfiles laborales, establecer contactos y compartir contenido profesional." {
            webApp = container "Aplicación Web" "Interfaz web para networking profesional." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso profesional." "React Native" "Mobile App"
            api = container "API de Networking" "Maneja perfiles, conexiones y publicaciones." "Node.js" "Container"
            database = container "Base de Datos" "Almacena perfiles, conexiones y contenido." "PostgreSQL" "Database"
        }
        emailService = softwareSystem "Servicio de Email" "Sistema para envío de invitaciones y notificaciones profesionales." "External"
        jobBoard = softwareSystem "Bolsa de Trabajo" "Plataforma externa para publicación de ofertas laborales." "External"
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar CVs, fotos de perfil y documentos." "External"

        professional -> webApp "Networking profesional"
        professional -> mobileApp "Acceso móvil"
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee/escribe datos"
        api -> emailService "Envía invitaciones"
        api -> jobBoard "Gestiona ofertas"
        api -> mediaStorage "Almacena documentos"
    }

    views {
        container professionalNetwork {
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