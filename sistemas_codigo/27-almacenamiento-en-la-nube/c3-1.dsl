workspace {

    model {
        fileStorage = softwareSystem "Almacenamiento de Archivos" "Servicio para guardar archivos físicos." "External"
        syncService = softwareSystem "Servicio de Sincronización" "Sistema para sincronizar entre dispositivos." "External"

        cloudStorage = softwareSystem "Almacenamiento en la Nube" "Sistema para subir, sincronizar y compartir archivos entre dispositivos." {
            webApp = container "Aplicación Web" "Interfaz web para gestión de archivos." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso a archivos." "React Native" "Mobile App"
            api = container "API de Almacenamiento" "Maneja subida y sincronización." "Node.js" {
                fileController = component "Controlador de Archivos" "Gestiona subida y descarga." "Controller"
                shareController = component "Controlador de Compartir" "Maneja permisos de compartir." "Controller"
                syncController = component "Controlador de Sincronización" "Coordina sincronización." "Controller"
                userController = component "Controlador de Usuarios" "Gestiona cuentas." "Controller"
            }
            database = container "Base de Datos" "Almacena metadatos de archivos." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        webApp -> fileController "Sube archivos"
        webApp -> shareController "Comparte archivos"
        webApp -> syncController "Sincroniza"
        webApp -> userController "Gestiona cuenta"
        mobileApp -> fileController "Sube archivos"
        mobileApp -> shareController "Comparte archivos"
        mobileApp -> syncController "Sincroniza"
        mobileApp -> userController "Gestiona cuenta"
        webApp -> syncService "Sincroniza"
        mobileApp -> syncService "Sincroniza"
        fileController -> database "Lee metadatos"
        fileController -> fileStorage "Almacena archivos"
        shareController -> database "Actualiza permisos"
        syncController -> syncService "Coordina"
        userController -> database "Lee usuarios"
    }

    views {
        component api {
            include *
            include fileStorage
            include syncService
            include webApp
            include mobileApp
            include database
            exclude cloudStorage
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