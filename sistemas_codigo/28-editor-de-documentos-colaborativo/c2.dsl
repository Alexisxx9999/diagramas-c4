workspace {

    model {
        user = person "Usuario" "Persona que edita documentos colaborativamente."

        collaborativeEditor = softwareSystem "Editor de Documentos Colaborativo" "Aplicación que permite editar texto en tiempo real con varios usuarios." {
            webApp = container "Aplicación Web" "Interfaz web para edición colaborativa." "React" "Web Browser"
            api = container "API de Edición" "Maneja documentos y sincronización." "Node.js" "Container"
            database = container "Base de Datos" "Almacena documentos y versiones." "PostgreSQL" "Database"
        }

        collaborationService = softwareSystem "Servicio de Colaboración" "Sistema para sincronizar ediciones en tiempo real." "External"
        storageService = softwareSystem "Servicio de Almacenamiento" "Sistema para guardar documentos." "External"

        user -> webApp "Edita documentos"
        webApp -> api "Envía cambios"
        api -> database "Lee/escribe documentos"
        api -> collaborationService "Sincroniza ediciones"
        api -> storageService "Almacena archivos"
    }

    views {
        container collaborativeEditor {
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