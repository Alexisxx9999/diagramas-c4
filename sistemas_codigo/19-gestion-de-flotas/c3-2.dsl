workspace {

    model {
        gpsService = softwareSystem "Servicio GPS" "Sistema para rastreo en tiempo real de vehículos." "External"
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para planificación de rutas." "External"
        maintenanceSystem = softwareSystem "Sistema de Mantenimiento" "Plataforma externa para gestión de reparaciones." "External"
        
        fleetManagement = softwareSystem "Gestión de flotas" "Software empresarial que rastrea vehículos, rutas y mantenimiento mediante GPS." {
            dashboard = container "Panel de Control" "Interfaz web para gestión de flota." "React" "Web Browser" {
                fleetOverview = component "Vista General de Flota" "Muestra estado de todos los vehículos." "React Component"
                routePlanner = component "Planificador de Rutas" "Herramienta para crear rutas óptimas." "React Component"
                maintenanceScheduler = component "Programador de Mantenimiento" "Agenda reparaciones y servicios." "React Component"
                performanceReports = component "Reportes de Rendimiento" "Genera análisis de eficiencia." "React Component"
            }
            driverApp = container "App de Conductor" "Interfaz móvil para conductores." "React Native" "Mobile App"
            api = container "API de Flota" "Maneja datos de vehículos y rutas." "Node.js"
            database = container "Base de Datos" "Almacena información de flota." "PostgreSQL" "Database"
        }
        
        dashboard -> api "Envía solicitudes"
        driverApp -> api "Envía datos"
        fleetOverview -> api "Carga datos"
        routePlanner -> api "Guarda rutas"
        maintenanceScheduler -> api "Agenda mantenimiento"
        performanceReports -> api "Genera reportes"
        api -> database "Lee/escribe datos"
        api -> gpsService "Obtiene ubicación"
        api -> mapsService "Planifica rutas"
        api -> maintenanceSystem "Programa mantenimiento"
    }

    views {
        component dashboard {
            include *
            include gpsService
            include mapsService
            include maintenanceSystem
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