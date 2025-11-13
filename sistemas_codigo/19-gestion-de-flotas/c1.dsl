workspace {

    model {
        user = person "Usuario" "Usuario que administra o opera vehículos en la flota."
        fleetManagement = softwareSystem "Gestión de flotas" "Software empresarial que rastrea vehículos, rutas y mantenimiento mediante GPS."
        gpsService = softwareSystem "Servicio GPS" "Sistema para rastreo en tiempo real de vehículos." "Existing System"
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para planificación de rutas." "Existing System"
        maintenanceSystem = softwareSystem "Sistema de Mantenimiento" "Plataforma externa para gestión de reparaciones." "Existing System"

        user -> fleetManagement "Administra u opera flota"
        fleetManagement -> gpsService "Rastrea vehículos"
        fleetManagement -> mapsService "Planifica rutas"
        fleetManagement -> maintenanceSystem "Programa mantenimiento"
    }

    views {
        systemContext fleetManagement {
            include *
            autoLayout lr
        }

        styles {
            element "Software System" {
                background #1168bd
                color #ffffff
            }
            element "Person" {
                shape person
                background #08427b
                color #ffffff
            }
            element "Existing System" {
                background #999999
                color #ffffff
            }
        }
    }

}
