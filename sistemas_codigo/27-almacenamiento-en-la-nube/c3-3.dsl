workspace {

    model {
        fileStorage = softwareSystem "Almacenamiento de Archivos" "Servicio para guardar archivos físicos." "External"
        syncService = softwareSystem "Servicio de Sincronización" "Sistema para sincronizar entre dispositivos." "External"

        cloudStorage = softwareSystem "Almacenamiento en la Nube" "Sistema para subir, sincronizar y compartir archivos entre dispositivos." {
            webApp = container "Aplicación Web" "Interfaz web para gestión de archivos." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso a archivos." "React Native" "Mobile App" {
                mobileFileView = component "Vista de Archivos Móvil" "Navegador de archivos en móvil." "React Native Component"
                quickUpload = component "Subida Rápida" "Sube fotos desde galería." "React Native Component"
                shareLink = component "Enlace de Compartir" "Genera enlaces para compartir." "React Native Component"
                offlineSync = component "Sincronización Offline" "Guarda archivos para offline." "React Native Component"
            }
            api = container "API de Almacenamiento" "Maneja subida y sincronización." "Node.js"
            database = container "Base de Datos" "Almacena metadatos de archivos." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        mobileFileView -> api "Lista archivos"
        quickUpload -> api "Sube archivos"
        shareLink -> api "Crea enlaces"
        offlineSync -> api "Sincroniza offline"
        api -> database "Lee metadatos"
        api -> fileStorage "Almacena archivos"
        api -> syncService "Coordina"
    }

    views {
        component mobileApp {
            include *
            include fileStorage
            include syncService
            include webApp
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