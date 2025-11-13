workspace {

    model {
        user = person "Usuario" "Usuario que alquila bicicletas o scooters eléctricos."
        micromobilityRental = softwareSystem "Alquiler de micromovilidad" "App que permite ubicar, desbloquear y pagar el uso temporal de bicicletas o scooters eléctricos." {
            mobileApp = container "Aplicación Móvil" "App para alquilar vehículos." "React Native" "Mobile App"
            api = container "API de Alquiler" "Maneja reservas y pagos." "Node.js" "Container"
            database = container "Base de Datos" "Almacena usuarios y vehículos." "PostgreSQL" "Database"
        }
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar pagos de alquileres." "External"
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para ubicación de vehículos." "External"
        iotPlatform = softwareSystem "Plataforma IoT" "Sistema para control remoto de vehículos." "External"

        user -> mobileApp "Alquila vehículos"
        mobileApp -> api "Envía solicitudes"
        api -> database "Lee/escribe datos"
        api -> iotPlatform "Controla vehículos"
        api -> paymentGateway "Procesa pagos"
        api -> mapsService "Muestra mapas"
    }

    views {
        container micromobilityRental {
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