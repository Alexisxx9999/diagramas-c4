workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar pagos de alquileres." "External"
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para ubicación de vehículos." "External"
        iotPlatform = softwareSystem "Plataforma IoT" "Sistema para control remoto de vehículos." "External"
        
        micromobilityRental = softwareSystem "Alquiler de micromovilidad" "App que permite ubicar, desbloquear y pagar el uso temporal de bicicletas o scooters eléctricos." {
            mobileApp = container "Aplicación Móvil" "App para alquilar vehículos." "React Native" "Mobile App"
            api = container "API de Alquiler" "Maneja reservas y pagos." "Node.js" {
                vehicleController = component "Controlador de Vehículos" "Gestiona inventario y estado de vehículos." "Controller"
                bookingController = component "Controlador de Reservas" "Maneja alquileres y devoluciones." "Controller"
                paymentController = component "Controlador de Pagos" "Integra con pasarela de pago." "Controller"
                locationController = component "Controlador de Ubicación" "Maneja GPS y zonas de alquiler." "Controller"
                iotController = component "Controlador IoT" "Comunica con dispositivos de vehículos." "Controller"
            }
            database = container "Base de Datos" "Almacena usuarios y vehículos." "PostgreSQL" "Database"
        }
        
        mobileApp -> api "Envía solicitudes"
        mobileApp -> vehicleController "Consulta vehículos"
        mobileApp -> bookingController "Hace reservas"
        mobileApp -> paymentController "Paga alquileres"
        mobileApp -> locationController "Ve ubicaciones"
        mobileApp -> iotController "Desbloquea vehículos"
        vehicleController -> database "Lee vehículos"
        bookingController -> database "Guarda reservas"
        paymentController -> paymentGateway "Procesa pago"
        locationController -> mapsService "Obtiene mapas"
        iotController -> iotPlatform "Controla dispositivos"
    }

    views {
        component api {
            include *
            include paymentGateway
            include mapsService
            include iotPlatform
            include mobileApp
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