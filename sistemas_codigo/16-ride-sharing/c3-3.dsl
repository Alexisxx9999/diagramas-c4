workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar pagos de viajes." "External"
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para navegación y ubicación GPS." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para notificaciones push de viajes." "External"
        
        rideSharing = softwareSystem "Ride-sharing" "Aplicación que conecta pasajeros con conductores cercanos." {
            passengerApp = container "App de Pasajero" "Interfaz móvil para solicitar viajes." "React Native" "Mobile App"
            driverApp = container "App de Conductor" "Interfaz móvil para conductores." "React Native" {
                rideAccepter = component "Aceptador de Viajes" "Permite aceptar o rechazar solicitudes." "React Native Component"
                navigationGuide = component "Guía de Navegación" "Muestra ruta al pasajero." "React Native Component"
                earningsTracker = component "Rastreador de Ganancias" "Muestra ingresos del día." "React Native Component"
                ratingReceiver = component "Receptor de Calificaciones" "Muestra calificaciones de pasajeros." "React Native Component"
            }
            api = container "API de Ride-sharing" "Maneja solicitudes, matching y pagos." "Node.js"
            database = container "Base de Datos" "Almacena usuarios, viajes y transacciones." "PostgreSQL" "Database"
        }
        
        passengerApp -> api "Envía solicitudes"
        driverApp -> api "Acepta viajes"
        rideAccepter -> api "Acepta solicitud"
        navigationGuide -> api "Obtiene ruta"
        earningsTracker -> api "Consulta ganancias"
        ratingReceiver -> api "Ve calificaciones"
        api -> database "Lee/escribe datos"
        api -> paymentGateway "Procesa pagos"
        api -> mapsService "Calcula rutas"
        api -> notificationService "Envía notificaciones"
    }

    views {
        component driverApp {
            include *
            include paymentGateway
            include mapsService
            include notificationService
            include passengerApp
            include database
            exclude rideSharing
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