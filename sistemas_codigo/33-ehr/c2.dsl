workspace {

    model {
        patient = person "Paciente" "Usuario cuyos registros se gestionan."
        doctor = person "Doctor" "Profesional que accede a registros."

        ehr = softwareSystem "EHR (Electronic Health Records)" "Sistema para gestionar registros médicos electrónicos, historiales de pacientes y compartir con profesionales." {
            webApp = container "Aplicación Web" "Interfaz web para registros médicos." "React" "Web Browser"
            mobileApp = container "Aplicación Móvil" "App móvil para acceso a EHR." "React Native" "Mobile App"
            api = container "API de EHR" "Maneja registros y acceso." "Node.js" "Container"
            database = container "Base de Datos" "Almacena registros médicos." "PostgreSQL" "Database"
        }

        dataSharingService = softwareSystem "Servicio de Compartir Datos" "Sistema para compartir registros con otros profesionales." "External"
        securityService = softwareSystem "Servicio de Seguridad" "Sistema para encriptar y proteger datos médicos." "External"

        patient -> webApp "Ve registros"
        patient -> mobileApp "Acceso móvil"
        doctor -> webApp "Gestiona registros"
        webApp -> api "Envía solicitudes"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee/escribe registros"
        api -> dataSharingService "Comparte datos"
        api -> securityService "Protege datos"
    }

    views {
        container ehr {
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