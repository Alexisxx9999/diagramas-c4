workspace {

    model {
        user = person "Usuario" "Persona que sube y comparte archivos."

        cloudStorage = softwareSystem "Almacenamiento en la Nube" "Sistema para subir, sincronizar y compartir archivos entre dispositivos." {
            webApp = container "Aplicación Web" "Interfaz web para gestión de archivos." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso a archivos." "React Native" "Mobile App"
            api = container "API de Almacenamiento" "Maneja subida y sincronización." "Node.js" "Container"
            database = container "Base de Datos" "Almacena metadatos de archivos." "PostgreSQL" "Database"
        }

        fileStorage = softwareSystem "Almacenamiento de Archivos" "Servicio para guardar archivos físicos." "External"
        syncService = softwareSystem "Servicio de Sincronización" "Sistema para sincronizar entre dispositivos." "External"

        user -> webApp "Gestiona archivos"
        user -> mobileApp "Acceso móvil"
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee metadatos"
        api -> fileStorage "Almacena archivos"
        api -> syncService "Sincroniza"
    }

    views {
        container cloudStorage {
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