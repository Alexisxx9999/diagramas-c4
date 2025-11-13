workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar pagos de alquileres." "External"
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para ubicación de vehículos." "External"
        iotPlatform = softwareSystem "Plataforma IoT" "Sistema para control remoto de vehículos." "External"
        
        micromobilityRental = softwareSystem "Alquiler de micromovilidad" "App que permite ubicar, desbloquear y pagar el uso temporal de bicicletas o scooters eléctricos." {
            mobileApp = container "Aplicación Móvil" "App para alquilar vehículos." "React Native" {
                vehicleFinder = component "Buscador de Vehículos" "Muestra vehículos disponibles en mapa." "React Native Component"
                unlocker = component "Desbloqueador" "Permite desbloquear vehículo con QR." "React Native Component"
                tripTracker = component "Rastreador de Viaje" "Muestra tiempo y costo del viaje." "React Native Component"
                paymentHandler = component "Manejador de Pagos" "Procesa pagos al finalizar." "React Native Component"
            }
            api = container "API de Alquiler" "Maneja reservas y pagos." "Node.js"
            database = container "Base de Datos" "Almacena usuarios y vehículos." "PostgreSQL" "Database"
        }
        
        mobileApp -> api "Envía solicitudes"
        vehicleFinder -> api "Consulta disponibilidad"
        unlocker -> api "Desbloquea vehículo"
        tripTracker -> api "Actualiza estado"
        paymentHandler -> api "Procesa pago"
        api -> database "Lee/escribe datos"
        api -> paymentGateway "Procesa pagos"
        api -> mapsService "Muestra mapas"
        api -> iotPlatform "Controla dispositivos"
    }

    views {
        component mobileApp {
            include *
            include paymentGateway
            include mapsService
            include iotPlatform
            include database
            exclude micromobilityRental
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