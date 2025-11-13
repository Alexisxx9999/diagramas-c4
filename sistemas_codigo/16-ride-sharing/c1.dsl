workspace {

    model {
        user = person "Usuario" "Usuario que solicita o ofrece servicios de transporte."
        rideSharing = softwareSystem "Ride-sharing" "Aplicación que conecta pasajeros con conductores cercanos."
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar pagos de viajes." "Existing System"
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para navegación y ubicación GPS." "Existing System"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para notificaciones push de viajes." "Existing System"

        user -> rideSharing "Solicita u ofrece viajes"
        rideSharing -> paymentGateway "Procesa pagos"
        rideSharing -> mapsService "Proporciona navegación"
        rideSharing -> notificationService "Envía notificaciones"
    }

    views {
        systemContext rideSharing {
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
