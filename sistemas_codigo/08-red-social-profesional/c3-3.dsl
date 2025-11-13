workspace {

    model {
        emailService = softwareSystem "Servicio de Email" "Sistema para envío de invitaciones y notificaciones profesionales." "External"
        jobBoard = softwareSystem "Bolsa de Trabajo" "Plataforma externa para publicación de ofertas laborales." "External"
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar CVs, fotos de perfil y documentos." "External"
        
        professionalNetwork = softwareSystem "Red Social Profesional" "Espacio para crear perfiles laborales, establecer contactos y compartir contenido profesional." {
            webApp = container "Aplicación Web" "Interfaz web para networking profesional." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso profesional." "React Native" {
                profileViewer = component "Visor de Perfiles" "Muestra perfiles profesionales en móvil." "React Native Component"
                messagingInterface = component "Interfaz de Mensajería" "Permite comunicación directa entre profesionales." "React Native Component"
                jobMatcher = component "Emparejador de Empleos" "Sugiere ofertas basadas en perfil." "React Native Component"
                notificationCenter = component "Centro de Notificaciones" "Muestra alertas de conexiones y mensajes." "React Native Component"
            }
            api = container "API de Networking" "Maneja perfiles, conexiones y publicaciones." "Node.js"
            database = container "Base de Datos" "Almacena perfiles, conexiones y contenido." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        profileViewer -> api "Carga perfiles"
        messagingInterface -> api "Envía mensajes"
        jobMatcher -> api "Busca ofertas"
        notificationCenter -> api "Carga notificaciones"
        api -> database "Lee/escribe datos"
        api -> emailService "Envía invitaciones"
        api -> jobBoard "Gestiona ofertas"
        api -> mediaStorage "Almacena documentos"
    }

    views {
        component mobileApp {
            include *
            include emailService
            include jobBoard
            include mediaStorage
            include webApp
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