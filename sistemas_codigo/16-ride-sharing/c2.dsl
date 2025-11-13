workspace {

    model {
        passenger = person "Pasajero" "Usuario que solicita viajes."
        driver = person "Conductor" "Usuario que ofrece servicios de transporte."
        rideSharing = softwareSystem "Ride-sharing" "Aplicación que conecta pasajeros con conductores cercanos." {
            passengerApp = container "App de Pasajero" "Interfaz móvil para solicitar viajes." "React Native" "Mobile App"
            driverApp = container "App de Conductor" "Interfaz móvil para conductores." "React Native" "Mobile App"
            api = container "API de Ride-sharing" "Maneja solicitudes, matching y pagos." "Node.js" "Container"
            database = container "Base de Datos" "Almacena usuarios, viajes y transacciones." "PostgreSQL" "Database"
        }
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para navegación y ubicación GPS." "External"
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar pagos de viajes." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para notificaciones push de viajes." "External"

        passenger -> passengerApp "Solicita viaje"
        driver -> driverApp "Acepta viajes"
        passengerApp -> api "Envía solicitud"
        driverApp -> api "Recibe ofertas"
        api -> database "Lee/escribe datos"
        api -> mapsService "Calcula rutas"
        api -> paymentGateway "Procesa pagos"
        api -> notificationService "Envía notificaciones"
    }

    views {
        container rideSharing {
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