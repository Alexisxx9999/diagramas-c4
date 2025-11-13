workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar pagos de viajes." "External"
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para navegación y ubicación GPS." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para notificaciones push de viajes." "External"
        
        rideSharing = softwareSystem "Ride-sharing" "Aplicación que conecta pasajeros con conductores cercanos." {
            passengerApp = container "App de Pasajero" "Interfaz móvil para solicitar viajes." "React Native" {
                rideRequester = component "Solicitador de Viajes" "Permite pedir viajes con destino." "React Native Component"
                tripTracker = component "Rastreador de Viajes" "Muestra ubicación del conductor y ETA." "React Native Component"
                paymentHandler = component "Manejador de Pagos" "Procesa pagos y propinas." "React Native Component"
                ratingGiver = component "Dador de Calificaciones" "Permite calificar conductores." "React Native Component"
            }
            driverApp = container "App de Conductor" "Interfaz móvil para conductores." "React Native" "Mobile App"
            api = container "API de Ride-sharing" "Maneja solicitudes, matching y pagos." "Node.js"
            database = container "Base de Datos" "Almacena usuarios, viajes y transacciones." "PostgreSQL" "Database"
        }
        
        passengerApp -> api "Envía solicitudes"
        driverApp -> api "Recibe ofertas"
        rideRequester -> api "Envía solicitud"
        tripTracker -> api "Obtiene ubicación"
        paymentHandler -> api "Procesa pago"
        ratingGiver -> api "Envía calificación"
        api -> database "Lee/escribe datos"
        api -> paymentGateway "Procesa pagos"
        api -> mapsService "Calcula rutas"
        api -> notificationService "Envía notificaciones"
    }

    views {
        component passengerApp {
            include *
            include paymentGateway
            include mapsService
            include notificationService
            include driverApp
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