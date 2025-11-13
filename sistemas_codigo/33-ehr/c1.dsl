workspace {

    model {
        patient = person "Paciente" "Usuario cuyos registros se gestionan."

        ehr = softwareSystem "EHR (Electronic Health Records)" "Sistema para gestionar registros médicos electrónicos, historiales de pacientes y compartir con profesionales."

        dataSharingService = softwareSystem "Servicio de Compartir Datos" "Sistema para compartir registros con otros profesionales." "External"
        securityService = softwareSystem "Servicio de Seguridad" "Sistema para encriptar y proteger datos médicos." "External"

        patient -> ehr "Accede a registros"
        ehr -> dataSharingService "Comparte datos"
        ehr -> securityService "Protege datos"
    }

    views {
        systemContext ehr {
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