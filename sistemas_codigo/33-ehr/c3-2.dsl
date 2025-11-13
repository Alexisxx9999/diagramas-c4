workspace {

    model {
        dataSharingService = softwareSystem "Servicio de Compartir Datos" "Sistema para compartir registros con otros profesionales." "External"
        securityService = softwareSystem "Servicio de Seguridad" "Sistema para encriptar y proteger datos médicos." "External"

        ehr = softwareSystem "EHR (Electronic Health Records)" "Sistema para gestionar registros médicos electrónicos, historiales de pacientes y compartir con profesionales." {
            webApp = container "Aplicación Web" "Interfaz web para registros médicos." "React" "Web Browser" {
                recordViewer = component "Visor de Registros" "Muestra historial médico." "React Component"
                accessManager = component "Gestor de Acceso" "Configura permisos." "React Component"
                sharingPanel = component "Panel de Compartir" "Herramientas para compartir." "React Component"
                securityDashboard = component "Panel de Seguridad" "Muestra estado de seguridad." "React Component"
            }
            mobileApp = container "Aplicación Móvil" "App móvil para acceso a EHR." "React Native" "Mobile App"
            api = container "API de EHR" "Maneja registros y acceso." "Node.js"
            database = container "Base de Datos" "Almacena registros médicos." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        recordViewer -> api "Carga registros"
        accessManager -> api "Configura permisos"
        sharingPanel -> api "Comparte datos"
        securityDashboard -> api "Verifica seguridad"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee/escribe registros"
        api -> dataSharingService "Comparte datos"
        api -> securityService "Protege datos"
    }

    views {
        component webApp {
            include *
            include dataSharingService
            include securityService
            include mobileApp
            include database
            exclude ehr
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