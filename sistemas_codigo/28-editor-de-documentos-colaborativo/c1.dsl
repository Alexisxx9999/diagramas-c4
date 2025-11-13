workspace {

    model {
        user = person "Usuario" "Persona que edita documentos."

        collaborativeEditor = softwareSystem "Editor de Documentos Colaborativo" "Aplicación que permite editar texto en tiempo real con varios usuarios."

        collaborationService = softwareSystem "Servicio de Colaboración" "Sistema para sincronizar ediciones en tiempo real." "External"
        storageService = softwareSystem "Servicio de Almacenamiento" "Sistema para guardar documentos." "External"

        user -> collaborativeEditor "Edita documentos"
        collaborativeEditor -> collaborationService "Sincroniza ediciones"
        collaborativeEditor -> storageService "Almacena documentos"
    }

    views {
        systemContext collaborativeEditor {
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
            }
            element "External" {
                background #999999
                color #ffffff
            }
        }
    }

}