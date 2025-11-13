workspace {

    model {
        dataSharingService = softwareSystem "Servicio de Compartir Datos" "Sistema para compartir registros con otros profesionales." "External"
        securityService = softwareSystem "Servicio de Seguridad" "Sistema para encriptar y proteger datos médicos." "External"

        ehr = softwareSystem "EHR (Electronic Health Records)" "Sistema para gestionar registros médicos electrónicos, historiales de pacientes y compartir con profesionales." {
            webApp = container "Aplicación Web" "Interfaz web para registros médicos." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso a EHR." "React Native" "Mobile App"
            api = container "API de EHR" "Maneja registros y acceso." "Node.js" {
                recordController = component "Controlador de Registros" "Gestiona creación y actualización de registros." "Controller"
                accessController = component "Controlador de Acceso" "Maneja permisos de acceso." "Controller"
                sharingController = component "Controlador de Compartir" "Coordina compartir datos." "Controller"
                securityController = component "Controlador de Seguridad" "Asegura encriptación." "Controller"
            }
            database = container "Base de Datos" "Almacena registros médicos." "PostgreSQL" "Database"
        }

        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        webApp -> recordController "Gestiona registros"
        webApp -> accessController "Controla acceso"
        webApp -> sharingController "Comparte datos"
        webApp -> securityController "Asegura datos"
        mobileApp -> recordController "Gestiona registros"
        mobileApp -> accessController "Controla acceso"
        mobileApp -> sharingController "Comparte datos"
        mobileApp -> securityController "Asegura datos"
        webApp -> dataSharingService "Comparte"
        webApp -> securityService "Protege"
        mobileApp -> dataSharingService "Comparte"
        mobileApp -> securityService "Protege"
        recordController -> database "Guarda registros"
        accessController -> database "Verifica permisos"
        sharingController -> dataSharingService "Envía datos"
        securityController -> securityService "Encripta"
    }

    views {
        component api {
            include *
            include dataSharingService
            include securityService
            include webApp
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