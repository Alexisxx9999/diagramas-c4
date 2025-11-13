workspace {

    model {
        gpsService = softwareSystem "Servicio GPS" "Sistema para rastreo en tiempo real de vehículos." "External"
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para planificación de rutas." "External"
        maintenanceSystem = softwareSystem "Sistema de Mantenimiento" "Plataforma externa para gestión de reparaciones." "External"
        
        fleetManagement = softwareSystem "Gestión de flotas" "Software empresarial que rastrea vehículos, rutas y mantenimiento mediante GPS." {
            dashboard = container "Panel de Control" "Interfaz web para gestión de flota." "React" "Web Browser"
            driverApp = container "App de Conductor" "Interfaz móvil para conductores." "React Native" "Mobile App"
            api = container "API de Flota" "Maneja datos de vehículos y rutas." "Node.js" {
                vehicleController = component "Controlador de Vehículos" "Gestiona información de vehículos." "Controller"
                routeController = component "Controlador de Rutas" "Planifica y optimiza rutas." "Controller"
                trackingController = component "Controlador de Seguimiento" "Monitorea ubicación en tiempo real." "Controller"
                maintenanceController = component "Controlador de Mantenimiento" "Programa reparaciones." "Controller"
                reportingController = component "Controlador de Reportes" "Genera informes de rendimiento." "Controller"
            }
            database = container "Base de Datos" "Almacena información de flota." "PostgreSQL" "Database"
        }
        
        dashboard -> api "Envía solicitudes"
        driverApp -> api "Envía solicitudes"
        dashboard -> vehicleController "Gestiona vehículos"
        dashboard -> routeController "Planifica rutas"
        dashboard -> trackingController "Monitorea ubicación"
        dashboard -> maintenanceController "Programa mantenimiento"
        dashboard -> reportingController "Ve reportes"
        driverApp -> trackingController "Reporta ubicación"
        driverApp -> routeController "Recibe rutas"
        driverApp -> maintenanceController "Reporta problemas"
        vehicleController -> database "Lee/escribe vehículos"
        routeController -> database "Guarda rutas"
        routeController -> mapsService "Planifica rutas"
        trackingController -> gpsService "Obtiene GPS"
        maintenanceController -> maintenanceSystem "Programa mantenimiento"
        reportingController -> database "Genera reportes"
    }

    views {
        component api {
            include *
            include gpsService
            include mapsService
            include maintenanceSystem
            include dashboard
            include driverApp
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