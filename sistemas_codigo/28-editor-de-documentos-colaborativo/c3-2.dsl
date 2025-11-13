workspace {

    model {
        collaborationService = softwareSystem "Servicio de Colaboración" "Sistema para sincronizar ediciones en tiempo real." "External"
        storageService = softwareSystem "Servicio de Almacenamiento" "Sistema para guardar documentos." "External"

        collaborativeEditor = softwareSystem "Editor de Documentos Colaborativo" "Aplicación que permite editar texto en tiempo real con varios usuarios." {
            webApp = container "Aplicación Web" "Interfaz web para edición colaborativa." "React" "Web Browser" {
                documentEditor = component "Editor de Documentos" "Interfaz de edición de texto." "React Component"
                realTimeCursor = component "Cursor en Tiempo Real" "Muestra cursores de otros usuarios." "React Component"
                commentPanel = component "Panel de Comentarios" "Permite añadir comentarios." "React Component"
                shareSettings = component "Configuración de Compartir" "Gestiona permisos de acceso." "React Component"
            }
            api = container "API de Edición" "Maneja documentos y sincronización." "Node.js"
            database = container "Base de Datos" "Almacena documentos y versiones." "PostgreSQL" "Database"
        }

        webApp -> api "Envía cambios"
        documentEditor -> api "Edita texto"
        realTimeCursor -> api "Sincroniza cursores"
        commentPanel -> api "Añade comentarios"
        shareSettings -> api "Configura permisos"
        api -> database "Lee/escribe documentos"
        api -> collaborationService "Sincroniza ediciones"
        api -> storageService "Almacena archivos"
    }

    views {
        component webApp {
            include *
            include collaborationService
            include storageService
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