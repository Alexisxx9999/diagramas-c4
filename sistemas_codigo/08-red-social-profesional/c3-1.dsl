workspace {

    model {
        emailService = softwareSystem "Servicio de Email" "Sistema para envío de invitaciones y notificaciones profesionales." "External"
        jobBoard = softwareSystem "Bolsa de Trabajo" "Plataforma externa para publicación de ofertas laborales." "External"
        mediaStorage = softwareSystem "Almacenamiento Multimedia" "Servicio para guardar CVs, fotos de perfil y documentos." "External"
        
        professionalNetwork = softwareSystem "Red Social Profesional" "Espacio para crear perfiles laborales, establecer contactos y compartir contenido profesional." {
            webApp = container "Aplicación Web" "Interfaz web para networking profesional." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso profesional." "React Native" "Mobile App"
            api = container "API de Networking" "Maneja perfiles, conexiones y publicaciones." "Node.js" {
                profileController = component "Controlador de Perfiles" "Gestiona creación y edición de perfiles profesionales." "Controller"
                connectionController = component "Controlador de Conexiones" "Maneja solicitudes y aceptación de conexiones." "Controller"
                postController = component "Controlador de Publicaciones" "Gestiona artículos y actualizaciones profesionales." "Controller"
                jobController = component "Controlador de Empleos" "Publica y busca ofertas laborales." "Controller"
                searchController = component "Controlador de Búsqueda" "Busca profesionales y oportunidades." "Controller"
                messagingController = component "Controlador de Mensajería" "Facilita comunicación entre profesionales." "Controller"
            }
            database = container "Base de Datos" "Almacena perfiles, conexiones y contenido." "PostgreSQL" "Database"
        }
        
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        webApp -> profileController "Gestiona perfil"
        webApp -> connectionController "Maneja conexiones"
        webApp -> postController "Publica contenido"
        webApp -> jobController "Busca empleos"
        webApp -> messagingController "Envía mensajes"
        mobileApp -> profileController "Gestiona perfil"
        mobileApp -> connectionController "Maneja conexiones"
        mobileApp -> postController "Publica contenido"
        mobileApp -> jobController "Busca empleos"
        mobileApp -> messagingController "Envía mensajes"
        profileController -> database "Lee/escribe perfiles"
        connectionController -> database "Gestiona conexiones"
        postController -> database "Guarda publicaciones"
        jobController -> database "Lee/escribe empleos"
        jobController -> jobBoard "Publica ofertas"
        profileController -> mediaStorage "Almacena CVs"
        messagingController -> emailService "Envía mensajes"
        messagingController -> database "Guarda mensajes"
    }

    views {
        component api {
            include *
            include emailService
            include jobBoard
            include mediaStorage
            include webApp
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