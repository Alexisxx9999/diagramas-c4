workspace {

    model {
        fleetManager = person "Gestor de Flota" "Usuario que administra vehículos y rutas."
        driver = person "Conductor" "Usuario que opera vehículos."
        fleetManagement = softwareSystem "Gestión de flotas" "Software empresarial que rastrea vehículos, rutas y mantenimiento mediante GPS." {
            dashboard = container "Panel de Control" "Interfaz web para gestión de flota." "React" "Web Browser"
            driverApp = container "App de Conductor" "Interfaz móvil para conductores." "React Native" "Mobile App"
            api = container "API de Flota" "Maneja datos de vehículos y rutas." "Node.js" "Container"
            database = container "Base de Datos" "Almacena información de flota." "PostgreSQL" "Database"
        }
        gpsService = softwareSystem "Servicio GPS" "Sistema para rastreo en tiempo real de vehículos." "External"
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para planificación de rutas." "External"
        maintenanceSystem = softwareSystem "Sistema de Mantenimiento" "Plataforma externa para gestión de reparaciones." "External"

        fleetManager -> dashboard "Gestiona flota"
        driver -> driverApp "Reporta estado"
        dashboard -> api "Solicitudes"
        driverApp -> api "Envía datos"
        api -> database "Lee/escribe datos"
        api -> gpsService "Obtiene ubicación"
        api -> mapsService "Planifica rutas"
        api -> maintenanceSystem "Programa mantenimiento"
    }

    views {
        container fleetManagement {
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