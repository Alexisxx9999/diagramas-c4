workspace {

    model {
        fileStorage = softwareSystem "Almacenamiento de Archivos" "Servicio para guardar archivos físicos." "External"
        syncService = softwareSystem "Servicio de Sincronización" "Sistema para sincronizar entre dispositivos." "External"

        cloudStorage = softwareSystem "Almacenamiento en la Nube" "Sistema para subir, sincronizar y compartir archivos entre dispositivos." {
            webApp = container "Aplicación Web" "Interfaz web para gestión de archivos." "React" "Web Browser" {
                fileBrowser = component "Navegador de Archivos" "Muestra archivos en carpetas." "React Component"
                uploadWidget = component "Widget de Subida" "Permite arrastrar y subir archivos." "React Component"
                sharePanel = component "Panel de Compartir" "Gestiona enlaces de compartir." "React Component"
                syncStatus = component "Estado de Sincronización" "Muestra progreso de sync." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil para acceso a archivos." "React Native" "Mobile App"
            api = container "API de Almacenamiento" "Maneja subida y sincronización." "Node.js"
            database = container "Base de Datos" "Almacena metadatos de archivos." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        fileBrowser -> api "Lista archivos"
        uploadWidget -> api "Sube archivos"
        sharePanel -> api "Crea enlaces"
        syncStatus -> api "Verifica sync"
        mobileApp -> syncService "Sincroniza"
        api -> database "Lee metadatos"
        api -> fileStorage "Almacena archivos"
        api -> syncService "Coordina"
    }

    views {
        component webApp {
            include *
            include fileStorage
            include syncService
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