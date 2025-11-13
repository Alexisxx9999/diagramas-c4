workspace {

    model {
        user = person "Usuario" "Persona que sube archivos."

        cloudStorage = softwareSystem "Almacenamiento en la Nube" "Sistema para subir, sincronizar y compartir archivos entre dispositivos."

        fileStorage = softwareSystem "Almacenamiento de Archivos" "Sistema para guardar archivos." "External"
        syncService = softwareSystem "Servicio de Sincronización" "Sistema para sincronizar entre dispositivos." "External"

        user -> cloudStorage "Sube archivos"
        cloudStorage -> fileStorage "Almacena archivos"
        cloudStorage -> syncService "Sincroniza datos"
    }

    views {
        systemContext cloudStorage {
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