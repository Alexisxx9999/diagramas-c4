workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar pagos de viajes." "External"
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para navegación y ubicación GPS." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para notificaciones push de viajes." "External"
        
        rideSharing = softwareSystem "Ride-sharing" "Aplicación que conecta pasajeros con conductores cercanos." {
            passengerApp = container "App de Pasajero" "Interfaz móvil para solicitar viajes." "React Native" "Mobile App"
            driverApp = container "App de Conductor" "Interfaz móvil para conductores." "React Native" "Mobile App"
            api = container "API de Ride-sharing" "Maneja solicitudes, matching y pagos." "Node.js" {
                rideController = component "Controlador de Viajes" "Gestiona solicitudes y matching de viajes." "Controller"
                locationController = component "Controlador de Ubicación" "Maneja GPS y navegación." "Controller"
                paymentController = component "Controlador de Pagos" "Integra con pasarela de pago." "Controller"
                ratingController = component "Controlador de Calificaciones" "Gestiona ratings de viajes." "Controller"
                driverController = component "Controlador de Conductores" "Maneja perfiles y disponibilidad." "Controller"
            }
            database = container "Base de Datos" "Almacena usuarios, viajes y transacciones." "PostgreSQL" "Database"
        }
        
        passengerApp -> api "Envía solicitudes"
        driverApp -> api "Envía solicitudes"
        passengerApp -> rideController "Solicita viaje"
        passengerApp -> locationController "Comparte ubicación"
        passengerApp -> paymentController "Paga viaje"
        passengerApp -> ratingController "Califica conductor"
        driverApp -> rideController "Acepta viaje"
        driverApp -> locationController "Actualiza ubicación"
        driverApp -> paymentController "Recibe pago"
        driverApp -> ratingController "Ve calificaciones"
        driverApp -> driverController "Gestiona perfil"
        rideController -> database "Guarda viajes"
        rideController -> mapsService "Calcula rutas"
        rideController -> notificationService "Notifica conductores"
        locationController -> mapsService "Obtiene mapas"
        paymentController -> paymentGateway "Procesa pago"
        ratingController -> database "Guarda calificaciones"
        driverController -> database "Lee/escribe conductores"
    }

    views {
        component api {
            include *
            include paymentGateway
            include mapsService
            include notificationService
            include passengerApp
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