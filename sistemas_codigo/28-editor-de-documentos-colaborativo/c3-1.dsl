workspace {

    model {
        collaborationService = softwareSystem "Servicio de Colaboración" "Sistema para sincronizar ediciones en tiempo real." "External"
        storageService = softwareSystem "Servicio de Almacenamiento" "Sistema para guardar documentos." "External"

        collaborativeEditor = softwareSystem "Editor de Documentos Colaborativo" "Aplicación que permite editar texto en tiempo real con varios usuarios." {
            webApp = container "Aplicación Web" "Interfaz web para edición colaborativa." "React" "Web Browser"
            api = container "API de Edición" "Maneja documentos y sincronización." "Node.js" {
                documentController = component "Controlador de Documentos" "Gestiona creación y edición." "Controller"
                collaborationController = component "Controlador de Colaboración" "Maneja ediciones en tiempo real." "Controller"
                userController = component "Controlador de Usuarios" "Gestiona permisos de acceso." "Controller"
                versionController = component "Controlador de Versiones" "Mantiene historial de cambios." "Controller"
            }
            database = container "Base de Datos" "Almacena documentos y versiones." "PostgreSQL" "Database"
        }

        webApp -> api "Envía cambios"
        webApp -> documentController "Edita documentos"
        webApp -> collaborationController "Colabora en tiempo real"
        webApp -> userController "Gestiona acceso"
        webApp -> versionController "Ve historial"
        webApp -> collaborationService "Sincroniza"
        webApp -> storageService "Almacena"
        documentController -> database "Guarda documentos"
        collaborationController -> collaborationService "Coordina ediciones"
        userController -> database "Lee usuarios"
        versionController -> database "Guarda versiones"
    }

    views {
        component api {
            include *
            include collaborationService
            include storageService
            include webApp
            include database
            exclude collaborativeEditor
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