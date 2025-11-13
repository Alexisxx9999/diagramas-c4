workspace {

    model {
        paymentGateway = softwareSystem "Pasarela de Pago" "Sistema para procesar pagos de pedidos." "External"
        mapsService = softwareSystem "Servicio de Mapas" "Sistema para navegación y ubicación GPS." "External"
        notificationService = softwareSystem "Servicio de Notificaciones" "Sistema para notificaciones push de pedidos." "External"
        
        foodDelivery = softwareSystem "Food delivery" "Plataforma que conecta usuarios, restaurantes y repartidores para pedidos en línea." {
            customerApp = container "App de Cliente" "Interfaz móvil para hacer pedidos." "React Native" {
                orderPlacer = component "Colocador de Pedidos" "Permite seleccionar comida y hacer pedidos." "React Native Component"
                orderTracker = component "Rastreador de Pedidos" "Muestra estado del pedido y ubicación." "React Native Component"
                paymentProcessor = component "Procesador de Pagos" "Maneja pagos y propinas." "React Native Component"
                reviewGiver = component "Dador de Reseñas" "Permite calificar restaurantes y repartidores." "React Native Component"
            }
            restaurantApp = container "App de Restaurante" "Interfaz para gestionar pedidos." "React" "Web Browser"
            deliveryApp = container "App de Repartidor" "Interfaz móvil para entregas." "React Native" "Mobile App"
            api = container "API de Food Delivery" "Maneja pedidos, matching y pagos." "Node.js"
            database = container "Base de Datos" "Almacena pedidos, usuarios y transacciones." "PostgreSQL" "Database"
        }
        
        customerApp -> api "Envía solicitudes"
        restaurantApp -> api "Envía solicitudes"
        deliveryApp -> api "Envía solicitudes"
        orderPlacer -> api "Envía pedido"
        orderTracker -> api "Consulta estado"
        paymentProcessor -> api "Procesa pago"
        reviewGiver -> api "Envía reseña"
        api -> database "Lee/escribe datos"
        api -> paymentGateway "Procesa pagos"
        api -> mapsService "Calcula rutas"
        api -> notificationService "Envía notificaciones"
    }

    views {
        component customerApp {
            include *
            include mapsService
            include paymentGateway
            include notificationService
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
            element "Mobile App" {
                shape mobiledevicelandscape
                background #438dd5
                color #ffffff
            }
            element "Web Browser" {
                shape WebBrowser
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