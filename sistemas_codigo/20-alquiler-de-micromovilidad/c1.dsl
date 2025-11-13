workspace {

    model {
        user = person "Usuario" "Usuario que alquila bicicletas o scooters eléctricos."
        micromobilityRental = softwareSystem "Alquiler de micromovilidad" "App que permite ubicar, desbloquear y pagar el uso temporal de bicicletas o scooters eléctricos."
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar pagos de alquileres." "Existing System"
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para ubicación de vehículos." "Existing System"
        iotPlatform = softwareSystem "Plataforma IoT" "Sistema para control remoto de vehículos." "Existing System"

        user -> micromobilityRental "Alquila vehículos"
        micromobilityRental -> paymentGateway "Procesa pagos"
        micromobilityRental -> mapsService "Muestra ubicación"
        micromobilityRental -> iotPlatform "Controla dispositivos"
    }

    views {
        systemContext micromobilityRental {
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
