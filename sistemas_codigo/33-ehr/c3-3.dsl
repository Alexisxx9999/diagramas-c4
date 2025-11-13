workspace {

    model {
        dataSharingService = softwareSystem "Servicio de Compartir Datos" "Sistema para compartir registros con otros profesionales." "External"
        securityService = softwareSystem "Servicio de Seguridad" "Sistema para encriptar y proteger datos médicos." "External"

        ehr = softwareSystem "EHR (Electronic Health Records)" "Sistema para gestionar registros médicos electrónicos, historiales de pacientes y compartir con profesionales." {
            webApp = container "Aplicación Web" "Interfaz web para registros médicos." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso a EHR." "React Native" "Mobile App" {
                mobileRecordView = component "Vista de Registros Móvil" "Muestra registros en móvil." "React Native Component"
                accessControl = component "Control de Acceso" "Gestiona permisos en móvil." "React Native Component"
                dataSharing = component "Compartición de Datos" "Comparte desde móvil." "React Native Component"
                securityCheck = component "Verificación de Seguridad" "Chequea encriptación." "React Native Component"
            }
            api = container "API de EHR" "Maneja registros y acceso." "Node.js"
            database = container "Base de Datos" "Almacena registros médicos." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        mobileRecordView -> api "Carga registros"
        accessControl -> api "Configura permisos"
        dataSharing -> api "Comparte datos"
        securityCheck -> api "Verifica seguridad"
        api -> database "Lee/escribe registros"
        api -> dataSharingService "Comparte datos"
        api -> securityService "Protege datos"
    }

    views {
        component mobileApp {
            include *
            include dataSharingService
            include securityService
            include webApp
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