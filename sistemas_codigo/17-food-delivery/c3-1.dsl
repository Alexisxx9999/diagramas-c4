workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar pagos de pedidos." "External"
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para navegación y ubicación GPS." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para notificaciones push de pedidos." "External"
        
        foodDelivery = softwareSystem "Food delivery" "Plataforma que conecta usuarios, restaurantes y repartidores para pedidos en línea." {
            customerApp = container "App de Cliente" "Interfaz móvil para hacer pedidos." "React Native" "Mobile App"
            restaurantApp = container "App de Restaurante" "Interfaz para gestionar pedidos." "React" "Web Browser"
            deliveryApp = container "App de Repartidor" "Interfaz móvil para entregas." "React Native" "Mobile App"
            api = container "API de Food Delivery" "Maneja pedidos, matching y pagos." "Node.js" {
                orderController = component "Controlador de Pedidos" "Gestiona creación y seguimiento de pedidos." "Controller"
                restaurantController = component "Controlador de Restaurantes" "Maneja catálogos y menús." "Controller"
                deliveryController = component "Controlador de Entregas" "Asigna pedidos a repartidores." "Controller"
                paymentController = component "Controlador de Pagos" "Integra con pasarela de pago." "Controller"
                locationController = component "Controlador de Ubicación" "Maneja GPS y rutas." "Controller"
            }
            database = container "Base de Datos" "Almacena pedidos, usuarios y transacciones." "PostgreSQL" "Database"
        }
        
        customerApp -> api "Envía solicitudes"
        restaurantApp -> api "Envía solicitudes"
        deliveryApp -> api "Envía solicitudes"
        customerApp -> orderController "Hace pedidos"
        customerApp -> restaurantController "Ve menús"
        customerApp -> paymentController "Paga pedidos"
        customerApp -> locationController "Comparte ubicación"
        restaurantApp -> orderController "Gestiona pedidos"
        restaurantApp -> restaurantController "Actualiza menú"
        deliveryApp -> deliveryController "Acepta entregas"
        deliveryApp -> locationController "Actualiza ubicación"
        orderController -> database "Guarda pedidos"
        restaurantController -> database "Lee menús"
        deliveryController -> database "Asigna entregas"
        paymentController -> paymentGateway "Procesa pago"
        locationController -> mapsService "Calcula rutas"
        orderController -> notificationService "Notifica pedidos"
        deliveryController -> notificationService "Notifica entregas"
    }

    views {
        component api {
            include *
            include mapsService
            include paymentGateway
            include notificationService
            include customerApp
            include restaurantApp
            include deliveryApp
            include database
            exclude foodDelivery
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