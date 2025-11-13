workspace {

    model {
        emailService = softwareSystem "Servicio de Email" "Sistema para envío de invitaciones y notificaciones profesionales." "External"
        jobBoard = softwareSystem "Bolsa de Trabajo" "Plataforma externa para publicación de ofertas laborales." "External"
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar CVs, fotos de perfil y documentos." "External"
        
        professionalNetwork = softwareSystem "Red Social Profesional" "Espacio para crear perfiles laborales, establecer contactos y compartir contenido profesional." {
            webApp = container "Aplicación Web" "Interfaz web para networking profesional." "React" "Web Browser" {
                profileManager = component "Gestor de Perfiles" "Permite crear y editar perfiles profesionales." "React Component"
                connectionHub = component "Centro de Conexiones" "Muestra solicitudes y conexiones existentes." "React Component"
                contentPublisher = component "Publicador de Contenido" "Herramientas para crear posts profesionales." "React Component"
                jobExplorer = component "Explorador de Empleos" "Busca y aplica a ofertas laborales." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil para acceso profesional." "React Native" "Mobile App"
            api = container "API de Networking" "Maneja perfiles, conexiones y publicaciones." "Node.js"
            database = container "Base de Datos" "Almacena perfiles, conexiones y contenido." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        profileManager -> api "Actualiza perfil"
        connectionHub -> api "Gestiona conexiones"
        contentPublisher -> api "Publica posts"
        jobExplorer -> api "Busca ofertas"
        api -> database "Lee/escribe datos"
        api -> emailService "Envía invitaciones"
        api -> jobBoard "Gestiona ofertas"
        api -> mediaStorage "Almacena documentos"
    }

    views {
        component webApp {
            include *
            include emailService
            include jobBoard
            include mediaStorage
            include mobileApp
            include database
            exclude professionalNetwork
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