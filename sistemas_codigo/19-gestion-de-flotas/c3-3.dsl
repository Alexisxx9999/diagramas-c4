workspace {

    model {
        gpsService = softwareSystem "Servicio GPS" "Sistema para rastreo en tiempo real de vehículos." "External"
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para planificación de rutas." "External"
        maintenanceSystem = softwareSystem "Sistema de Mantenimiento" "Plataforma externa para gestión de reparaciones." "External"
        
        fleetManagement = softwareSystem "Gestión de flotas" "Software empresarial que rastrea vehículos, rutas y mantenimiento mediante GPS." {
            dashboard = container "Panel de Control" "Interfaz web para gestión de flota." "React" "Web Browser"
            driverApp = container "App de Conductor" "Interfaz móvil para conductores." "React Native" {
                routeViewer = component "Visor de Ruta" "Muestra ruta asignada en mapa." "React Native Component"
                statusReporter = component "Reportador de Estado" "Permite actualizar estado del viaje." "React Native Component"
                fuelLogger = component "Registrador de Combustible" "Registra consumo de combustible." "React Native Component"
                incidentReporter = component "Reportador de Incidentes" "Permite reportar problemas." "React Native Component"
            }
            api = container "API de Flota" "Maneja datos de vehículos y rutas." "Node.js"
            database = container "Base de Datos" "Almacena información de flota." "PostgreSQL" "Database"
        }
        
        dashboard -> api "Envía solicitudes"
        driverApp -> api "Reporta estado"
        routeViewer -> api "Carga ruta"
        statusReporter -> api "Envía actualización"
        fuelLogger -> api "Guarda consumo"
        incidentReporter -> api "Reporta problema"
        api -> database "Lee/escribe datos"
        api -> gpsService "Obtiene ubicación"
        api -> mapsService "Planifica rutas"
        api -> maintenanceSystem "Programa mantenimiento"
    }

    views {
        component driverApp {
            include *
            include gpsService
            include mapsService
            include maintenanceSystem
            include dashboard
            include database
            exclude fleetManagement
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